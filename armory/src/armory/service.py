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
            payload = _require_mapping(data, "catalog.search", frozenset({"query", "kind", "limit", "offset"}))
            return self.registry.search(
                query=payload.get("query", ""),
                kind=payload.get("kind", None),
                limit=payload.get("limit", 50),
                offset=payload.get("offset", 0),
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
            "capabilities.call": capabilities_call,
            "jobs.get": jobs_get,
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
        return {
            "objective": objective,
            "available_offline": [
                {"capability": capability.id, "purpose": capability.description}
                for capability in self.registry.capabilities.values()
                if capability.risk == "offline"
            ],
            "next_recon_step": [
                "Request armory engage for the exact authorized HTTP(S) target when scoped Nuclei isolation is provisioned."
            ] if any(term in lower for term in ("recon", "scan", "http", "web")) else [],
            "foothold": "No autonomous foothold or C2 tasking is enabled. Reviewed authenticated controller adapters are required.",
            "authority": "Only work on targets you own or have explicit permission to test. Agent recommendations are not operator authorization.",
        }

    async def close(self) -> None:
        self.jobs.close()
        self.store.close()
