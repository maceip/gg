"""Static project discovery, runtime probing, and reviewed capability selection."""
from __future__ import annotations

import configparser
import re
import shutil
from pathlib import Path
from typing import Any

from .adapters.offline import ARGUS_SCHEMA_REL, SIGNATURES_MIT_REL
from .errors import ArmoryError
from .models import (
    CATALOG_SPECS,
    VALID_KINDS,
    Capability,
    ExecutionMode,
    Project,
    ProjectStatus,
    ReviewState,
    RuntimeStatus,
)

EXCLUDED: frozenset[str] = frozenset({"ABB", "stride", "jet-ski", "jet-ski-private-archive"})
DOC_PRIORITY: dict[str, int] = {
    "readme.md": 0,
    "readme.rst": 1,
    "readme.txt": 2,
    "readme": 3,
}
_SSH_GIT_RE = re.compile(r"^git@([A-Za-z0-9.-]+):(.+)$")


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
    sigs_ready: bool = False,
) -> dict[str, Capability]:
    caps = [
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
                        "items": {"type": "string", "enum": ["T1", "T2", "T3"]},
                        "uniqueItems": True,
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
            id="nuclei.web_scan",
            project_id="nuclei",
            description="Run pinned web-only Nuclei templates against one authorized HTTP(S) target in scoped isolation (currently gated on egress containment).",
            risk="network",
            targets=True,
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
        self._load()

    def _build_capabilities(self) -> dict[str, Capability]:
        argus_ready = (self.arsenal / ARGUS_SCHEMA_REL).is_file() and not (self.arsenal / ARGUS_SCHEMA_REL).is_symlink()
        sigs_ready = (self.arsenal / SIGNATURES_MIT_REL).is_file() and not (self.arsenal / SIGNATURES_MIT_REL).is_symlink()
        return build_declared_capabilities(argus_ready=argus_ready, sigs_ready=sigs_ready)

    def _load(self) -> None:
        if not self.arsenal.is_dir():
            raise ArmoryError(f"Arsenal directory does not exist: {self.arsenal}")

        on_disk = {
            entry.name
            for entry in self.arsenal.iterdir()
            if not entry.is_symlink()
            and entry.is_dir()
            and not entry.name.startswith(".")
            and entry.name not in EXCLUDED
            and entry.name != "armory"
        }

        self.missing = sorted(set(CATALOG_SPECS) - on_disk)
        if self.strict and self.missing:
            raise ArmoryError(f"Classified project directories missing: {', '.join(self.missing)}")

        self.unclassified = sorted(on_disk - set(CATALOG_SPECS))
        self.capabilities = self._build_capabilities()

        caps_by_project: dict[str, list[Capability]] = {}
        for cap in self.capabilities.values():
            caps_by_project.setdefault(cap.project_id, []).append(cap)

        self.projects = {}
        all_names = sorted(set(CATALOG_SPECS) | on_disk)
        for name in all_names:
            present = name in on_disk
            project_caps = caps_by_project.get(name, [])
            cap_ids = sorted(c.id for c in project_caps)

            if name in CATALOG_SPECS:
                spec = CATALOG_SPECS[name]
                docs_path = self._find_doc(name) if present else None
                upstream_url = (self._read_git_origin(name) if present else None) or spec.upstream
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
                    prerequisites=prerequisites,
                    missing_prerequisites=missing_prereqs,
                    mitre_tactics=list(spec.mitre_tactics),
                    mitre_techniques=list(spec.mitre_techniques),
                    nist_phase=spec.nist_phase,
                    capabilities=cap_ids,
                )
            else:
                docs_path = self._find_doc(name)
                upstream_url = self._read_git_origin(name)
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

    def search(
        self,
        query: str = "",
        kind: str | None = None,
        limit: int = 50,
        offset: int = 0,
    ) -> dict[str, Any]:
        if not isinstance(query, str):
            raise ArmoryError("query must be a string")
        if kind is not None:
            if not isinstance(kind, str) or kind not in VALID_KINDS:
                raise ArmoryError(
                    f"Unknown project kind: {kind!r}. Valid kinds: {', '.join(sorted(VALID_KINDS))}"
                )
        limit = _validate_int_arg(limit, "limit", 1, 100)
        offset = _validate_int_arg(offset, "offset", 0)

        norm_query = query.lower().strip()
        kind_projects = [p for p in self.projects.values() if not kind or p.kind == kind]
        kind_project_ids = {p.id for p in kind_projects}

        matches = [
            p
            for p in kind_projects
            if not norm_query or self._project_matches(p, norm_query)
        ]
        matched_ids = {p.id for p in matches}

        page = matches[offset : offset + limit]
        returned = len(page)
        truncated = (offset + returned) < len(matches)
        next_offset = (offset + returned) if truncated else None

        capabilities = [
            {
                "id": c.id,
                "project_id": c.project_id,
                "description": c.description,
                "risk": c.risk,
                "network_isolation_required": c.network_isolation_required,
                "platform_class": c.platform_class,
                "mitre_tactics": c.mitre_tactics,
                "mitre_techniques": c.mitre_techniques,
                "nist_phase": c.nist_phase,
                "review_state": c.review_state,
                "execution_mode": c.execution_mode,
                "runtime_status": c.runtime_status,
            }
            for c in self.capabilities.values()
            if c.project_id in kind_project_ids
            and (
                not norm_query
                or self._capability_matches(c, norm_query)
                or c.project_id in matched_ids
            )
        ]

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
