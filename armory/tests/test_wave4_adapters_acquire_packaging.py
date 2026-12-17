"""Tests for Wave 4 fixes: NucleiWeb.command, offline.py validation & Sigma index, acquire.py, CLI source, and LICENSE/packaging (S4-01..S4-06)."""
from __future__ import annotations

import json
from pathlib import Path
import subprocess
import sys

import pytest

from armory.acquire import Sources, validate_git_url, validate_gitmodules
from armory.adapters.nuclei import NucleiWeb
from armory.adapters.offline import LocalSignatureSearch
from armory.errors import ArmoryError
from armory.storage import Store


# ---------------------------------------------------------------------------
# S4-01: NucleiWeb.command() bounds, defaults, single -templates & timeout
# ---------------------------------------------------------------------------


def test_nuclei_command_multi_template_defaults_and_custom_timeout():
    # Single -templates flag even with 3 templates; omitted optional max_requests/timeout use schema defaults.
    argv_default = NucleiWeb.command(
        {
            "target": "https://example.invalid/app",
            "template_ids": ["tpl-one", "tpl-two", "tpl-three"],
        }
    )
    assert argv_default.count("-templates") == 1
    assert argv_default[argv_default.index("-timeout") + 1] == "60"
    assert argv_default[argv_default.index("-rate-limit") + 1] == "10"
    assert argv_default.count("-id") == 3
    assert "-follow-redirects=false" in argv_default

    # Custom timeout and max_requests are propagated truthfully.
    argv_custom = NucleiWeb.command(
        {
            "target": "http://127.0.0.1:8080",
            "template_ids": ["cve-2024-0001"],
            "timeout": 120,
            "max_requests": 25,
        }
    )
    assert argv_custom[argv_custom.index("-timeout") + 1] == "120"
    assert argv_custom[argv_custom.index("-rate-limit") + 1] == "25"

    # Missing/empty template_ids, invalid target, flag injection, and bools raise ArmoryError (never raw KeyError).
    for bad_inputs in (
        {"target": "https://example.invalid"},
        {"target": "https://example.invalid", "template_ids": []},
        {"target": "https://example.invalid", "template_ids": ["-bad-flag"]},
        {"target": "-u", "template_ids": ["tpl-one"]},
        {"target": "ftp://example.invalid", "template_ids": ["tpl-one"]},
        {"target": "https://example.invalid", "template_ids": ["tpl-one"], "timeout": True},
        {"target": "https://example.invalid", "template_ids": ["tpl-one"], "max_requests": False},
        {"target": "https://example.invalid", "template_ids": ["tpl-one"], "timeout": 301},
    ):
        with pytest.raises(ArmoryError):
            NucleiWeb.command(bad_inputs)


# ---------------------------------------------------------------------------
# S4-04: LocalSignatureSearch input validation & 32 real Sigma YAML rules
# ---------------------------------------------------------------------------


def test_local_signature_search_input_validation_and_sigma_index(arsenal: Path, tmp_path: Path):
    search = LocalSignatureSearch(arsenal)

    # Missing or non-string log raises ArmoryError (never raw KeyError).
    with pytest.raises(ArmoryError, match="log must be a string"):
        search({}, tmp_path)
    with pytest.raises(ArmoryError, match="log must be a string"):
        search({"log": 123}, tmp_path)

    # Unknown/invalid tiers raise ArmoryError instead of silently evaluating 0 rules.
    with pytest.raises(ArmoryError, match="Invalid signature tier"):
        search({"log": "hello", "tiers": ["INVALID"]}, tmp_path)
    with pytest.raises(ArmoryError, match="non-empty list"):
        search({"log": "hello", "tiers": []}, tmp_path)

    # Real 31 Tier-1 Sigma YAML rules indexed from ai-agent-attack-signatures/sigma/rules/.
    sigma_list = search.list_sigma_rules()
    assert len(sigma_list) == 31
    assert all(item["title"] and item["id"] for item in sigma_list)
    assert any("apex" in item["relative_path"] for item in sigma_list)

    res = search({"log": "nothing here", "include_sigma_index": True}, tmp_path)
    assert res["dataset"]["sigma_rules_indexed"] == 31
    assert len(res["sigma_rules"]) == 31


