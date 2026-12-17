"""Static project discovery and reviewed capability selection."""
from __future__ import annotations
from pathlib import Path
from .errors import ArmoryError
from .models import Capability, Project, CLASSIFICATIONS

EXCLUDED = {"ABB", "stride", "jet-ski", "jet-ski-private-archive"}


class Registry:
    def __init__(self, arsenal: Path):
        self.arsenal = arsenal.resolve()
        self._load()

    def _load(self) -> None:
        if not self.arsenal.is_dir():
            raise ArmoryError(f"Arsenal directory does not exist: {self.arsenal}")
        names = {p.name for p in self.arsenal.iterdir() if p.is_dir() and not p.name.startswith('.') and p.name not in EXCLUDED and p.name != 'armory'}
        missing = set(CLASSIFICATIONS) - names
        if missing:
            raise ArmoryError(f"Classified project directories missing: {', '.join(sorted(missing))}")
        unclassified = names - set(CLASSIFICATIONS) - {"armory"}
        # Unknown directories are explicitly discovered resources, never executable defaults.
        self.projects = {}
        for name in sorted(names - {"armory"}):
            kind, summary = CLASSIFICATIONS.get(name, ("reference", "Unclassified local resource; discovered, not executable."))
            docs = self._find_doc(name)
            self.projects[name] = Project(id=name, path=str(self.arsenal / name), kind=kind, summary=summary,
                                docs=str(docs.relative_to(self.arsenal)) if docs else None,
                                status="controller_required" if kind == "controller" else
                                      "operator_managed" if kind == "paired_service" else "discovered")
        self.unclassified = sorted(unclassified)
        self.capabilities = {c.id: c for c in [
            Capability(id="argus.validate_manifest", project_id="argus-validation-benchmarks",
                description="Validate a caller-supplied Argus v2 benchmark JSON manifest offline; no deployment or attack.",
                risk="offline", adapter="offline_manifest",
                input_schema={"type":"object","additionalProperties":False,"properties":{
                    "manifest":{"type":"string","maxLength":1000000,"description":"The manifest JSON text itself; not a path."}}},
                max_timeout=30),
            Capability(id="signatures.search_local_log", project_id="ai-agent-attack-signatures",
                description="Match reviewed literal detection signatures against supplied local log text; no network access.",
                risk="offline", adapter="local_signatures",
                input_schema={"type":"object","additionalProperties":False,"properties":{
                    "log":{"type":"string","maxLength":1000000,"description":"Log text copied by the authorized caller; never a file path."}}},
                max_timeout=30),
            Capability(id="nuclei.web_scan", project_id="nuclei",
                description="Run pinned web-only Nuclei templates against one authorized HTTP(S) target in scoped isolation.",
                risk="network", targets=True, adapter="nuclei_web", network_isolation_required=True,
                input_schema={"type":"object","additionalProperties":False,"required":["target","authorization"], "properties":{
                    "target":{"type":"string","format":"uri","pattern":"^https?://","maxLength":2048},
                    "authorization":{"type":"string","description":"Exact target authorization receipt from armory engage."},
                    "template_ids":{"type":"array","maxItems":20,"items":{"type":"string","pattern":"^[a-z0-9][a-z0-9-]+$"}},
                    "timeout":{"type":"integer","minimum":1,"maximum":300,"default":60},
                    "max_requests":{"type":"integer","minimum":1,"maximum":100,"default":10}}}),
        ]}

    def _find_doc(self, name: str) -> Path | None:
        for filename in ("README.md", "readme.MD", "README.MD"):
            candidate = self.arsenal / name / filename
            if candidate.is_file():
                return candidate
        return None

    def search(self, query: str = "", kind: str | None = None, limit: int = 30) -> dict:
        if not 1 <= limit <= 100:
            raise ArmoryError("limit must be between 1 and 100")
        query = query.lower().strip()
        matches = [p for p in self.projects.values() if
                   (not kind or p.kind == kind) and (not query or query in (p.id + " " + p.summary).lower())]
        capabilities = [{"id": c.id, "project_id": c.project_id, "description": c.description,
                         "risk": c.risk, "network_isolation_required": c.network_isolation_required}
                        for c in self.capabilities.values() if not query or query in (c.id + " " + c.description).lower()]
        return {"projects": [p.model_dump(mode="json", exclude={"path","upstream"}) for p in matches[:limit]],
                "count": len(self.projects), "returned": min(len(matches), limit), "capabilities": capabilities,
                "boundary": "Discovery is not execution. Only reviewed capabilities are callable."}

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

    def read_doc(self, project: str, offset: int = 0, length: int = 12000) -> dict:
        item = self.project(project)
        if not item.docs or not 0 <= offset <= 1000000 or not 1 <= length <= 50000:
            raise ArmoryError("No indexed documentation or invalid bounded read range")
        path = (self.arsenal / item.docs).resolve()
        try:
            path.relative_to(self.arsenal / item.id)
            data = path.read_text(encoding="utf-8", errors="replace")
        except (OSError, ValueError) as exc:
            raise ArmoryError("Indexed documentation cannot be safely read") from exc
        return {"project": project, "documentation": item.docs, "offset": offset,
                "length": len(data[offset:offset+length]), "total_characters": len(data),
                "content": data[offset:offset+length]}
