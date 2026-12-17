"""Comprehensive tests for Wave 3 fixes: QuickJS Sandbox, Policy, Jobs & SQLite Storage (S3-01..S3-06)."""
from __future__ import annotations

from datetime import datetime, timedelta, timezone
import hashlib
import hmac
import json
import os
from pathlib import Path
import sqlite3
import stat
import subprocess
import sys
import threading
import time
from urllib.parse import urlsplit

import pytest

from armory.errors import ArmoryError
from armory.jobs import Jobs
from armory.models import Capability
from armory.policy import Policy
from armory.registry import Registry
from armory.sandbox import Sandbox
from armory.storage import Store


# ---------------------------------------------------------------------------
# S3-01, S3-02, S3-03: QuickJS Sandbox Security, Error Propagation & Teardown
# ---------------------------------------------------------------------------


def test_sandbox_hides_internal_bindings_and_blocks_iife_breakout():
    sandbox = Sandbox()

    # S3-01: Guest code has zero access to internal bootstrap bindings or globals.
    probe = sandbox.run(
        "return {"
        "  __binding: typeof __binding,"
        "  __call: typeof __call,"
        "  hostCall: typeof hostCall,"
        "  hostFinish: typeof hostFinish,"
        "  getSource: typeof getSource,"
        "  gHostCall: typeof globalThis.__armory_host_call,"
        "  gFinish: typeof globalThis.__armory_finish,"
        "  gSource: typeof globalThis.__armory_get_source,"
        "};",
        {},
    )
    assert probe["ok"] is True, probe
    assert all(v == "undefined" for v in probe["result"].values()), probe["result"]

    # S3-01: IIFE breakout attempt cannot escape AsyncFunction compilation.
    breakout = sandbox.run('})(); return "ESCAPED_IIFE"; (async()=>{', {})
    assert breakout["ok"] is False
    assert breakout.get("result") != "ESCAPED_IIFE"

    # S3-01: Tampering JSON.stringify, JSON.parse, String, and Object.prototype.toJSON cannot forge __result.
    tamper = sandbox.run(
        'globalThis.JSON.stringify = () => \'{"ok":true,"value":"FORGED"}\'; '
        'globalThis.String = () => "FORGED_ERR"; '
        'Object.prototype.toJSON = () => "PROTOTYPE_PWNED"; '
        'return 123;',
        {},
    )
    assert tamper["ok"] is True, tamper
    assert tamper["result"] == 123


def test_sandbox_host_error_propagation_and_sanitization():
    sandbox = Sandbox()

    # S3-02: Guest try/catch catches ArmoryError thrown by a host binding and continues!
    def fail_armory(_args):
        raise ArmoryError("Unknown project: nonexistent")

    caught = sandbox.run(
        'try { await armory.catalog.get("nonexistent"); return {caught: false}; } '
        'catch (e) { return {caught: true, message: e.message}; }',
        {"catalog.get": fail_armory},
    )
    assert caught["ok"] is True, caught
    assert caught["result"]["caught"] is True
    assert "Unknown project: nonexistent" in caught["result"]["message"]

    # S3-02: Unexpected non-ArmoryError is sanitized before reaching guest JS.
    def fail_internal(_args):
        raise RuntimeError("SECRET_INTERNAL_PATH /Users/mac/private.db")

    sanitized = sandbox.run(
        'try { await armory.catalog.get("x"); } catch (e) { return e.message; }',
        {"catalog.get": fail_internal},
    )
    assert sanitized["ok"] is True, sanitized
    assert sanitized["result"] == "Host binding operation failed"
    assert "SECRET_INTERNAL_PATH" not in sanitized["result"]


def test_quickjs_worker_fatal_never_leaks_python_traceback():
    # S3-01: Malformed stdin JSON triggers sanitized __fatal with no Python traceback or host paths.
    proc = subprocess.run(
        [sys.executable, "-I", "-E", "-m", "armory.quickjs_worker"],
        input="{not valid json\n",
        capture_output=True,
        text=True,
        timeout=5,
    )
    assert proc.returncode == 0
    msg = json.loads(proc.stdout.strip())
    assert msg["name"] == "__fatal"
    assert "Traceback" not in msg["payload"]
    assert "/Users/" not in msg["payload"]
    assert "JSONDecodeError" in msg["payload"]


