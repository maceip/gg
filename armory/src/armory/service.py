"""Shared service boundary for transports, Code Mode, and durable jobs."""
from __future__ import annotations

import asyncio
from contextlib import asynccontextmanager
from pathlib import Path
import threading
from typing import Any

import tempfile

from . import docs_manifest
from .errors import ArmoryError
from .jobs import Jobs
from .policy import Policy
from .registry import Registry
from .scheduler import AdmissionManager, ScaleProfile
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
        arsenal: Path | None = None,
        *,
        data_dir: Path | None = None,
        strict: bool = False,
        max_concurrent_executions: int = 4,
        lazy: bool = False,
        profile: str = "development",
        admission: AdmissionManager | None = None,
        scale_profile: str | None = None,
        arsenal_loader: Any = None,
        cleanup_state_root: bool = False,
    ):
        self._arsenal_loader = arsenal_loader
        self._arsenal: Path | None = None if arsenal_loader is not None else arsenal
        self.profile = profile
        self.lazy = lazy
        self._strict = strict
        self._cleanup_state_root = cleanup_state_root
        self.scale_profile = ScaleProfile.from_name(scale_profile)
        self._registry: Registry | None = None if lazy else Registry(
            self._require_arsenal(), strict=strict
        )
        self._job_futures: dict[str, list[tuple[asyncio.AbstractEventLoop, asyncio.Future]]] = {}
        self._job_waiters_lock = threading.RLock()
        self._state_root: Path | None = (
            data_dir
            if data_dir is not None
            else (None if lazy and profile == "jetski" else self._require_arsenal() / "armory" / ".data")
        )
        self._lazy_lock = threading.RLock()
        self.admission = admission or AdmissionManager.from_profile(self.scale_profile)
        self._store: Store | None = None
        self._policy: Policy | None = None
        self._jobs: Jobs | None = None
        self.sandbox = Sandbox()
        self._exec_semaphore = asyncio.Semaphore(max(1, max_concurrent_executions))
        self._activity_lock = threading.Lock()
        self._active_requests = 0
        self._request_count = 0
        self._activity_callback: Any = None
        if not lazy:
            self._activate_state()

    def _require_arsenal(self) -> Path:
        if self._arsenal is None:
            if self._arsenal_loader is None:
                raise ArmoryError("Armory resource root is not available")
            self._arsenal = Path(self._arsenal_loader()).resolve()
        return self._arsenal

    def set_arsenal_loader(self, loader: Any) -> None:
        with self._lazy_lock:
            if self._registry is None:
                self._arsenal_loader = loader

    @property
    def arsenal(self) -> Path:
        return self._require_arsenal()

    @property
    def registry(self) -> Registry:
        if self._registry is None:
            self._registry = Registry(self._require_arsenal(), strict=self._strict)
        return self._registry

    @property
    def state_root(self) -> Path:
        if self._state_root is None:
            return self._resolve_state_root()
        return self._state_root

    def _resolve_state_root(self) -> Path:
        with self._lazy_lock:
            if self._state_root is None:
                self._state_root = Path(tempfile.mkdtemp(prefix="armory-jetski-"))
                self._cleanup_state_root = True
            return self._state_root

    @property
    def store(self) -> Store:
        if self._store is None:
            self._activate_state()
        assert self._store is not None
        return self._store

    @property
    def policy(self) -> Policy:
        return self._activate_state()[0]

    @property
    def jobs(self) -> Jobs:
        return self._activate_state()[1]

    @property
    def state_initialized(self) -> bool:
        return self._store is not None

    @staticmethod
    def identity_parts(owner: str) -> tuple[str | None, str | None]:
        if not isinstance(owner, str):
            return None, None
        if owner.startswith("ws:") and "|principal:" in owner:
            workspace, principal = owner[3:].split("|principal:", 1)
            return workspace or None, principal or None
        if owner.startswith("principal:"):
            return None, owner[len("principal:") :] or None
        return None, None

    def _notify_job_state(self, job_id: str, _event: str) -> None:
        with self._job_waiters_lock:
            waiters = list(self._job_futures.get(job_id, ()))
        for loop, future in waiters:
            def wake(fut: asyncio.Future = future) -> None:
                if not fut.done():
                    try:
                        fut.set_result(True)
                    except RuntimeError:
                        pass

            try:
                loop.call_soon_threadsafe(wake)
            except RuntimeError:
                continue

    async def wait_for_job(
        self,
        owner: str,
        job_id: str,
        *,
        timeout: float | None = None,
        on_state: Any = None,
    ) -> dict[str, Any]:
        jobs = self.jobs
        loop = asyncio.get_running_loop()
        deadline = None if timeout is None else loop.time() + max(0.0, timeout)
        future: asyncio.Future = loop.create_future()
        entry = (loop, future)
        with self._job_waiters_lock:
            self._job_futures.setdefault(job_id, []).append(entry)
        try:
            while True:
                record = jobs.get(owner, job_id)
                if on_state is not None:
                    try:
                        maybe = on_state(record)
                        if asyncio.iscoroutine(maybe):
                            await maybe
                    except Exception:
                        pass
                if record["status"] in {"succeeded", "failed", "cancelled"}:
                    return record
                if future.done():
                    old_entry = entry
                    future = loop.create_future()
                    entry = (loop, future)
                    with self._job_waiters_lock:
                        entries = self._job_futures.setdefault(job_id, [])
                        entries[:] = [(lp, fut) for lp, fut in entries if (lp, fut) != old_entry]
                        entries.append(entry)
                if deadline is None:
                    await future
                else:
                    remaining = deadline - loop.time()
                    if remaining <= 0:
                        return jobs.get(owner, job_id)
                    await asyncio.wait_for(asyncio.shield(future), timeout=remaining)
        except asyncio.TimeoutError:
            return jobs.get(owner, job_id)
        except asyncio.CancelledError:
            try:
                jobs.cancel(owner, job_id)
            except Exception:
                pass
            raise
        finally:
            with self._job_waiters_lock:
                entries = self._job_futures.get(job_id)
                if entries is not None:
                    entries[:] = [(lp, fut) for lp, fut in entries if (lp, fut) != entry]
                    if not entries:
                        self._job_futures.pop(job_id, None)

    def _activate_state(self) -> tuple[Policy, Jobs]:
        with self._lazy_lock:
            if self._store is None:
                state_root = self._resolve_state_root()
                self._store = Store(state_root)
                self._store.add_listener(self._notify_job_state)
                self._policy = Policy(self._store)
                self._jobs = Jobs(
                    self._store,
                    self._policy,
                    self.registry,
                    state_root / "workspaces",
                    process_workers=self.profile == "jetski",
                    max_workers=self.scale_profile.adapter_lanes,
                    max_queue=self.scale_profile.job_queue,
                    principal_limit=self.scale_profile.principal_heavy_limit,
                )
            assert self._policy is not None and self._jobs is not None
            return self._policy, self._jobs

    def set_activity_callback(self, callback: Any) -> None:
        with self._activity_lock:
            self._activity_callback = callback

    def begin_activity(self) -> None:
        with self._activity_lock:
            self._active_requests += 1
            self._request_count += 1
        self._notify_activity()

    def end_activity(self) -> None:
        with self._activity_lock:
            self._active_requests = max(0, self._active_requests - 1)
        self._notify_activity()

    def activity_snapshot(self) -> tuple[int, int]:
        with self._activity_lock:
            return self._active_requests, self._request_count

    def _notify_activity(self) -> None:
        with self._activity_lock:
            callback = self._activity_callback
            active, total = self._active_requests, self._request_count
        if callback is not None:
            try:
                callback(active, total)
            except Exception:
                pass

    @asynccontextmanager
    async def admit(self, owner: str, tool_name: str):
        lane = self.admission.classify(tool_name)
        async with self.admission.gate(lane).slot(owner):
            yield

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

        def capabilities_describe(data: Any) -> dict[str, Any]:
            payload = _require_mapping(data, "capabilities.describe", frozenset({"capability"}))
            capability = _require_key(payload, "capability", "capabilities.describe")
            if not isinstance(capability, str):
                raise ArmoryError("capabilities.describe 'capability' must be a string")
            return self.registry.capability_describe(capability)

        def skills_search(data: Any) -> dict[str, Any]:
            payload = _require_mapping(
                data,
                "skills.search",
                frozenset({"query", "risk", "project_id", "limit", "offset"}),
            )
            return self.registry.skill_search(
                query=payload.get("query", ""),
                risk=payload.get("risk", None),
                project_id=payload.get("project_id", None),
                limit=payload.get("limit", 50),
                offset=payload.get("offset", 0),
            )

        def capabilities_call(data: Any) -> dict[str, Any]:
            payload = _require_mapping(data, "capabilities.call", frozenset({"capability", "args"}))
            capability = _require_key(payload, "capability", "capabilities.call")
            args = _require_key(payload, "args", "capabilities.call")
            if not isinstance(capability, str):
                raise ArmoryError("capabilities.call 'capability' must be a string")
            return self.jobs.submit(owner, capability, args, principal=owner)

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
            "capabilities.describe": capabilities_describe,
            "capabilities.call": capabilities_call,
            "skills.search": skills_search,
            "jobs.get": jobs_get,
            "jobs.cancel": jobs_cancel,
            "artifacts.read": artifacts_read,
        }

    async def execute(self, owner: str, code: str, sdk: bool = False) -> dict:
        async with self._exec_semaphore:
            run = await asyncio.to_thread(self.sandbox.run, code, self.bindings(owner))
        if sdk:
            run["sdk_declarations"] = SDK_DECLARATIONS
        # Code Mode is an active operation; only here is it acceptable to
        # activate ephemeral state for its audit boundary.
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
        with self._job_waiters_lock:
            for entries in self._job_futures.values():
                for loop, future in entries:
                    def wake(fut: asyncio.Future = future) -> None:
                        if not fut.done():
                            try:
                                fut.set_result(True)
                            except RuntimeError:
                                pass

                    try:
                        loop.call_soon_threadsafe(wake)
                    except RuntimeError:
                        pass
            self._job_futures.clear()
        with self._lazy_lock:
            jobs = self._jobs
            store = self._store
        if jobs is not None:
            jobs.close()
        if store is not None:
            store.close()
        self.sandbox.close()
        if self._cleanup_state_root and self._state_root is not None:
            import shutil

            shutil.rmtree(self._state_root, ignore_errors=True)
