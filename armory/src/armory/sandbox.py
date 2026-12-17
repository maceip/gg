"""QuickJS child process: intentionally no networking except its supervisor socket."""
from __future__ import annotations
import json, os, socket, subprocess, sys, threading
from .errors import ArmoryError
SDK_DECLARATIONS = """declare namespace armory {
 interface CatalogEntry {id:string; kind:string; status:string; summary:string}
 interface Receipt {job_id:string; status:string}
 const catalog:{search(query?:string,kind?:string|null,limit?:number):{projects:CatalogEntry[];capabilities:object[];count:number};get(project:string):object};
 const docs:{get(project:string,offset?:number,length?:number):{content:string;total_characters:number}};
 const capabilities:{call(capability:string,args:object):Receipt};
 const jobs:{get(jobId:string):object};
 const artifacts:{read(jobId:string):object};
}
export {};
"""


class Sandbox:
    def __init__(self, max_calls: int=80, timeout: float=8.0):
        self.max_calls=max_calls; self.timeout=min(max(.01,timeout),10.0); self.lock=threading.Lock()

    def run(self, source: str, calls: dict) -> dict:
        if not isinstance(source,str) or len(source.encode())>200_000: raise ArmoryError("Script exceeds bounded source size")
        parent, child=socket.socketpair(); parent.settimeout(self.timeout)
        command=[sys.executable,"-I","-E","-m","armory.quickjs_worker"]
        env={"PATH":"","ARMORY_HOST_FD":str(child.fileno())}
        worker=subprocess.Popen(command,stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=subprocess.PIPE,
                                text=True,env=env,close_fds=True,pass_fds=(child.fileno(),),start_new_session=True,
                                user=os.getuid(),group=os.getgid())
        child.close(); count=0
        try:
            worker.stdin.write(json.dumps({"code":source}))
            worker.stdin.close()
            request=b""
            while True:
                if count>=self.max_calls: raise ArmoryError("Host call budget exceeded")
                data=parent.recv(65536)
                if not data: break
                request+=data
                if len(request)>1_100_000: raise ArmoryError("Host request exceeds size limit")
                while b"\n" in request:
                    raw,request=request.split(b"\n",1)
                    message=json.loads(raw)
                    if message.get("name")=="__result":
                        result=json.loads(message["payload"])
                        drain=worker.stderr.read(4096)
                        worker.kill(); worker.wait(timeout=2)
                        if not result.get("ok"): return {"ok":False,"error":result.get("error","Guest exception"),"operations":count}
                        return {"ok":True,"result":result.get("value"),"operations":count}
                    count+=1
                    if count>self.max_calls: raise ArmoryError("Host call budget exceeded")
                    if message["name"] not in calls: raise ArmoryError("Unknown host binding")
                    arguments=json.loads(message["payload"])
                    try: response=json.dumps(calls[message["name"]](arguments),allow_nan=False)
                    except ValueError as exc: response=json.dumps(exc.args[0])
                    if len(response)>1_000_000: raise ArmoryError("Host result exceeds size limit")
                    parent.sendall(response.encode()+b"\n")
        except (TimeoutError,socket.timeout):
            count=max(count,0)
            return {"ok":False,"error":f"Sandbox terminated after {self.timeout:g}s without completing","operations":count}
        except (json.JSONDecodeError,UnicodeError,OSError) as exc:
            return {"ok":False,"error":f"Sandbox transport failure: {exc}","operations":count}
        except ArmoryError as exc:
            return {"ok":False,"error":str(exc),"operations":count}
        finally:
            if worker.poll() is not None:
                diagnostics = worker.stderr.read(2048)
                if diagnostics:
                    self.last_diagnostics = diagnostics
            parent.close()
            if worker.poll() is None:
                # A CPU/loop infinite script cannot block or outlive its request.
                import signal
                os.killpg(worker.pid,signal.SIGKILL)
            worker.communicate(timeout=3)
        return {"ok":False,"error":f"Sandbox exited without completing (code {worker.returncode}): {getattr(self,'last_diagnostics','')}","operations":count}
