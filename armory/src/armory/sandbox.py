"""Bounded, one-shot QuickJS execution through a private child process."""
from __future__ import annotations

import atexit
import json
import logging
import os
import signal
import subprocess
import sys
import threading

from .errors import ArmoryError

logger = logging.getLogger(__name__)

# Workers stay referenced here until retired or the process exits, so an
# unclosed Sandbox cannot leave a child running past interpreter shutdown.
_LIVE_WORKERS: dict[int, subprocess.Popen] = {}
_LIVE_LOCK = threading.Lock()


def _close_live_workers() -> None:
    with _LIVE_LOCK:
        workers = list(_LIVE_WORKERS.values())
        _LIVE_WORKERS.clear()
    for process in workers:
        _kill_process_group(process)
        for stream in (process.stdin, process.stdout):
            if stream is not None:
                try:
                    stream.close()
                except OSError:
                    pass
        try:
            process.wait(timeout=2)
        except subprocess.TimeoutExpired:
            pass


atexit.register(_close_live_workers)

SDK_DECLARATIONS = """declare namespace armory {
 interface CatalogEntry {
  id:string; kind:string; platform_class:string; status:string; runtime_status:string;
  review_state:string; execution_mode:string; present_on_disk:boolean; unclassified:boolean;
  summary:string; docs:string|null; upstream:string|null; commit:string|null;
  prerequisites:string[]; missing_prerequisites:string[];
  mitre_tactics:string[]; mitre_techniques:string[]; nist_phase:string; capabilities:string[];
 }
 interface CatalogFilters {
  query?:string; kind?:string|null; limit?:number; offset?:number;
  platform_class?:string|null; mitre_tactic?:string|null; mitre_technique?:string|null;
  nist_phase?:string|null; review_state?:string|null; execution_mode?:string|null;
  project_id?:string|null;
 }
 interface CatalogSearchResult {
  projects:CatalogEntry[]; capabilities:object[];
  total_projects:number; total_matched:number; count:number;
  offset:number; limit:number; returned:number; truncated:boolean; next_offset:number|null;
  missing_projects:string[]; unclassified_projects:string[]; boundary:string;
 }
 interface CapabilityFilters {
  query?:string; project_id?:string|null; risk?:string|null;
  platform_class?:string|null; mitre_tactic?:string|null; mitre_technique?:string|null;
  nist_phase?:string|null; review_state?:string|null; execution_mode?:string|null;
  limit?:number; offset?:number;
 }
 interface ArtifactChunk {
  job_id:string; name:string; offset:number; length:number;
  total_characters:number; truncated:boolean; content:string;
 }
 interface Receipt {job_id:string; status:string}
 const catalog:{
  search(queryOrFilters?:string|CatalogFilters,kind?:string|null,limit?:number,offset?:number):CatalogSearchResult;
  get(project:string):CatalogEntry;
  manifest():object;
 };
 const docs:{get(project:string,offset?:number,length?:number):{content:string;total_characters:number}};
 const capabilities:{
  list(filters?:CapabilityFilters):{capabilities:object[];total_capabilities:number;total_matched:number;returned:number;truncated:boolean;next_offset:number|null};
  get(capabilityId:string):object;
  call(capability:string,args:object):Receipt;
 };
 const jobs:{get(jobId:string):object;cancel(jobId:string):{job_id:string;status:string}};
 const artifacts:{read(jobId:string,name?:string,offset?:number,length?:number):ArtifactChunk};
}
export {};
"""


def _kill_process_group(process: subprocess.Popen) -> None:
    if os.name == "nt":
        from .platform_safe import terminate_process_tree

        terminate_process_tree(process)
        return
    try:
        if process.poll() is None:
            os.killpg(process.pid, signal.SIGKILL)
    except (ProcessLookupError, PermissionError, OSError):
        pass


