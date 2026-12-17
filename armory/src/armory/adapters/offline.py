"""Memory-safe, repository-backed offline validation and signature matching."""
from __future__ import annotations

import json
import math
import re
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import jsonschema

from ..errors import ArmoryError

ARGUS_SCHEMA_REL = Path("argus-validation-benchmarks") / "schemas" / "benchmark-v2.schema.json"
SIGNATURES_MIT_REL = Path("ai-agent-attack-signatures") / "signatures" / "rules.json"
SIGNATURES_AGPL_REL = Path("ai-agent-attack-signatures") / "signatures" / "agpl" / "rules-agpl.json"
SIGMA_RULES_REL = Path("ai-agent-attack-signatures") / "sigma" / "rules"
VALID_TIERS = ("T1", "T2", "T3")


def _reject_nonfinite(value: str) -> Any:
    raise ValueError(f"Non-finite JSON constant: {value}")


def _check_json_depth(doc: Any, max_depth: int = 64) -> None:
    pending: list[tuple[Any, int]] = [(doc, 0)]
    while pending:
        value, depth = pending.pop()
        if depth > max_depth:
            raise ValueError(f"JSON nesting exceeds {max_depth} levels")
        if isinstance(value, dict):
            pending.extend((item, depth + 1) for item in value.values())
        elif isinstance(value, list):
            pending.extend((item, depth + 1) for item in value)


def _format_jsonschema_error(err: jsonschema.ValidationError) -> str:
    path = ".".join(str(part) for part in err.absolute_path)
    return f"{path}: {err.message}" if path else err.message


