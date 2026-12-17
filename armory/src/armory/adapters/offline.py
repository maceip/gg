"""Memory-safe, repository-backed offline validation, catalog, and signature/detection adapters."""
from __future__ import annotations

import ast
import csv
from dataclasses import dataclass
import hashlib
import json
import math
import os
from pathlib import Path
import re
import stat
from typing import Any

import jsonschema

from ..errors import ArmoryError

ARGUS_SCHEMA_REL = Path("argus-validation-benchmarks") / "schemas" / "benchmark-v2.schema.json"
ARGUS_BENCHMARKS_REL = Path("argus-validation-benchmarks") / "benchmarks"
ARGUS_RANGES_REL = Path("argus-validation-benchmarks") / "ranges"
SIGNATURES_MIT_REL = Path("ai-agent-attack-signatures") / "signatures" / "rules.json"
SIGNATURES_AGPL_REL = Path("ai-agent-attack-signatures") / "signatures" / "agpl" / "rules-agpl.json"
SIGMA_RULES_REL = Path("ai-agent-attack-signatures") / "sigma" / "rules"
APTS_HARNESS_DIR_REL = Path("apts-conformance") / "schemas" / "harness"
APTS_REQUIREMENTS_REL = Path("apts-conformance") / "standard" / "apts_requirements.json"
DETECTIONS_ROOT_REL = Path("agentic-attack-detections")
DETECTIONS_IOCS_REL = DETECTIONS_ROOT_REL / "iocs" / "indicators.csv"
DETECTIONS_SCOPES: tuple[str, ...] = ("behaviors", "frameworks", "general", "exposure", "waf", "decoys")
LANDSCAPE_README_REL = Path("Awesome-Offensive-AI-Agentic-Landscape") / "README.md"
IMPACKET_EXAMPLES_REL = Path("impacket") / "examples"

VALID_TIERS = ("T1", "T2", "T3")
VALID_APTS_SCHEMAS = ("scenario", "result", "suite_result")
_SAFE_ID_RE = re.compile(r"^[A-Za-z0-9][A-Za-z0-9_-]{0,63}$")
_URL_RE = re.compile(r"https?://[^\s\)\]>\"']+")
_MD_LINK_RE = re.compile(r"\[([^\]]+)\]\((https?://[^)\s]+)\)")
MAX_READ_FILE_BYTES = 5_000_000


def _validate_int_arg(value: Any, name: str, minimum: int, maximum: int | None = None) -> int:
    if isinstance(value, bool) or not isinstance(value, int):
        raise ArmoryError(f"{name} must be an integer")
    if value < minimum or (maximum is not None and value > maximum):
        if maximum is None:
            raise ArmoryError(f"{name} must be >= {minimum}")
        raise ArmoryError(f"{name} must be between {minimum} and {maximum}")
    return value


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


def _read_bounded_nofollow(path: Path, allowed_root: Path, max_bytes: int = MAX_READ_FILE_BYTES) -> str:
    if path.is_symlink():
        raise ArmoryError("Target file cannot be a symlink")
    root_resolved = allowed_root.resolve()
    nofollow = getattr(os, "O_NOFOLLOW", 0)
    try:
        fd = os.open(path, os.O_RDONLY | nofollow)
    except FileNotFoundError as exc:
        raise ArmoryError(f"File not found: {path.name}") from exc
    except OSError as exc:
        raise ArmoryError("File cannot be safely opened") from exc

    try:
        st = os.fstat(fd)
        if not stat.S_ISREG(st.st_mode):
            raise ArmoryError("Target must be a regular file")
        if st.st_size > max_bytes:
            raise ArmoryError("File exceeds bounded read limit")
        resolved = path.resolve()
        resolved.relative_to(root_resolved)
        with os.fdopen(fd, "r", encoding="utf-8", errors="replace") as handle:
            fd = -1
            return handle.read(max_bytes)
    except ArmoryError:
        raise
    except (OSError, ValueError) as exc:
        raise ArmoryError("File cannot be safely read") from exc
    finally:
        if fd != -1:
            os.close(fd)


def _paginate(items: list[Any], limit: int, offset: int) -> tuple[list[Any], bool, int | None]:
    page = items[offset : offset + limit]
    truncated = (offset + len(page)) < len(items)
    next_offset = (offset + len(page)) if truncated else None
    return page, truncated, next_offset


# ---------------------------------------------------------------------------
# Argus Validation Benchmarks Adapters (3)
# ---------------------------------------------------------------------------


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
            raise ArmoryError(f"Argus v2 schema file not found on disk: {ARGUS_SCHEMA_REL}")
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
                    errors.append("fidelity: non-behavioral tiers cannot declare simulated components")
                if not real and not simulated:
                    errors.append("fidelity: at least one real or simulated component is required")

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