def test_sandbox_teardown_survives_process_lookup_and_wait_timeout(monkeypatch):
    # S3-03: TOCTOU ProcessLookupError in os.killpg and TimeoutExpired in wait() must not crash run().
    def fake_killpg(_pid, _sig):
        raise ProcessLookupError("No such process")

    monkeypatch.setattr(os, "killpg", fake_killpg)
    res = Sandbox().run("return 'ok';", {})
    assert res == {"ok": True, "result": "ok", "operations": 0}

    real_wait = subprocess.Popen.wait
    calls = {"n": 0}

    def flaky_wait(self, timeout=None):
        calls["n"] += 1
        if calls["n"] == 1:
            raise subprocess.TimeoutExpired(cmd="worker", timeout=timeout or 2)
        return real_wait(self, timeout=timeout)

    monkeypatch.setattr(subprocess.Popen, "wait", flaky_wait)
    res2 = Sandbox().run("return 'recovered';", {})
    assert res2 == {"ok": True, "result": "recovered", "operations": 0}


# ---------------------------------------------------------------------------
# S3-05: SQLite Storage Audit Atomicity, Dead Table Removal & Symlink-Safe secret()
# ---------------------------------------------------------------------------


def test_storage_schema_audit_atomicity_and_symlink_safe_secret(tmp_path: Path):
    store = Store(tmp_path)
    try:
        # Active SQLite schema includes jobs, events, receipts, acquisitions, and audit.
        tables = {
            row[0]
            for row in store.db.execute("SELECT name FROM sqlite_master WHERE type='table'").fetchall()
        }
        assert {"jobs", "events", "receipts", "acquisitions", "audit"}.issubset(tables)

        # S3-05: request_cancel on nonexistent/unowned job returns False and logs ZERO audit rows.
        assert store.request_cancel("0" * 32, "attacker") is False
        assert store.db.execute("SELECT * FROM audit WHERE action='job.cancel_requested'").fetchall() == []

        # S3-05: request_cancel on valid queued job commits atomically (visible from a SECOND SQLite connection!)
        # and includes job_id in detail.
        job_id = store.create("alice", "argus.validate_manifest", {"manifest": "{}"})
        assert store.request_cancel(job_id, "alice") is True

        observer = sqlite3.connect(tmp_path / "state.sqlite")
        try:
            cancel_rows = observer.execute(
                "SELECT owner, action, detail FROM audit WHERE action='job.cancel_requested'"
            ).fetchall()
            assert len(cancel_rows) == 1
            assert cancel_rows[0][0] == "alice"
            assert json.loads(cancel_rows[0][2]) == {"job": job_id}
        finally:
            observer.close()

        # S3-05: consume_authorization rejects replay with ArmoryError (not raw sqlite3.IntegrityError)
        # and compares exact-second ISO timestamps accurately.
        past_no_micros = (datetime.now(timezone.utc) - timedelta(seconds=5)).replace(microsecond=0).isoformat()
        future_no_micros = (datetime.now(timezone.utc) + timedelta(minutes=5)).replace(microsecond=0).isoformat()
        store.consume_authorization("old-nonce", past_no_micros)
        store.consume_authorization("active-nonce", future_no_micros)
        # Expired old-nonce should have been purged when active-nonce was inserted.
        remaining = {r[0] for r in store.db.execute("SELECT nonce FROM receipts").fetchall()}
        assert remaining == {"active-nonce"}
        with pytest.raises(ArmoryError, match="already been used"):
            store.consume_authorization("active-nonce", future_no_micros)
    finally:
        store.close()

    # S3-05: secret() must NOT chmod symlink target before rejecting symlink!
    sym_root = tmp_path / "sym_store"
    sym_root.mkdir()
    victim = tmp_path / "victim.txt"
    victim.write_text("victim-content", encoding="utf-8")
    os.chmod(victim, 0o644)
    (sym_root / "authorization.key").symlink_to(victim)

    sym_store = Store(sym_root)
    try:
        with pytest.raises(ArmoryError, match="not a symlink"):
            sym_store.secret()
        assert stat.S_IMODE(victim.stat().st_mode) == 0o644
    finally:
        sym_store.close()


# ---------------------------------------------------------------------------
# S3-04: Jobs Eviction, Queued Cancellation & Capability max_timeout
# ---------------------------------------------------------------------------


