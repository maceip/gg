"""Durable capability jobs executed through one policy-approved path."""
from __future__ import annotations

from concurrent.futures import Future, ThreadPoolExecutor, TimeoutError as FuturesTimeoutError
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
from .policy import Policy
from .registry import Registry
from .storage import Store

_ARTIFACT_NAME_RE = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._-]{0,127}$")
MAX_ARTIFACT_FILE_BYTES = 10_000_000


def _validate_int(value: Any, name: str, minimum: int, maximum: int) -> int:
    if isinstance(value, bool) or not isinstance(value, int):
        raise ArmoryError(f"{name} must be an integer")
    if not minimum <= value <= maximum:
        raise ArmoryError(f"{name} must be between {minimum} and {maximum}")
    return value


class Jobs:
    def __init__(self, store: Store, policy: Policy, registry: Registry, workspace: Path):
        self.store = store
        self.policy = policy
        self.registry = registry
        self.workspace = workspace
        self.workspace.mkdir(parents=True, exist_ok=True, mode=0o700)
        self._lock = threading.RLock()
        self.running: dict[str, Future] = {}
        self.executor = ThreadPoolExecutor(max_workers=2, thread_name_prefix="armory-job")
        self.adapters: AdapterRegistry = build_default_adapters(registry.arsenal, registry=registry)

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
        with self._lock:
            future = self.executor.submit(self._run, owner, job, capability_id, arguments, job_workspace)
            self.running[job] = future
            future.add_done_callback(lambda _fut, jid=job: self._evict(jid))
        self.store.audit(owner, "job.submitted", {"job": job, "capability": capability_id})
        return {"job_id": job, "status": "queued", "get": {"capability": "jobs.get", "arguments": {"job_id": job}}}

    def _write_result_artifact(self, job_id: str, workspace: Path, result: dict[str, Any]) -> None:
        artifact_path = workspace / "result.json"
        payload_bytes = (json.dumps(result, indent=2, sort_keys=True, allow_nan=False) + "\n").encode("utf-8")
        flags = os.O_WRONLY | os.O_CREAT | os.O_TRUNC | getattr(os, "O_NOFOLLOW", 0)
        fd = os.open(artifact_path, flags, 0o600)
        with os.fdopen(fd, "wb") as handle:
            handle.write(payload_bytes)
        digest = hashlib.sha256(payload_bytes).hexdigest()
        self.store.record_event(
            job_id,
            "artifact_written",
            {"name": "result.json", "size_bytes": len(payload_bytes), "sha256": digest},
        )

    def _execute_with_timeout(self, adapter: AdapterCallable, arguments: dict, workspace: Path, timeout: int) -> dict:
        runner = ThreadPoolExecutor(max_workers=1, thread_name_prefix="armory-adapter")
        fut = runner.submit(adapter, arguments, workspace)
        try:
            result = fut.result(timeout=timeout)
        except FuturesTimeoutError as exc:
            fut.cancel()
            runner.shutdown(wait=False, cancel_futures=True)
            raise ArmoryError(f"Job exceeded capability max_timeout ({timeout}s)") from exc
        except Exception:
            runner.shutdown(wait=True)
            raise
        runner.shutdown(wait=True)
        return result

    def _run(self, owner: str, job: str, capability_id: str, arguments: dict, workspace: Path) -> None:
        try:
            if not self.store.claim(job, owner):
                if self.store.is_cancel_requested(job):
                    if self.store.finish(job, "cancelled", error="Cancelled by owning session"):
                        self.store.audit(owner, "job.completed", {"job": job, "status": "cancelled"})
                return
            capability = self.registry.capability(capability_id)
            adapter = self.adapters[capability.adapter]
            result = self._execute_with_timeout(adapter, arguments, workspace, capability.max_timeout)
            if self.store.is_cancel_requested(job):
                self.store.finish(job, "cancelled", error="Cancelled by owning session")
                status = "cancelled"
            else:
                self._write_result_artifact(job, workspace, result)
                self.store.finish(job, "succeeded", result=result)
                status = "succeeded"
            self.store.audit(owner, "job.completed", {"job": job, "status": status})
        except Exception as exc:
            self.store.finish(
                job,
                "failed",
                error=str(exc) if isinstance(exc, ArmoryError) else "Adapter execution failed; see service diagnostics",
            )
            self.store.audit(owner, "job.failed", {"job": job})
        finally:
            self._evict(job)
            self._cleanup_empty_workspace(workspace)

    def cancel(self, owner: str, job_id: str) -> dict:
        if not isinstance(job_id, str) or len(job_id) != 32:
            raise ArmoryError("Invalid job ID")
        if not self.store.request_cancel(job_id, owner):
            self.store.get(job_id, owner)
            return {"job_id": job_id, "status": "not_cancellable"}
        with self._lock:
            future = self.running.get(job_id)
        if future is not None and future.cancel():
            if self.store.finish(job_id, "cancelled", error="Cancelled by owning session"):
                self.store.audit(owner, "job.completed", {"job": job_id, "status": "cancelled"})
            self._evict(job_id)
            self._cleanup_empty_workspace(self.workspace / job_id)
            return {"job_id": job_id, "status": "cancelled"}
        return {"job_id": job_id, "status": "cancel_requested"}

    def list_artifacts(self, owner: str, job_id: str) -> list[dict[str, Any]]:
        if not isinstance(job_id, str) or len(job_id) != 32:
            raise ArmoryError("Invalid job ID")
        self.store.get(job_id, owner)
        return self._scan_artifacts(job_id)

    def _scan_artifacts(self, job_id: str) -> list[dict[str, Any]]:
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
        with self._lock:
            futures = list(self.running.values())
        for future in futures:
            future.cancel()
        self.executor.shutdown(wait=True)