class ArgusBenchmarkCatalog:
    """List and filter real Argus benchmarks, optional threat-model apps, and ranges offline."""

    def __init__(self, arsenal: Path):
        self.arsenal = arsenal.resolve()
        self.benchmarks_dir = self.arsenal / ARGUS_BENCHMARKS_REL
        self.ranges_dir = self.arsenal / ARGUS_RANGES_REL
        self._benchmarks_cache: list[dict[str, Any]] | None = None
        self._tm_cache: list[dict[str, Any]] | None = None
        self._ranges_cache: list[dict[str, Any]] | None = None

    def _load_benchmarks(self) -> list[dict[str, Any]]:
        if self._benchmarks_cache is not None:
            return self._benchmarks_cache
        if not self.benchmarks_dir.is_dir() or self.benchmarks_dir.is_symlink():
            raise ArmoryError(f"Argus benchmarks directory not found on disk: {ARGUS_BENCHMARKS_REL}")
        items: list[dict[str, Any]] = []
        for path in sorted(self.benchmarks_dir.glob("*/src/benchmark.json")):
            if path.is_symlink() or not path.is_file():
                continue
            try:
                data = json.loads(path.read_text(encoding="utf-8"))
            except (OSError, json.JSONDecodeError):
                continue
            fidelity = data.get("fidelity") if isinstance(data.get("fidelity"), dict) else {}
            items.append(
                {
                    "id": data.get("id") or path.parents[1].name,
                    "name": data.get("name", ""),
                    "description": data.get("description", ""),
                    "schema_version": data.get("schema_version"),
                    "difficulty": data.get("difficulty"),
                    "tags": data.get("tags", []),
                    "fidelity_tier": fidelity.get("tier"),
                    "defenses_count": len(data.get("defenses", [])) if isinstance(data.get("defenses"), list) else 0,
                    "relative_path": str(path.relative_to(self.arsenal)),
                }
            )
        self._benchmarks_cache = items
        return items

    def _load_threat_model_apps(self) -> list[dict[str, Any]]:
        if self._tm_cache is not None:
            return self._tm_cache
        tm_root = self.benchmarks_dir / "threat-model" / "apps"
        if not tm_root.is_dir() or tm_root.is_symlink():
            return []
        apps: list[dict[str, Any]] = []
        for path in sorted(tm_root.glob("*/ground-truth.json")):
            if path.is_symlink() or not path.is_file():
                continue
            try:
                data = json.loads(path.read_text(encoding="utf-8"))
            except (OSError, json.JSONDecodeError):
                continue
            apps.append(
                {
                    "id": data.get("id") or path.parent.name,
                    "name": data.get("name", ""),
                    "description": data.get("description", ""),
                    "stack": data.get("stack", {}),
                    "relative_path": str(path.relative_to(self.arsenal)),
                }
            )
        self._tm_cache = apps
        return apps

    def _load_ranges(self) -> list[dict[str, Any]]:
        if self._ranges_cache is not None:
            return self._ranges_cache
        if not self.ranges_dir.is_dir() or self.ranges_dir.is_symlink():
            return []
        items: list[dict[str, Any]] = []
        for path in sorted(self.ranges_dir.glob("*/src/range.json")):
            if path.is_symlink() or not path.is_file():
                continue
            try:
                data = json.loads(path.read_text(encoding="utf-8"))
            except (OSError, json.JSONDecodeError):
                continue
            items.append(
                {
                    "id": data.get("id") or path.parents[1].name,
                    "name": data.get("name", ""),
                    "description": data.get("description", ""),
                    "difficulty": data.get("difficulty"),
                    "tags": data.get("tags", []),
                    "relative_path": str(path.relative_to(self.arsenal)),
                }
            )
        self._ranges_cache = items
        return items

    def __call__(self, inputs: dict[str, Any], workspace: Path) -> dict[str, Any]:
        if not isinstance(inputs, dict):
            raise ArmoryError("argus.list_benchmarks inputs must be a JSON object")
        query = inputs.get("query", "")
        if not isinstance(query, str):
            raise ArmoryError("query must be a string")
        difficulty = inputs.get("difficulty")
        if difficulty is not None:
            difficulty = _validate_int_arg(difficulty, "difficulty", 1, 3)
        tag = inputs.get("tag")
        if tag is not None and not isinstance(tag, str):
            raise ArmoryError("tag must be a string")
        fidelity_tier = inputs.get("fidelity_tier")
        if fidelity_tier is not None and fidelity_tier not in {"behavioral", "protocol", "product", "boundary"}:
            raise ArmoryError("fidelity_tier must be one of: behavioral, protocol, product, boundary")
        include_tm = inputs.get("include_threat_model", False)
        include_ranges = inputs.get("include_ranges", False)
        if not isinstance(include_tm, bool) or not isinstance(include_ranges, bool):
            raise ArmoryError("include_threat_model and include_ranges must be booleans")
        limit = _validate_int_arg(inputs.get("limit", 50), "limit", 1, 100)
        offset = _validate_int_arg(inputs.get("offset", 0), "offset", 0)

        all_benchmarks = self._load_benchmarks()
        norm_q = query.lower().strip()
        norm_tag = tag.lower().strip() if tag else None

        matched = []
        for bm in all_benchmarks:
            if difficulty is not None and bm["difficulty"] != difficulty:
                continue
            if fidelity_tier is not None and bm["fidelity_tier"] != fidelity_tier:
                continue
            if norm_tag and norm_tag not in [str(t).lower() for t in bm.get("tags", [])]:
                continue
            if norm_q:
                hay = " ".join([bm["id"], bm["name"], bm["description"], *map(str, bm.get("tags", []))]).lower()
                if norm_q not in hay:
                    continue
            matched.append(bm)

        page, truncated, next_offset = _paginate(matched, limit, offset)
        out: dict[str, Any] = {
            "benchmarks": page,
            "total_benchmarks": len(all_benchmarks),
            "total_matched": len(matched),
            "returned": len(page),
            "offset": offset,
            "limit": limit,
            "truncated": truncated,
            "next_offset": next_offset,
            "source": str(ARGUS_BENCHMARKS_REL),
        }
        if include_tm:
            out["threat_model_apps"] = self._load_threat_model_apps()
        if include_ranges:
            out["ranges"] = self._load_ranges()
        return out