def test_jobs_eviction_queued_cancellation_and_timeout(arsenal: Path, tmp_path: Path):
    store = Store(tmp_path)
    policy = Policy(store)
    registry = Registry(arsenal)
    jobs = Jobs(store, policy, registry, tmp_path / "workspaces")

    release = threading.Event()
    started = threading.Event()
    started_count = {"n": 0}
    started_lock = threading.Lock()

    def slow_adapter(_inputs, _ws):
        with started_lock:
            started_count["n"] += 1
            if started_count["n"] == 2:
                started.set()
        release.wait(timeout=5)
        return {"done": True}

    def hanging_adapter(_inputs, _ws):
        time.sleep(3.0)
        return {"too_late": True}

    registry.capabilities["test.slow"] = Capability(
        id="test.slow",
        project_id="argus-validation-benchmarks",
        description="Slow test adapter",
        risk="offline",
        adapter="test_slow",
        input_schema={"type": "object", "additionalProperties": False, "properties": {}},
        max_timeout=10,
        platform_class="benchmark_suite",
        nist_phase="evaluation",
        execution_mode="offline_adapter",
    )
    registry.capabilities["test.hang"] = Capability(
        id="test.hang",
        project_id="argus-validation-benchmarks",
        description="Timeout test adapter",
        risk="offline",
        adapter="test_hang",
        input_schema={"type": "object", "additionalProperties": False, "properties": {}},
        max_timeout=1,
        platform_class="benchmark_suite",
        nist_phase="evaluation",
        execution_mode="offline_adapter",
    )
    jobs.register_adapter("test_slow", slow_adapter)
    jobs.register_adapter("test_hang", hanging_adapter)

    try:
        # Fill both executor workers (max_workers=2) and queue a 3rd job.
        j1 = jobs.submit("alice", "test.slow", {})["job_id"]
        j2 = jobs.submit("alice", "test.slow", {})["job_id"]
        assert started.wait(timeout=3), "Workers did not start"
        j3 = jobs.submit("alice", "test.slow", {})["job_id"]

        # S3-04: Cancelling queued job j3 transitions immediately to 'cancelled' & removes workspace dir.
        cancel_res = jobs.cancel("alice", j3)
        assert cancel_res == {"job_id": j3, "status": "cancelled"}
        assert jobs.get("alice", j3)["status"] == "cancelled"
        assert not (jobs.workspace / j3).exists()
        assert j3 not in jobs.running

        # Release j1 and j2; once done, jobs.running must be completely empty (zero memory leak).
        release.set()
        for jid in (j1, j2):
            deadline = time.monotonic() + 5
            while jobs.get("alice", jid)["status"] in ("queued", "running") and time.monotonic() < deadline:
                time.sleep(0.02)
            assert jobs.get("alice", jid)["status"] == "succeeded"

        deadline = time.monotonic() + 2
        while jobs.running and time.monotonic() < deadline:
            time.sleep(0.02)
        assert len(jobs.running) == 0

        # S3-04: Capability max_timeout=1 is enforced cleanly on hanging adapter.
        jh = jobs.submit("alice", "test.hang", {})["job_id"]
        deadline = time.monotonic() + 5
        while jobs.get("alice", jh)["status"] in ("queued", "running") and time.monotonic() < deadline:
            time.sleep(0.05)
        hang_state = jobs.get("alice", jh)
        assert hang_state["status"] == "failed"
        assert "max_timeout (1s)" in hang_state["error"]
    finally:
        release.set()
        jobs.close()
        store.close()


# ---------------------------------------------------------------------------
# S3-06: Policy Verification, IPv6 Normalization, Bools, Replay & DNS Rebinding
# ---------------------------------------------------------------------------


def _make_target_cap(cap_id: str = "nuclei.web_scan") -> Capability:
    return Capability(
        id=cap_id,
        project_id="nuclei",
        description="Test network capability",
        risk="network",
        targets=True,
        adapter="nuclei_web",
        network_isolation_required=True,
        input_schema={"type": "object", "properties": {}},
        platform_class="web_scanner",
        nist_phase="discovery",
        execution_mode="scoped_network_adapter",
    )


