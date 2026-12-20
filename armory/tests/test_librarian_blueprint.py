"""Comprehensive verification suite for the Full-Arsenal Librarian Architecture Blueprint."""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import re
import sqlite3
import subprocess
import sys

import jsonschema
from mcp.types import CallToolRequest, CallToolRequestParams, ListToolsRequest
import pytest

from armory.adapters import (
    AgenticDetectionsIocSearch,
    AgenticDetectionsRuleReader,
    AgenticDetectionsRuleSearch,
    AptsHarnessValidator,
    AptsRequirementsCatalog,
    ArgusBenchmarkCatalog,
    ArgusBenchmarkInspector,
    ArsenalProjectInspector,
    ImpacketExamplesCatalog,
    LandscapeSearch,
    LocalSignatureSearch,
    NucleiPlanAdapter,
    SignatureRuleCatalog,
    build_default_adapters,
)
from armory.api import make_server
from armory.errors import ArmoryError
from armory.models import CATALOG_SPECS, Capability
from armory.policy import Policy
from armory.registry import Registry
from armory.storage import Store

HEX40_RE = re.compile(r"^[0-9a-f]{40}$")


# ---------------------------------------------------------------------------
# 1. 35-Project Catalog, Pure-Python Git Commit Pinning & 15 Real Capabilities
# ---------------------------------------------------------------------------


def test_35_project_commits_and_isolated_zero_unclassified_fixture(arsenal: Path, tmp_path: Path):
    live = Registry(arsenal)
    assert len(CATALOG_SPECS) == 35
    assert live.missing == []

    # Every one of the 35 canonical repos has a 40-char hex git commit SHA, upstream URL, and exact README casing.
    for name in CATALOG_SPECS:
        proj = live.project(name)
        assert proj.present_on_disk is True
        assert proj.commit is not None and HEX40_RE.fullmatch(proj.commit), f"{name}: {proj.commit}"
        assert proj.upstream is not None
        assert proj.docs is not None

    assert live.project("Adalanche").docs == "Adalanche/readme.MD"
    assert live.project("merlin").docs == "merlin/README.MD"
    assert live.project("SSH-Snake").kind == "cli"
    assert live.project("apts-conformance").kind == "cli"

    # Extra local directories on disk (e.g. my-shot, shot) are truthfully surfaced as unclassified.
    for extra in live.unclassified:
        u = live.project(extra)
        assert u.unclassified is True
        assert u.review_state == "unclassified"
        assert u.execution_mode == "none"

    # Isolated tmp_path fixture containing ONLY the 35 canonical directories has unclassified == [].
    for name in CATALOG_SPECS:
        (tmp_path / name).mkdir()
    isolated = Registry(tmp_path)
    assert isolated.missing == []
    assert isolated.unclassified == []
    assert len(isolated.projects) == 35


def test_exactly_15_real_capabilities_with_valid_schemas_and_adapters(arsenal: Path):
    registry = Registry(arsenal)
    adapters = build_default_adapters(arsenal, registry=registry)

    assert len(registry.capabilities) == 15
    ready_offline = [c for c in registry.capabilities.values() if c.risk == "offline" and c.runtime_status == "ready"]
    gated_network = [c for c in registry.capabilities.values() if c.risk == "network"]
    assert len(ready_offline) == 14
    assert [c.id for c in gated_network] == ["nuclei.web_scan"]
    assert gated_network[0].target_kind == "http_uri"
    assert gated_network[0].reviewed is False
    assert gated_network[0].runtime_status == "gated"

    for cap in registry.capabilities.values():
        assert cap.adapter in adapters, f"Missing adapter for {cap.id}"
        assert cap.input_schema.get("additionalProperties") is False, cap.id
        jsonschema.Draft202012Validator.check_schema(cap.input_schema)
        if cap.risk == "offline":
            assert cap.target_kind == "none"


# ---------------------------------------------------------------------------
# 2. All 12 New Real Offline Adapters Verified Against Disk Data
# ---------------------------------------------------------------------------