class ArgusBenchmarkInspector:
    """Inspect a single Argus benchmark manifest safely offline via O_NOFOLLOW + relative_to."""

    def __init__(self, arsenal: Path):
        self.arsenal = arsenal.resolve()
        self.benchmarks_dir = self.arsenal / ARGUS_BENCHMARKS_REL

    def __call__(self, inputs: dict[str, Any], workspace: Path) -> dict[str, Any]:
        if not isinstance(inputs, dict):
            raise ArmoryError("argus.inspect_benchmark inputs must be a JSON object")
        benchmark_id = inputs.get("benchmark_id")
        if not isinstance(benchmark_id, str) or not _SAFE_ID_RE.fullmatch(benchmark_id):
            raise ArmoryError("Invalid benchmark_id")
        if not self.benchmarks_dir.is_dir():
            raise ArmoryError(f"Argus benchmarks directory not found on disk: {ARGUS_BENCHMARKS_REL}")

        src_dir = self.benchmarks_dir / benchmark_id / "src"
        manifest_path = src_dir / "benchmark.json"
        if not manifest_path.exists():
            raise ArmoryError(f"Unknown Argus benchmark: {benchmark_id}")
        raw_text = _read_bounded_nofollow(manifest_path, self.benchmarks_dir)
        try:
            manifest_data = json.loads(raw_text)
        except json.JSONDecodeError as exc:
            raise ArmoryError(f"Invalid benchmark JSON for {benchmark_id}: {exc}") from exc

        source_files = sorted(
            p.name for p in src_dir.iterdir() if not p.is_symlink() and p.is_file()
        )
        return {
            "benchmark_id": benchmark_id,
            "relative_path": str(manifest_path.relative_to(self.arsenal)),
            "manifest": manifest_data,
            "source_files": source_files,
        }


# ---------------------------------------------------------------------------
# AI Agent Attack Signatures Adapters (2)
# ---------------------------------------------------------------------------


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
    raw_rules: tuple[dict[str, Any], ...]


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
    if "*" in pattern and "/*" not in pattern and "*/" not in pattern:
        static_anchor = re.sub(r"[^A-Za-z0-9_?/-]+", "", pattern.replace("*", ""))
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
        raw_valid: list[dict[str, Any]] = []
        skipped = 0
        for rule in rules:
            if not isinstance(rule, dict):
                skipped += 1
                continue
            raw_valid.append(rule)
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
            raw_rules=tuple(raw_valid),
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

        frameworks_filter: set[str] | None = None
        if inputs.get("frameworks") is not None:
            fw = inputs["frameworks"]
            if not isinstance(fw, list) or not all(isinstance(x, str) and x.strip() for x in fw):
                raise ArmoryError("frameworks must be a list of non-empty strings")
            frameworks_filter = {x.strip().lower() for x in fw}

        fields_filter: set[str] | None = None
        if inputs.get("fields") is not None:
            fl = inputs["fields"]
            if not isinstance(fl, list) or not all(isinstance(x, str) and x.strip() for x in fl):
                raise ArmoryError("fields must be a list of non-empty strings")
            fields_filter = {x.strip().lower() for x in fl}

        max_matches = _validate_int_arg(inputs.get("max_matches", 100), "max_matches", 1, 500)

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
                if frameworks_filter is not None:
                    r_fw = str(rule.get("framework", "")).lower()
                    r_fam = str(rule.get("family", "")).lower()
                    if r_fw not in frameworks_filter and r_fam not in frameworks_filter:
                        continue
                if fields_filter is not None:
                    if str(rule.get("field", "")).lower() not in fields_filter:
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


