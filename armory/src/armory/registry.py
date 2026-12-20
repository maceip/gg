"""Static project discovery, pure-Python git commit/upstream probing, taxonomy search, and 15 real capabilities."""
from __future__ import annotations

import configparser
from pathlib import Path
import re
import shutil
from typing import Any

from .adapters.offline import (
    APTS_HARNESS_DIR_REL,
    APTS_REQUIREMENTS_REL,
    ARGUS_BENCHMARKS_REL,
    ARGUS_SCHEMA_REL,
    DETECTIONS_IOCS_REL,
    DETECTIONS_ROOT_REL,
    DETECTIONS_SCOPES,
    IMPACKET_EXAMPLES_REL,
    LANDSCAPE_README_REL,
    SIGNATURES_MIT_REL,
    VALID_APTS_SCHEMAS,
    VALID_TIERS,
)
from .errors import ArmoryError
from .models import (
    CATALOG_SPECS,
    VALID_CAPABILITY_REVIEW_STATES,
    VALID_EXECUTION_MODES,
    VALID_KINDS,
    VALID_NIST_PHASES,
    VALID_PLATFORM_CLASSES,
    VALID_REVIEW_STATES,
    VALID_RISKS,
    Capability,
    ExecutionMode,
    Project,
    ProjectStatus,
    ReviewState,
    RuntimeStatus,
)

EXCLUDED: frozenset[str] = frozenset({"ABB", "stride", "jet-ski", "jet-ski-private-archive", "orchestrator"})
DOC_PRIORITY: dict[str, int] = {
    "readme.md": 0,
    "readme.rst": 1,
    "readme.txt": 2,
    "readme": 3,
}
_SSH_GIT_RE = re.compile(r"^git@([A-Za-z0-9.-]+):(.+)$")
_HEX40_RE = re.compile(r"^[0-9a-f]{40}$")


def _validate_int_arg(value: Any, name: str, minimum: int, maximum: int | None = None) -> int:
    if isinstance(value, bool) or not isinstance(value, int):
        raise ArmoryError(f"{name} must be an integer")
    if value < minimum or (maximum is not None and value > maximum):
        if maximum is None:
            raise ArmoryError(f"{name} must be >= {minimum}")
        raise ArmoryError(f"{name} must be between {minimum} and {maximum}")
    return value


def project_review_state(project_caps: list[Capability]) -> ReviewState:
    if any(c.reviewed and c.review_state == "reviewed" for c in project_caps):
        return "reviewed_adapter"
    if any(c.review_state == "gated_review" for c in project_caps):
        return "gated_review"
    return "cataloged_only"