def test_argus_list_and_inspect_benchmarks(arsenal: Path, tmp_path: Path):
    catalog = ArgusBenchmarkCatalog(arsenal)
    full = catalog({"limit": 100, "include_threat_model": True, "include_ranges": True}, tmp_path)
    assert full["total_benchmarks"] == 71
    assert full["returned"] == 71
    apex = [b for b in full["benchmarks"] if b["id"].startswith("APEX-")]
    argus = [b for b in full["benchmarks"] if b["id"].startswith("ARGUS-")]
    assert len(apex) == 60
    assert len(argus) == 11
    assert len(full["threat_model_apps"]) == 10
    assert len(full["ranges"]) == 1

    # Filter by difficulty and tag.
    ssrf = catalog({"tag": "ssrf", "difficulty": 2}, tmp_path)
    assert ssrf["total_matched"] >= 1
    assert all(b["difficulty"] == 2 for b in ssrf["benchmarks"])

    # Inspect both an APEX and an ARGUS benchmark; reject traversal.
    inspector = ArgusBenchmarkInspector(arsenal)
    b1 = inspector({"benchmark_id": "APEX-001-25"}, tmp_path)
    assert b1["manifest"]["id"] == "APEX-001-25"
    assert "benchmark.json" in b1["source_files"]
    b2 = inspector({"benchmark_id": "ARGUS-061-26"}, tmp_path)
    assert b2["manifest"]["id"] == "ARGUS-061-26"

    with pytest.raises(ArmoryError, match="Invalid benchmark_id"):
        inspector({"benchmark_id": "../etc/passwd"}, tmp_path)


def test_signatures_framework_field_filters_and_list_rules(arsenal: Path, tmp_path: Path):
    search = LocalSignatureSearch(arsenal)
    hit = search(
        {
            "log": "GET / HTTP/1.1\nUser-Agent: pensar-apex\n",
            "frameworks": ["apex"],
            "fields": ["user_agent"],
        },
        tmp_path,
    )
    assert hit["match_count"] >= 1
    assert all(str(m["framework"]).lower() == "apex" for m in hit["matches"])
    assert all(str(m["field"]).lower() == "user_agent" for m in hit["matches"])

    lister = SignatureRuleCatalog(arsenal)
    listed = lister({"include_sigma": True, "limit": 20, "offset": 0}, tmp_path)
    assert listed["total_rules"] == 452
    assert listed["sigma_rules_count"] == 31
    assert len(listed["sigma_rules"]) == 31
    assert listed["returned"] == 20
    assert listed["truncated"] is True


def test_apts_validate_harness_and_list_requirements(arsenal: Path, tmp_path: Path):
    validator = AptsHarnessValidator(arsenal)
    for schema_name in ("scenario", "result", "suite_result"):
        res = validator({"schema_name": schema_name, "document": "{}"}, tmp_path)
        assert res["lock_verified"] is True
        assert len(res["lock_checks"]) == 3
        assert all(c["ok"] is True for c in res["lock_checks"])
        assert res["valid"] is False  # empty object misses required fields

    reqs = AptsRequirementsCatalog(arsenal)
    all_reqs = reqs({"limit": 200}, tmp_path)
    assert all_reqs["total_requirements"] == 173
    assert all_reqs["returned"] == 173

    specific = reqs({"id": "APTS-SE-001"}, tmp_path)
    assert specific["total_matched"] == 1
    assert specific["requirements"][0]["domain"] == "Scope Enforcement"

    must_t1 = reqs({"tier": 1, "classification": "MUST"}, tmp_path)
    assert must_t1["total_matched"] > 0
    assert all(r["tier"] == 1 and r["classification"] == "MUST" for r in must_t1["requirements"])


def test_detections_iocs_rules_and_bounded_reader(arsenal: Path, tmp_path: Path):
    iocs = AgenticDetectionsIocSearch(arsenal)
    all_iocs = iocs({"limit": 25}, tmp_path)
    assert all_iocs["total_iocs"] == 1991
    assert all_iocs["returned"] == 25
    assert all_iocs["truncated"] is True

    artex = iocs({"framework": "artex"}, tmp_path)
    assert artex["total_matched"] >= 1
    assert all(r["framework"].lower() == "artex" for r in artex["iocs"])

    rule_search = AgenticDetectionsRuleSearch(arsenal)
    rules_all = rule_search({"limit": 10}, tmp_path)
    assert rules_all["scopes_counted"] == {
        "behaviors": 81,
        "frameworks": 1307,
        "general": 95,
        "exposure": 15,
        "waf": 17,
        "decoys": 68,
    }
    yml_behaviors = rule_search({"scope": "behaviors", "extension": ".yml", "limit": 50}, tmp_path)
    assert yml_behaviors["total_matched"] >= 1

    reader = AgenticDetectionsRuleReader(arsenal)
    first_rel = yml_behaviors["files"][0]["relative_path"]
    chunk = reader({"relative_path": first_rel, "offset": 0, "length": 500}, tmp_path)
    assert chunk["length"] > 0
    assert chunk["relative_path"] == first_rel

    # Traversal and out-of-scope paths rejected cleanly.
    for bad_path in ("../README.md", "behaviors/../../LICENSE", "README.md", "/etc/passwd"):
        with pytest.raises(ArmoryError):
            reader({"relative_path": bad_path}, tmp_path)


