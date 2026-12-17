"""Unit and integration tests for models.py and registry.py (Wave 1 coverage)."""
from __future__ import annotations

from pathlib import Path
import pytest

from armory.errors import ArmoryError
from armory.models import CATALOG_SPECS, CLASSIFICATIONS, VALID_KINDS, Capability, Project
from armory.registry import EXCLUDED, Registry


def test_real_arsenal_discovers_all_35_projects_and_excludes_reserved(arsenal: Path):
    registry = Registry(arsenal)

    assert len(CATALOG_SPECS) == 35
    assert len(CLASSIFICATIONS) == 35
    assert registry.missing == []
    assert set(CATALOG_SPECS).issubset(registry.projects)
    assert len(registry.projects) == 35 + len(registry.unclassified)
    for extra in registry.unclassified:
        assert registry.project(extra).unclassified is True
        assert registry.project(extra).review_state == "unclassified"

    # Awesome-Offensive-AI-Agentic-Landscape must be canonically cataloged with active landscape.search adapter (S1-01).
    landscape = registry.project("Awesome-Offensive-AI-Agentic-Landscape")
    assert landscape.kind == "reference"
    assert landscape.platform_class == "ai_agent_landscape"
    assert landscape.unclassified is False
    assert landscape.review_state == "reviewed_adapter"
    assert landscape.status == "adapter_ready"
    assert landscape.present_on_disk is True
    assert landscape.docs == "Awesome-Offensive-AI-Agentic-Landscape/README.md"
    assert str(landscape.upstream) == "https://github.com/Yeti-791/Awesome-Offensive-AI-Agentic-Landscape.git"
    assert landscape.commit is not None and len(landscape.commit) == 40

    # Excluded directories and armory itself must never appear in projects.
    for forbidden in (*EXCLUDED, "armory"):
        assert forbidden not in registry.projects


def test_corrected_classifications_and_truthful_project_metadata(arsenal: Path):
    registry = Registry(arsenal)

    # S1-08: Corrected classifications for SSH-Snake and apts-conformance.
    ssh_snake = registry.project("SSH-Snake")
    assert ssh_snake.kind == "cli"
    assert ssh_snake.platform_class == "lateral_movement"
    assert "bash" in ssh_snake.prerequisites
    assert "ssh" in ssh_snake.prerequisites

    apts = registry.project("apts-conformance")
    assert apts.kind == "cli"
    assert apts.platform_class == "conformance_suite"
    assert "python3" in apts.prerequisites
    assert apts.nist_phase == "evaluation"

    # S1-03: adapter_ready status assigned truthfully for projects with registered capabilities.
    argus = registry.project("argus-validation-benchmarks")
    assert argus.status == "adapter_ready"
    assert argus.runtime_status == "ready"
    assert argus.review_state == "reviewed_adapter"
    assert argus.execution_mode == "offline_adapter"
    assert argus.capabilities == ["argus.inspect_benchmark", "argus.list_benchmarks", "argus.validate_manifest"]

    sigs = registry.project("ai-agent-attack-signatures")
    assert sigs.status == "adapter_ready"
    assert sigs.runtime_status == "ready"
    assert sigs.review_state == "reviewed_adapter"
    assert sigs.capabilities == ["signatures.list_rules", "signatures.search_local_log"]

    nuclei = registry.project("nuclei")
    assert nuclei.status == "adapter_ready"
    assert nuclei.runtime_status == "ready"
    assert nuclei.review_state == "reviewed_adapter"
    assert nuclei.execution_mode == "offline_adapter"
    assert nuclei.capabilities == ["nuclei.plan_web_scan", "nuclei.web_scan"]
    assert registry.capability("nuclei.plan_web_scan").reviewed is True
    assert registry.capability("nuclei.plan_web_scan").runtime_status == "ready"
    assert registry.capability("nuclei.web_scan").reviewed is False
    assert registry.capability("nuclei.web_scan").review_state == "gated_review"
    assert registry.capability("nuclei.web_scan").runtime_status == "gated"

    # Every one of the 35 cataloged projects has real upstream URL and taxonomy populated, and no dead default_executable.
    assert "default_executable" not in Project.model_fields
    for project_id in CATALOG_SPECS:
        project = registry.project(project_id)
        assert project.present_on_disk is True
        assert project.unclassified is False
        assert project.upstream is not None
        assert str(project.upstream).startswith("https://github.com/")
        assert project.platform_class != "unclassified"
        assert project.nist_phase in {"planning", "discovery", "attack", "reporting", "defense_detection", "evaluation"}


def test_exact_on_disk_readme_casing_on_real_arsenal(arsenal: Path):
    # S1-05: Adalanche/readme.MD and merlin/README.MD must retain true on-disk casing.
    registry = Registry(arsenal)
    assert registry.project("Adalanche").docs == "Adalanche/readme.MD"
    assert registry.project("merlin").docs == "merlin/README.MD"
    doc = registry.read_doc("Adalanche", offset=0, length=200)
    assert doc["documentation"] == "Adalanche/readme.MD"
    assert doc["length"] > 0