def build_declared_capabilities(
    *,
    argus_ready: bool = False,
    argus_benchmarks_ready: bool = False,
    sigs_ready: bool = False,
    apts_harness_ready: bool = False,
    apts_reqs_ready: bool = False,
    detections_iocs_ready: bool = False,
    detections_rules_ready: bool = False,
    landscape_ready: bool = False,
    impacket_examples_ready: bool = False,
    nuclei_plan_ready: bool = True,
) -> dict[str, Capability]:
    caps = [
        # 1-3: Argus Validation Benchmarks
        Capability(
            id="argus.validate_manifest",
            project_id="argus-validation-benchmarks",
            description="Validate a caller-supplied Argus v2 benchmark JSON manifest offline against benchmark-v2.schema.json; no deployment or attack.",
            risk="offline",
            adapter="offline_manifest",
            reviewed=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "required": ["manifest"],
                "properties": {
                    "manifest": {
                        "type": "string",
                        "maxLength": 1_000_000,
                        "description": "The manifest JSON text itself; not a path.",
                    }
                },
            },
            max_timeout=30,
            platform_class="benchmark_suite",
            mitre_tactics=["Initial Access"],
            mitre_techniques=["T1190"],
            nist_phase="evaluation",
            review_state="reviewed",
            execution_mode="offline_adapter",
            runtime_status="ready" if argus_ready else "missing_dependency",
        ),
        Capability(
            id="argus.list_benchmarks",
            project_id="argus-validation-benchmarks",
            description="List and filter real Argus benchmarks (71 benchmarks, optional 10 threat-model apps and 1 range) offline.",
            risk="offline",
            adapter="argus_benchmarks",
            reviewed=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "properties": {
                    "query": {"type": "string", "maxLength": 200, "default": ""},
                    "difficulty": {"type": ["integer", "null"], "minimum": 1, "maximum": 3},
                    "tag": {"type": ["string", "null"], "maxLength": 100},
                    "fidelity_tier": {
                        "type": ["string", "null"],
                        "enum": ["behavioral", "protocol", "product", "boundary", None],
                    },
                    "include_threat_model": {"type": "boolean", "default": False},
                    "include_ranges": {"type": "boolean", "default": False},
                    "limit": {"type": "integer", "minimum": 1, "maximum": 100, "default": 50},
                    "offset": {"type": "integer", "minimum": 0, "default": 0},
                },
            },
            max_timeout=30,
            platform_class="benchmark_suite",
            mitre_tactics=["Initial Access"],
            mitre_techniques=["T1190"],
            nist_phase="evaluation",
            review_state="reviewed",
            execution_mode="offline_adapter",
            runtime_status="ready" if argus_benchmarks_ready else "missing_dependency",
        ),
        Capability(
            id="argus.inspect_benchmark",
            project_id="argus-validation-benchmarks",
            description="Inspect a single Argus benchmark manifest and source file listing offline by benchmark_id.",
            risk="offline",
            adapter="argus_benchmark_inspect",
            reviewed=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "required": ["benchmark_id"],
                "properties": {
                    "benchmark_id": {"type": "string", "pattern": "^[A-Za-z0-9][A-Za-z0-9_-]{0,63}$"},
                },
            },
            max_timeout=30,
            platform_class="benchmark_suite",
            mitre_tactics=["Initial Access"],
            mitre_techniques=["T1190"],
            nist_phase="evaluation",
            review_state="reviewed",
            execution_mode="offline_adapter",
            runtime_status="ready" if argus_benchmarks_ready else "missing_dependency",
        ),
        # 4-5: AI Agent Attack Signatures
        Capability(
            id="signatures.search_local_log",
            project_id="ai-agent-attack-signatures",
            description="Match supplied local log text offline against real rules from ai-agent-attack-signatures/signatures/rules.json; no network access.",
            risk="offline",
            adapter="local_signatures",
            reviewed=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "required": ["log"],
                "properties": {
                    "log": {
                        "type": "string",
                        "maxLength": 1_000_000,
                        "description": "Log text copied by the authorized caller; never a file path.",
                    },
                    "tiers": {
                        "type": "array",
                        "items": {"type": "string", "enum": list(VALID_TIERS)},
                        "uniqueItems": True,
                    },
                    "frameworks": {
                        "type": "array",
                        "maxItems": 50,
                        "items": {"type": "string", "minLength": 1, "maxLength": 100},
                    },
                    "fields": {
                        "type": "array",
                        "maxItems": 20,
                        "items": {"type": "string", "minLength": 1, "maxLength": 64},
                    },
                    "include_agpl": {"type": "boolean", "default": False},
                    "include_sigma_index": {"type": "boolean", "default": False},
                    "max_matches": {"type": "integer", "minimum": 1, "maximum": 500, "default": 100},
                },
            },
            max_timeout=30,
            platform_class="detection_rules",
            mitre_tactics=["Reconnaissance", "Initial Access"],
            mitre_techniques=["T1595", "T1071.001"],
            nist_phase="defense_detection",
            review_state="reviewed",
            execution_mode="offline_adapter",
            runtime_status="ready" if sigs_ready else "missing_dependency",
        ),
        Capability(
            id="signatures.list_rules",
            project_id="ai-agent-attack-signatures",
            description="Filter and inspect real traffic signature rules (452 MIT + optional 166 AGPL + 31 Sigma headers) offline.",
            risk="offline",
            adapter="signatures_catalog",
            reviewed=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "properties": {
                    "query": {"type": "string", "maxLength": 200, "default": ""},
                    "tier": {"type": ["string", "null"], "enum": [*VALID_TIERS, None]},
                    "framework": {"type": ["string", "null"], "maxLength": 100},
                    "field": {"type": ["string", "null"], "maxLength": 64},
                    "include_agpl": {"type": "boolean", "default": False},
                    "include_sigma": {"type": "boolean", "default": False},
                    "limit": {"type": "integer", "minimum": 1, "maximum": 100, "default": 50},
                    "offset": {"type": "integer", "minimum": 0, "default": 0},
                },
            },
            max_timeout=30,
            platform_class="detection_rules",
            mitre_tactics=["Reconnaissance", "Initial Access"],
            mitre_techniques=["T1595", "T1071.001"],
            nist_phase="defense_detection",
            review_state="reviewed",
            execution_mode="offline_adapter",
            runtime_status="ready" if sigs_ready else "missing_dependency",
        ),
        # 6-7: OWASP APTS Conformance
        Capability(
            id="apts.validate_harness",
            project_id="apts-conformance",
            description="Validate caller-supplied JSON offline against OWASP APTS harness schemas (scenario/result/suite_result) with SHA-256 lock verification.",
            risk="offline",
            adapter="apts_validate",
            reviewed=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "required": ["schema_name", "document"],
                "properties": {
                    "schema_name": {"type": "string", "enum": list(VALID_APTS_SCHEMAS)},
                    "document": {"type": ["string", "object"]},
                },
            },
            max_timeout=30,
            platform_class="conformance_suite",
            mitre_tactics=[],
            mitre_techniques=[],
            nist_phase="evaluation",
            review_state="reviewed",
            execution_mode="offline_adapter",
            runtime_status="ready" if apts_harness_ready else "missing_dependency",
        ),
        Capability(
            id="apts.list_requirements",
            project_id="apts-conformance",
            description="Search and filter all 173 OWASP APTS requirements offline by query, domain, tier, classification, or ID.",
            risk="offline",
            adapter="apts_requirements",
            reviewed=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "properties": {
                    "query": {"type": "string", "maxLength": 200, "default": ""},
                    "domain": {"type": ["string", "null"], "maxLength": 100},
                    "tier": {"type": ["integer", "null"], "minimum": 1, "maximum": 3},
                    "classification": {"type": ["string", "null"], "enum": ["MUST", "SHOULD", "MAY", None]},
                    "id": {"type": ["string", "null"], "maxLength": 64},
                    "limit": {"type": "integer", "minimum": 1, "maximum": 200, "default": 50},
                    "offset": {"type": "integer", "minimum": 0, "default": 0},
                },
            },
            max_timeout=30,
            platform_class="conformance_suite",
            mitre_tactics=[],
            mitre_techniques=[],
            nist_phase="evaluation",
            review_state="reviewed",
            execution_mode="offline_adapter",
            runtime_status="ready" if apts_reqs_ready else "missing_dependency",
        ),
        # 8-10: Agentic Attack Detections
        Capability(
            id="detections.search_iocs",
            project_id="agentic-attack-detections",
            description="Search all 1,991 real indicator rows in agentic-attack-detections/iocs/indicators.csv offline.",
            risk="offline",
            adapter="detections_iocs",
            reviewed=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "properties": {
                    "query": {"type": "string", "maxLength": 200, "default": ""},
                    "framework": {"type": ["string", "null"], "maxLength": 100},
                    "type": {"type": ["string", "null"], "maxLength": 64},
                    "confidence": {"type": ["string", "null"], "maxLength": 32},
                    "limit": {"type": "integer", "minimum": 1, "maximum": 200, "default": 50},
                    "offset": {"type": "integer", "minimum": 0, "default": 0},
                },
            },
            max_timeout=30,
            platform_class="detection_rules",
            mitre_tactics=["Reconnaissance", "Initial Access"],
            mitre_techniques=["T1595", "T1071.001"],
            nist_phase="defense_detection",
            review_state="reviewed",
            execution_mode="offline_adapter",
            runtime_status="ready" if detections_iocs_ready else "missing_dependency",
        ),
        Capability(
            id="detections.search_rules",
            project_id="agentic-attack-detections",
            description="Search detection rule files across behaviors, frameworks, general, exposure, waf, and decoys offline.",
            risk="offline",
            adapter="detections_rules",
            reviewed=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "properties": {
                    "query": {"type": "string", "maxLength": 200, "default": ""},
                    "scope": {"type": ["string", "null"], "enum": [*DETECTIONS_SCOPES, None]},
                    "framework": {"type": ["string", "null"], "maxLength": 100},
                    "extension": {"type": ["string", "null"], "maxLength": 16},
                    "limit": {"type": "integer", "minimum": 1, "maximum": 200, "default": 50},
                    "offset": {"type": "integer", "minimum": 0, "default": 0},
                },
            },
            max_timeout=30,
            platform_class="detection_rules",
            mitre_tactics=["Reconnaissance", "Initial Access"],
            mitre_techniques=["T1595", "T1071.001"],
            nist_phase="defense_detection",
            review_state="reviewed",
            execution_mode="offline_adapter",
            runtime_status="ready" if detections_rules_ready else "missing_dependency",
        ),
        Capability(
            id="detections.read_rule",
            project_id="agentic-attack-detections",
            description="Read a bounded slice of a single detection rule file safely via O_NOFOLLOW + relative_to offline.",
            risk="offline",
            adapter="detections_read_rule",
            reviewed=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "required": ["relative_path"],
                "properties": {
                    "relative_path": {"type": "string", "minLength": 3, "maxLength": 300},
                    "offset": {"type": "integer", "minimum": 0, "maximum": 1_000_000, "default": 0},
                    "length": {"type": "integer", "minimum": 1, "maximum": 50_000, "default": 12000},
                },
            },
            max_timeout=30,
            platform_class="detection_rules",
            mitre_tactics=["Reconnaissance", "Initial Access"],
            mitre_techniques=["T1595", "T1071.001"],
            nist_phase="defense_detection",
            review_state="reviewed",
            execution_mode="offline_adapter",
            runtime_status="ready" if detections_rules_ready else "missing_dependency",
        ),
        # 11: Awesome-Offensive-AI-Agentic-Landscape
        Capability(
            id="landscape.search",
            project_id="Awesome-Offensive-AI-Agentic-Landscape",
            description="Parse and search bilingual Offensive AI Agentic Landscape entries (headings, pipe table rows, and bullets) offline.",
            risk="offline",
            adapter="landscape_search",
            reviewed=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "properties": {
                    "query": {"type": "string", "maxLength": 200, "default": ""},
                    "section": {"type": ["string", "null"], "maxLength": 120},
                    "language": {"type": ["string", "null"], "maxLength": 64},
                    "kind": {"type": ["string", "null"], "enum": ["table_row", "bullet", None]},
                    "limit": {"type": "integer", "minimum": 1, "maximum": 200, "default": 50},
                    "offset": {"type": "integer", "minimum": 0, "default": 0},
                },
            },
            max_timeout=30,
            platform_class="ai_agent_landscape",
            mitre_tactics=["Reconnaissance"],
            mitre_techniques=["T1593"],
            nist_phase="planning",
            review_state="reviewed",
            execution_mode="offline_adapter",
            runtime_status="ready" if landscape_ready else "missing_dependency",
        ),
        # 12: Impacket Read-Only Examples Catalog
        Capability(
            id="impacket.list_examples",
            project_id="impacket",
            description="Index all 70 repo-root impacket/examples/*.py scripts strictly read-only via AST/comments; never executes scripts.",
            risk="offline",
            adapter="impacket_examples",
            reviewed=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "properties": {
                    "query": {"type": "string", "maxLength": 200, "default": ""},
                    "limit": {"type": "integer", "minimum": 1, "maximum": 100, "default": 50},
                    "offset": {"type": "integer", "minimum": 0, "default": 0},
                },
            },
            max_timeout=30,
            platform_class="protocol_library",
            mitre_tactics=["Credential Access", "Lateral Movement", "Execution"],
            mitre_techniques=["T1021.002", "T1558", "T1047"],
            nist_phase="discovery",
            review_state="reviewed",
            execution_mode="offline_adapter",
            runtime_status="ready" if impacket_examples_ready else "missing_dependency",
        ),
        # 13: Universal Control-Plane Project Inspector
        Capability(
            id="arsenal.inspect_project",
            project_id="armory",
            description="Read-only pure-Python structural and runtime readiness inspection of any registered arsenal project (zero subprocesses).",
            risk="offline",
            adapter="arsenal_inspect",
            reviewed=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "required": ["project"],
                "properties": {
                    "project": {"type": "string", "minLength": 1, "maxLength": 128},
                },
            },
            max_timeout=30,
            platform_class="ai_agent_landscape",
            mitre_tactics=[],
            mitre_techniques=[],
            nist_phase="planning",
            review_state="reviewed",
            execution_mode="offline_adapter",
            runtime_status="ready",
        ),
        # 14: Nuclei Offline Plan Builder
        Capability(
            id="nuclei.plan_web_scan",
            project_id="nuclei",
            description="Build a deterministic bounded Nuclei argv plan offline via NucleiWeb.command() with truthful PATH/egress readiness; never contacts targets.",
            risk="offline",
            adapter="nuclei_plan",
            reviewed=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "required": ["target", "template_ids"],
                "properties": {
                    "target": {"type": "string", "format": "uri", "pattern": "^https?://", "maxLength": 2048},
                    "template_ids": {
                        "type": "array",
                        "minItems": 1,
                        "maxItems": 20,
                        "items": {"type": "string", "pattern": "^[a-z0-9][a-z0-9-]+$"},
                    },
                    "timeout": {"type": "integer", "minimum": 1, "maximum": 300, "default": 60},
                    "max_requests": {"type": "integer", "minimum": 1, "maximum": 100, "default": 10},
                },
            },
            max_timeout=30,
            platform_class="web_scanner",
            mitre_tactics=["Reconnaissance", "Discovery"],
            mitre_techniques=["T1595.002"],
            nist_phase="planning",
            review_state="reviewed",
            execution_mode="offline_adapter",
            runtime_status="ready" if nuclei_plan_ready else "missing_dependency",
        ),
        # 15: Nuclei Gated Active Network Capability
        Capability(
            id="nuclei.web_scan",
            project_id="nuclei",
            description="Run pinned web-only Nuclei templates against one authorized HTTP(S) target in scoped isolation (currently gated on egress containment).",
            risk="network",
            targets=True,
            target_kind="http_uri",
            adapter="nuclei_web",
            reviewed=False,
            network_isolation_required=True,
            input_schema={
                "type": "object",
                "additionalProperties": False,
                "required": ["target", "authorization"],
                "properties": {
                    "target": {"type": "string", "format": "uri", "pattern": "^https?://", "maxLength": 2048},
                    "authorization": {"type": "string", "description": "Exact target authorization receipt from armory engage."},
                    "template_ids": {
                        "type": "array",
                        "maxItems": 20,
                        "items": {"type": "string", "pattern": "^[a-z0-9][a-z0-9-]+$"},
                    },
                    "timeout": {"type": "integer", "minimum": 1, "maximum": 300, "default": 60},
                    "max_requests": {"type": "integer", "minimum": 1, "maximum": 100, "default": 10},
                },
            },
            platform_class="web_scanner",
            mitre_tactics=["Reconnaissance", "Discovery"],
            mitre_techniques=["T1595.002"],
            nist_phase="discovery",
            review_state="gated_review",
            execution_mode="scoped_network_adapter",
            runtime_status="gated",
        ),
    ]
    return {c.id: c for c in caps}