# ---------------------------------------------------------------------------
# S4-02: Hardened acquire.py (Sources) + CLI `armory source` wiring
# ---------------------------------------------------------------------------


def test_acquire_validation_gitmodules_and_protocol_flags(tmp_path: Path, monkeypatch):
    # URL allowlist & credentials rejection.
    assert validate_git_url("https://github.com/org/repo.git") == "https://github.com/org/repo.git"
    for bad_url in (
        "http://github.com/org/repo.git",
        "file:///etc/passwd",
        "ext::sh -c id",
        "https://user:pass@github.com/org/repo.git",
        "https://evil.example/org/repo.git",
    ):
        with pytest.raises(ArmoryError):
            validate_git_url(bad_url)

    # .gitmodules validator rejects file://, ext::, and disallowed hosts.
    repo = tmp_path / "repo"
    repo.mkdir()
    (repo / ".gitmodules").write_text('[submodule "x"]\n\tpath = x\n\turl = file:///tmp/secret\n', encoding="utf-8")
    with pytest.raises(ArmoryError):
        validate_gitmodules(repo)

    (repo / ".gitmodules").write_text('[submodule "x"]\n\tpath = x\n\turl = https://github.com/org/sub.git\n', encoding="utf-8")
    validate_gitmodules(repo)

    # Mock git subprocesses to verify exact non-HEAD fetch+checkout flow, SAFE_GIT_CONFIG on EVERY call,
    # license status semantics, and cleanup on failure.
    store = Store(tmp_path / "armory" / ".data")
    sources = Sources(tmp_path, store)
    commit_sha = "a" * 40
    recorded_cmds: list[list[str]] = []

    def fake_run(cmd, **kwargs):
        recorded_cmds.append(list(cmd))
        if "init" in cmd:
            Path(cmd[-1]).mkdir(parents=True, exist_ok=True)
        if "checkout" in cmd:
            # Write a LICENSE file inside dest for the licensed test case.
            dest = Path(cmd[cmd.index("-C") + 1])
            if dest.name == "with-license":
                (dest / "LICENSE").write_text("Apache-2.0\n", encoding="utf-8")
        return subprocess.CompletedProcess(cmd, 0, "", "")

    def fake_check_output(cmd, **kwargs):
        recorded_cmds.append(list(cmd))
        if "rev-parse" in cmd:
            return commit_sha + "\n"
        return ""

    monkeypatch.setattr(subprocess, "run", fake_run)
    monkeypatch.setattr(subprocess, "check_output", fake_check_output)

    try:
        # Case 1: With LICENSE -> status == "review_required" (NOT inverted!)
        res_lic = sources.add("https://github.com/org/repo.git", "with-license", commit_sha, init_submodules=True)
        assert res_lic["license_present"] is True
        assert res_lic["status"] == "review_required"
        assert res_lic["submodules_initialized"] is True

        # Every single git invocation must carry SAFE_GIT_CONFIG (including submodule update!).
        assert any("submodule" in cmd for cmd in recorded_cmds)
        for cmd in recorded_cmds:
            assert cmd[0] == "git"
            for flag in ("protocol.file.allow=never", "protocol.ext.allow=never", "core.symlinks=false"):
                assert flag in cmd, f"Missing {flag} in {cmd}"

        # Case 2: Without LICENSE -> status == "missing_license"
        res_nolic = sources.add("https://github.com/org/repo2.git", "no-license", commit_sha)
        assert res_nolic["license_present"] is False
        assert res_nolic["status"] == "missing_license"

        # Case 3: Failure during acquisition cleans up partial dest directory & raises ArmoryError.
        def failing_run(cmd, **kwargs):
            if "init" in cmd:
                Path(cmd[-1]).mkdir(parents=True, exist_ok=True)
                return subprocess.CompletedProcess(cmd, 0, "", "")
            if "fetch" in cmd:
                raise subprocess.CalledProcessError(128, cmd)
            return subprocess.CompletedProcess(cmd, 0, "", "")

        monkeypatch.setattr(subprocess, "run", failing_run)
        with pytest.raises(ArmoryError, match="Source acquisition failed"):
            sources.add("https://github.com/org/fail.git", "will-fail", commit_sha)
        assert not (sources.destination / "will-fail").exists()
    finally:
        store.close()