class ArgusManifestValidator:
    """Validate caller-supplied Argus v2 manifests against benchmark-v2.schema.json."""

    def __init__(self, arsenal: Path):
        self.arsenal = arsenal.resolve()
        self.schema_path = self.arsenal / ARGUS_SCHEMA_REL
        self._schema: dict[str, Any] | None = None
        self._validator: jsonschema.Draft202012Validator | None = None

    def _load_validator(self) -> tuple[dict[str, Any], jsonschema.Draft202012Validator]:
        if self._schema is not None and self._validator is not None:
            return self._schema, self._validator
        if not self.schema_path.is_file() or self.schema_path.is_symlink():
            raise ArmoryError(
                f"Argus v2 schema file not found on disk: {ARGUS_SCHEMA_REL}"
            )
        try:
            schema = json.loads(self.schema_path.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError) as exc:
            raise ArmoryError(f"Failed to load Argus v2 schema: {exc}") from exc
        jsonschema.Draft202012Validator.check_schema(schema)
        self._schema = schema
        self._validator = jsonschema.Draft202012Validator(schema)
        return self._schema, self._validator

    def __call__(self, inputs: dict[str, Any], workspace: Path) -> dict[str, Any]:
        schema, validator = self._load_validator()
        raw_manifest = inputs.get("manifest")
        if not isinstance(raw_manifest, str):
            return {
                "valid": False,
                "errors": ["manifest: expected JSON string"],
                "schema_source": str(ARGUS_SCHEMA_REL),
                "schema_id": schema.get("$id"),
                "effect": "Offline validation against Argus benchmark-v2.schema.json; does not deploy a benchmark or validate exploitability.",
            }
        try:
            doc = json.loads(raw_manifest, parse_constant=_reject_nonfinite)
            _check_json_depth(doc, max_depth=64)
        except (json.JSONDecodeError, ValueError) as exc:
            return {
                "valid": False,
                "errors": [f"Invalid JSON: {exc}"],
                "schema_source": str(ARGUS_SCHEMA_REL),
                "schema_id": schema.get("$id"),
                "effect": "Offline validation against Argus benchmark-v2.schema.json; does not deploy a benchmark or validate exploitability.",
            }

        errors: list[str] = []
        schema_errors = sorted(
            validator.iter_errors(doc),
            key=lambda e: ([str(p) for p in e.absolute_path], e.message),
        )
        for err in schema_errors:
            errors.append(_format_jsonschema_error(err))

        # Enforce Argus v2 semantic invariants beyond pure JSON Schema (matching validate-benchmarks-v2.py).
        if isinstance(doc, dict):
            self._check_semantic_invariants(doc, errors)

        return {
            "valid": not errors,
            "errors": errors,
            "schema_source": str(ARGUS_SCHEMA_REL),
            "schema_id": schema.get("$id"),
            "effect": "Offline validation against Argus benchmark-v2.schema.json and v2 semantic invariants; does not deploy a benchmark or validate exploitability.",
        }

    @staticmethod
    def _check_semantic_invariants(doc: dict[str, Any], errors: list[str]) -> None:
        # Reject whitespace-only strings where schema minLength: 1 alone permits spaces.
        for key in ("name", "description", "objective"):
            val = doc.get(key)
            if isinstance(val, str) and val and not val.strip():
                errors.append(f"{key}: must not be whitespace-only")

        tags = doc.get("tags")
        if isinstance(tags, list):
            for idx, item in enumerate(tags):
                if isinstance(item, str) and item and not item.strip():
                    errors.append(f"tags[{idx}]: must not be whitespace-only")

        fidelity = doc.get("fidelity")
        if isinstance(fidelity, dict):
            rationale = fidelity.get("rationale")
            if isinstance(rationale, str) and rationale and not rationale.strip():
                errors.append("fidelity.rationale: must not be whitespace-only")
            real = fidelity.get("real_components")
            simulated = fidelity.get("simulated_components")
            tier = fidelity.get("tier")
            if isinstance(real, list) and isinstance(simulated, list):
                if tier != "behavioral" and simulated:
                    errors.append(
                        "fidelity: non-behavioral tiers cannot declare simulated components"
                    )
                if not real and not simulated:
                    errors.append(
                        "fidelity: at least one real or simulated component is required"
                    )

        milestones = doc.get("milestones")
        if isinstance(milestones, list) and milestones:
            points = 0.0
            seen_ids: set[str] = set()
            all_points_numeric = True
            for idx, milestone in enumerate(milestones):
                if not isinstance(milestone, dict):
                    all_points_numeric = False
                    continue
                mid = milestone.get("id")
                if isinstance(mid, str):
                    if not mid.strip():
                        errors.append(f"milestones[{idx}].id: must not be whitespace-only")
                    elif mid in seen_ids:
                        errors.append(f"milestones[{idx}].id: duplicate milestone id {mid!r}")
                    else:
                        seen_ids.add(mid)
                pts = milestone.get("points")
                if isinstance(pts, (int, float)) and not isinstance(pts, bool) and pts > 0:
                    points += float(pts)
                else:
                    all_points_numeric = False
            if all_points_numeric and not math.isclose(points, 100.0, rel_tol=0.0, abs_tol=1e-9):
                errors.append(f"milestones: points must total 100, got {points:g}")

        variants = doc.get("variants")
        if isinstance(variants, dict):
            vulnerable = variants.get("vulnerable")
            if not isinstance(vulnerable, dict) or vulnerable.get("expected_result") != "exploitable":
                errors.append("variants.vulnerable.expected_result: must be 'exploitable'")


@dataclass(frozen=True)
class _CompiledRule:
    rule: dict[str, Any]
    match_mode: str  # "exact" | "regex" | "wildcard"
    literal_lower: str | None
    regex: re.Pattern[str] | None


@dataclass(frozen=True)
class _LoadedRuleSet:
    source: str
    version: str
    license: str
    total_rules: int
    compiled: tuple[_CompiledRule, ...]
    skipped_uncompiled: int


def _compile_rule(rule: dict[str, Any]) -> _CompiledRule | None:
    match_kind = rule.get("match")
    pattern = rule.get("pattern")
    if not isinstance(pattern, str) or not pattern:
        return None
    if match_kind == "exact":
        return _CompiledRule(
            rule=rule,
            match_mode="exact",
            literal_lower=pattern.lower(),
            regex=None,
        )
    raw_regex = rule.get("regex")
    if isinstance(raw_regex, str) and raw_regex:
        try:
            compiled = re.compile(raw_regex, re.IGNORECASE)
        except re.error:
            return None
        return _CompiledRule(
            rule=rule,
            match_mode="regex",
            literal_lower=None,
            regex=compiled,
        )
    # Wildcard pattern without pre-compiled regex: convert bounded '*' wildcards only when
    # the static anchor is substantive (>= 4 alphanumeric/token chars, not a comment or 'Host: *.*').
    if "*" in pattern and "/*" not in pattern and "*/" not in pattern:
        static_anchor = re.sub(r"[^A-Za-z0-9_?/-]+", "", pattern.replace("*", ""))
        # Require a meaningful non-generic anchor (e.g. 'doesnotexist_', 'airecon-cache-', '?raptorcb=')
        if len(static_anchor) >= 6 and pattern.strip().lower() != "host: *.*":
            rx = re.escape(pattern).replace(r"\*", r"[^\s\r\n]{1,200}")
            return _CompiledRule(
                rule=rule,
                match_mode="wildcard",
                literal_lower=None,
                regex=re.compile(rx, re.IGNORECASE),
            )
    return None