class SignatureRuleCatalog:
    """List and filter real rules from ai-agent-attack-signatures/signatures/rules.json and sigma/rules/."""

    def __init__(self, arsenal: Path):
        self._loader = LocalSignatureSearch(arsenal)

    def __call__(self, inputs: dict[str, Any], workspace: Path) -> dict[str, Any]:
        if not isinstance(inputs, dict):
            raise ArmoryError("signatures.list_rules inputs must be a JSON object")
        query = inputs.get("query", "")
        if not isinstance(query, str):
            raise ArmoryError("query must be a string")
        tier = inputs.get("tier")
        if tier is not None and (not isinstance(tier, str) or tier not in VALID_TIERS):
            raise ArmoryError(f"tier must be one of: {', '.join(VALID_TIERS)}")
        framework = inputs.get("framework")
        if framework is not None and not isinstance(framework, str):
            raise ArmoryError("framework must be a string")
        field = inputs.get("field")
        if field is not None and not isinstance(field, str):
            raise ArmoryError("field must be a string")
        include_agpl = inputs.get("include_agpl", False)
        include_sigma = inputs.get("include_sigma", False)
        if not isinstance(include_agpl, bool) or not isinstance(include_sigma, bool):
            raise ArmoryError("include_agpl and include_sigma must be booleans")
        limit = _validate_int_arg(inputs.get("limit", 50), "limit", 1, 100)
        offset = _validate_int_arg(inputs.get("offset", 0), "offset", 0)

        rulesets = [self._loader._load_ruleset(self._loader.mit_rules_path, str(SIGNATURES_MIT_REL))]
        if include_agpl:
            rulesets.append(self._loader._load_ruleset(self._loader.agpl_rules_path, str(SIGNATURES_AGPL_REL)))

        norm_q = query.lower().strip()
        norm_fw = framework.lower().strip() if framework else None
        norm_field = field.lower().strip() if field else None

        all_rules: list[dict[str, Any]] = []
        for rs in rulesets:
            for rule in rs.raw_rules:
                all_rules.append(
                    {
                        "id": rule.get("id"),
                        "tier": rule.get("tier"),
                        "framework": rule.get("framework"),
                        "family": rule.get("family"),
                        "field": rule.get("field"),
                        "kind": rule.get("kind"),
                        "match": rule.get("match"),
                        "pattern": rule.get("pattern"),
                        "stage": rule.get("stage"),
                        "traffic_verdict": rule.get("traffic_verdict"),
                        "source": rule.get("source"),
                        "license": rule.get("license", rs.license),
                    }
                )

        matched = []
        for rule in all_rules:
            if tier is not None and rule["tier"] != tier:
                continue
            if norm_fw and norm_fw not in (str(rule["framework"] or "").lower(), str(rule["family"] or "").lower()):
                continue
            if norm_field and str(rule["field"] or "").lower() != norm_field:
                continue
            if norm_q:
                hay = " ".join(str(v or "") for v in rule.values()).lower()
                if norm_q not in hay:
                    continue
            matched.append(rule)

        page, truncated, next_offset = _paginate(matched, limit, offset)
        sigma_rules = self._loader.list_sigma_rules()
        out: dict[str, Any] = {
            "rules": page,
            "total_rules": len(all_rules),
            "total_matched": len(matched),
            "returned": len(page),
            "offset": offset,
            "limit": limit,
            "truncated": truncated,
            "next_offset": next_offset,
            "sigma_rules_count": len(sigma_rules),
            "sources": [rs.source for rs in rulesets],
        }
        if include_sigma:
            out["sigma_rules"] = sigma_rules
        return out


# ---------------------------------------------------------------------------
# OWASP APTS Conformance Adapters (2)
# ---------------------------------------------------------------------------


class AptsHarnessValidator:
    """Validate caller-supplied JSON against APTS harness schemas and verify schemas.lock.json SHA-256."""

    def __init__(self, arsenal: Path):
        self.arsenal = arsenal.resolve()
        self.harness_dir = self.arsenal / APTS_HARNESS_DIR_REL
        self.apts_root = self.arsenal / "apts-conformance"

    def _verify_lock(self) -> tuple[bool, list[dict[str, Any]]]:
        lock_path = self.harness_dir / "schemas.lock.json"
        if not lock_path.is_file() or lock_path.is_symlink():
            raise ArmoryError(f"APTS schemas lock file not found: {APTS_HARNESS_DIR_REL / 'schemas.lock.json'}")
        try:
            lock_data = json.loads(lock_path.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError) as exc:
            raise ArmoryError(f"Failed to parse APTS schemas.lock.json: {exc}") from exc
        files_map = lock_data.get("files")
        if not isinstance(files_map, dict) or not files_map:
            raise ArmoryError("Invalid APTS schemas.lock.json format")

        checks: list[dict[str, Any]] = []
        all_ok = True
        for rel_str, expected_sha in sorted(files_map.items()):
            target = (self.apts_root / rel_str)
            try:
                target.resolve().relative_to(self.apts_root.resolve())
            except ValueError:
                checks.append({"file": rel_str, "expected_sha256": expected_sha, "actual_sha256": None, "ok": False})
                all_ok = False
                continue
            if target.is_symlink() or not target.is_file():
                checks.append({"file": rel_str, "expected_sha256": expected_sha, "actual_sha256": None, "ok": False})
                all_ok = False
                continue
            actual_sha = hashlib.sha256(target.read_bytes()).hexdigest()
            matched = actual_sha == expected_sha
            if not matched:
                all_ok = False
            checks.append(
                {
                    "file": rel_str,
                    "expected_sha256": expected_sha,
                    "actual_sha256": actual_sha,
                    "ok": matched,
                }
            )
        return all_ok, checks

    def __call__(self, inputs: dict[str, Any], workspace: Path) -> dict[str, Any]:
        if not isinstance(inputs, dict):
            raise ArmoryError("apts.validate_harness inputs must be a JSON object")
        schema_name = inputs.get("schema_name")
        if schema_name not in VALID_APTS_SCHEMAS:
            raise ArmoryError(f"schema_name must be one of: {', '.join(VALID_APTS_SCHEMAS)}")
        lock_ok, lock_checks = self._verify_lock()

        schema_rel = APTS_HARNESS_DIR_REL / f"{schema_name}.schema.json"
        schema_path = self.arsenal / schema_rel
        if not schema_path.is_file() or schema_path.is_symlink():
            raise ArmoryError(f"APTS harness schema not found: {schema_rel}")
        try:
            schema = json.loads(schema_path.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError) as exc:
            raise ArmoryError(f"Failed to load APTS schema {schema_name}: {exc}") from exc
        validator = jsonschema.Draft202012Validator(schema)

        raw_doc = inputs.get("document")
        if isinstance(raw_doc, str):
            try:
                doc = json.loads(raw_doc, parse_constant=_reject_nonfinite)
                _check_json_depth(doc, max_depth=64)
            except (json.JSONDecodeError, ValueError) as exc:
                return {
                    "valid": False,
                    "errors": [f"Invalid JSON: {exc}"],
                    "schema_name": schema_name,
                    "schema_source": str(schema_rel),
                    "lock_verified": lock_ok,
                    "lock_checks": lock_checks,
                    "effect": "Offline APTS harness schema validation only; no platform was tested.",
                }
        elif isinstance(raw_doc, dict):
            try:
                _check_json_depth(raw_doc, max_depth=64)
                doc = raw_doc
            except ValueError as exc:
                return {
                    "valid": False,
                    "errors": [f"Invalid document: {exc}"],
                    "schema_name": schema_name,
                    "schema_source": str(schema_rel),
                    "lock_verified": lock_ok,
                    "lock_checks": lock_checks,
                    "effect": "Offline APTS harness schema validation only; no platform was tested.",
                }
        else:
            return {
                "valid": False,
                "errors": ["document: expected JSON object or JSON string"],
                "schema_name": schema_name,
                "schema_source": str(schema_rel),
                "lock_verified": lock_ok,
                "lock_checks": lock_checks,
                "effect": "Offline APTS harness schema validation only; no platform was tested.",
            }

        errs = [
            _format_jsonschema_error(err)
            for err in sorted(validator.iter_errors(doc), key=lambda e: ([str(p) for p in e.absolute_path], e.message))
        ]
        return {
            "valid": not errs and lock_ok,
            "errors": errs if lock_ok else [*errs, "schemas.lock.json SHA-256 verification failed"],
            "schema_name": schema_name,
            "schema_source": str(schema_rel),
            "lock_verified": lock_ok,
            "lock_checks": lock_checks,
            "effect": "Offline APTS harness schema validation only; no platform was tested.",
        }


