"""Child process executing exactly one supplied async JavaScript task."""
from __future__ import annotations
import json, os, resource, socket, sys
BOOT=r'''const __host=globalThis.__armory_host_call;delete globalThis.__armory_host_call;
const __call=(name,value)=>JSON.parse(__host(name,JSON.stringify(value===undefined?{}:value)));
const armory=Object.freeze({
 catalog:Object.freeze({search:(query='',kind=null,limit=30)=>__call('catalog.search',{query,kind,limit}),get:(project)=>__call('catalog.get',{project})}),
 docs:Object.freeze({get:(project,offset=0,length=12000)=>__call('docs.get',{project,offset,length})}),
 capabilities:Object.freeze({call:(capability,args)=>__call('capabilities.call',{capability,args})}),
 jobs:Object.freeze({get:(job_id)=>__call('jobs.get',{job_id})}),
 artifacts:Object.freeze({read:(job_id)=>__call('artifacts.read',{job_id})})
});
(async()=>{try{const value=await(async()=>{USER_SOURCE
})();__host('__result',JSON.stringify({ok:true,value:value===undefined?null:value}));
}catch(error){__host('__result',JSON.stringify({ok:false,error:String(error&&error.message||error)}));}})();
'''


def run() -> None:
    resource.setrlimit(resource.RLIMIT_CPU,(10,10))
    resource.setrlimit(resource.RLIMIT_NOFILE,(64,64))
    resource.setrlimit(resource.RLIMIT_FSIZE,(4*1024*1024,4*1024*1024))
    request=json.load(sys.stdin)
    import quickjs
    ctx=quickjs.Context()
    ctx.set_memory_limit(request.get("memory",64*1024*1024))
    ctx.set_max_stack_size(256*1024)
    def invoke(name,payload):
        try:
            request={"name":name,"payload":payload}
            encoded=json.dumps(request,separators=(",",":"))+"\n"
            # Socket pair is exhausted by a lone malicious recursive log as well as by no sockets.
            request_socket.sendall(encoded.encode())
            # supervisor reply is only a bounded JSON value
            raw=receieve_line(request_socket)
            if raw is None: raise quickjs.JSException("Supervisor disconnected")
            return raw
        except (ValueError,OSError) as exc: raise quickjs.JSException(str(exc))
    def receieve_line(sock):
        data=b""
        while len(data)<=1_100_000:
            block=sock.recv(65536)
            if not block: return None
            data+=block
            if b"\n" in data:
                message,_=data.split(b"\n",1)
                return message.decode()
        raise quickjs.JSException("Oversized supervisor response")
    ctx.add_callable("__armory_host_call",invoke)
    ctx.eval(BOOT.replace("USER_SOURCE",request["code"]))
    while ctx.execute_pending_job(): pass


request_socket=None
if __name__=="__main__":
    request_socket=socket.socket(fileno=os.dup(int(os.environ.pop("ARMORY_HOST_FD"))))
    try: run()
    except Exception as exc:
        sys.stderr.write(type(exc).__name__+": "+str(exc)+"\n")
        sys.exit(1)
