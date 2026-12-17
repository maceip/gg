"""Shared service boundary for transports, Code Mode, and durable jobs."""
from __future__ import annotations
import asyncio
from pathlib import Path
from . import docs_manifest
from .errors import ArmoryError
from .registry import Registry
from .policy import Policy
from .jobs import Jobs
from .sandbox import Sandbox, SDK_DECLARATIONS
from .storage import Store


class Service:
    def __init__(self, arsenal: Path, *, data_dir: Path | None = None, strict: bool = False):
        self.arsenal = arsenal
        self.registry = Registry(arsenal, strict=strict)
        state_root = data_dir if data_dir is not None else (arsenal / "armory" / ".data")
        self.store = Store(state_root)
        self.policy = Policy(self.store)
        self.jobs = Jobs(self.store, self.policy, self.registry, state_root / "workspaces")
        self.sandbox = Sandbox()

    def bindings(self, owner: str) -> dict:
        return {
            "catalog.search": lambda data: self.registry.search(**data),
            "catalog.get": lambda data: self.registry.project(data["project"]).model_dump(mode="json", exclude={"path"}),
            "catalog.manifest": lambda data: docs_manifest.manifest(self.registry),
            "docs.get": lambda data: self.registry.read_doc(**data),
            "capabilities.call": lambda data: self.jobs.submit(owner, data["capability"], data["args"]),
            "jobs.get": lambda data: self.jobs.get(owner, data["job_id"]),
            "artifacts.read": lambda data: {
                "job_id": data["job_id"],
                "error": "No structured result file was produced; retrieve bounded job results via jobs.get.",
            },
        }

    async def execute(self, owner: str, code: str, sdk: bool = False) -> dict:
        run = await asyncio.to_thread(self.sandbox.run, code, self.bindings(owner))
        run["sdk_declarations"] = SDK_DECLARATIONS if sdk else None
        if not sdk:
            run.pop("sdk_declarations", None)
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
