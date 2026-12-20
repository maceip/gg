"""Packaging milestone 1: corpus freeze, packaged resolution, parity, and dormancy.

These tests cover the self-contained delivery path: a content-addressed corpus
snapshot built from the reviewed checkouts, materialized into a per-user cache,
served by the packaged profile without any sibling tree on disk, and byte-equal
to development mode for every reviewed offline capability.
"""
from __future__ import annotations

import json
import os
from pathlib import Path
import socket
import subprocess
import sys

import pytest

from armory.adapter_factory import build_one
from armory.cli import resolve_packaged_arsenal
from armory.corpus_build import build_with_armory_defaults
from armory.errors import ArmoryError
from armory.models import CATALOG_SPECS
from armory.registry import Registry
from armory.resources import canonical_json, find_embedded_corpus, materialize_corpus
from armory.service import Service


def _offline_calls(arsenal: Path) -> list[tuple[str, dict]]:
    bench = (
        arsenal
        / "argus-validation-benchmarks"
        / "benchmarks"
        / "APEX-001-25"
        / "src"
        / "benchmark.json"
    ).read_text(encoding="utf-8")
    return [
        ("argus_benchmarks", {"limit": 5}),
        ("argus_benchmark_inspect", {"benchmark_id": "APEX-001-25"}),
        ("offline_manifest", {"manifest": bench}),
        ("signatures_catalog", {"limit": 5}),
        (
            "local_signatures",
            {
                "log": (
                    "GET /doesnotexist_abc123 HTTP/1.1\n"
                    "User-Agent: @mixedbread-ai/unstructured\n"
                )
            },
        ),
        ("apts_requirements", {"limit": 5}),
        ("apts_validate", {"schema_name": "scenario", "document": "{}"}),
        ("detections_iocs", {"limit": 5}),
        ("detections_rules", {"limit": 5}),
        ("detections_read_rule", {"relative_path": "behaviors/pipeline/README.md"}),
        ("landscape_search", {"limit": 5}),
        ("impacket_examples", {"limit": 5}),
        ("arsenal_inspect", {"project": "nuclei"}),
        ("nuclei_plan", {"target": "http://127.0.0.1:8080", "template_ids": ["tpl-a"]}),
    ]


@pytest.fixture(scope="module")
def frozen_corpus(arsenal: Path, tmp_path_factory: pytest.TempPathFactory):
    root = tmp_path_factory.mktemp("frozen-corpus")
    staged = root / "staged"
    manifest = build_with_armory_defaults(arsenal, staged, snapshot_id="pytest-parity")
    embedded = find_embedded_corpus(staged)
    assert embedded is not None
    cache = root / "cache"
    location = materialize_corpus(*embedded, cache, platform="pytest")
    return {"staged": staged, "manifest": manifest, "location": location, "cache": cache}


def test_corpus_snapshot_contains_required_data_and_is_content_addressed(frozen_corpus):
    manifest = frozen_corpus["manifest"]
    paths = {entry["path"] for entry in manifest["files"]}
    assert "argus-validation-benchmarks/schemas/benchmark-v2.schema.json" in paths
    assert "ai-agent-attack-signatures/signatures/rules.json" in paths
    assert "apts-conformance/standard/apts_requirements.json" in paths
    assert "agentic-attack-detections/iocs/indicators.csv" in paths
    assert "Awesome-Offensive-AI-Agentic-Landscape/README.md" in paths
    # Benchmark source trees must be packed, not only benchmark.json, so the
    # inspect capability returns the same source_files in packaged mode.
    assert "argus-validation-benchmarks/benchmarks/APEX-001-25/src/benchmark.json" in paths
    assert any(
        p.startswith("argus-validation-benchmarks/benchmarks/APEX-001-25/src/") and p != "argus-validation-benchmarks/benchmarks/APEX-001-25/src/benchmark.json"
        for p in paths
    )
    for entry in manifest["files"]:
        assert len(entry["sha256"]) == 64
        assert entry["size"] >= 0


def test_corpus_materialization_is_idempotent_and_tamper_evident(frozen_corpus, tmp_path: Path):
    assert frozen_corpus["location"].kind == "packaged"
    manifest = frozen_corpus["staged"] / "corpus-manifest.json"
    archive = frozen_corpus["staged"] / "corpus.tar.gz"

    second = materialize_corpus(manifest, archive, frozen_corpus["cache"], platform="pytest")
    assert second.root == frozen_corpus["location"].root

    tampered = tmp_path / "tampered.tar.gz"
    raw = bytearray(archive.read_bytes())
    raw[-8:] = b"\x00" * 8 if raw[-8:] != b"\x00" * 8 else b"\x01" * 8
    tampered.write_bytes(bytes(raw))
    with pytest.raises(ArmoryError, match="digest"):
        materialize_corpus(manifest, tampered, tmp_path / "cache", platform="pytest")