def test_partial_checkout_missing_dirs_and_strict_mode(tmp_path: Path):
    # S1-02: Empty arsenal does not crash in default strict=False mode.
    (tmp_path / "nuclei").mkdir()
    (tmp_path / "nuclei" / "README.md").write_text("# nuclei test\n", encoding="utf-8")

    registry = Registry(tmp_path)
    assert len(registry.projects) == 35
    assert len(registry.missing) == 34
    assert "nuclei" not in registry.missing

    nuclei = registry.project("nuclei")
    assert nuclei.present_on_disk is True
    assert nuclei.docs == "nuclei/README.md"

    sliver = registry.project("sliver")
    assert sliver.present_on_disk is False
    assert sliver.status == "missing"
    assert sliver.runtime_status == "missing"
    assert sliver.docs is None
    assert str(sliver.upstream) == "https://github.com/BishopFox/sliver.git"

    with pytest.raises(ArmoryError, match="No indexed documentation"):
        registry.read_doc("sliver")

    # Strict mode still raises when directories are absent.
    with pytest.raises(ArmoryError, match="Classified project directories missing"):
        Registry(tmp_path, strict=True)


def test_present_project_with_missing_capability_dependency_is_not_adapter_ready(tmp_path: Path):
    # Regression: a project on disk whose adapter dataset/schema is absent must NOT report adapter_ready.
    (tmp_path / "argus-validation-benchmarks").mkdir()
    (tmp_path / "ai-agent-attack-signatures").mkdir()
    (tmp_path / "nuclei").mkdir()

    registry = Registry(tmp_path)

    argus = registry.project("argus-validation-benchmarks")
    assert argus.present_on_disk is True
    assert argus.status == "discovered"
    assert argus.runtime_status == "prerequisites_missing"
    assert argus.review_state == "reviewed_adapter"
    assert registry.capability("argus.validate_manifest").runtime_status == "missing_dependency"

    sigs = registry.project("ai-agent-attack-signatures")
    assert sigs.status == "discovered"
    assert sigs.runtime_status == "prerequisites_missing"
    assert sigs.review_state == "reviewed_adapter"
    assert registry.capability("signatures.search_local_log").runtime_status == "missing_dependency"

    nuclei = registry.project("nuclei")
    # nuclei.plan_web_scan is an offline argv builder ready on disk, while nuclei.web_scan stays gated.
    assert nuclei.status == "adapter_ready"
    assert nuclei.runtime_status == "ready"
    assert registry.capability("nuclei.web_scan").reviewed is False
    assert registry.capability("nuclei.web_scan").runtime_status == "gated"


def test_unclassified_directories_and_symlink_exclusion(tmp_path: Path):
    # S1-01 & S1-02: Unclassified directories are surfaced explicitly; symlinked dirs and excluded dirs are skipped.
    mystery = tmp_path / "custom-tool-x"
    mystery.mkdir()
    (mystery / "README.rst").write_text("Custom RST doc\n", encoding="utf-8")

    outside = tmp_path.parent / f"{tmp_path.name}-outside"
    outside.mkdir()
    (outside / "README.md").write_text("Outside\n", encoding="utf-8")
    (tmp_path / "symlinked-repo").symlink_to(outside, target_is_directory=True)
    (tmp_path / "ABB").mkdir()
    (tmp_path / "armory").mkdir()
    (tmp_path / ".hidden").mkdir()

    registry = Registry(tmp_path)
    assert registry.unclassified == ["custom-tool-x"]
    assert "symlinked-repo" not in registry.projects
    assert "ABB" not in registry.projects
    assert "armory" not in registry.projects
    assert ".hidden" not in registry.projects

    proj = registry.project("custom-tool-x")
    assert proj.unclassified is True
    assert proj.review_state == "unclassified"
    assert proj.runtime_status == "unclassified"
    assert proj.docs == "custom-tool-x/README.rst"

    result = registry.search(query="custom-tool-x")
    assert result["unclassified_projects"] == ["custom-tool-x"]
    assert result["total_matched"] == 1
    assert result["projects"][0]["unclassified"] is True
    assert result["projects"][0]["review_state"] == "unclassified"


def test_find_doc_variants_and_symlink_escape_rejection(tmp_path: Path):
    # S1-05: Support readme.md, Readme.md, README.rst, README.txt, README and reject symlinked docs.
    cases = [
        ("proj-a", "Readme.md"),
        ("proj-b", "README.rst"),
        ("proj-c", "README.txt"),
        ("proj-d", "README"),
    ]
    for name, doc_name in cases:
        d = tmp_path / name
        d.mkdir()
        (d / doc_name).write_text(f"hello from {doc_name}", encoding="utf-8")

    # Symlinked README pointing outside project dir must be ignored by _find_doc.
    secret = tmp_path / "secret.txt"
    secret.write_text("TOP SECRET", encoding="utf-8")
    sym_proj = tmp_path / "proj-sym"
    sym_proj.mkdir()
    (sym_proj / "README.md").symlink_to(secret)

    registry = Registry(tmp_path)
    for name, doc_name in cases:
        assert registry.project(name).docs == f"{name}/{doc_name}"
        content = registry.read_doc(name)
        assert content["content"] == f"hello from {doc_name}"

    assert registry.project("proj-sym").docs is None

    # Even if docs is tampered to point to a symlink, read_doc refuses it.
    registry.projects["proj-sym"].docs = "proj-sym/README.md"
    with pytest.raises(ArmoryError, match="symlink"):
        registry.read_doc("proj-sym")