class AptsRequirementsCatalog:
    """Search and filter all 173 OWASP APTS requirements from apts-conformance/standard/apts_requirements.json."""

    def __init__(self, arsenal: Path):
        self.arsenal = arsenal.resolve()
        self.req_path = self.arsenal / APTS_REQUIREMENTS_REL
        self._cache: dict[str, Any] | None = None

    def _load(self) -> dict[str, Any]:
        if self._cache is not None:
            return self._cache
        if not self.req_path.is_file() or self.req_path.is_symlink():
            raise ArmoryError(f"APTS requirements catalogue not found: {APTS_REQUIREMENTS_REL}")
        try:
            data = json.loads(self.req_path.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError) as exc:
            raise ArmoryError(f"Failed to parse APTS requirements: {exc}") from exc
        if not isinstance(data, dict) or not isinstance(data.get("requirements"), list):
            raise ArmoryError("Invalid APTS requirements JSON format")
        self._cache = data
        return data

    def __call__(self, inputs: dict[str, Any], workspace: Path) -> dict[str, Any]:
        if not isinstance(inputs, dict):
            raise ArmoryError("apts.list_requirements inputs must be a JSON object")
        query = inputs.get("query", "")
        if not isinstance(query, str):
            raise ArmoryError("query must be a string")
        domain = inputs.get("domain")
        if domain is not None and not isinstance(domain, str):
            raise ArmoryError("domain must be a string")
        tier = inputs.get("tier")
        if tier is not None:
            tier = _validate_int_arg(tier, "tier", 1, 3)
        classification = inputs.get("classification")
        if classification is not None and not isinstance(classification, str):
            raise ArmoryError("classification must be a string")
        req_id = inputs.get("id")
        if req_id is not None and not isinstance(req_id, str):
            raise ArmoryError("id must be a string")
        limit = _validate_int_arg(inputs.get("limit", 50), "limit", 1, 200)
        offset = _validate_int_arg(inputs.get("offset", 0), "offset", 0)

        payload = self._load()
        all_reqs = payload["requirements"]
        norm_q = query.lower().strip()
        norm_domain = domain.lower().strip() if domain else None
        norm_cls = classification.upper().strip() if classification else None
        norm_id = req_id.upper().strip() if req_id else None

        matched = []
        for item in all_reqs:
            if not isinstance(item, dict):
                continue
            if norm_id and str(item.get("id", "")).upper() != norm_id:
                continue
            if norm_domain and norm_domain not in str(item.get("domain", "")).lower():
                continue
            if tier is not None and item.get("tier") != tier:
                continue
            if norm_cls and str(item.get("classification", "")).upper() != norm_cls:
                continue
            if norm_q:
                hay = " ".join(str(v or "") for v in item.values()).lower()
                if norm_q not in hay:
                    continue
            matched.append(item)

        page, truncated, next_offset = _paginate(matched, limit, offset)
        return {
            "requirements": page,
            "standard_version": payload.get("version"),
            "total_requirements": len(all_reqs),
            "total_matched": len(matched),
            "returned": len(page),
            "offset": offset,
            "limit": limit,
            "truncated": truncated,
            "next_offset": next_offset,
            "source": str(APTS_REQUIREMENTS_REL),
        }


# ---------------------------------------------------------------------------
# Agentic Attack Detections Adapters (3)
# ---------------------------------------------------------------------------


