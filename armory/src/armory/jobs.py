"""Durable capability jobs with bounded concurrency and event-driven wait."""
from __future__ import annotations

from collections.abc import Callable
import hashlib
import json
import os
from pathlib import Path
import re
import stat
import threading
from typing import Any

import jsonschema

from .adapters import AdapterCallable, AdapterRegistry, build_default_adapters
from .errors import ArmoryError
from .platform_safe import terminate_process_tree
from .policy import Policy
from .registry import Registry
from .scheduler import BoundedTaskScheduler
from .storage import Store

_ARTIFACT_NAME_RE = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$")
MAX_ARTIFACT_FILE_BYTES = 10_000_000
DEFAULT_TOOL_RESULT_CHARS = 65536


def _validate_int(value: Any, name: str, minimum: int, maximum: int) -> int:
    if isinstance(value, bool) or not isinstance(value, int):
        raise ArmoryError(f"{name} must be an integer")
    if not minimum <= value <= maximum:
        raise ArmoryError(f"{name} must be between {minimum} and {maximum}")
    return value


class Jobs:
    def __init__(
        self,
        store: Store,
        policy: Policy,
        registry: Registry,
        workspace: Path,
        *,
        max_workers: int = 2,
        max_queue: int = 64,
        principal_limit: int = 2,
        process_workers: bool = False,
    ):
        self.store = store
        self.policy = policy
        self.registry = registry
        self.workspace = workspace
        self.process_workers = process_workers
        self.workspace.mkdir(parents=True, exist_ok=True, mode=0o700)
        self._lock = threading.RLock()
        self.running: dict[str, Any] = {}
        self._active_processes: dict[str, object] = {}
        self._lane_local = threading.local()
        self._lane_workers: dict[int, Any] = {}
        self.scheduler = BoundedTaskScheduler(
            lanes=max_workers,
            max_queue=max_queue,
            principal_limit=principal_limit,
        )
        self.adapters: AdapterRegistry = build_default_adapters(registry.arsenal, registry=registry)
        self._builtin_adapters: frozenset[str] = frozenset(self.adapters.keys())

    @staticmethod
    def _identity_parts(owner: str) -> tuple[str | None, str | None]:
        if not isinstance(owner, str):
            return None, None
        if owner.startswith("ws:") and "|principal:" in owner:
            workspace, principal = owner[3:].split("|principal:", 1)
            return workspace or None, principal or None
        if owner.startswith("principal:"):
            return None, owner[len("principal:") :] or None
        return None, None

    def register_adapter(self, adapter_id: str, adapter: AdapterCallable) -> None:
        self.adapters.register(adapter_id, adapter)

    def _evict(self, job_id: str) -> None:
        with self._lock:
            self.running.pop(job_id, None)

    @staticmethod
    def _cleanup_empty_workspace(workspace: Path) -> None:
        try:
            if workspace.exists() and not any(workspace.iterdir()):
                workspace.rmdir()
        except OSError:
            pass

    def submit(
        self,
        owner: str,
        capability_id: str,
        arguments: dict,
        *,
        idempotency_key: str | None = None,
        partition_id: str = "0",
        wait: bool = False,
        timeout: float | None = None,
        principal: str | None = None,
    ) -> dict:
        capability = self.registry.capability(capability_id)
        if not isinstance(arguments, dict):
            raise ArmoryError("Capability arguments must be a JSON object")
        if idempotency_key is not None:
            if not isinstance(idempotency_key, str) or not 1 <= len(idempotency_key) <= 128:
                raise ArmoryError("idempotency_key must be a string of 1 to 128 characters")
        try:
            jsonschema.Draft202012Validator(capability.input_schema).validate(arguments)
        except jsonschema.ValidationError as exc:
            raise ArmoryError(f"Invalid capability arguments: {exc.message}") from exc
        workspace_id, principal_id = self._identity_parts(owner)
        self.policy.authorize(
            capability,
            arguments,
            principal=principal_id,
            workspace=workspace_id,
        )
        if not self.scheduler.can_accept():
            raise ArmoryError("Job scheduler queue is full; no job was created")
        safe_arguments = {key: value for key, value in arguments.items() if key != "authorization"}
        job, created = self.store.create_with_status(
            owner,
            capability_id,
            safe_arguments,
            idempotency_key=idempotency_key,
            partition_id=partition_id,
        )
        if not created:
            if wait:
                return self.store.wait(job, owner, timeout=timeout)
            return {
                "job_id": job,
                "status": "deduplicated",
                "get": {"capability": "jobs.get", "arguments": {"job_id": job}},
            }
        job_workspace = self.workspace / job
        job_workspace.mkdir(mode=0o700, exist_ok=True)
        try:
            future = self.scheduler.submit(
                job,
                principal or owner,
                self._run,
                owner,
                job,
                capability_id,
                arguments,
                job_workspace,
                cancel_hook=lambda jid=job: self._cancel_running_task(jid),
            )
        except ArmoryError:
            # Admission can race only in a multi-submitter process; clean up
            # the just-created durable record and preserve the overload error.
            self.store.finish(job, "failed", error="Job scheduler queue is full")
            self._cleanup_empty_workspace(job_workspace)
            raise
        with self._lock:
            self.running[job] = future
        self.store.audit(owner, "job.submitted", {"job": job, "capability": capability_id})
        if wait:
            return self.store.wait(job, owner, timeout=timeout)
        return {"job_id": job, "status": "queued", "get": {"capability": "jobs.get", "arguments": {"job_id": job}}}

    def _cancel_running_task(self, job_id: str) -> None:
        with self._lock:
            process = self._active_processes.get(job_id)
        if process is not None:
            terminate_process_tree(process)  # type: ignore[arg-type]

    def _write_result_artifact(self, job_id: str, workspace: Path, result: dict[str, Any]) -> dict[str, Any]:
        artifact_path = workspace / "result.json"
        if artifact_path.is_symlink():
            raise ArmoryError("Result artifact cannot be a symlink")
        payload_bytes = (json.dumps(result, indent=2, sort_keys=True, allow_nan=False) + "\n").encode("utf-8")
        if len(payload_bytes) > MAX_ARTIFACT_FILE_BYTES:
            raise ArmoryError("Result artifact exceeds maximum size")
        flags = os.O_WRONLY | os.O_CREAT | os.O_TRUNC | getattr(os, "O_NOFOLLOW", 0)
        fd = os.open(artifact_path, flags, 0o600)
        with os.fdopen(fd, "wb") as handle:
            handle.write(payload_bytes)
        digest = hashlib.sha256(payload_bytes).hexdigest()
        self.store.record_artifact(job_id, "result.json", artifact_path.name, len(payload_bytes), digest)
        self.store.record_event(
            job_id,
            "artifact_written",
            {"name": "result.json", "size_bytes": len(payload_bytes), "sha256": digest},
        )
        return {"name": "result.json", "size_bytes": len(payload_bytes), "sha256": digest}

    def _execute_with_timeout(self, adapter: AdapterCallable, arguments: dict, workspace: Path, timeout: int) -> dict:
        # Custom adapters registered by embedders remain in-process.  Built-in
        # adapters use the killable private worker path below.
        result_holder: dict[str, Any] = {}

        def invoke() -> None:
            try:
                result_holder["value"] = adapter(arguments, workspace)
            except BaseException as exc:  # surfaced below
                result_holder["error"] = exc

        thread = threading.Thread(target=invoke, name="armory-adapter", daemon=True)
        thread.start()
        thread.join(timeout)
        if thread.is_alive():
            raise ArmoryError(f"Job exceeded capability max_timeout ({timeout}s)")
        if "error" in result_holder:
            raise result_holder["error"]
        return result_holder["value"]

    def _execute_builtin_worker(
        self,
        adapter_id: str,
        arguments: dict,
        workspace: Path,
        timeout: int,
        *,
        job_id: str | None = None,
    ) -> dict:
        """Execute one reviewed built-in adapter in a private, killable child."""
        import json
        import subprocess
        import threading

        from .platform_safe import attach_worker_job, new_process_group_kwargs
        from .workers import (
            private_worker_command,
            private_worker_environment,
            private_worker_handshake,
        )

        import sys

        lane_id = threading.get_ident()
        process = getattr(self._lane_local, "process", None)
        job_object = getattr(self._lane_local, "job_object", None)
        if process is None or process.poll() is not None:
            handshake = private_worker_handshake()
            frozen = bool(getattr(sys, "frozen", False))
            command = private_worker_command("adapter", handshake)
            process = subprocess.Popen(
                command,
                stdin=subprocess.PIPE,
                stdout=subprocess.PIPE,
                stderr=subprocess.DEVNULL,
                text=True,
                env=private_worker_environment(frozen=frozen),
                **new_process_group_kwargs(),
            )
            job_object = attach_worker_job(process)
            self._lane_local.process = process
            self._lane_local.job_object = job_object
            with self._lock:
                self._lane_workers[lane_id] = (process, job_object)
        if job_id is not None:
            with self._lock:
                self._active_processes[job_id] = process
        expired = {"value": False}

        def expire() -> None:
            expired["value"] = True
            terminate_process_tree(process)

        timer = threading.Timer(timeout, expire)
        timer.start()
        payload = json.dumps(
            {
                "op": "execute",
                "adapter": adapter_id,
                "inputs": arguments,
                "workspace": str(workspace),
                "arsenal": str(self.registry.arsenal),
            },
            separators=(",", ":"),
        )
        keep_worker = False
        try:
            assert process.stdin is not None and process.stdout is not None
            process.stdin.write(payload + "\n")
            process.stdin.flush()
            line = process.stdout.readline(MAX_ARTIFACT_FILE_BYTES + 1)
            if not line:
                if expired["value"]:
                    raise ArmoryError(f"Job exceeded capability max_timeout ({timeout}s)")
                raise ArmoryError("Adapter worker exited without a result")
            if len(line) > MAX_ARTIFACT_FILE_BYTES:
                raise ArmoryError("Adapter worker result exceeded bounded size")
            response = json.loads(line)
            if not isinstance(response, dict):
                raise ArmoryError("Malformed adapter worker result")
            keep_worker = not expired["value"]
            if not response.get("ok"):
                raise ArmoryError(str(response.get("error", "Adapter execution failed"))[:3000])
            return response.get("result", {})
        except ArmoryError:
            raise
        except (BrokenPipeError, OSError) as exc:
            if expired["value"]:
                raise ArmoryError(f"Job exceeded capability max_timeout ({timeout}s)") from exc
            raise ArmoryError("Adapter worker transport failed") from exc
        finally:
            timer.cancel()
            if job_id is not None:
                with self._lock:
                    self._active_processes.pop(job_id, None)
            if not keep_worker:
                terminate_process_tree(process)
                if getattr(self._lane_local, "process", None) is process:
                    self._lane_local.process = None
                    self._lane_local.job_object = None
                if job_object is not None:
                    job_object.close()
                with self._lock:
                    self._lane_workers.pop(lane_id, None)
                if process.stdin is not None:
                    try:
                        process.stdin.close()
                    except OSError:
                        pass
                if process.stdout is not None:
                    try:
                        process.stdout.close()
                    except OSError:
                        pass
                try:
                    process.wait(timeout=2)
                except subprocess.TimeoutExpired:
                    terminate_process_tree(process)

    def _run(self, owner: str, job: str, capability_id: str, arguments: dict, workspace: Path) -> None:
        try:
            if not self.store.claim(job, owner):
                if self.store.is_cancel_requested(job):
                    if self.store.finish(job, "cancelled", error="Cancelled by owning session"):
                        self.store.audit(owner, "job.completed", {"job": job, "status": "cancelled"})
                return
            capability = self.registry.capability(capability_id)
            adapter = self.adapters[capability.adapter]
            if self.process_workers and capability.adapter in self._builtin_adapters:
                result = self._execute_builtin_worker(
                    capability.adapter,
                    arguments,
                    workspace,
                    capability.max_timeout,
                    job_id=job,
                )
            else:
                result = self._execute_with_timeout(adapter, arguments, workspace, capability.max_timeout)
            if self.store.is_cancel_requested(job):
                self.store.finish(job, "cancelled", error="Cancelled by owning session")
                status = "cancelled"
            else:
                artifact_meta = self._write_result_artifact(job, workspace, result)
                inline_result = result
                encoded = json.dumps(result, allow_nan=False).encode("utf-8")
                if len(encoded) > DEFAULT_TOOL_RESULT_CHARS:
                    inline_result = {
                        "truncated": True,
                        "artifact": artifact_meta,
                    }
                self.store.finish(job, "succeeded", result=inline_result)
                status = "succeeded"
            self.store.audit(owner, "job.completed", {"job": job, "status": status})
        except Exception as exc:
            if self.store.is_cancel_requested(job):
                self.store.finish(job, "cancelled", error="Cancelled by owning session")
                self.store.audit(owner, "job.completed", {"job": job, "status": "cancelled"})
            else:
                self.store.finish(
                    job,
                    "failed",
                    error=str(exc)
                    if isinstance(exc, ArmoryError)
                    else "Adapter execution failed; see service diagnostics",
                )
                self.store.audit(owner, "job.failed", {"job": job})
        finally:
            self._evict(job)
            self._cleanup_empty_workspace(workspace)

    def cancel(self, owner: str, job_id: str) -> dict:
        if not isinstance(job_id, str) or len(job_id) != 32:
            raise ArmoryError("Invalid job ID")
        was_queued = self.scheduler.is_queued(job_id)
        current = self.store.get(job_id, owner)
        if current["status"] not in {"queued", "running"}:
            return {"job_id": job_id, "status": "not_cancellable"}
        if not self.store.request_cancel(job_id, owner):
            self.store.get(job_id, owner)
            return {"job_id": job_id, "status": "not_cancellable"}
        removed = self.scheduler.cancel(job_id)
        with self._lock:
            future = self.running.get(job_id)
            if future is not None and future.done():
                self._evict(job_id)
        if was_queued and removed:
            if self.store.finish(job_id, "cancelled", error="Cancelled by owning session"):
                self.store.audit(owner, "job.completed", {"job": job_id, "status": "cancelled"})
            self._cleanup_empty_workspace(self.workspace / job_id)
            return {"job_id": job_id, "status": "cancelled"}
        return {"job_id": job_id, "status": "cancel_requested"}

    def wait(self, owner: str, job_id: str, timeout: float | None = None) -> dict[str, Any]:
        if not isinstance(job_id, str) or len(job_id) != 32:
            raise ArmoryError("Invalid job ID")
        record = self.store.wait(job_id, owner, timeout=timeout)
        record["artifacts"] = self._scan_artifacts(job_id)
        return record

    def list_artifacts(self, owner: str, job_id: str) -> list[dict[str, Any]]:
        if not isinstance(job_id, str) or len(job_id) != 32:
            raise ArmoryError("Invalid job ID")
        self.store.get(job_id, owner)
        return self._scan_artifacts(job_id)

    def _scan_artifacts(self, job_id: str) -> list[dict[str, Any]]:
        stored = self.store.list_artifact_metadata(job_id)
        if stored:
            return [
                {
                    "name": entry["name"],
                    "size_bytes": entry["size_bytes"],
                    "sha256": entry["sha256"],
                }
                for entry in stored
            ]
        job_dir = self.workspace / job_id
        if not job_dir.is_dir() or job_dir.is_symlink():
            return []
        nofollow = getattr(os, "O_NOFOLLOW", 0)
        manifest: list[dict[str, Any]] = []
        for entry in sorted(job_dir.iterdir(), key=lambda p: p.name):
            if entry.is_symlink() or not entry.is_file():
                continue
            if not _ARTIFACT_NAME_RE.fullmatch(entry.name) or ".." in entry.name:
                continue
            try:
                fd = os.open(entry, os.O_RDONLY | nofollow)
            except OSError:
                continue
            try:
                st = os.fstat(fd)
                if not stat.S_ISREG(st.st_mode) or st.st_size > MAX_ARTIFACT_FILE_BYTES:
                    continue
                hasher = hashlib.sha256()
                with os.fdopen(fd, "rb") as handle:
                    fd = -1
                    while chunk := handle.read(65536):
                        hasher.update(chunk)
                manifest.append(
                    {
                        "name": entry.name,
                        "size_bytes": st.st_size,
                        "sha256": hasher.hexdigest(),
                    }
                )
            except OSError:
                continue
            finally:
                if fd != -1:
                    os.close(fd)
        return manifest

    def get(self, owner: str, job_id: str) -> dict[str, Any]:
        if not isinstance(job_id, str) or len(job_id) != 32:
            raise ArmoryError("Invalid job ID")
        record = self.store.get(job_id, owner)
        record["artifacts"] = self._scan_artifacts(job_id)
        return record

    def read_artifact(
        self,
        owner: str,
        job_id: str,
        name: str = "result.json",
        offset: int = 0,
        length: int = 65536,
    ) -> dict[str, Any]:
        # Enforce strict session ownership and valid 32-char job ID via Store.get().
        self.store.get(job_id, owner)
        if not isinstance(name, str) or not _ARTIFACT_NAME_RE.fullmatch(name) or ".." in name:
            raise ArmoryError("Invalid artifact name")
        offset = _validate_int(offset, "offset", 0, 1_000_000)
        length = _validate_int(length, "length", 1, 100_000)

        job_dir = (self.workspace / job_id).resolve()
        raw_path = self.workspace / job_id / name
        if not job_dir.is_dir():
            raise ArmoryError(f"No artifacts available for job {job_id}")
        if raw_path.is_symlink():
            raise ArmoryError("Artifact cannot be a symlink")

        nofollow = getattr(os, "O_NOFOLLOW", 0)
        try:
            fd = os.open(raw_path, os.O_RDONLY | nofollow)
        except FileNotFoundError as exc:
            raise ArmoryError(f"Artifact not found for job {job_id}: {name}") from exc
        except OSError as exc:
            raise ArmoryError("Artifact cannot be safely read") from exc

        try:
            st = os.fstat(fd)
            if not stat.S_ISREG(st.st_mode):
                raise ArmoryError("Artifact must be a regular file")
            if st.st_size > MAX_ARTIFACT_FILE_BYTES:
                raise ArmoryError("Artifact exceeds maximum readable size")
            resolved = raw_path.resolve()
            resolved.relative_to(job_dir)
            with os.fdopen(fd, "r", encoding="utf-8", errors="replace") as handle:
                fd = -1
                data = handle.read(MAX_ARTIFACT_FILE_BYTES)
        except ArmoryError:
            raise
        except (OSError, ValueError) as exc:
            raise ArmoryError("Artifact cannot be safely read") from exc
        finally:
            if fd != -1:
                os.close(fd)

        chunk = data[offset : offset + length]
        return {
            "job_id": job_id,
            "name": name,
            "offset": offset,
            "length": len(chunk),
            "total_characters": len(data),
            "truncated": (offset + len(chunk)) < len(data),
            "content": chunk,
        }

    def close(self) -> None:
        from .platform_safe import close_process_pipes

        with self._lock:
            job_ids = list(self.running.keys())
            lane_pairs = list(self._lane_workers.values())
            active = list(self._active_processes.values())
        for job_id in job_ids:
            self.scheduler.cancel(job_id)
        for process, job_object in lane_pairs:
            terminate_process_tree(process)
            close_process_pipes(process)
            if job_object is not None:
                job_object.close()
        for process in active:
            terminate_process_tree(process)  # type: ignore[arg-type]
            close_process_pipes(process)  # type: ignore[arg-type]
        self.scheduler.close(wait=True, timeout=2.0)
        with self._lock:
            remaining = list(self._lane_workers.values()) + list(self._active_processes.values())
            self._lane_workers.clear()
            self._active_processes.clear()
        for item in remaining:
            if isinstance(item, tuple):
                process, job_object = item
                terminate_process_tree(process)
                close_process_pipes(process)
                if job_object is not None:
                    job_object.close()
            else:
                terminate_process_tree(item)  # type: ignore[arg-type]
                close_process_pipes(item)  # type: ignore[arg-type]
