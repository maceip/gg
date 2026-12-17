"""Bounded, one-shot QuickJS execution through a private child process."""
from __future__ import annotations
import json, os, signal, subprocess, sys, threading
from .errors import ArmoryError

SDK_DECLARATIONS = """declare namespace armory {
 interface CatalogEntry {
  id:string; kind:string; platform_class:string; status:string; runtime_status:string;
  review_state:string; execution_mode:string; present_on_disk:boolean; unclassified:boolean;
  summary:string; docs:string|null; upstream:string|null;
  prerequisites:string[]; missing_prerequisites:string[];
  mitre_tactics:string[]; mitre_techniques:string[]; nist_phase:string; capabilities:string[];
 }
 interface CatalogSearchResult {
  projects:CatalogEntry[]; capabilities:object[];
  total_projects:number; total_matched:number; count:number;
  offset:number; limit:number; returned:number; truncated:boolean; next_offset:number|null;
  missing_projects:string[]; unclassified_projects:string[]; boundary:string;
 }
 interface ArtifactChunk {
  job_id:string; name:string; offset:number; length:number;
  total_characters:number; truncated:boolean; content:string;
 }
 interface Receipt {job_id:string; status:string}
 const catalog:{
  search(query?:string,kind?:string|null,limit?:number,offset?:number):CatalogSearchResult;
  get(project:string):CatalogEntry;
  manifest():object;
 };
 const docs:{get(project:string,offset?:number,length?:number):{content:string;total_characters:number}};
 const capabilities:{call(capability:string,args:object):Receipt};
 const jobs:{get(jobId:string):object};
 const artifacts:{read(jobId:string,name?:string,offset?:number,length?:number):ArtifactChunk};
}
export {};
"""


class Sandbox:
    def __init__(self, max_calls: int = 80, timeout: float = 8.0):
        self.max_calls = max_calls
        self.timeout = min(max(.01, timeout), 10.0)

    def run(self, source: str, calls: dict) -> dict:
        if not isinstance(source, str) or len(source.encode()) > 200_000:
            raise ArmoryError("Script exceeds bounded source size")
        process = subprocess.Popen(
            [sys.executable, "-I", "-E", "-m", "armory.quickjs_worker"],
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL,
            text=True,
            env={},
            start_new_session=True,
        )
        state = {"timeout": False}

        def expire():
            state["timeout"] = True
            if process.poll() is None:
                os.killpg(process.pid, signal.SIGKILL)

        timer = threading.Timer(self.timeout, expire)
        timer.start()
        count = 0
        try:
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
                name = request.get("name")
                if name == "__result":
                    try:
                        result = json.loads(request["payload"])
                    except json.JSONDecodeError:
                        return {"ok": False, "error": "Malformed guest result", "operations": count}
                    if result.get("ok"):
                        return {"ok": True, "result": result.get("value"), "operations": count}
                    return {"ok": False, "error": str(result.get("error", "Guest exception"))[:3000], "operations": count}
                if name == "__fatal":
                    return {"ok": False, "error": str(request.get("payload", "Code runner failed"))[:3000], "operations": count}
                if request.get("type") != "request" or name not in calls:
                    return {"ok": False, "error": "Unknown guest host binding", "operations": count}
                count += 1
                if count > self.max_calls:
                    return {"ok": False, "error": "Host call budget exceeded", "operations": count}
                try:
                    arguments = json.loads(request["payload"])
                except json.JSONDecodeError:
                    return {"ok": False, "error": "Malformed host call arguments", "operations": count}
                try:
                    response = json.dumps(calls[name](arguments), allow_nan=False)
                except Exception as exc:
                    return {"ok": False, "error": str(exc)[:2000], "operations": count}
                if len(response) > 1_000_000:
                    return {"ok": False, "error": "Host response exceeded 1 MB", "operations": count}
                try:
                    process.stdin.write(json.dumps({"payload": response}) + "\n")
                    process.stdin.flush()
                except (BrokenPipeError, OSError):
                    return {"ok": False, "error": "Code runner terminated during host call", "operations": count}
        except (BrokenPipeError, OSError) as exc:
            return {"ok": False, "error": f"Sandbox transport failure: {exc}", "operations": count}
        finally:
            timer.cancel()
            if process.poll() is None:
                os.killpg(process.pid, signal.SIGKILL)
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
            process.wait(timeout=2)
