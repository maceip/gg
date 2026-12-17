"""Shared service: transport and guest code call this same dispatch boundary."""
from __future__ import annotations
import asyncio
from pathlib import Path
from .errors import ArmoryError
from .registry import Registry
from .policy import Policy
from .jobs import Jobs
from .sandbox import Sandbox, SDK_DECLARATIONS
from .storage import Store


class Service:
    def __init__(self, arsenal: Path):
        self.arsenal=arsenal
        self.registry=Registry(arsenal)
        self.store=Store(arsenal/"armory"/".data")
        self.jobs=Jobs(self.store,Policy(self.store),self.registry,arsenal/"armory"/".data"/"workspaces")
        self.jobs.store=self.store
        self.policy=Policy(self.store)
        self.jobs.policy=self.policy
        self.sandbox=Sandbox()

    def bindings(self, owner: str) -> dict:
        return {"catalog.search": lambda d:self.registry.search(**d),
                "catalog.get": lambda d:self.registry.project(d["project"]).model_dump(mode="json"),
                "docs.get": lambda d:self.registry.read_doc(**d),
                "capabilities.call": lambda d:self.jobs.submit(owner,d["capability"],d["args"]),
                "jobs.get": lambda d:self.jobs.get(owner,d["job_id"]),
                "artifacts.read": lambda d:{"job_id":d["job_id"],"error":"No structured result file was produced; retrieve bounded job results via jobs.get."}}

    async def execute(self, owner: str, code: str, sdk: bool=False) -> dict:
        run=await asyncio.to_thread(self.sandbox.run,code,self.bindings(owner))
        run["sdk_declarations"]=SDK_DECLARATIONS if sdk else None
        if not sdk: del run["sdk_declarations"]
        self.store.audit(owner,"code.executed",{"ok":run["ok"],"operations":run["operations"]})
        return run

    def plan(self, objective: str) -> dict:
        lower=objective.lower()
        return {"objective":objective,
          "available_offline":[{"capability":c.id,"purpose":c.description} for c in self.registry.capabilities.values() if c.risk=="offline"],
          "next_recon_step":["Request armory engage for the exact authorized HTTP(S) target when scoped Nuclei isolation is provisioned."] if any(term in lower for term in ("recon","scan","http","web")) else [],
          "foothold":"No autonomous foothold or C2 tasking is enabled. Reviewed authenticated controller adapters are required.",
          "authority":"Only work on targets you own or have explicit permission to test. Agent recommendations are not operator authorization."}

    async def close(self): await self.jobs.close(); self.store.close()
