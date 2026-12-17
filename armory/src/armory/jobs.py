"""One policy path for sandbox calls and ordinary MCP capabilities."""
from __future__ import annotations
import asyncio, shutil
from pathlib import Path
import jsonschema
from .adapters import ArgusManifestValidator, LocalSignatureSearch, NucleiWeb
from .errors import ArmoryError
from .storage import Store
from .policy import Policy
from .registry import Registry


class Jobs:
    def __init__(self, store: Store, policy: Policy, registry: Registry, workspace: Path):
        self.store=store; self.policy=policy; self.registry=registry
        self.workspace=workspace; self.running={}
        self.adapters={"offline_manifest":ArgusManifestValidator(),"local_signatures":LocalSignatureSearch(),"nuclei_web":NucleiWeb(registry.arsenal)}

    def submit(self, owner: str, capability_id: str, arguments: dict) -> dict:
        capability=self.registry.capability(capability_id)
        if not isinstance(arguments,dict):
            raise ArmoryError("Capability arguments must be a JSON object")
        try: jsonschema.Draft202012Validator(capability.input_schema).validate(arguments)
        except jsonschema.ValidationError as exc: raise ArmoryError(f"Invalid capability arguments: {exc.message}") from exc
        self.policy.authorize(capability,arguments)
        safe_arguments={key:value for key,value in arguments.items() if key!="authorization"}
        job=self.store.create(owner,capability_id,safe_arguments)
        # Copy required receipt privately; durable audit does not contain bearer authorization tokens.
        self.workspace.joinpath(job).mkdir(mode=0o700)
        task=asyncio.create_task(self._run(owner,job,capability_id,arguments),name=f"armory:{job}")
        self.running[job]=task
        task.add_done_callback(lambda _: self.running.pop(job,None))
        self.store.audit(owner,"job.submitted",{"job":job,"capability":capability_id})
        return {"job_id":job,"status":"queued","get":{"capability":"jobs.get","arguments":{"job_id":job}}}

    async def _run(self, owner: str, job: str, capability_id: str, arguments: dict) -> None:
        if not self.store.claim(job,owner): return
        capability=self.registry.capability(capability_id)
        workspace=self.workspace/job
        try:
            result=await asyncio.to_thread(self.adapters[capability.adapter],arguments,workspace)
            if self.store.is_cancel_requested(job): self.store.finish(job,"cancelled",error="Cancelled by owning session")
            else: self.store.finish(job,"succeeded",result=result)
            self.store.audit(owner,"job.completed",{"job":job,"status":self.store.get(job,owner)["status"]})
        except Exception as exc:
            self.store.finish(job,"failed",error=str(exc) if isinstance(exc,ArmoryError) else "Adapter execution failed; see service diagnostics")
        finally:
            # Only Armory's per-job empty workspace is removed, not caller-owned artifacts.
            if not list(workspace.iterdir()): workspace.rmdir()

    def cancel(self, owner: str, job_id: str) -> dict:
        task=self.running.get(job_id)
        if not self.store.request_cancel(job_id,owner):
            self.store.get(job_id,owner)
            return {"job_id":job_id,"status":"not_cancellable"}
        # Offline adapters finish quickly. Cancellation is cooperative at the supervisor.
        if task: task.cancel()
        return {"job_id":job_id,"status":"cancel_requested"}

    def get(self, owner: str, job_id: str) -> dict:
        if not isinstance(job_id,str) or len(job_id)!=32: raise ArmoryError("Invalid job ID")
        return self.store.get(job_id,owner)

    async def close(self) -> None:
        for task in list(self.running.values()): task.cancel()
        if self.running: await asyncio.gather(*list(self.running.values()),return_exceptions=True)