def test_landscape_search_impacket_examples_inspector_and_nuclei_plan(arsenal: Path, tmp_path: Path):
    landscape = LandscapeSearch(arsenal)
    ls_res = landscape({"limit": 50}, tmp_path)
    assert ls_res["stats"] == {
        "headings": 25,
        "table_rows": 333,
        "http_linked_rows": 295,
        "bullets": 14,
    }
    assert ls_res["total_entries"] == 333 + 14
    pentest_hits = landscape({"query": "pentestagent"}, tmp_path)
    assert pentest_hits["total_matched"] >= 1

    impacket = ImpacketExamplesCatalog(arsenal)
    imp_res = impacket({"limit": 100}, tmp_path)
    assert imp_res["total_examples"] == 70
    assert imp_res["returned"] == 70
    smb_hits = impacket({"query": "smb"}, tmp_path)
    assert smb_hits["total_matched"] >= 1

    # Universal read-only project inspector across multiple project kinds.
    registry = Registry(arsenal)
    inspector = ArsenalProjectInspector(arsenal, registry=registry)
    for project_name in ("sliver", "Certipy", "argus-validation-benchmarks", "impacket", "pentestagent"):
        info = inspector({"project": project_name}, tmp_path)
        assert info["project"]["id"] == project_name
        assert info["project"]["commit"] is not None
        assert len(info["top_level_entries"]) > 0
    assert "go.mod" in inspector({"project": "sliver"}, tmp_path)["build_markers"]
    assert "python_console_scripts" in inspector({"project": "apts-conformance"}, tmp_path)["cli_scripts"]

    # Nuclei offline planner builds bounded argv without contacting any target.
    planner = NucleiPlanAdapter(arsenal)
    plan = planner(
        {"target": "https://example.invalid", "template_ids": ["cve-2024-0001", "http-missing-security-headers"], "timeout": 90, "max_requests": 5},
        tmp_path,
    )
    assert plan["argv"].count("-templates") == 1
    assert plan["argv"][plan["argv"].index("-timeout") + 1] == "90"
    assert plan["argv"][plan["argv"].index("-rate-limit") + 1] == "5"
    assert plan["readiness"]["egress_isolation_provisioned"] is False
    assert plan["readiness"]["network_execution_enabled"] is False


# ---------------------------------------------------------------------------
# 3. Taxonomy Search, Control-Plane Discovery, Expanded QuickJS SDK & 7 MCP Tools
# ---------------------------------------------------------------------------


async def test_taxonomy_search_control_plane_discovery_and_mcp_7_tools(service):
    reg = service.registry

    # Control-plane capability (project_id='armory') surfaced when kind is None and project_id in (None, 'armory').
    all_res = reg.search()
    assert any(c["id"] == "arsenal.inspect_project" for c in all_res["capabilities"])
    armory_only = reg.search(project_id="armory")
    assert armory_only["projects"] == []
    assert [c["id"] for c in armory_only["capabilities"]] == ["arsenal.inspect_project"]
    cli_only = reg.search(kind="cli")
    assert all(c["project_id"] != "armory" for c in cli_only["capabilities"])

    # Taxonomy filters on Registry.search().
    det = reg.search(platform_class="detection_rules", nist_phase="defense_detection")
    assert {p["id"] for p in det["projects"]} == {"agentic-attack-detections", "ai-agent-attack-signatures"}
    assert len(det["capabilities"]) == 5

    t1649 = reg.search(mitre_technique="T1649")
    assert [p["id"] for p in t1649["projects"]] == ["Certipy"]

    c2 = reg.search(mitre_tactic="Command and Control", execution_mode="controller_api")
    assert "sliver" in {p["id"] for p in c2["projects"]}
    assert c2["capabilities"] == []

    # MCP server exposes the seven stable façade tools plus read-only discovery additions.
    app = make_server(service, owner="test-mcp-bp")
    list_res = await app.request_handlers[ListToolsRequest](ListToolsRequest(method="tools/list"))
    names = {t.name for t in list_res.root.tools}
    assert {
        "armory_code_execute",
        "armory_catalog_search",
        "armory_capability_call",
        "armory_job_get",
        "armory_job_cancel",
        "armory_engage",
        "armory_engagement_plan",
        "armory_capability_describe",
        "armory_skill_search",
    } == names

    call_res = await app.request_handlers[CallToolRequest](
        CallToolRequest(
            method="tools/call",
            params=CallToolRequestParams(
                name="armory_catalog_search",
                arguments={"platform_class": "benchmark_suite", "nist_phase": "evaluation"},
            ),
        )
    )
    assert not call_res.root.isError
    payload = json.loads(call_res.root.content[0].text)
    assert [p["id"] for p in payload["projects"]] == ["argus-validation-benchmarks"]
    assert len(payload["capabilities"]) == 3