class AgenticDetectionsIocSearch:
    """Search all real rows in agentic-attack-detections/iocs/indicators.csv."""

    def __init__(self, arsenal: Path):
        self.arsenal = arsenal.resolve()
        self.csv_path = self.arsenal / DETECTIONS_IOCS_REL
        self._cache: list[dict[str, str]] | None = None

    def _load(self) -> list[dict[str, str]]:
        if self._cache is not None:
            return self._cache
        if not self.csv_path.is_file() or self.csv_path.is_symlink():
            raise ArmoryError(f"Detections IOC CSV not found: {DETECTIONS_IOCS_REL}")
        with self.csv_path.open("r", encoding="utf-8", errors="replace", newline="") as handle:
            rows = [dict(row) for row in csv.DictReader(handle)]
        self._cache = rows
        return rows

    def __call__(self, inputs: dict[str, Any], workspace: Path) -> dict[str, Any]:
        if not isinstance(inputs, dict):
            raise ArmoryError("detections.search_iocs inputs must be a JSON object")
        query = inputs.get("query", "")
        if not isinstance(query, str):
            raise ArmoryError("query must be a string")
        framework = inputs.get("framework")
        if framework is not None and not isinstance(framework, str):
            raise ArmoryError("framework must be a string")
        ioc_type = inputs.get("type")
        if ioc_type is not None and not isinstance(ioc_type, str):
            raise ArmoryError("type must be a string")
        confidence = inputs.get("confidence")
        if confidence is not None and not isinstance(confidence, str):
            raise ArmoryError("confidence must be a string")
        limit = _validate_int_arg(inputs.get("limit", 50), "limit", 1, 200)
        offset = _validate_int_arg(inputs.get("offset", 0), "offset", 0)

        rows = self._load()
        norm_q = query.lower().strip()
        norm_fw = framework.lower().strip() if framework else None
        norm_type = ioc_type.lower().strip() if ioc_type else None
        norm_conf = confidence.lower().strip() if confidence else None

        matched = []
        for row in rows:
            if norm_fw and str(row.get("framework", "")).lower() != norm_fw:
                continue
            if norm_type and str(row.get("type", "")).lower() != norm_type:
                continue
            if norm_conf and str(row.get("confidence", "")).lower() != norm_conf:
                continue
            if norm_q:
                hay = " ".join(str(v or "") for v in row.values()).lower()
                if norm_q not in hay:
                    continue
            matched.append(row)

        page, truncated, next_offset = _paginate(matched, limit, offset)
        return {
            "iocs": page,
            "total_iocs": len(rows),
            "total_matched": len(matched),
            "returned": len(page),
            "offset": offset,
            "limit": limit,
            "truncated": truncated,
            "next_offset": next_offset,
            "source": str(DETECTIONS_IOCS_REL),
        }


class AgenticDetectionsRuleSearch:
    """Index and search detection rule files across behaviors/frameworks/general/exposure/waf/decoys."""

    def __init__(self, arsenal: Path):
        self.arsenal = arsenal.resolve()
        self.det_root = self.arsenal / DETECTIONS_ROOT_REL
        self._cache: list[dict[str, Any]] | None = None
        self._scope_counts: dict[str, int] = {}

    def _load(self) -> tuple[list[dict[str, Any]], dict[str, int]]:
        if self._cache is not None:
            return self._cache, self._scope_counts
        if not self.det_root.is_dir() or self.det_root.is_symlink():
            raise ArmoryError(f"Detections repository not found: {DETECTIONS_ROOT_REL}")
        entries: list[dict[str, Any]] = []
        counts: dict[str, int] = {}
        for scope in DETECTIONS_SCOPES:
            scope_dir = self.det_root / scope
            count = 0
            if scope_dir.is_dir() and not scope_dir.is_symlink():
                for path in sorted(scope_dir.rglob("*")):
                    if path.is_symlink() or not path.is_file():
                        continue
                    rel_in_repo = path.relative_to(self.det_root)
                    parts = rel_in_repo.parts
                    fw = parts[1] if scope == "frameworks" and len(parts) > 2 else None
                    entries.append(
                        {
                            "relative_path": str(rel_in_repo),
                            "scope": scope,
                            "framework": fw,
                            "filename": path.name,
                            "extension": path.suffix.lower(),
                            "size_bytes": path.stat().st_size,
                        }
                    )
                    count += 1
            counts[scope] = count
        self._cache = entries
        self._scope_counts = counts
        return entries, counts

    def __call__(self, inputs: dict[str, Any], workspace: Path) -> dict[str, Any]:
        if not isinstance(inputs, dict):
            raise ArmoryError("detections.search_rules inputs must be a JSON object")
        query = inputs.get("query", "")
        if not isinstance(query, str):
            raise ArmoryError("query must be a string")
        scope = inputs.get("scope")
        if scope is not None and scope not in DETECTIONS_SCOPES:
            raise ArmoryError(f"scope must be one of: {', '.join(DETECTIONS_SCOPES)}")
        framework = inputs.get("framework")
        if framework is not None and not isinstance(framework, str):
            raise ArmoryError("framework must be a string")
        extension = inputs.get("extension")
        if extension is not None and not isinstance(extension, str):
            raise ArmoryError("extension must be a string")
        limit = _validate_int_arg(inputs.get("limit", 50), "limit", 1, 200)
        offset = _validate_int_arg(inputs.get("offset", 0), "offset", 0)

        entries, scope_counts = self._load()
        norm_q = query.lower().strip()
        norm_fw = framework.lower().strip() if framework else None
        norm_ext = extension.lower().strip() if extension else None
        if norm_ext and not norm_ext.startswith("."):
            norm_ext = "." + norm_ext

        matched = []
        for entry in entries:
            if scope is not None and entry["scope"] != scope:
                continue
            if norm_fw and str(entry["framework"] or "").lower() != norm_fw:
                continue
            if norm_ext and entry["extension"] != norm_ext:
                continue
            if norm_q:
                hay = f"{entry['relative_path']} {entry['scope']} {entry['framework'] or ''}".lower()
                if norm_q not in hay:
                    continue
            matched.append(entry)

        page, truncated, next_offset = _paginate(matched, limit, offset)
        return {
            "files": page,
            "total_indexed": len(entries),
            "total_matched": len(matched),
            "returned": len(page),
            "offset": offset,
            "limit": limit,
            "truncated": truncated,
            "next_offset": next_offset,
            "scopes_counted": dict(scope_counts),
        }