def test_build_snapshot_refuses_empty_or_incomplete_source(tmp_path: Path):
    from armory.corpus_build import build_snapshot

    with pytest.raises(ArmoryError, match="zero files"):
        build_snapshot(tmp_path, tmp_path / "out", snapshot_id="empty", patterns=["missing/**/*"])
    assert not (tmp_path / "out").exists()

    source = tmp_path / "src"
    (source / "x").mkdir(parents=True)
    (source / "x" / "one.txt").write_text("1", encoding="utf-8")
    with pytest.raises(ArmoryError, match="missing required files"):
        build_snapshot(
            source,
            tmp_path / "out2",
            snapshot_id="incomplete",
            patterns=["x/*.txt"],
            required=["x/one.txt", "x/two.txt"],
        )
    assert not (tmp_path / "out2").exists()


def test_resolve_packaged_arsenal_materializes_staged_corpus(frozen_corpus, tmp_path: Path, monkeypatch):
    monkeypatch.setenv("ARMORY_PACKAGED_CORPUS", str(frozen_corpus["staged"]))
    monkeypatch.setenv("HOME", str(tmp_path))
    monkeypatch.setenv("XDG_CACHE_HOME", str(tmp_path / "cache"))
    resolved = resolve_packaged_arsenal()
    # A staged manifest+archive directory must resolve to the extracted corpus,
    # not be handed back as if it were already materialized.
    assert resolved != frozen_corpus["staged"].resolve()
    assert (resolved / "argus-validation-benchmarks" / "benchmarks").is_dir()

    monkeypatch.setenv("ARMORY_PACKAGED_CORPUS", str(tmp_path / "absent"))
    with pytest.raises(ArmoryError, match="does not exist"):
        resolve_packaged_arsenal()

    empty = tmp_path / "empty-corpus"
    empty.mkdir()
    monkeypatch.setenv("ARMORY_PACKAGED_CORPUS", str(empty))
    with pytest.raises(ArmoryError, match="no corpus manifest/archive"):
        resolve_packaged_arsenal()


def test_packaged_registry_capabilities_byte_equal_to_development(
    arsenal: Path, frozen_corpus, tmp_path: Path
):
    dev = Registry(arsenal)
    packaged = Registry(frozen_corpus["location"].root)

    assert set(dev.capabilities) == set(packaged.capabilities)
    for cap_id in dev.capabilities:
        a, b = dev.capabilities[cap_id], packaged.capabilities[cap_id]
        for field in (
            "project_id",
            "risk",
            "review_state",
            "execution_mode",
            "runtime_status",
            "adapter",
            "input_schema",
            "max_timeout",
        ):
            assert getattr(a, field) == getattr(b, field), f"{cap_id}.{field}"

    reviewed_project_ids = {c.project_id for c in dev.capabilities.values() if c.reviewed}
    assert set(dev.projects) == set(packaged.projects)
    for pid in sorted(reviewed_project_ids & set(dev.projects)):
        a, b = dev.projects.get(pid), packaged.projects.get(pid)
        assert a is not None and b is not None, pid
        for field in (
            "docs",
            "upstream",
            "commit",
            "status",
            "runtime_status",
            "review_state",
            "execution_mode",
            "missing_prerequisites",
            "unclassified",
        ):
            assert getattr(a, field) == getattr(b, field), f"{pid}.{field}"

    assert packaged.unclassified == dev.unclassified

    workspace = tmp_path / "workspace"
    workspace.mkdir()
    for adapter, args in _offline_calls(arsenal):
        dev_result = build_one(adapter, arsenal)(args, workspace)
        packaged_result = build_one(adapter, frozen_corpus["location"].root)(args, workspace)
        assert canonical_json(dev_result) == canonical_json(packaged_result), adapter