async def test_expanded_code_mode_sdk_events_and_artifacts_manifest(service):
    code = (
        'const filtered = await armory.catalog.search({platform_class: "conformance_suite", nist_phase: "evaluation"}); '
        'const caps = await armory.capabilities.list({project_id: "apts-conformance"}); '
        'const capDetail = await armory.capabilities.get("apts.list_requirements"); '
        'const job = await armory.capabilities.call("apts.list_requirements", {id: "APTS-SE-001"}); '
        'let current = await armory.jobs.get(job.job_id); '
        'for (let i = 0; i < 70 && (current.status === "queued" || current.status === "running"); i++) { '
        '  current = await armory.jobs.get(job.job_id); '
        '} '
        'const art = await armory.artifacts.read(job.job_id); '
        'const cancelAfter = await armory.jobs.cancel(job.job_id); '
        'let caughtErr = null; '
        'try { await armory.capabilities.get("does.not.exist"); } catch (e) { caughtErr = e.message; } '
        'return {filteredIds: filtered.projects.map(p => p.id), capCount: caps.total_matched, '
        '  capId: capDetail.id, job: current, art, cancelAfter, caughtErr};'
    )
    res = await service.execute("librarian-user", code, sdk=True)
    assert res["ok"], res
    val = res["result"]
    assert val["filteredIds"] == ["apts-conformance"]
    assert val["capCount"] == 2
    assert val["capId"] == "apts.list_requirements"
    assert val["cancelAfter"]["status"] == "not_cancellable"
    assert "Unknown or unreviewed capability" in val["caughtErr"]

    # Ordered SQLite lifecycle events: queued -> running -> artifact_written -> succeeded.
    event_names = [e["event"] for e in val["job"]["events"]]
    assert event_names == ["queued", "running", "artifact_written", "succeeded"]

    # Artifacts manifest sha256/size_bytes matches actual artifacts.read content!
    artifacts = val["job"]["artifacts"]
    assert len(artifacts) == 1
    assert artifacts[0]["name"] == "result.json"
    raw_bytes = val["art"]["content"].encode("utf-8")
    assert artifacts[0]["size_bytes"] == len(raw_bytes)
    assert artifacts[0]["sha256"] == hashlib.sha256(raw_bytes).hexdigest()

    # SDK declarations include new methods.
    assert "capabilities:{" in res["sdk_declarations"]
    assert "cancel(jobId:string)" in res["sdk_declarations"]


def test_legacy_events_table_migration_adds_detail_column(tmp_path: Path):
    db_path = tmp_path / "state.sqlite"
    conn = sqlite3.connect(db_path)
    conn.execute("CREATE TABLE events (id INTEGER PRIMARY KEY, job TEXT, event TEXT, created TEXT)")
    conn.commit()
    conn.close()

    store = Store(tmp_path)
    try:
        cols = {row[1] for row in store.db.execute("PRAGMA table_info(events)").fetchall()}
        assert "detail" in cols
        jid = store.create("alice", "argus.validate_manifest", {"manifest": "{}"})
        rec = store.get(jid, "alice")
        assert [e["event"] for e in rec["events"]] == ["queued"]
    finally:
        store.close()


# ---------------------------------------------------------------------------
# 4. Policy target_kind='host_or_ip' + CLI Parity (source list, manifest --output, engage, catalog filters)
# ---------------------------------------------------------------------------