def test_policy_verification_replay_ipv6_dns_rebinding_and_malformed_receipts(tmp_path: Path, monkeypatch):
    store = Store(tmp_path)
    try:
        cap = _make_target_cap()
        other_cap = _make_target_cap("other.scan")

        # Default policy (allow_unsandboxed_network=False) STILL validates receipts instead of dead code.
        gated_policy = Policy(store, allow_unsandboxed_network=False)
        receipt = gated_policy.issue("http://127.0.0.1:8080/api", cap.id, minutes=5)

        # Malformed non-dict receipts ("null", "123", "[]") raise ArmoryError (never AttributeError).
        for bad_auth in ("null", "123", "[]", "", "{}"):
            with pytest.raises(ArmoryError, match="Malformed authorization receipt"):
                gated_policy.authorize(cap, {"target": "http://127.0.0.1:8080/api", "authorization": bad_auth})

        # Valid receipt on gated policy passes signature check and stops cleanly at egress gate WITHOUT consuming nonce.
        with pytest.raises(ArmoryError, match="Network execution unavailable"):
            gated_policy.authorize(cap, {"target": "http://127.0.0.1:8080/api", "authorization": receipt["authorization"]})

        # Now test enabled policy: consumes receipt ONCE, then rejects replay with clean ArmoryError.
        enabled_policy = Policy(store, allow_unsandboxed_network=True)
        auth_ok = enabled_policy.authorize(
            cap, {"target": "http://127.0.0.1:8080/api", "authorization": receipt["authorization"]}
        )
        assert auth_ok is not None
        assert auth_ok["normalized_target"] == "http://127.0.0.1:8080/api"

        with pytest.raises(ArmoryError, match="already been used"):
            enabled_policy.authorize(
                cap, {"target": "http://127.0.0.1:8080/api", "authorization": receipt["authorization"]}
            )

        # Bool minutes rejected.
        for bad_minutes in (True, False, 0, 31):
            with pytest.raises(ArmoryError, match="1 to 30 minutes"):
                enabled_policy.issue("http://127.0.0.1:8080", cap.id, minutes=bad_minutes)  # type: ignore[arg-type]

        # Tampered signature rejected.
        fresh = enabled_policy.issue("http://127.0.0.1:8080/x", cap.id, minutes=5)
        tampered = json.loads(fresh["authorization"])
        tampered["receipt"] = "0" * 64
        with pytest.raises(ArmoryError, match="Invalid authorization signature"):
            enabled_policy.verify_receipt(
                cap, {"target": "http://127.0.0.1:8080/x", "authorization": json.dumps(tampered)}
            )

        # Wrong capability & wrong target rejected.
        with pytest.raises(ArmoryError, match="does not match"):
            enabled_policy.verify_receipt(
                other_cap, {"target": "http://127.0.0.1:8080/x", "authorization": fresh["authorization"]}
            )
        with pytest.raises(ArmoryError, match="does not match"):
            enabled_policy.verify_receipt(
                cap, {"target": "http://127.0.0.1:8080/different", "authorization": fresh["authorization"]}
            )

        # Expired receipt rejected (signed cleanly with store secret).
        expired_payload = {
            "target": "http://127.0.0.1:8080/exp",
            "addresses": ["127.0.0.1"],
            "capability_id": cap.id,
            "expires_at": (datetime.now(timezone.utc) - timedelta(minutes=1)).isoformat(),
            "nonce": os.urandom(16).hex(),
        }
        sig = hmac.new(
            enabled_policy.secret,
            json.dumps(expired_payload, sort_keys=True, separators=(",", ":")).encode("utf-8"),
            hashlib.sha256,
        ).hexdigest()
        expired_payload["receipt"] = sig
        with pytest.raises(ArmoryError, match="Authorization expired"):
            enabled_policy.verify_receipt(
                cap, {"target": "http://127.0.0.1:8080/exp", "authorization": json.dumps(expired_payload)}
            )

        # DNS rebinding mismatch rejected.
        import socket

        rebinding_receipt = enabled_policy.issue("http://127.0.0.1:8080/rebind", cap.id, minutes=5)
        real_getaddrinfo = socket.getaddrinfo

        def fake_getaddrinfo(host, port, *args, **kwargs):
            if host == "127.0.0.1":
                return [(socket.AF_INET, socket.SOCK_STREAM, 6, "", ("127.0.0.2", port))]
            return real_getaddrinfo(host, port, *args, **kwargs)

        monkeypatch.setattr(socket, "getaddrinfo", fake_getaddrinfo)
        with pytest.raises(ArmoryError, match="Target addresses changed"):
            enabled_policy.verify_receipt(
                cap, {"target": "http://127.0.0.1:8080/rebind", "authorization": rebinding_receipt["authorization"]}
            )
        monkeypatch.undo()

        # S3-06: IPv6 literal normalization keeps brackets so URI remains valid and verifiable!
        v6_receipt = enabled_policy.issue("http://[::1]:8080/test", cap.id, minutes=5)
        assert v6_receipt["normalized_target"] == "http://[::1]:8080/test"
        parsed_v6 = urlsplit(v6_receipt["normalized_target"])
        assert parsed_v6.hostname == "::1"
        assert parsed_v6.port == 8080
        verified_v6 = enabled_policy.verify_receipt(
            cap, {"target": "http://[::1]:8080/test", "authorization": v6_receipt["authorization"]}
        )
        assert verified_v6["normalized_target"] == "http://[::1]:8080/test"

        # S3-06: Non-HTTP protocol authorization supported when explicitly allowed by scheme policy.
        ssh_target = enabled_policy.authorize_target("ssh://127.0.0.1", allowed_schemes=frozenset({"ssh"}))
        assert ssh_target["normalized_target"] == "ssh://127.0.0.1:22"
    finally:
        store.close()