async def test_packaged_service_runs_offline_capabilities_from_cold_directory(
    frozen_corpus, tmp_path: Path, monkeypatch
):
    monkeypatch.setenv("ARMORY_PACKAGED_CORPUS", str(frozen_corpus["staged"]))
    cold = tmp_path / "cold"
    cold.mkdir()
    monkeypatch.chdir(cold)

    service = Service(
        None,
        profile="jetski",
        lazy=True,
        cleanup_state_root=True,
        arsenal_loader=resolve_packaged_arsenal,
    )
    try:
        assert set(service.registry.projects) >= set(CATALOG_SPECS)
        search = service.registry.search(limit=5)
        assert search["total_projects"] == len(service.registry.projects)
        assert search["returned"] == 5

        job = service.jobs.submit("pytest-owner", "argus.list_benchmarks", {"limit": 3})
        record = await service.wait_for_job("pytest-owner", job["job_id"], timeout=30)
        assert record["status"] == "succeeded"
    finally:
        await service.close()


def test_packaged_stdio_broker_is_dormant_and_write_free(frozen_corpus, tmp_path: Path):
    home = tmp_path / "home"
    home.mkdir()
    env = {
        "PATH": os.environ.get("PATH", ""),
        "HOME": str(home),
        "ARMORY_PACKAGED_CORPUS": str(frozen_corpus["staged"]),
    }

    # A packed listener can be adopted at test start; the broker must not add
    # any listener of its own during a complete initialize/tools/list cycle.
    before = _listening_ports()
    proc = subprocess.Popen(
        [sys.executable, "-m", "armory.cli", "--profile", "jetski", "stdio"],
        stdin=subprocess.PIPE,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        env=env,
        text=True,
    )
    try:
        messages = [
            {
                "jsonrpc": "2.0",
                "id": 1,
                "method": "initialize",
                "params": {
                    "protocolVersion": "2024-11-05",
                    "capabilities": {},
                    "clientInfo": {"name": "pytest-dormancy", "version": "1.0"},
                },
            },
            {"jsonrpc": "2.0", "method": "notifications/initialized"},
            {"jsonrpc": "2.0", "id": 2, "method": "tools/list", "params": {}},
        ]
        proc.stdin.write("\n".join(json.dumps(m) for m in messages) + "\n")
        proc.stdin.flush()

        init_reply = json.loads(proc.stdout.readline())
        assert init_reply["id"] == 1
        list_reply = _read_response(proc.stdout, 2)
        names = {tool["name"] for tool in list_reply["result"]["tools"]}
        assert "armory_capability_call" in names

        during = _listening_ports()
        assert _ours(proc.pid) == []
        assert during - before == set()

        # Dormancy: initialize and tools/list must not materialize the corpus
        # cache or any state directory under HOME.
        assert list(home.rglob("*")) == []

        # Closing stdin ends the broker promptly, leaving no orphan.
        proc.stdin.close()
        proc.wait(timeout=15)
        assert proc.returncode == 0
        assert _ours(proc.pid) == []
    finally:
        if proc.poll() is None:
            proc.kill()
            proc.wait(timeout=10)
        for stream in (proc.stdin, proc.stdout, proc.stderr):
            if stream is not None and not stream.closed:
                stream.close()


def _read_response(stream, expected_id: int) -> dict:
    for line in stream:
        line = line.strip()
        if not line.startswith("{"):
            continue
        message = json.loads(line)
        if message.get("id") == expected_id:
            return message
    raise AssertionError(f"no JSON-RPC response for id {expected_id}")


def _listening_ports() -> set[int]:
    """Return local TCP ports in LISTEN state (POSIX lsof; empty on unavailable)."""
    if os.name != "posix":
        return set()
    try:
        completed = subprocess.run(
            ["lsof", "-nP", "-iTCP", "-sTCP:LISTEN", "-Fn"],
            capture_output=True,
            text=True,
            timeout=15,
            check=False,
        )
    except (OSError, subprocess.SubprocessError):
        return set()
    ports: set[int] = set()
    for line in completed.stdout.splitlines():
        if line.startswith("n") and ":" in line:
            tail = line.rsplit(":", 1)[-1]
            if tail.isdigit():
                ports.add(int(tail))
    return ports


def _ours(pid: int) -> list[int]:
    """Sockets owned by pid; the stdio broker should own none."""
    if os.name != "posix":
        return []
    try:
        completed = subprocess.run(
            ["lsof", "-nP", "-a", "-p", str(pid), "-i"],
            capture_output=True,
            text=True,
            timeout=15,
            check=False,
        )
    except (OSError, subprocess.SubprocessError):
        return []
    return [line for line in completed.stdout.splitlines() if line.strip()][1:]