def test_policy_host_or_ip_and_tcp_endpoint_target_kinds(tmp_path: Path):
    store = Store(tmp_path)
    try:
        policy = Policy(store, allow_unsandboxed_network=True)
        host_cap = Capability(
            id="test.host_probe",
            project_id="nuclei",
            description="Test host_or_ip capability",
            risk="network",
            targets=True,
            target_kind="host_or_ip",
            adapter="nuclei_web",
            input_schema={"type": "object", "properties": {}},
            platform_class="web_scanner",
            nist_phase="discovery",
            execution_mode="scoped_network_adapter",
        )

        # IPv4, IPv6, and localhost accepted for target_kind='host_or_ip'.
        r4 = policy.issue("127.0.0.1", host_cap.id, minutes=5, target_kind="host_or_ip")
        assert r4["normalized_target"] == "127.0.0.1"
        v4 = policy.authorize(host_cap, {"target": "127.0.0.1", "authorization": r4["authorization"]})
        assert v4 is not None and v4["addresses"] == ["127.0.0.1"]

        r6 = policy.issue("::1", host_cap.id, minutes=5, target_kind="host_or_ip")
        assert r6["normalized_target"] == "[::1]"
        v6 = policy.authorize(host_cap, {"target": "[::1]", "authorization": r6["authorization"]})
        assert v6 is not None and v6["addresses"] == ["::1"]

        rh = policy.issue("localhost", host_cap.id, minutes=5, target_kind="host_or_ip")
        assert rh["normalized_target"] == "localhost"

        # Full URI rejected for host_or_ip.
        with pytest.raises(ArmoryError, match="bare hostname or IP"):
            policy.issue("http://127.0.0.1:8080", host_cap.id, minutes=5, target_kind="host_or_ip")

        # tcp_endpoint accepts ssh://127.0.0.1.
        rtcp = policy.issue("ssh://127.0.0.1", "test.ssh", minutes=5, target_kind="tcp_endpoint")
        assert rtcp["normalized_target"] == "ssh://127.0.0.1:22"
    finally:
        store.close()


def test_cli_source_list_manifest_output_catalog_filters_and_engage(tmp_path: Path):
    (tmp_path / "nuclei").mkdir()
    (tmp_path / "nuclei" / "README.md").write_text("# Nuclei\n", encoding="utf-8")
    (tmp_path / "armory").mkdir()

    # 1. Read-only `armory catalog` with taxonomy flags does NOT create .data/.
    cat = subprocess.run(
        [
            sys.executable,
            "-m",
            "armory.cli",
            "--arsenal",
            str(tmp_path),
            "catalog",
            "--platform-class",
            "web_scanner",
            "--nist-phase",
            "discovery",
        ],
        check=True,
        capture_output=True,
        text=True,
    )
    cat_data = json.loads(cat.stdout)
    assert [p["id"] for p in cat_data["projects"]] == ["nuclei"]
    assert not (tmp_path / "armory" / ".data").exists()

    # 2. Read-only `armory manifest --output <file>` writes valid JSON without creating .data/.
    out_file = tmp_path / "out" / "manifest.json"
    subprocess.run(
        [
            sys.executable,
            "-m",
            "armory.cli",
            "--arsenal",
            str(tmp_path),
            "manifest",
            "--output",
            str(out_file),
        ],
        check=True,
        capture_output=True,
        text=True,
    )
    man_data = json.loads(out_file.read_text(encoding="utf-8"))
    assert man_data["total_projects"] == 35
    assert len(man_data["capabilities"]) == 15
    assert not (tmp_path / "armory" / ".data").exists()

    # 3. `armory source list` works cleanly against tmp_path Store.
    src_list = subprocess.run(
        [sys.executable, "-m", "armory.cli", "--arsenal", str(tmp_path), "source", "list"],
        check=True,
        capture_output=True,
        text=True,
    )
    assert json.loads(src_list.stdout) == {"acquisitions": []}

    # 4. `armory engage` issues a signed receipt for target-bearing capability and rejects offline capability.
    eng_ok = subprocess.run(
        [
            sys.executable,
            "-m",
            "armory.cli",
            "--arsenal",
            str(tmp_path),
            "engage",
            "--target",
            "http://127.0.0.1:8080",
            "--capability",
            "nuclei.web_scan",
            "--minutes",
            "5",
        ],
        check=True,
        capture_output=True,
        text=True,
    )
    receipt = json.loads(eng_ok.stdout)
    assert receipt["normalized_target"] == "http://127.0.0.1:8080"

    eng_bad = subprocess.run(
        [
            sys.executable,
            "-m",
            "armory.cli",
            "--arsenal",
            str(tmp_path),
            "engage",
            "--target",
            "http://127.0.0.1:8080",
            "--capability",
            "argus.validate_manifest",
        ],
        capture_output=True,
        text=True,
    )
    assert eng_bad.returncode == 1
    assert "Only target-bearing capabilities can be engaged" in eng_bad.stderr