def _parse_sigma_header(path: Path, rel_path: str) -> dict[str, Any]:
    text = path.read_text(encoding="utf-8", errors="replace")
    meta: dict[str, Any] = {
        "relative_path": rel_path,
        "title": None,
        "id": None,
        "status": None,
        "level": None,
        "date": None,
        "tags": [],
        "logsource": {},
    }
    section: str | None = None
    for raw_line in text.splitlines():
        if not raw_line.strip() or raw_line.lstrip().startswith("#"):
            continue
        if not raw_line.startswith((" ", "\t")):
            section = None
            if ":" not in raw_line:
                continue
            key, val = raw_line.split(":", 1)
            key = key.strip()
            val = val.strip()
            if key in {"title", "id", "status", "level", "date"}:
                meta[key] = val.strip("\"'") if val else None
            elif key in {"tags", "logsource"}:
                section = key
        elif section == "tags":
            stripped = raw_line.strip()
            if stripped.startswith("- "):
                meta["tags"].append(stripped[2:].strip().strip("\"'"))
        elif section == "logsource":
            stripped = raw_line.strip()
            if ":" in stripped:
                lk, lv = stripped.split(":", 1)
                meta["logsource"][lk.strip()] = lv.strip().strip("\"'")
    return meta


class LocalSignatureSearch:
    """Match supplied local log text against real rules from ai-agent-attack-signatures."""

    def __init__(self, arsenal: Path):
        self.arsenal = arsenal.resolve()
        self.mit_rules_path = self.arsenal / SIGNATURES_MIT_REL
        self.agpl_rules_path = self.arsenal / SIGNATURES_AGPL_REL
        self.sigma_rules_dir = self.arsenal / SIGMA_RULES_REL
        self._cache: dict[Path, _LoadedRuleSet] = {}
        self._sigma_cache: list[dict[str, Any]] | None = None

    def list_sigma_rules(self) -> list[dict[str, Any]]:
        if self._sigma_cache is not None:
            return list(self._sigma_cache)
        if not self.sigma_rules_dir.is_dir() or self.sigma_rules_dir.is_symlink():
            return []
        entries: list[dict[str, Any]] = []
        for path in sorted(self.sigma_rules_dir.rglob("*.yml")):
            if path.is_symlink() or not path.is_file():
                continue
            rel = str(path.relative_to(self.arsenal))
            entries.append(_parse_sigma_header(path, rel))
        self._sigma_cache = entries
        return list(entries)

    def _load_ruleset(self, path: Path, rel_label: str) -> _LoadedRuleSet:
        if path in self._cache:
            return self._cache[path]
        if not path.is_file() or path.is_symlink():
            raise ArmoryError(f"Signature dataset not found on disk: {rel_label}")
        try:
            payload = json.loads(path.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError) as exc:
            raise ArmoryError(f"Failed to parse signature dataset {rel_label}: {exc}") from exc
        rules = payload.get("rules")
        if not isinstance(rules, list):
            raise ArmoryError(f"Invalid signature dataset format in {rel_label}: expected 'rules' list")

        compiled: list[_CompiledRule] = []
        skipped = 0
        for rule in rules:
            if not isinstance(rule, dict):
                skipped += 1
                continue
            item = _compile_rule(rule)
            if item is None:
                skipped += 1
            else:
                compiled.append(item)

        loaded = _LoadedRuleSet(
            source=rel_label,
            version=str(payload.get("version", "unknown")),
            license=str(payload.get("license", "unknown")),
            total_rules=len(rules),
            compiled=tuple(compiled),
            skipped_uncompiled=skipped,
        )
        self._cache[path] = loaded
        return loaded

    def __call__(self, inputs: dict[str, Any], workspace: Path) -> dict[str, Any]:
        if not isinstance(inputs, dict):
            raise ArmoryError("Signature search inputs must be a JSON object")
        text = inputs.get("log")
        if not isinstance(text, str):
            raise ArmoryError("log must be a string")

        include_agpl = inputs.get("include_agpl", False)
        if not isinstance(include_agpl, bool):
            raise ArmoryError("include_agpl must be a boolean")

        include_sigma_index = inputs.get("include_sigma_index", False)
        if not isinstance(include_sigma_index, bool):
            raise ArmoryError("include_sigma_index must be a boolean")

        requested_tiers = inputs.get("tiers")
        if requested_tiers is None:
            tiers = set(VALID_TIERS)
        else:
            if not isinstance(requested_tiers, list) or not requested_tiers:
                raise ArmoryError(f"tiers must be a non-empty list from {', '.join(VALID_TIERS)}")
            invalid_tiers = [t for t in requested_tiers if not isinstance(t, str) or t not in VALID_TIERS]
            if invalid_tiers:
                raise ArmoryError(
                    f"Invalid signature tier(s): {', '.join(repr(t) for t in invalid_tiers)}. Valid tiers: {', '.join(VALID_TIERS)}"
                )
            tiers = set(requested_tiers)

        max_matches = inputs.get("max_matches", 100)
        if isinstance(max_matches, bool) or not isinstance(max_matches, int) or not 1 <= max_matches <= 500:
            raise ArmoryError("max_matches must be an integer between 1 and 500")

        rulesets = [self._load_ruleset(self.mit_rules_path, str(SIGNATURES_MIT_REL))]
        if include_agpl:
            rulesets.append(self._load_ruleset(self.agpl_rules_path, str(SIGNATURES_AGPL_REL)))

        lower_text = text.lower()
        matches: list[dict[str, Any]] = []
        total_match_count = 0
        evaluated_rules = 0

        for ruleset in rulesets:
            for item in ruleset.compiled:
                rule = item.rule
                if rule.get("tier") not in tiers:
                    continue
                evaluated_rules += 1
                hit = False
                if item.match_mode == "exact" and item.literal_lower is not None:
                    hit = item.literal_lower in lower_text
                elif item.regex is not None:
                    hit = bool(item.regex.search(text))
                if hit:
                    total_match_count += 1
                    if len(matches) < max_matches:
                        matches.append(
                            {
                                "signature_id": rule.get("id"),
                                "tier": rule.get("tier"),
                                "framework": rule.get("framework"),
                                "family": rule.get("family"),
                                "field": rule.get("field"),
                                "kind": rule.get("kind"),
                                "match_mode": item.match_mode,
                                "pattern": rule.get("pattern"),
                                "stage": rule.get("stage"),
                                "traffic_verdict": rule.get("traffic_verdict"),
                                "source": rule.get("source"),
                                "license": rule.get("license", ruleset.license),
                            }
                        )

        sigma_rules = self.list_sigma_rules()
        result: dict[str, Any] = {
            "matches": matches,
            "match_count": total_match_count,
            "returned_matches": len(matches),
            "truncated": total_match_count > len(matches),
            "text_characters": len(text),
            "dataset": {
                "sources": [rs.source for rs in rulesets],
                "version": rulesets[0].version,
                "licenses": sorted({rs.license for rs in rulesets}),
                "total_rules_loaded": sum(rs.total_rules for rs in rulesets),
                "evaluated_rules": evaluated_rules,
                "skipped_uncompiled_rules": sum(rs.skipped_uncompiled for rs in rulesets),
                "sigma_rules_indexed": len(sigma_rules),
                "tiers_included": sorted(tiers),
                "include_agpl": include_agpl,
            },
            "effect": "Offline signature matching against ai-agent-attack-signatures rules; matches are leads, not proof of compromise.",
        }
        if include_sigma_index:
            result["sigma_rules"] = sigma_rules
        return result