class Sandbox:
    def __init__(self, max_calls: int = 80, timeout: float = 8.0):
        self.max_calls = max_calls
        self.timeout = min(max(0.01, timeout), 10.0)
        self._local = threading.local()
        self._lock = threading.Lock()
        self._workers: dict[int, tuple[subprocess.Popen, object]] = {}

    def _spawn(self) -> tuple[subprocess.Popen, object]:
        from .platform_safe import attach_worker_job, new_process_group_kwargs
        from .workers import private_worker_command, private_worker_environment, private_worker_handshake

        frozen = bool(getattr(sys, "frozen", False))
        handshake = private_worker_handshake()
        process = subprocess.Popen(
            private_worker_command("quickjs", handshake),
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL,
            text=True,
            env=private_worker_environment(frozen=frozen),
            **new_process_group_kwargs(),
        )
        job = attach_worker_job(process)
        lane = threading.get_ident()
        self._local.process = process
        self._local.job = job
        with self._lock:
            self._workers[lane] = (process, job)
        with _LIVE_LOCK:
            _LIVE_WORKERS[id(process)] = process
        return process, job

    def _retire(self, process: subprocess.Popen, job: object, *, graceful: bool) -> None:
        lane = threading.get_ident()
        if getattr(self._local, "process", None) is process:
            self._local.process = None
            self._local.job = None
        with self._lock:
            self._workers.pop(lane, None)
        with _LIVE_LOCK:
            _LIVE_WORKERS.pop(id(process), None)
        if graceful and process.poll() is None and process.stdin is not None:
            try:
                process.stdin.write(json.dumps({"op": "shutdown"}) + "\n")
                process.stdin.flush()
            except OSError:
                pass
        _kill_process_group(process)
        if job is not None and hasattr(job, "close"):
            job.close()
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
            _kill_process_group(process)
            try:
                process.wait(timeout=1)
            except subprocess.TimeoutExpired:
                pass

    def close(self) -> None:
        """Terminate every cached lane worker."""
        with self._lock:
            workers = list(self._workers.values())
            self._workers.clear()
        with _LIVE_LOCK:
            for process, _job in workers:
                _LIVE_WORKERS.pop(id(process), None)
        for process, job in workers:
            _kill_process_group(process)
            if job is not None and hasattr(job, "close"):
                job.close()
            for stream in (process.stdin, process.stdout):
                if stream is not None:
                    try:
                        stream.close()
                    except OSError:
                        pass
            try:
                process.wait(timeout=2)
            except subprocess.TimeoutExpired:
                pass

    def run(self, source: str, calls: dict) -> dict:
        if not isinstance(source, str) or len(source.encode("utf-8")) > 200_000:
            raise ArmoryError("Script exceeds bounded source size")

        process = getattr(self._local, "process", None)
        job = getattr(self._local, "job", None)
        if process is None or process.poll() is not None:
            process, job = self._spawn()
        state = {"timeout": False}

        def expire() -> None:
            state["timeout"] = True
            _kill_process_group(process)

        timer = threading.Timer(self.timeout, expire)
        timer.start()
        count = 0
        keep_worker = False
        try:
            assert process.stdin is not None and process.stdout is not None
            process.stdin.write(json.dumps({"code": source}) + "\n")
            process.stdin.flush()
            while True:
                line = process.stdout.readline(1_100_000)
                if not line:
                    if state["timeout"]:
                        return {"ok": False, "error": f"Sandbox exceeded {self.timeout:g}s", "operations": count}
                    return {"ok": False, "error": "Sandbox exited without a result", "operations": count}
                if not line.endswith("\n"):
                    return {"ok": False, "error": "Sandbox message exceeded 1 MB", "operations": count}
                try:
                    request = json.loads(line)
                except json.JSONDecodeError:
                    return {"ok": False, "error": "Malformed message from code runner", "operations": count}
                if not isinstance(request, dict):
                    return {"ok": False, "error": "Malformed message from code runner", "operations": count}
                name = request.get("name")
                if name == "__result":
                    keep_worker = not state["timeout"]
                    raw_payload = request.get("payload")
                    if not isinstance(raw_payload, str):
                        return {"ok": False, "error": "Malformed guest result", "operations": count}
                    try:
                        result = json.loads(raw_payload)
                    except json.JSONDecodeError:
                        return {"ok": False, "error": "Malformed guest result", "operations": count}
                    if not isinstance(result, dict):
                        return {"ok": False, "error": "Malformed guest result", "operations": count}
                    if result.get("ok"):
                        return {"ok": True, "result": result.get("value"), "operations": count}
                    return {"ok": False, "error": str(result.get("error", "Guest exception"))[:3000], "operations": count}
                if name == "__fatal":
                    return {"ok": False, "error": str(request.get("payload", "Code runner failed"))[:3000], "operations": count}
                if request.get("type") != "request" or not isinstance(name, str) or name not in calls:
                    return {"ok": False, "error": "Unknown guest host binding", "operations": count}
                count += 1
                if count > self.max_calls:
                    return {"ok": False, "error": "Host call budget exceeded", "operations": count}
                raw_args = request.get("payload")
                if not isinstance(raw_args, str):
                    return {"ok": False, "error": "Malformed host call arguments", "operations": count}
                try:
                    arguments = json.loads(raw_args)
                except json.JSONDecodeError:
                    return {"ok": False, "error": "Malformed host call arguments", "operations": count}

                reply: dict[str, str]
                try:
                    response = json.dumps(calls[name](arguments), allow_nan=False)
                except ArmoryError as exc:
                    reply = {"error": str(exc)[:2000]}
                except Exception:
                    logger.exception("Unhandled host binding error in %s", name)
                    reply = {"error": "Host binding operation failed"}
                else:
                    if len(response.encode("utf-8")) > 1_000_000:
                        reply = {"error": "Host response exceeded 1 MB"}
                    else:
                        reply = {"payload": response}

                try:
                    process.stdin.write(json.dumps(reply) + "\n")
                    process.stdin.flush()
                except (BrokenPipeError, OSError):
                    return {"ok": False, "error": "Code runner terminated during host call", "operations": count}
        except (BrokenPipeError, OSError) as exc:
            return {"ok": False, "error": f"Sandbox transport failure: {exc}", "operations": count}
        finally:
            timer.cancel()
            if not keep_worker:
                self._retire(process, job, graceful=not state["timeout"])
