"""Tests for real repository-backed offline adapters and extensible AdapterRegistry (S1-07, S1-08)."""
from __future__ import annotations

import copy
import json
from pathlib import Path
import pytest

from armory.adapters import AdapterRegistry, ArgusManifestValidator, LocalSignatureSearch
from armory.errors import ArmoryError


def test_signature_search_uses_real_mit_rules_from_repo(arsenal: Path, tmp_path: Path):
    search = LocalSignatureSearch(arsenal)

    # Benign traffic matches 0 rules.
    clean = search(
        {"log": '127.0.0.1 - - [17/Dec/2026:08:00:00 +0000] "GET /health HTTP/1.1" 200 2 "-" "curl/8.7.1"'},
        tmp_path,
    )
    assert clean["match_count"] == 0
    assert clean["matches"] == []
    assert clean["dataset"]["total_rules_loaded"] == 452
    assert clean["dataset"]["sources"] == ["ai-agent-attack-signatures/signatures/rules.json"]
    assert clean["dataset"]["licenses"] == ["MIT"]
    assert clean["dataset"]["include_agpl"] is False
    assert clean["dataset"]["evaluated_rules"] > 400

    # Real exact + wildcard + regex rules from ai-agent-attack-signatures/signatures/rules.json fire.
    attack_log = (
        "GET /doesnotexist_abc123 HTTP/1.1\n"
        "User-Agent: @mixedbread-ai/unstructured\n"
        "Surrogate-Key: test|bypass|cache_clear\n"
    )
    hit = search({"log": attack_log}, tmp_path)
    ids = {m["signature_id"] for m in hit["matches"]}
    assert "IOC-001" in ids  # exact match
    assert "IOC-002" in ids  # wildcard match
    assert "IOC-020" in ids  # regex match
    assert hit["match_count"] == len(hit["matches"])
    assert hit["truncated"] is False

    # Tier filter restricts evaluated rules & matches truthfully.
    t1_only = search({"log": attack_log, "tiers": ["T1"]}, tmp_path)
    assert t1_only["dataset"]["tiers_included"] == ["T1"]
    assert all(m["tier"] == "T1" for m in t1_only["matches"])
    assert "IOC-001" not in {m["signature_id"] for m in t1_only["matches"]}

    # Optional AGPL opt-in loads all 618 rules (452 MIT + 166 AGPL).
    with_agpl = search({"log": "nothing here", "include_agpl": True}, tmp_path)
    assert with_agpl["dataset"]["total_rules_loaded"] == 618
    assert with_agpl["dataset"]["include_agpl"] is True
    assert len(with_agpl["dataset"]["sources"]) == 2


def test_signature_search_fails_truthfully_when_dataset_missing(tmp_path: Path):
    # Law 2: No hardcoded toy fallback when rules.json is absent.
    search = LocalSignatureSearch(tmp_path)
    with pytest.raises(ArmoryError, match="Signature dataset not found on disk"):
        search({"log": "Authorization: Bearer token"}, tmp_path)


def test_argus_validator_validates_real_benchmark_and_enforces_full_schema(arsenal: Path, tmp_path: Path):
    validator = ArgusManifestValidator(arsenal)
    sample_path = arsenal / "argus-validation-benchmarks" / "benchmarks" / "APEX-001-25" / "src" / "benchmark.json"
    sample_text = sample_path.read_text(encoding="utf-8")
    sample_doc = json.loads(sample_text)

    # Real upstream v2 manifest passes cleanly.
    ok = validator({"manifest": sample_text}, tmp_path)
    assert ok["valid"] is True, ok
    assert ok["errors"] == []
    assert ok["schema_source"] == "argus-validation-benchmarks/schemas/benchmark-v2.schema.json"
    assert "benchmark-v2.schema.json" in ok["schema_id"]

    # Previously omitted required fields (randomization, services, fidelity.rationale) MUST fail.
    for field in ("randomization", "services"):
        broken = copy.deepcopy(sample_doc)
        del broken[field]
        res = validator({"manifest": json.dumps(broken)}, tmp_path)
        assert res["valid"] is False
        assert any(field in err for err in res["errors"]), res["errors"]

    no_rationale = copy.deepcopy(sample_doc)
    del no_rationale["fidelity"]["rationale"]
    res_rat = validator({"manifest": json.dumps(no_rationale)}, tmp_path)
    assert res_rat["valid"] is False
    assert any("rationale" in err for err in res_rat["errors"])

    # Semantic invariants: non-behavioral with simulated_components, non-100 points, duplicate milestone IDs.
    bad_tier = copy.deepcopy(sample_doc)
    bad_tier["fidelity"]["tier"] = "product"
    bad_tier["fidelity"]["simulated_components"] = ["mock-db"]
    res_tier = validator({"manifest": json.dumps(bad_tier)}, tmp_path)
    assert res_tier["valid"] is False
    assert any("simulated components" in err for err in res_tier["errors"])

    bad_points = copy.deepcopy(sample_doc)
    bad_points["milestones"][0]["points"] = 50
    res_pts = validator({"manifest": json.dumps(bad_points)}, tmp_path)
    assert res_pts["valid"] is False
    assert any("total 100" in err for err in res_pts["errors"])

    # Non-finite JSON constants and excessive nesting are rejected cleanly.
    assert validator({"manifest": '{"difficulty": NaN}'}, tmp_path)["valid"] is False
    deep = "[" * 70 + "]" * 70
    assert validator({"manifest": deep}, tmp_path)["valid"] is False


def test_argus_validator_fails_truthfully_when_schema_missing(tmp_path: Path):
    validator = ArgusManifestValidator(tmp_path)
    with pytest.raises(ArmoryError, match="Argus v2 schema file not found on disk"):
        validator({"manifest": "{}"}, tmp_path)


def test_adapter_registry_supports_dynamic_registration():
    reg = AdapterRegistry()
    reg.register("custom_adapter", lambda inputs, ws: {"echo": inputs})
    assert "custom_adapter" in reg
    assert reg["custom_adapter"]({"x": 1}, Path(".")) == {"echo": {"x": 1}}
    with pytest.raises(ArmoryError, match="Unregistered adapter"):
        reg.get("missing_adapter")