def test_acquire_verify_real_local_repo_missing_dir_and_cli(tmp_path: Path):
    # Create a real local git repository inside tmp_path to test Sources.verify() end-to-end offline!
    repo_dir = tmp_path / "armory" / "sources" / "demo-src"
    repo_dir.mkdir(parents=True)
    subprocess.run(["git", "init", "--quiet", str(repo_dir)], check=True)
    subprocess.run(["git", "-C", str(repo_dir), "config", "user.email", "test@example.invalid"], check=True)
    subprocess.run(["git", "-C", str(repo_dir), "config", "user.name", "Tester"], check=True)
    (repo_dir / "README.md").write_text("# demo\n", encoding="utf-8")
    subprocess.run(["git", "-C", str(repo_dir), "add", "README.md"], check=True)
    subprocess.run(["git", "-C", str(repo_dir), "commit", "--quiet", "-m", "init"], check=True)
    sha = subprocess.check_output(["git", "-C", str(repo_dir), "rev-parse", "HEAD"], text=True).strip()

    store = Store(tmp_path / "armory" / ".data")
    try:
        with store.lock:
            store.db.execute(
                "INSERT INTO acquisitions VALUES(?,?,?,?,?,?)",
                ("demo-src", "https://github.com/org/demo.git", sha, str(repo_dir), "review_required", "2026-01-01T00:00:00Z"),
            )
            store.db.execute(
                "INSERT INTO acquisitions VALUES(?,?,?,?,?,?)",
                ("gone-src", "https://github.com/org/gone.git", sha, str(tmp_path / "deleted"), "review_required", "2026-01-01T00:00:00Z"),
            )
            store.db.commit()

        sources = Sources(tmp_path, store)
        ok = sources.verify("demo-src")
        assert ok["pinned_source_present"] is True
        assert ok["commit"] == sha
        assert ok["commit_matches"] is True
        assert ok["clean"] is True

        # Missing directory returns truthful pinned_source_present=False without crashing!
        gone = sources.verify("gone-src")
        assert gone["pinned_source_present"] is False
        assert gone["commit_matches"] is False
        assert gone["clean"] is False
    finally:
        store.close()

    # CLI `armory source verify --name demo-src` works end-to-end against tmp_path arsenal.
    proc = subprocess.run(
        [sys.executable, "-m", "armory.cli", "--arsenal", str(tmp_path), "source", "verify", "--name", "demo-src"],
        check=True,
        capture_output=True,
        text=True,
    )
    cli_out = json.loads(proc.stdout)
    assert cli_out["commit_matches"] is True
    assert cli_out["clean"] is True

    # Unknown source exits 1 cleanly without traceback.
    bad_cli = subprocess.run(
        [sys.executable, "-m", "armory.cli", "--arsenal", str(tmp_path), "source", "verify", "--name", "missing"],
        capture_output=True,
        text=True,
    )
    assert bad_cli.returncode == 1
    assert "Source is not registered" in bad_cli.stderr
    assert "Traceback" not in bad_cli.stderr


# ---------------------------------------------------------------------------
# S4-03: Apache-2.0 LICENSE & Packaging Metadata Verification
# ---------------------------------------------------------------------------


def test_apache_license_file_and_packaging_metadata(arsenal: Path):
    armory_dir = arsenal / "armory"
    license_file = armory_dir / "LICENSE"
    assert license_file.is_file()
    text = license_file.read_text(encoding="utf-8")
    assert "Apache License" in text
    assert "Version 2.0, January 2004" in text

    pyproject = (armory_dir / "pyproject.toml").read_text(encoding="utf-8")
    assert 'license = "Apache-2.0"' in pyproject
    assert 'license-files = ["LICENSE"]' in pyproject