def test_search_pagination_filtering_and_input_validation(arsenal: Path):
    registry = Registry(arsenal)

    # S1-04: Default search returns all projects without silent truncation.
    expected_total = 35 + len(registry.unclassified)
    full = registry.search()
    assert full["total_projects"] == expected_total
    assert full["total_matched"] == expected_total
    assert full["count"] == expected_total
    assert full["returned"] == expected_total
    assert full["offset"] == 0
    assert full["limit"] == 50
    assert full["truncated"] is False
    assert full["next_offset"] is None
    returned_ids = {p["id"] for p in full["projects"]}
    for last_five in ("pentestagent", "pentestcode", "redcell", "seclab-taskflow-agent", "sliver"):
        assert last_five in returned_ids
    # upstream is NOT stripped; path IS excluded.
    assert "upstream" in full["projects"][0]
    assert "path" not in full["projects"][0]

    # Explicit pagination walks all projects cleanly.
    seen: list[str] = []
    offset = 0
    pages = 0
    while True:
        page = registry.search(limit=10, offset=offset)
        pages += 1
        seen.extend(p["id"] for p in page["projects"])
        if not page["truncated"]:
            assert page["next_offset"] is None
            break
        assert page["next_offset"] == offset + page["returned"]
        offset = page["next_offset"]
    assert pages == (expected_total + 9) // 10
    assert len(seen) == expected_total
    assert len(set(seen)) == expected_total

    # S1-09: Capabilities are filtered by kind; controller kind has no capabilities.
    controllers = registry.search(kind="controller")
    assert controllers["total_matched"] > 0
    assert controllers["count"] == controllers["total_matched"]
    assert controllers["capabilities"] == []
    assert all(p["kind"] == "controller" for p in controllers["projects"])

    # Reference kind only surfaces reference capabilities (argus, signatures, detections, landscape — NOT nuclei/impacket/apts/armory).
    refs = registry.search(kind="reference")
    cap_ids = {c["id"] for c in refs["capabilities"]}
    assert cap_ids == {
        "argus.validate_manifest",
        "argus.list_benchmarks",
        "argus.inspect_benchmark",
        "signatures.search_local_log",
        "signatures.list_rules",
        "detections.search_iocs",
        "detections.search_rules",
        "detections.read_rule",
        "landscape.search",
    }

    # Invalid kind raises ArmoryError.
    with pytest.raises(ArmoryError, match="Unknown project kind"):
        registry.search(kind="nonexistent_kind")

    # S1-09: Booleans rejected for limit, offset, and read_doc offset/length.
    for bad_kwargs in (
        {"limit": True},
        {"limit": False},
        {"offset": True},
        {"offset": -1},
        {"limit": 0},
        {"limit": 101},
    ):
        with pytest.raises(ArmoryError):
            registry.search(**bad_kwargs)

    for bad_doc_kwargs in (
        {"offset": True},
        {"length": True},
        {"offset": -1},
        {"length": 0},
    ):
        with pytest.raises(ArmoryError):
            registry.read_doc("nuclei", **bad_doc_kwargs)

    # S1-09: Expanded search matches MITRE techniques, platform_class, status, and capabilities.
    t1649 = registry.search(query="T1649")
    assert [p["id"] for p in t1649["projects"]] == ["Certipy"]

    ready = registry.search(query="adapter_ready")
    assert {p["id"] for p in ready["projects"]} == {
        "Awesome-Offensive-AI-Agentic-Landscape",
        "agentic-attack-detections",
        "ai-agent-attack-signatures",
        "apts-conformance",
        "argus-validation-benchmarks",
        "impacket",
        "nuclei",
    }

    gated = registry.search(review_state="gated_review")
    assert [c["id"] for c in gated["capabilities"]] == ["nuclei.web_scan"]

    ad = registry.search(query="active_directory")
    assert "BloodHound" in {p["id"] for p in ad["projects"]}


def test_capability_adapter_is_extensible_not_hardcoded_literal():
    # S1-08: Custom reviewed adapter IDs are accepted by Capability schema.
    cap = Capability(
        id="apts.verify_catalogue",
        project_id="apts-conformance",
        description="Verify pinned APTS catalogue hash.",
        risk="offline",
        adapter="apts_catalogue_check",
        input_schema={"type": "object", "additionalProperties": False, "properties": {}},
        platform_class="conformance_suite",
        nist_phase="evaluation",
        execution_mode="offline_adapter",
    )
    assert cap.adapter == "apts_catalogue_check"
    assert VALID_KINDS == {
        "cli",
        "library",
        "paired_service",
        "controller",
        "agent_framework",
        "analysis_service",
        "defensive_service",
        "reference",
    }