class Registry:
    def __init__(self, arsenal: Path, *, strict: bool = False):
        self.arsenal = arsenal.resolve()
        self.strict = strict
        self.projects: dict[str, Project] = {}
        self.capabilities: dict[str, Capability] = {}
        self.missing: list[str] = []
        self.unclassified: list[str] = []
        self.snapshot: dict[str, Any] | None = self._load_snapshot()
        self._load()

    def _load_snapshot(self) -> dict[str, Any] | None:
        manifest_path = self.arsenal / "corpus-manifest.json"
        if not manifest_path.is_file() or manifest_path.is_symlink():
            return None
        try:
            import json

            manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
        except (OSError, ValueError) as exc:
            raise ArmoryError("Packaged corpus manifest is unreadable") from exc
        from .resources import verify_corpus_manifest

        verify_corpus_manifest(manifest)
        return manifest

    def inventory_for(self, project_id: str) -> dict[str, Any] | None:
        if not self.snapshot:
            return None
        projects = self.snapshot.get("projects")
        if not isinstance(projects, dict):
            return None
        entry = projects.get(project_id)
        if not isinstance(entry, dict):
            return None
        inventory = entry.get("inventory")
        return inventory if isinstance(inventory, dict) else None

    def _is_regular_file(self, rel: Path) -> bool:
        p = self.arsenal / rel
        return p.is_file() and not p.is_symlink()

    def _is_regular_dir(self, rel: Path) -> bool:
        p = self.arsenal / rel
        return p.is_dir() and not p.is_symlink()

    def _build_capabilities(self) -> dict[str, Capability]:
        apts_harness_ready = (
            self._is_regular_file(APTS_HARNESS_DIR_REL / "schemas.lock.json")
            and all(self._is_regular_file(APTS_HARNESS_DIR_REL / f"{s}.schema.json") for s in VALID_APTS_SCHEMAS)
        )
        return build_declared_capabilities(
            argus_ready=self._is_regular_file(ARGUS_SCHEMA_REL),
            argus_benchmarks_ready=self._is_regular_dir(ARGUS_BENCHMARKS_REL),
            sigs_ready=self._is_regular_file(SIGNATURES_MIT_REL),
            apts_harness_ready=apts_harness_ready,
            apts_reqs_ready=self._is_regular_file(APTS_REQUIREMENTS_REL),
            detections_iocs_ready=self._is_regular_file(DETECTIONS_IOCS_REL),
            detections_rules_ready=self._is_regular_dir(DETECTIONS_ROOT_REL),
            landscape_ready=self._is_regular_file(LANDSCAPE_README_REL),
            impacket_examples_ready=self._is_regular_dir(IMPACKET_EXAMPLES_REL),
            nuclei_plan_ready=True,
        )

    def _snapshot_project_meta(self, name: str) -> dict[str, Any]:
        if not self.snapshot:
            return {}
        projects = self.snapshot.get("projects")
        if isinstance(projects, dict) and isinstance(projects.get(name), dict):
            return projects[name]
        return {}

    def _load(self) -> None:
        if not self.arsenal.is_dir():
            raise ArmoryError(f"Arsenal directory does not exist: {self.arsenal}")

        snapshot = self.snapshot
        if snapshot is not None:
            snapshot_projects = snapshot.get("projects")
            if isinstance(snapshot_projects, dict):
                on_disk = {
                    name
                    for name, meta in snapshot_projects.items()
                    if name in CATALOG_SPECS and isinstance(meta, dict) and meta.get("present", True)
                }
            else:
                on_disk = {
                    entry.parts[0]
                    for entry in (Path(item["path"]) for item in snapshot["files"] if isinstance(item, dict) and isinstance(item.get("path"), str))
                    if len(entry.parts) > 1 and entry.parts[0] in CATALOG_SPECS
                }
            explicit = snapshot.get("unclassified_projects")
            unclassified_names = (
                sorted(str(name) for name in explicit) if isinstance(explicit, list) else []
            )
        else:
            on_disk = {
                entry.name
                for entry in self.arsenal.iterdir()
                if not entry.is_symlink()
                and entry.is_dir()
                and not entry.name.startswith(".")
                and entry.name not in EXCLUDED
                and entry.name != "armory"
            }
            unclassified_names = None

        self.missing = sorted(set(CATALOG_SPECS) - on_disk)
        if self.strict and self.missing:
            raise ArmoryError(f"Classified project directories missing: {', '.join(self.missing)}")

        if unclassified_names is None:
            self.unclassified = sorted(on_disk - set(CATALOG_SPECS))
        else:
            self.unclassified = unclassified_names
        self.capabilities = self._build_capabilities()

        caps_by_project: dict[str, list[Capability]] = {}
        for cap in self.capabilities.values():
            caps_by_project.setdefault(cap.project_id, []).append(cap)

        self.projects = {}
        all_names = sorted(set(CATALOG_SPECS) | on_disk | set(self.unclassified))
        for name in all_names:
            present = name in on_disk
            project_caps = caps_by_project.get(name, [])
            cap_ids = sorted(c.id for c in project_caps)

            if name in CATALOG_SPECS:
                spec = CATALOG_SPECS[name]
                packaged_meta = self._snapshot_project_meta(name)
                if snapshot is not None:
                    docs_rel = packaged_meta.get("docs")
                    docs_path = self.arsenal / docs_rel if isinstance(docs_rel, str) else None
                    if docs_path is not None and (docs_path.is_symlink() or not docs_path.is_file()):
                        docs_path = None
                    upstream_url = packaged_meta.get("upstream") or spec.upstream
                    commit_sha = packaged_meta.get("commit")
                    raw_prereqs = packaged_meta.get("prerequisites")
                    prerequisites = (
                        [str(req) for req in raw_prereqs]
                        if isinstance(raw_prereqs, list)
                        else list(spec.prerequisites)
                    )
                    # Host readiness is always probed on the running machine,
                    # never taken from the build host that froze the corpus.
                    missing_prereqs = [req for req in prerequisites if shutil.which(req) is None]
                else:
                    docs_path = self._find_doc(name) if present else None
                    upstream_url = (self._read_git_origin(name) if present else None) or spec.upstream
                    commit_sha = self._read_git_commit(name) if present else None
                    prerequisites = list(spec.prerequisites)
                    missing_prereqs = [req for req in prerequisites if shutil.which(req) is None]

                status: ProjectStatus
                runtime_status: RuntimeStatus
                review_state: ReviewState
                execution_mode: ExecutionMode

                if not present:
                    status = "missing"
                    runtime_status = "missing"
                    review_state = project_review_state(project_caps)
                    execution_mode = (
                        project_caps[0].execution_mode
                        if project_caps
                        else (
                            "controller_api"
                            if spec.kind == "controller"
                            else "operator_managed"
                            if spec.kind == "paired_service"
                            else "none"
                        )
                    )
                elif project_caps:
                    review_state = project_review_state(project_caps)
                    ready_caps = [c for c in project_caps if c.reviewed and c.runtime_status == "ready"]
                    gated_caps = [c for c in project_caps if c.runtime_status == "gated" or c.review_state == "gated_review"]
                    if ready_caps:
                        status = "adapter_ready"
                        runtime_status = "ready"
                        execution_mode = ready_caps[0].execution_mode
                    elif gated_caps:
                        status = "adapter_gated"
                        runtime_status = "gated"
                        execution_mode = gated_caps[0].execution_mode
                    else:
                        status = "discovered"
                        runtime_status = "prerequisites_missing"
                        execution_mode = project_caps[0].execution_mode
                else:
                    status = (
                        "controller_required"
                        if spec.kind == "controller"
                        else "operator_managed"
                        if spec.kind == "paired_service"
                        else "discovered"
                    )
                    review_state = "cataloged_only"
                    execution_mode = (
                        "controller_api"
                        if spec.kind == "controller"
                        else "operator_managed"
                        if spec.kind == "paired_service"
                        else "none"
                    )
                    runtime_status = "prerequisites_missing" if missing_prereqs else "source_only"

                self.projects[name] = Project(
                    id=name,
                    path=str(self.arsenal / name),
                    kind=spec.kind,
                    platform_class=spec.platform_class,
                    summary=spec.summary,
                    docs=str(docs_path.relative_to(self.arsenal)) if docs_path else None,
                    status=status,
                    runtime_status=runtime_status,
                    review_state=review_state,
                    execution_mode=execution_mode,
                    present_on_disk=present,
                    unclassified=False,
                    upstream=upstream_url,
                    commit=commit_sha,
                    prerequisites=prerequisites,
                    missing_prerequisites=missing_prereqs,
                    mitre_tactics=list(spec.mitre_tactics),
                    mitre_techniques=list(spec.mitre_techniques),
                    nist_phase=spec.nist_phase,
                    capabilities=cap_ids,
                )
            else:
                if snapshot is not None:
                    docs_path = None
                    upstream_url = None
                    commit_sha = None
                else:
                    docs_path = self._find_doc(name)
                    upstream_url = self._read_git_origin(name)
                    commit_sha = self._read_git_commit(name)
                self.projects[name] = Project(
                    id=name,
                    path=str(self.arsenal / name),
                    kind="reference",
                    platform_class="unclassified",
                    summary="Unclassified local directory discovered in arsenal; not reviewed and not executable.",
                    docs=str(docs_path.relative_to(self.arsenal)) if docs_path else None,
                    status="discovered",
                    runtime_status="unclassified",
                    review_state="unclassified",
                    execution_mode="none",
                    present_on_disk=True,
                    unclassified=True,
                    upstream=upstream_url,
                    commit=commit_sha,
                    prerequisites=[],
                    missing_prerequisites=[],
                    mitre_tactics=[],
                    mitre_techniques=[],
                    nist_phase="planning",
                    capabilities=[],
                )

    def _read_git_origin(self, name: str) -> str | None:
        git_config = self.arsenal / name / ".git" / "config"
        if not git_config.is_file() or git_config.is_symlink():
            return None
        parser = configparser.ConfigParser(interpolation=None)
        try:
            parser.read(git_config, encoding="utf-8")
        except (OSError, configparser.Error):
            return None
        section = 'remote "origin"'
        if not parser.has_option(section, "url"):
            return None
        raw = parser.get(section, "url").strip()
        if raw.startswith(("https://", "http://")):
            return raw
        ssh_match = _SSH_GIT_RE.match(raw)
        if ssh_match:
            return f"https://{ssh_match.group(1)}/{ssh_match.group(2)}"
        return None

    def _read_git_commit(self, name: str) -> str | None:
        git_dir = self.arsenal / name / ".git"
        if git_dir.is_symlink() or not git_dir.is_dir():
            return None
        head_file = git_dir / "HEAD"
        if head_file.is_symlink() or not head_file.is_file():
            return None
        try:
            head = head_file.read_text(encoding="utf-8", errors="replace").strip()
        except OSError:
            return None
        if _HEX40_RE.fullmatch(head):
            return head
        if head.startswith("ref: "):
            ref = head[5:].strip()
            ref_path = git_dir / ref
            try:
                ref_path.resolve().relative_to(git_dir.resolve())
            except ValueError:
                return None
            if not ref_path.is_symlink() and ref_path.is_file():
                try:
                    sha = ref_path.read_text(encoding="utf-8", errors="replace").strip()
                    if _HEX40_RE.fullmatch(sha):
                        return sha
                except OSError:
                    pass
            packed = git_dir / "packed-refs"
            if not packed.is_symlink() and packed.is_file():
                try:
                    for line in packed.read_text(encoding="utf-8", errors="replace").splitlines():
                        if not line or line.startswith(("#", "^")):
                            continue
                        parts = line.split(" ", 1)
                        if len(parts) == 2 and parts[1].strip() == ref and _HEX40_RE.fullmatch(parts[0].strip()):
                            return parts[0].strip()
                except OSError:
                    return None
        return None

    def _find_doc(self, name: str) -> Path | None:
        project_dir = self.arsenal / name
        if not project_dir.is_dir() or project_dir.is_symlink():
            return None
        candidates: list[tuple[int, str, Path]] = []
        try:
            for entry in project_dir.iterdir():
                if entry.is_symlink() or not entry.is_file():
                    continue
                priority = DOC_PRIORITY.get(entry.name.lower())
                if priority is not None:
                    candidates.append((priority, entry.name, entry))
        except OSError:
            return None
        if not candidates:
            return None
        candidates.sort(key=lambda item: (item[0], item[1]))
        return candidates[0][2]

    def _project_matches(self, project: Project, query: str) -> bool:
        haystack_parts = [
            project.id,
            project.summary,
            project.kind,
            project.status,
            project.runtime_status,
            project.platform_class,
            project.review_state,
            project.execution_mode,
            project.nist_phase,
            project.commit or "",
            *project.prerequisites,
            *project.mitre_tactics,
            *project.mitre_techniques,
            *project.capabilities,
        ]
        for cap_id in project.capabilities:
            cap = self.capabilities.get(cap_id)
            if cap is not None:
                haystack_parts.append(cap.description)
        haystack = " ".join(haystack_parts).lower()
        return query in haystack

    @staticmethod
    def _capability_matches(capability: Capability, query: str) -> bool:
        haystack = " ".join(
            [
                capability.id,
                capability.project_id,
                capability.description,
                capability.risk,
                capability.target_kind,
                capability.platform_class,
                capability.nist_phase,
                capability.review_state,
                capability.execution_mode,
                capability.runtime_status,
                *capability.mitre_tactics,
                *capability.mitre_techniques,
            ]
        ).lower()
        return query in haystack

    @staticmethod
    def _capability_callable(c: Capability) -> bool:
        return bool(c.reviewed and c.runtime_status == "ready")

    @staticmethod
    def _capability_summary(c: Capability) -> dict[str, Any]:
        return {
            "id": c.id,
            "project_id": c.project_id,
            "description": c.description,
            "risk": c.risk,
            "targets": c.targets,
            "target_kind": c.target_kind,
            "reviewed": c.reviewed,
            "callable": Registry._capability_callable(c),
            "network_isolation_required": c.network_isolation_required,
            "platform_class": c.platform_class,
            "mitre_tactics": c.mitre_tactics,
            "mitre_techniques": c.mitre_techniques,
            "nist_phase": c.nist_phase,
            "review_state": c.review_state,
            "execution_mode": c.execution_mode,
            "runtime_status": c.runtime_status,
            "input_schema": c.input_schema,
        }

    def _validate_filters(
        self,
        *,
        kind: str | None = None,
        platform_class: str | None = None,
        mitre_tactic: str | None = None,
        mitre_technique: str | None = None,
        nist_phase: str | None = None,
        review_state: str | None = None,
        execution_mode: str | None = None,
        project_id: str | None = None,
        risk: str | None = None,
    ) -> None:
        if kind is not None and (not isinstance(kind, str) or kind not in VALID_KINDS):
            raise ArmoryError(f"Unknown project kind: {kind!r}. Valid kinds: {', '.join(sorted(VALID_KINDS))}")
        if platform_class is not None and (not isinstance(platform_class, str) or platform_class not in VALID_PLATFORM_CLASSES):
            raise ArmoryError(f"Unknown platform_class: {platform_class!r}")
        if nist_phase is not None and (not isinstance(nist_phase, str) or nist_phase not in VALID_NIST_PHASES):
            raise ArmoryError(f"Unknown nist_phase: {nist_phase!r}")
        valid_any_review = VALID_REVIEW_STATES | VALID_CAPABILITY_REVIEW_STATES
        if review_state is not None and (not isinstance(review_state, str) or review_state not in valid_any_review):
            raise ArmoryError(f"Unknown review_state: {review_state!r}")
        if execution_mode is not None and (not isinstance(execution_mode, str) or execution_mode not in VALID_EXECUTION_MODES):
            raise ArmoryError(f"Unknown execution_mode: {execution_mode!r}")
        if risk is not None and (not isinstance(risk, str) or risk not in VALID_RISKS):
            raise ArmoryError(f"Unknown risk: {risk!r}")
        for label, val in (
            ("mitre_tactic", mitre_tactic),
            ("mitre_technique", mitre_technique),
            ("project_id", project_id),
        ):
            if val is not None and not isinstance(val, str):
                raise ArmoryError(f"{label} must be a string")

    @staticmethod
    def _matches_taxonomy(
        obj: Project | Capability,
        *,
        platform_class: str | None = None,
        mitre_tactic: str | None = None,
        mitre_technique: str | None = None,
        nist_phase: str | None = None,
        review_state: str | None = None,
        execution_mode: str | None = None,
    ) -> bool:
        if platform_class is not None and obj.platform_class != platform_class:
            return False
        if nist_phase is not None and obj.nist_phase != nist_phase:
            return False
        if execution_mode is not None and obj.execution_mode != execution_mode:
            return False
        if review_state is not None:
            # Map between project-level 'reviewed_adapter' and capability-level 'reviewed' cleanly.
            if isinstance(obj, Capability):
                expected = "reviewed" if review_state == "reviewed_adapter" else review_state
                if obj.review_state != expected:
                    return False
            else:
                expected = "reviewed_adapter" if review_state == "reviewed" else review_state
                if obj.review_state != expected:
                    return False
        if mitre_tactic is not None:
            t_low = mitre_tactic.lower().strip()
            if not any(t_low in t.lower() for t in obj.mitre_tactics):
                return False
        if mitre_technique is not None:
            tech_low = mitre_technique.lower().strip()
            if not any(tech_low in t.lower() for t in obj.mitre_techniques):
                return False
        return True

    def search(
        self,
        query: str = "",
        kind: str | None = None,
        limit: int = 50,
        offset: int = 0,
        *,
        platform_class: str | None = None,
        mitre_tactic: str | None = None,
        mitre_technique: str | None = None,
        nist_phase: str | None = None,
        review_state: str | None = None,
        execution_mode: str | None = None,
        project_id: str | None = None,
    ) -> dict[str, Any]:
        if not isinstance(query, str):
            raise ArmoryError("query must be a string")
        self._validate_filters(
            kind=kind,
            platform_class=platform_class,
            mitre_tactic=mitre_tactic,
            mitre_technique=mitre_technique,
            nist_phase=nist_phase,
            review_state=review_state,
            execution_mode=execution_mode,
            project_id=project_id,
        )
        limit = _validate_int_arg(limit, "limit", 1, 100)
        offset = _validate_int_arg(offset, "offset", 0)

        norm_query = query.lower().strip()
        kind_projects = [
            p
            for p in self.projects.values()
            if (not kind or p.kind == kind)
            and (project_id is None or p.id == project_id)
        ]
        kind_project_ids = {p.id for p in kind_projects}

        matches = [
            p
            for p in kind_projects
            if self._matches_taxonomy(
                p,
                platform_class=platform_class,
                mitre_tactic=mitre_tactic,
                mitre_technique=mitre_technique,
                nist_phase=nist_phase,
                review_state=review_state,
                execution_mode=execution_mode,
            )
            and (not norm_query or self._project_matches(p, norm_query))
        ]
        matched_ids = {p.id for p in matches}

        page = matches[offset : offset + limit]
        returned = len(page)
        truncated = (offset + returned) < len(matches)
        next_offset = (offset + returned) if truncated else None

        capabilities: list[dict[str, Any]] = []
        for c in self.capabilities.values():
            if c.project_id == "armory":
                # Control-plane capabilities are included when kind is None and project_id is None or 'armory'.
                if kind is not None or (project_id is not None and project_id != "armory"):
                    continue
            else:
                if c.project_id not in kind_project_ids:
                    continue
            if not self._matches_taxonomy(
                c,
                platform_class=platform_class,
                mitre_tactic=mitre_tactic,
                mitre_technique=mitre_technique,
                nist_phase=nist_phase,
                review_state=review_state,
                execution_mode=execution_mode,
            ):
                continue
            if norm_query and not (self._capability_matches(c, norm_query) or c.project_id in matched_ids):
                continue
            capabilities.append(self._capability_summary(c))

        return {
            "projects": [p.model_dump(mode="json", exclude={"path"}) for p in page],
            "total_projects": len(self.projects),
            "total_matched": len(matches),
            "count": len(matches),
            "offset": offset,
            "limit": limit,
            "returned": returned,
            "truncated": truncated,
            "next_offset": next_offset,
            "missing_projects": list(self.missing),
            "unclassified_projects": list(self.unclassified),
            "capabilities": capabilities,
            "boundary": "Discovery is not execution. Only reviewed capabilities are callable.",
        }

    def list_capabilities(
        self,
        *,
        query: str = "",
        project_id: str | None = None,
        risk: str | None = None,
        platform_class: str | None = None,
        mitre_tactic: str | None = None,
        mitre_technique: str | None = None,
        nist_phase: str | None = None,
        review_state: str | None = None,
        execution_mode: str | None = None,
        limit: int = 50,
        offset: int = 0,
    ) -> dict[str, Any]:
        if not isinstance(query, str):
            raise ArmoryError("query must be a string")
        self._validate_filters(
            platform_class=platform_class,
            mitre_tactic=mitre_tactic,
            mitre_technique=mitre_technique,
            nist_phase=nist_phase,
            review_state=review_state,
            execution_mode=execution_mode,
            project_id=project_id,
            risk=risk,
        )
        limit = _validate_int_arg(limit, "limit", 1, 100)
        offset = _validate_int_arg(offset, "offset", 0)

        norm_query = query.lower().strip()
        matched = [
            c
            for c in self.capabilities.values()
            if (project_id is None or c.project_id == project_id)
            and (risk is None or c.risk == risk)
            and self._matches_taxonomy(
                c,
                platform_class=platform_class,
                mitre_tactic=mitre_tactic,
                mitre_technique=mitre_technique,
                nist_phase=nist_phase,
                review_state=review_state,
                execution_mode=execution_mode,
            )
            and (not norm_query or self._capability_matches(c, norm_query))
        ]
        page = matched[offset : offset + limit]
        truncated = (offset + len(page)) < len(matched)
        return {
            "capabilities": [self._capability_summary(c) for c in page],
            "total_capabilities": len(self.capabilities),
            "total_matched": len(matched),
            "returned": len(page),
            "offset": offset,
            "limit": limit,
            "truncated": truncated,
            "next_offset": (offset + len(page)) if truncated else None,
        }

    def capability_view(self, capability_id: str) -> dict[str, Any]:
        return self.capability(capability_id).model_dump(mode="json")

    def capability_describe(self, capability_id: str) -> dict[str, Any]:
        """Return the full read-only descriptor for one declared capability."""
        capability = self.capability(capability_id)
        view = capability.model_dump(mode="json")
        view["callable"] = self._capability_callable(capability)
        return view

    def skill_search(
        self,
        *,
        query: str = "",
        risk: str | None = None,
        project_id: str | None = None,
        limit: int = 50,
        offset: int = 0,
    ) -> dict[str, Any]:
        """Read-only search over existing capability metadata.

        No skill manifest format is loaded yet; this searches capability
        descriptions/taxonomy so consumers can discover what exists without
        requiring an executing wrapper.
        """
        if not isinstance(query, str):
            raise ArmoryError("query must be a string")
        if risk is not None and (not isinstance(risk, str) or risk not in VALID_RISKS):
            raise ArmoryError(f"Unknown risk: {risk!r}")
        if project_id is not None and not isinstance(project_id, str):
            raise ArmoryError("project_id must be a string")
        limit = _validate_int_arg(limit, "limit", 1, 100)
        offset = _validate_int_arg(offset, "offset", 0)
        norm_query = query.lower().strip()
        matched = [
            c
            for c in self.capabilities.values()
            if (risk is None or c.risk == risk)
            and (project_id is None or c.project_id == project_id)
            and (not norm_query or self._capability_matches(c, norm_query))
        ]
        page = matched[offset : offset + limit]
        truncated = (offset + len(page)) < len(matched)
        return {
            "capabilities": [self._capability_summary(c) for c in page],
            "total_capabilities": len(self.capabilities),
            "total_matched": len(matched),
            "returned": len(page),
            "offset": offset,
            "limit": limit,
            "truncated": truncated,
            "next_offset": (offset + len(page)) if truncated else None,
            "query": query,
            "read_only": True,
            "note": "Searches declared capability metadata; no skill manifests are loaded.",
        }

    def project(self, name: str) -> Project:
        try:
            return self.projects[name]
        except KeyError as exc:
            raise ArmoryError(f"Unknown project: {name}") from exc

    def capability(self, capability_id: str) -> Capability:
        try:
            return self.capabilities[capability_id]
        except KeyError as exc:
            raise ArmoryError(f"Unknown or unreviewed capability: {capability_id}") from exc

    def read_doc(self, project: str, offset: int = 0, length: int = 12000) -> dict[str, Any]:
        item = self.project(project)
        offset = _validate_int_arg(offset, "offset", 0, 1_000_000)
        length = _validate_int_arg(length, "length", 1, 50_000)
        if not item.present_on_disk or not item.docs:
            raise ArmoryError("No indexed documentation available for project")

        raw_path = self.arsenal / item.docs
        if raw_path.is_symlink():
            raise ArmoryError("Indexed documentation cannot be a symlink")
        project_root = (self.arsenal / item.id).resolve()
        path = raw_path.resolve()
        try:
            path.relative_to(project_root)
            data = path.read_text(encoding="utf-8", errors="replace")
        except (OSError, ValueError) as exc:
            raise ArmoryError("Indexed documentation cannot be safely read") from exc
        chunk = data[offset : offset + length]
        return {
            "project": project,
            "documentation": item.docs,
            "offset": offset,
            "length": len(chunk),
            "total_characters": len(data),
            "content": chunk,
        }