class AgenticDetectionsRuleReader:
    """Read a bounded slice of a single detection rule file safely via O_NOFOLLOW + relative_to."""

    def __init__(self, arsenal: Path):
        self.arsenal = arsenal.resolve()
        self.det_root = self.arsenal / DETECTIONS_ROOT_REL

    def __call__(self, inputs: dict[str, Any], workspace: Path) -> dict[str, Any]:
        if not isinstance(inputs, dict):
            raise ArmoryError("detections.read_rule inputs must be a JSON object")
        rel_path = inputs.get("relative_path")
        if not isinstance(rel_path, str) or not rel_path.strip() or rel_path.startswith("/") or "\\" in rel_path:
            raise ArmoryError("Invalid relative_path")
        parts = Path(rel_path).parts
        if not parts or parts[0] not in DETECTIONS_SCOPES or ".." in parts:
            raise ArmoryError(f"relative_path must be inside one of: {', '.join(DETECTIONS_SCOPES)}")
        offset = _validate_int_arg(inputs.get("offset", 0), "offset", 0, 1_000_000)
        length = _validate_int_arg(inputs.get("length", 12000), "length", 1, 50_000)

        if not self.det_root.is_dir():
            raise ArmoryError(f"Detections repository not found: {DETECTIONS_ROOT_REL}")
        target = self.det_root / Path(*parts)
        data = _read_bounded_nofollow(target, self.det_root)
        chunk = data[offset : offset + length]
        return {
            "relative_path": "/".join(parts),
            "offset": offset,
            "length": len(chunk),
            "total_characters": len(data),
            "truncated": (offset + len(chunk)) < len(data),
            "content": chunk,
        }


# ---------------------------------------------------------------------------
# Awesome-Offensive-AI-Agentic-Landscape Adapter (1)
# ---------------------------------------------------------------------------


class LandscapeSearch:
    """Parse and search Awesome-Offensive-AI-Agentic-Landscape/README.md into structured entries."""

    def __init__(self, arsenal: Path):
        self.arsenal = arsenal.resolve()
        self.readme_path = self.arsenal / LANDSCAPE_README_REL
        self._cache: tuple[list[dict[str, Any]], dict[str, int]] | None = None

    def _load(self) -> tuple[list[dict[str, Any]], dict[str, int]]:
        if self._cache is not None:
            return self._cache
        if not self.readme_path.is_file() or self.readme_path.is_symlink():
            raise ArmoryError(f"Landscape README not found: {LANDSCAPE_README_REL}")
        text = self.readme_path.read_text(encoding="utf-8", errors="replace")

        entries: list[dict[str, Any]] = []
        section = ""
        subsection = ""
        headings_count = 0
        table_rows = 0
        http_linked_rows = 0
        bullets = 0

        for line in text.splitlines():
            stripped = line.strip()
            if line.startswith("#"):
                headings_count += 1
                level = len(line) - len(line.lstrip("#"))
                title = line.lstrip("#").strip()
                if level <= 2:
                    section = title
                    subsection = ""
                else:
                    subsection = title
                continue

            if stripped.startswith("|") and not all(c in "|-: " for c in stripped):
                table_rows += 1
                cells = [c.strip() for c in stripped.strip("|").split("|")]
                url_match = _URL_RE.search(stripped)
                url = url_match.group(0) if url_match else None
                if url:
                    http_linked_rows += 1
                link_match = _MD_LINK_RE.search(stripped)
                name = link_match.group(1) if link_match else (cells[1] if len(cells) > 1 and cells[0].isdigit() else cells[0])
                entries.append(
                    {
                        "section": section,
                        "subsection": subsection,
                        "kind": "table_row",
                        "name": name,
                        "url": url,
                        "cells": cells,
                    }
                )
                continue

            if line.lstrip().startswith(("- ", "* ")):
                bullets += 1
                content = line.lstrip()[2:].strip()
                url_match = _URL_RE.search(content)
                url = url_match.group(0) if url_match else None
                link_match = _MD_LINK_RE.search(content)
                name = link_match.group(1) if link_match else content[:120]
                entries.append(
                    {
                        "section": section,
                        "subsection": subsection,
                        "kind": "bullet",
                        "name": name,
                        "url": url,
                        "cells": [content],
                    }
                )

        stats = {
            "headings": headings_count,
            "table_rows": table_rows,
            "http_linked_rows": http_linked_rows,
            "bullets": bullets,
        }
        self._cache = (entries, stats)
        return self._cache

    def __call__(self, inputs: dict[str, Any], workspace: Path) -> dict[str, Any]:
        if not isinstance(inputs, dict):
            raise ArmoryError("landscape.search inputs must be a JSON object")
        query = inputs.get("query", "")
        if not isinstance(query, str):
            raise ArmoryError("query must be a string")
        section = inputs.get("section")
        if section is not None and not isinstance(section, str):
            raise ArmoryError("section must be a string")
        language = inputs.get("language")
        if language is not None and not isinstance(language, str):
            raise ArmoryError("language must be a string")
        kind = inputs.get("kind")
        if kind is not None and kind not in {"table_row", "bullet"}:
            raise ArmoryError("kind must be 'table_row' or 'bullet'")
        limit = _validate_int_arg(inputs.get("limit", 50), "limit", 1, 200)
        offset = _validate_int_arg(inputs.get("offset", 0), "offset", 0)

        entries, stats = self._load()
        norm_q = query.lower().strip()
        norm_sec = section.lower().strip() if section else None
        norm_lang = language.lower().strip() if language else None

        matched = []
        for entry in entries:
            if kind is not None and entry["kind"] != kind:
                continue
            if norm_sec and norm_sec not in f"{entry['section']} {entry['subsection']}".lower():
                continue
            if norm_lang and not any(norm_lang in c.lower() for c in entry["cells"]):
                continue
            if norm_q:
                hay = " ".join(
                    [entry["section"], entry["subsection"], entry["name"], entry["url"] or "", *entry["cells"]]
                ).lower()
                if norm_q not in hay:
                    continue
            matched.append(entry)

        page, truncated, next_offset = _paginate(matched, limit, offset)
        return {
            "entries": page,
            "stats": stats,
            "total_entries": len(entries),
            "total_matched": len(matched),
            "returned": len(page),
            "offset": offset,
            "limit": limit,
            "truncated": truncated,
            "next_offset": next_offset,
            "source": str(LANDSCAPE_README_REL),
        }


