"""Shared service boundary for transports, Code Mode, and durable jobs."""
from __future__ import annotations

import asyncio
from pathlib import Path
from typing import Any

from . import docs_manifest
from .errors import ArmoryError
from .jobs import Jobs
from .policy import Policy
from .registry import Registry
from .sandbox import SDK_DECLARATIONS, Sandbox
from .storage import Store


def _require_mapping(data: Any, binding: str, allowed: frozenset[str]) -> dict[str, Any]:
    if not isinstance(data, dict):
        raise ArmoryError(f"{binding} expects a JSON object")
    unknown = set(data) - allowed
    if unknown:
        raise ArmoryError(f"{binding} received unexpected argument(s): {', '.join(sorted(unknown))}")
    return data


def _require_key(data: dict[str, Any], key: str, binding: str) -> Any:
    if key not in data:
        raise ArmoryError(f"{binding} requires '{key}'")
    return data[key]


class Service:
    def __init__(
        self,
        arsenal: Path,
        *,
        data_dir: Path | None = None,
        strict: bool = False,
        max_concurrent_executions: int = 4,
    ):
        self.arsenal = arsenal
        self.registry = Registry(arsenal, strict=strict)
        state_root = data_dir if data_dir is not None else (arsenal / "armory" / ".data")
        self.store = Store(state_root)
        self.policy = Policy(self.store)
        self.jobs = Jobs(self.store, self.policy, self.registry, state_root / "workspaces")
        self.sandbox = Sandbox()
        self._exec_semaphore = asyncio.Semaphore(max(1, max_concurrent_executions))

    def bindings(self, owner: str) -> dict:
        def catalog_search(data: Any) -> dict[str, Any]:
            payload = _require_mapping(
                data,
                "catalog.search",
                frozenset(
                    {
                        "query",
                        "kind",
                        "limit",
                        "offset",
                        "platform_class",
                        "mitre_tactic",
                        "mitre_technique",
                        "nist_phase",
                        "review_state",
                        "execution_mode",
                        "project_id",
                    }
                ),
            )
            return self.registry.search(
                query=payload.get("query", ""),
                kind=payload.get("kind", None),
                limit=payload.get("limit", 50),
                offset=payload.get("offset", 0),
                platform_class=payload.get("platform_class", None),
                mitre_tactic=payload.get("mitre_tactic", None),
                mitre_technique=payload.get("mitre_technique", None),
                nist_phase=payload.get("nist_phase", None),
                review_state=payload.get("review_state", None),
                execution_mode=payload.get("execution_mode", None),
                project_id=payload.get("project_id", None),
            )

        def catalog_get(data: Any) -> dict[str, Any]:
            payload = _require_mapping(data, "catalog.get", frozenset({"project"}))
            project = _require_key(payload, "project", "catalog.get")
            if not isinstance(project, str):
                raise ArmoryError("catalog.get 'project' must be a string")
            return self.registry.project(project).model_dump(mode="json", exclude={"path"})

        def catalog_manifest(data: Any) -> dict[str, Any]:
            _require_mapping(data, "catalog.manifest", frozenset())
            return docs_manifest.manifest(self.registry)

        def docs_get(data: Any) -> dict[str, Any]:
            payload = _require_mapping(data, "docs.get", frozenset({"project", "offset", "length"}))
            project = _require_key(payload, "project", "docs.get")
            if not isinstance(project, str):
                raise ArmoryError("docs.get 'project' must be a string")
            return self.registry.read_doc(
                project=project,
                offset=payload.get("offset", 0),
                length=payload.get("length", 12000),
            )

        def capabilities_list(data: Any) -> dict[str, Any]:
            payload = _require_mapping(
                data,
                "capabilities.list",
                frozenset(
                    {
                        "query",
                        "project_id",
                        "risk",
                        "platform_class",
                        "mitre_tactic",
                        "mitre_technique",
                        "nist_phase",
                        "review_state",
                        "execution_mode",
                        "limit",
                        "offset",
                    }
                ),
            )
            return self.registry.list_capabilities(
                query=payload.get("query", ""),
                project_id=payload.get("project_id", None),
                risk=payload.get("risk", None),
                platform_class=payload.get("platform_class", None),
                mitre_tactic=payload.get("mitre_tactic", None),
                mitre_technique=payload.get("mitre_technique", None),
                nist_phase=payload.get("nist_phase", None),
                review_state=payload.get("review_state", None),
                execution_mode=payload.get("execution_mode", None),
                limit=payload.get("limit", 50),
                offset=payload.get("offset", 0),
            )

        def capabilities_get(data: Any) -> dict[str, Any]:
            payload = _require_mapping(data, "capabilities.get", frozenset({"capability"}))
            capability = _require_key(payload, "capability", "capabilities.get")
            if not isinstance(capability, str):
                raise ArmoryError("capabilities.get 'capability' must be a string")
            return self.registry.capability_view(capability)

        def capabilities_call(data: Any) -> dict[str, Any]:
            payload = _require_mapping(data, "capabilities.call", frozenset({"capability", "args"}))
            capability = _require_key(payload, "capability", "capabilities.call")
            args = _require_key(payload, "args", "capabilities.call")
            if not isinstance(capability, str):
                raise ArmoryError("capabilities.call 'capability' must be a string")
            return self.jobs.submit(owner, capability, args)

        def jobs_get(data: Any) -> dict[str, Any]:
            payload = _require_mapping(data, "jobs.get", frozenset({"job_id"}))
            job_id = _require_key(payload, "job_id", "jobs.get")
            return self.jobs.get(owner, job_id)

        def jobs_cancel(data: Any) -> dict[str, Any]:
            payload = _require_mapping(data, "jobs.cancel", frozenset({"job_id"}))
            job_id = _require_key(payload, "job_id", "jobs.cancel")
            return self.jobs.cancel(owner, job_id)

        def artifacts_read(data: Any) -> dict[str, Any]:
            payload = _require_mapping(
                data,
                "artifacts.read",
                frozenset({"job_id", "name", "offset", "length"}),
            )
            job_id = _require_key(payload, "job_id", "artifacts.read")
            return self.jobs.read_artifact(
                owner=owner,
                job_id=job_id,
                name=payload.get("name", "result.json"),
                offset=payload.get("offset", 0),
                length=payload.get("length", 65536),
            )

        return {
            "catalog.search": catalog_search,
            "catalog.get": catalog_get,
            "catalog.manifest": catalog_manifest,
            "docs.get": docs_get,
            "capabilities.list": capabilities_list,
            "capabilities.get": capabilities_get,
            "capabilities.call": capabilities_call,
            "jobs.get": jobs_get,
            "jobs.cancel": jobs_cancel,
            "artifacts.read": artifacts_read,
        }

    async def execute(self, owner: str, code: str, sdk: bool = False) -> dict:
        async with self._exec_semaphore:
            run = await asyncio.to_thread(self.sandbox.run, code, self.bindings(owner))
        if sdk:
            run["sdk_declarations"] = SDK_DECLARATIONS
        self.store.audit(owner, "code.executed", {"ok": run["ok"], "operations": run["operations"]})
        return run

    def plan(self, objective: str) -> dict:
        lower = objective.lower()
        ready_offline = [
            {
                "capability": c.id,
                "project_id": c.project_id,
                "purpose": c.description,
                "nist_phase": c.nist_phase,
                "execution_mode": c.execution_mode,
            }
            for c in self.registry.capabilities.values()
            if c.risk == "offline" and c.runtime_status == "ready"
        ]
        inspection_and_planning = [
            item for item in ready_offline if item["nist_phase"] == "planning"
        ]
        gated_network = [
            {
                "capability": c.id,
                "project_id": c.project_id,
                "purpose": c.description,
                "target_kind": c.target_kind,
                "runtime_status": c.runtime_status,
                "review_state": c.review_state,
            }
            for c in self.registry.capabilities.values()
            if c.risk != "offline"
        ]
        return {
            "objective": objective,
            "available_offline": ready_offline,
            "inspection_and_planning": inspection_and_planning,
            "gated_network": gated_network,
            "next_recon_step": [
                "Use nuclei.plan_web_scan offline to preview bounded argv, and request armory engage for the exact authorized HTTP(S) target once scoped Nuclei isolation is provisioned."
            ]
            if any(term in lower for term in ("recon", "scan", "http", "web"))
            else [],
            "foothold": "No autonomous foothold or C2 tasking is enabled. Reviewed authenticated controller adapters are required.",
            "authority": "Only work on targets you own or have explicit permission to test. Agent recommendations are not operator authorization.",
        }

    async def close(self) -> None:
        self.jobs.close()
        self.store.close()
