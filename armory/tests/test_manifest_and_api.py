"""Tests for docs_manifest, CLI, MCP API, and QuickJS pagination wiring."""
from __future__ import annotations

import json
import subprocess
import sys
from pathlib import Path

from armory import docs_manifest
from armory.api import make_server
from armory.sandbox import SDK_DECLARATIONS


def test_docs_manifest_static_and_live(arsenal: Path, service):
    static_m = docs_manifest.manifest()
    assert static_m["mode"] == "static_catalog"
    assert static_m["total_projects"] == 35
    assert "expansion_contract" in static_m
    assert "Awesome-Offensive-AI-Agentic-Landscape" in {p["project_id"] for p in static_m["projects"]}

    expected_total = 35 + len(service.registry.unclassified)
    live_m = docs_manifest.manifest(service.registry)
    assert live_m["mode"] == "live_registry"
    assert live_m["total_projects"] == expected_total
    assert live_m["present_on_disk"] == expected_total
    assert live_m["missing_projects"] == []
    assert live_m["unclassified_projects"] == service.registry.unclassified
    assert len(live_m["capabilities"]) == 15
    by_id = {p["project_id"]: p for p in live_m["projects"]}
    static_by_id = {p["project_id"]: p for p in static_m["projects"]}
    assert by_id["argus-validation-benchmarks"]["status"] == "adapter_ready"
    assert by_id["nuclei"]["status"] == "adapter_ready"
    assert by_id["nuclei"]["review_state"] == "reviewed_adapter"
    assert by_id["Adalanche"]["docs"] == "Adalanche/readme.MD"

    # Regression: static_catalog and live_registry must agree 100% on review_state and capabilities for all 35 projects.
    for project_id, static_entry in static_by_id.items():
        assert static_entry["review_state"] == by_id[project_id]["review_state"], project_id
        assert static_entry["capabilities"] == by_id[project_id]["capabilities"], project_id
    assert static_by_id["argus-validation-benchmarks"]["review_state"] == "reviewed_adapter"
    assert static_by_id["ai-agent-attack-signatures"]["review_state"] == "reviewed_adapter"
    assert static_by_id["nuclei"]["review_state"] == "reviewed_adapter"


async def test_mcp_catalog_search_pagination_and_validation(service):
    app = make_server(service, owner="test-mcp")
    # Inspect tool schema exported via MCP
    from mcp.types import ListToolsRequest, CallToolRequest, CallToolRequestParams

    list_handler = app.request_handlers[ListToolsRequest]
    list_res = await list_handler(ListToolsRequest(method="tools/list"))
    tools_by_name = {t.name: t for t in list_res.root.tools}
    search_props = tools_by_name["armory_catalog_search"].inputSchema["properties"]
    assert search_props["limit"]["default"] == 50
    assert search_props["offset"]["default"] == 0
    assert "cli" in search_props["kind"]["enum"]

    call_handler = app.request_handlers[CallToolRequest]
    page1_res = await call_handler(
        CallToolRequest(
            method="tools/call",
            params=CallToolRequestParams(
                name="armory_catalog_search",
                arguments={"limit": 10, "offset": 30},
            ),
        )
    )
    # MCP low-level server wraps dict return as TextContent JSON or structuredContent
    expected_total = len(service.registry.projects)
    assert not page1_res.root.isError
    payload = json.loads(page1_res.root.content[0].text)
    assert payload["total_projects"] == expected_total
    assert payload["offset"] == 30
    assert payload["returned"] == expected_total - 30
    assert payload["truncated"] is False
    assert all("input_schema" in c for c in payload["capabilities"])


async def test_mcp_read_only_discovery_additions(service):
    from mcp.types import CallToolRequest, CallToolRequestParams

    app = make_server(service, owner="test-mcp-discovery")
    handler = app.request_handlers[CallToolRequest]

    described = await handler(
        CallToolRequest(
            method="tools/call",
            params=CallToolRequestParams(
                name="armory_capability_describe",
                arguments={"capability": "argus.validate_manifest"},
            ),
        )
    )
    assert not described.root.isError
    descriptor = json.loads(described.root.content[0].text)
    assert descriptor["id"] == "argus.validate_manifest"
    assert "input_schema" in descriptor
    assert descriptor["callable"] in (True, False)

    searched = await handler(
        CallToolRequest(
            method="tools/call",
            params=CallToolRequestParams(
                name="armory_skill_search",
                arguments={"query": "validate", "limit": 5},
            ),
        )
    )
    assert not searched.root.isError
    result = json.loads(searched.root.content[0].text)
    assert result["read_only"] is True
    assert any(c["id"] == "argus.validate_manifest" for c in result["capabilities"])
    assert all("input_schema" in c for c in result["capabilities"])


async def test_sandbox_code_mode_pagination_and_manifest(service):
    assert "offset?:number" in SDK_DECLARATIONS
    expected_total = len(service.registry.projects)
    tail_offset = expected_total - 5
    code = (
        f'const page = await armory.catalog.search("", null, 5, {tail_offset}); '
        'const nuclei = await armory.catalog.get("nuclei"); '
        'const manifest = await armory.catalog.manifest(); '
        'return {returned: page.returned, truncated: page.truncated, ids: page.projects.map(p => p.id), '
        'nucleiUpstream: nuclei.upstream, manifestCount: manifest.total_projects};'
    )
    res = await service.execute("test-cm", code, sdk=True)
    assert res["ok"], res
    val = res["result"]
    assert val["returned"] == 5
    assert val["truncated"] is False
    assert val["ids"] == sorted(service.registry.projects)[tail_offset:]
    assert val["nucleiUpstream"] == "https://github.com/projectdiscovery/nuclei.git"
    assert val["manifestCount"] == expected_total
    assert "CatalogSearchResult" in res["sdk_declarations"]


def test_cli_catalog_pagination_and_manifest(arsenal: Path, tmp_path: Path):
    # Verify read-only CLI commands never create or mutate armory/.data/.
    (tmp_path / "nuclei").mkdir()
    (tmp_path / "nuclei" / "README.md").write_text("# Nuclei\n", encoding="utf-8")
    (tmp_path / "armory").mkdir()
    data_dir = tmp_path / "armory" / ".data"
    assert not data_dir.exists()

    cat_proc = subprocess.run(
        [sys.executable, "-m", "armory.cli", "--arsenal", str(tmp_path), "catalog", "--limit", "5", "--offset", "30"],
        check=True,
        capture_output=True,
        text=True,
    )
    cat_data = json.loads(cat_proc.stdout)
    assert cat_data["total_projects"] == 35
    assert cat_data["offset"] == 30
    assert cat_data["returned"] == 5
    assert not data_dir.exists()

    man_proc = subprocess.run(
        [sys.executable, "-m", "armory.cli", "--arsenal", str(tmp_path), "manifest"],
        check=True,
        capture_output=True,
        text=True,
    )
    man_data = json.loads(man_proc.stdout)
    assert man_data["total_projects"] == 35
    assert man_data["present_on_disk"] == 1
    assert "expansion_contract" in man_data
    assert not data_dir.exists()

    # Invalid catalog arguments exit non-zero cleanly with ArmoryError message on stderr (no traceback).
    bad_proc = subprocess.run(
        [sys.executable, "-m", "armory.cli", "--arsenal", str(tmp_path), "catalog", "--kind", "nonexistent"],
        capture_output=True,
        text=True,
    )
    assert bad_proc.returncode == 1
    assert "Unknown project kind" in bad_proc.stderr
    assert "Traceback" not in bad_proc.stderr
    assert not data_dir.exists()
