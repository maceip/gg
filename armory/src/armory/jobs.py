"""Durable capability jobs executed through one policy-approved path."""
from __future__ import annotations
import json
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import jsonschema
from .adapters import AdapterCallable, AdapterRegistry, build_default_adapters
from .errors import ArmoryError
from .storage import Store
from .policy import Policy
from .registry import Registry


class Jobs:
    def __init__(self, store: Store, policy: Policy, registry: Registry, workspace: Path):
        self.store = store
        self.policy = policy
        self.registry = registry
        self.workspace = workspace
        self.workspace.mkdir(parents=True, exist_ok=True, mode=0o700)
        self.running: dict[str, object] = {}
        self.executor = ThreadPoolExecutor(max_workers=2, thread_name_prefix="armory-job")
        self.adapters: AdapterRegistry = build_default_adapters(registry.arsenal)

    def register_adapter(self, adapter_id: str, adapter: AdapterCallable) -> None:
        self.adapters.register(adapter_id, adapter)

    def submit(self, owner: str, capability_id: str, arguments: dict) -> dict:
        capability = self.registry.capability(capability_id)
        if not isinstance(arguments, dict):
            raise ArmoryError("Capability arguments must be a JSON object")
        try:
            jsonschema.Draft202012Validator(capability.input_schema).validate(arguments)
        except jsonschema.ValidationError as exc:
            raise ArmoryError(f"Invalid capability arguments: {exc.message}") from exc
        self.policy.authorize(capability, arguments)
        safe_arguments = {key: value for key, value in arguments.items() if key != "authorization"}
        job = self.store.create(owner, capability_id, safe_arguments)
        job_workspace = self.workspace / job
        job_workspace.mkdir(mode=0o700)
        future = self.executor.submit(self._run, owner, job, capability_id, arguments, job_workspace)
        self.running[job] = future
        self.store.audit(owner, "job.submitted", {"job": job, "capability": capability_id})
        return {"job_id": job, "status": "queued", "get": {"capability": "jobs.get", "arguments": {"job_id": job}}}

    def _run(self, owner: str, job: str, capability_id: str, arguments: dict, workspace: Path) -> None:
        if not self.store.claim(job, owner):
            return
        try:
            result = self.adapters[self.registry.capability(capability_id).adapter](arguments, workspace)
            if self.store.is_cancel_requested(job):
                self.store.finish(job, "cancelled", error="Cancelled by owning session")
                status = "cancelled"
            else:
                self.store.finish(job, "succeeded", result=result)
                status = "succeeded"
            self.store.audit(owner, "job.completed", {"job": job, "status": status})
        except Exception as exc:
            self.store.finish(job, "failed", error=str(exc) if isinstance(exc, ArmoryError) else "Adapter execution failed; see service diagnostics")
            self.store.audit(owner, "job.failed", {"job": job})
        finally:
            if workspace.exists() and not any(workspace.iterdir()):
                workspace.rmdir()

    def cancel(self, owner: str, job_id: str) -> dict:
        if not self.store.request_cancel(job_id, owner):
            self.store.get(job_id, owner)
            return {"job_id": job_id, "status": "not_cancellable"}
        future = self.running.get(job_id)
        if future is not None:
            future.cancel()
        return {"job_id": job_id, "status": "cancel_requested"}

    def get(self, owner: str, job_id: str) -> dict:
        if not isinstance(job_id, str) or len(job_id) != 32:
            raise ArmoryError("Invalid job ID")
        return self.store.get(job_id, owner)

    def close(self) -> None:
        for future in list(self.running.values()):
            future.cancel()
        self.executor.shutdown(wait=True)