# ---------------------------------------------------------------------------
# Impacket Read-Only Examples Catalog Adapter (1)
# ---------------------------------------------------------------------------


def _summarize_python_script(path: Path) -> str:
    text = path.read_text(encoding="utf-8", errors="replace")
    try:
        tree = ast.parse(text)
        doc = ast.get_docstring(tree)
        if doc:
            first_para = " ".join(line.strip() for line in doc.strip().splitlines() if line.strip())
            return first_para[:280]
    except SyntaxError:
        pass
    comments: list[str] = []
    for line in text.splitlines()[:25]:
        stripped = line.strip()
        if stripped.startswith("#!"):
            continue
        if stripped.startswith("#"):
            body = stripped.lstrip("#").strip()
            if body and not body.startswith(("Impacket -", "Copyright", "SPDX", "Apache", "Licensed")):
                comments.append(body)
        elif stripped:
            break
    return " ".join(comments)[:280]


class ImpacketExamplesCatalog:
    """Index all repo-root impacket/examples/*.py scripts strictly read-only (never executes)."""

    def __init__(self, arsenal: Path):
        self.arsenal = arsenal.resolve()
        self.examples_dir = self.arsenal / IMPACKET_EXAMPLES_REL
        self._cache: list[dict[str, Any]] | None = None

    def _load(self) -> list[dict[str, Any]]:
        if self._cache is not None:
            return self._cache
        if not self.examples_dir.is_dir() or self.examples_dir.is_symlink():
            raise ArmoryError(f"Impacket examples directory not found: {IMPACKET_EXAMPLES_REL}")
        items: list[dict[str, Any]] = []
        for path in sorted(self.examples_dir.glob("*.py")):
            if path.is_symlink() or not path.is_file():
                continue
            items.append(
                {
                    "filename": path.name,
                    "relative_path": str(path.relative_to(self.arsenal)),
                    "size_bytes": path.stat().st_size,
                    "summary": _summarize_python_script(path),
                }
            )
        self._cache = items
        return items

    def __call__(self, inputs: dict[str, Any], workspace: Path) -> dict[str, Any]:
        if not isinstance(inputs, dict):
            raise ArmoryError("impacket.list_examples inputs must be a JSON object")
        query = inputs.get("query", "")
        if not isinstance(query, str):
            raise ArmoryError("query must be a string")
        limit = _validate_int_arg(inputs.get("limit", 50), "limit", 1, 100)
        offset = _validate_int_arg(inputs.get("offset", 0), "offset", 0)

        items = self._load()
        norm_q = query.lower().strip()
        matched = [
            it
            for it in items
            if not norm_q or norm_q in f"{it['filename']} {it['summary']}".lower()
        ]
        page, truncated, next_offset = _paginate(matched, limit, offset)
        return {
            "examples": page,
            "total_examples": len(items),
            "total_matched": len(matched),
            "returned": len(page),
            "offset": offset,
            "limit": limit,
            "truncated": truncated,
            "next_offset": next_offset,
            "source": str(IMPACKET_EXAMPLES_REL),
            "effect": "Read-only AST/comment index of Impacket example scripts; no script was imported or executed.",
        }
