"""Package child: no filesystem or networking exposed to guest JavaScript."""
from __future__ import annotations
import json, sys

BOOT = r'''
const __binding=globalThis.__armory_binding;
delete globalThis.__armory_binding;
const __call=(name,value)=>JSON.parse(__binding(name,JSON.stringify(value===undefined?{}:value)));
const armory=Object.freeze({
 catalog:Object.freeze({search:(query='',kind=null,limit=50,offset=0)=>__call('catalog.search',{query,kind,limit,offset}),get:(project)=>__call('catalog.get',{project}),manifest:()=>__call('catalog.manifest',{})}),
 docs:Object.freeze({get:(project,offset=0,length=12000)=>__call('docs.get',{project,offset,length})}),
 capabilities:Object.freeze({call:(capability,args)=>__call('capabilities.call',{capability,args})}),
 jobs:Object.freeze({get:(job_id)=>__call('jobs.get',{job_id})}),
 artifacts:Object.freeze({read:(job_id,name='result.json',offset=0,length=65536)=>__call('artifacts.read',{job_id,name,offset,length})})
});
(async()=>{try{
 const value=await(async()=>{ USER_SOURCE
 })();
 __binding('__result',JSON.stringify({ok:true,value:value===undefined?null:value}));
}catch(error){__binding('__result',JSON.stringify({ok:false,error:String(error&&error.message||error)}));}})();
'''


def send(message):
    sys.stdout.write(json.dumps(message,separators=(",",":"))+"\n")
    sys.stdout.flush()


def run():
    try:
        request=json.loads(sys.stdin.readline())
        import quickjs
        context=quickjs.Context()
        context.set_memory_limit(64*1024*1024)
        context.set_max_stack_size(256*1024)
        def binding(name,payload):
            send({"type":"request","name":name,"payload":payload})
            data=json.loads(sys.stdin.readline())
            if data.get("error"):
                raise quickjs.JSException(data["error"])
            return data["payload"]
        context.add_callable("__armory_binding",binding)
        context.eval(BOOT.replace("USER_SOURCE",request["code"]))
        while context.execute_pending_job():
            pass
    except Exception as exc:
        import traceback
        send({"type":"request","name":"__fatal","payload":traceback.format_exc(limit=8)[:5000]})


if __name__=="__main__":
    run()
