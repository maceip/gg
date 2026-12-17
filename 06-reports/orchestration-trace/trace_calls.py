#!/usr/bin/env python3
"""Recover direct ARM64 BL edges for the three orchestration mechanisms.
Run from any directory; uses the existing validated pclntab extractor.
Indirect calls, callbacks, and inlining are not resolved."""
import argparse, collections, hashlib, json, mmap, pathlib, re, struct, subprocess, sys, tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT = "/Applications/Antigravity.app/Contents/Resources/bin/language_server"
PREFIX = "google3/third_party/jetski/"
GROUPS = {
    "native_swarm": "/core/native_swarm/",
    "teamwork": "/customizations/builtin/teamwork/",
    "generic_subagents": "/cortex/handlers/handlers.",
    "workflow": "/core/tools/runworkflow/",
}
GENERIC = re.compile(r"\(\*(InvokeSubagentHandler|ManageSubagentsSubHandler|SendMessageSubHandler)\)")
SELECT = re.compile(
    r"slashcommands\.|teamwork\.(AllAgents|RootAgentWithDefaultTier|indexByName|buildAgentItemWithDefaultTier)$|"
    r"agents\.(TeamworkAgentWithConfig|teamworkAgentWithConfig|CalculateAllowedSubagents|Lookup|AllAgentsWithConfig)$|"
    r"nativeswarm\.\(\*(manageSwarmTool|postMessageTool|readBoardTool|swarmWaitTool)\)\.(Execute|add|kill|join|ensureSwarm|inheritParentConfig|workerSwarm|setModel)$|"
    r"nativeswarm\.(workerItem|openBoard|openSwarm|chooseBackend|NewManageSwarmToolWithMaxLiveWorkers)$|"
    r"registry\.\(\*Registry\)\.(open|create)$|"
    r"runworkflow\.\(\*RunWorkflowTool\)\.(Execute(?:\.func\d+(?:\.\d+)?)?|dispatchPrimitive(?:\.func1)?|runRegisteredAgent|runAgentWithManager|createWorkflowAgent|runAgentTurn|multiUseTurn|finishWorkflow|resolveAgentItem)$|"
    r"runworkflow\.(runPythonWorkflow|serveWorkflowRPC|runAgentUntilCanceled|killWorkflowAgent)$|"
    r"agentmanager\.\(\*LocalAgentManager\)\.|"
    r"\(\*CascadeManager\)\.(agentManager|makeAgentExecutorOpts|newAgentConversation)$|"
    r"\(\*ProtoStoreSubagentHub\)\.(Add|MarkKilled|List)$|"
    r"subagents\.NewFileSubagentHub$|"
    r"sendmessage\.\(\*Sender\)\.Send$|"
    r"messages\.\(\*Client\)\.Send$|"
    r"core\.wireRunWorkflowNested$|"
    r"language_server\.CreateLanguageServerAndServe$|"
    r"\(\*Backend\)\.(getAllSlashCommands(?:\.func1)?|hydrateSlashCommands)$"
)
def group(n):
    if not n.startswith(PREFIX): return None
    for k, marker in GROUPS.items():
        if marker in n and (k != "generic_subagents" or GENERIC.search(n)): return k
    return None

def main():
    p=argparse.ArgumentParser()
    p.add_argument("binary",nargs="?",default=DEFAULT)
    p.add_argument("-o","--output",type=pathlib.Path,default=pathlib.Path(__file__).with_name("calls-2.41.1.json"))
    a=p.parse_args()
    with tempfile.TemporaryDirectory() as td:
        subprocess.run([sys.executable,str(ROOT/"07-tools/extract_symbols.py"),a.binary,td],check=True)
        rows=[]
        for line in (pathlib.Path(td)/"symbols_ida.txt").read_text().splitlines():
            addr,size,name=line.split(None,2); rows.append((int(addr,16),int(size),name))
    names={adr:n for adr,z,n in rows}
    counts=collections.Counter(group(n) for _,_,n in rows if group(n))
    cross=collections.Counter()
    funcs=[]
    with open(a.binary,"rb") as f,mmap.mmap(f.fileno(),0,access=mmap.ACCESS_READ) as b:
        # Map __TEXT,__text explicitly rather than assuming VM offset = file offset.
        off=32; text=None
        for _ in range(struct.unpack_from("<I",b,16)[0]):
            cmd,sz=struct.unpack_from("<II",b,off)
            if cmd==0x19:
                so=off+72
                for _ in range(struct.unpack_from("<I",b,off+64)[0]):
                    if b[so:so+16].split(b"\0")[0]==b"__text" and b[so+16:so+32].split(b"\0")[0]==b"__TEXT":
                        text=struct.unpack_from("<QQI",b,so+32)
                    so+=80
            off+=sz
        assert text
        vm,sz,fo=text
        for adr,size,n in rows:
            g=group(n)
            selected=n.startswith(PREFIX) and (SELECT.search(n) or GENERIC.search(n))
            if not g and not selected: continue
            assert adr>=vm and adr+size<=vm+sz and size%4==0
            calls=[]; indirect=0
            for j,(insn,) in enumerate(struct.iter_unpack("<I",b[fo+adr-vm:fo+adr-vm+size])):
                pc=adr+j*4
                if insn & 0xfffffc1f == 0xd63f0000: indirect+=1
                if insn>>26!=0b100101: continue
                d=insn&0x3ffffff
                if d&0x2000000:d-=0x4000000
                dst=pc+d*4; t=names.get(dst,"")
                h=group(t)
                if g and h and g!=h: cross[(g,h)]+=1
                if selected and t.startswith(PREFIX):
                    calls.append({"site":hex(pc),"target":hex(dst),"name":t.removeprefix(PREFIX)})
            if selected:
                funcs.append({"address":hex(adr),"size":size,"name":n.removeprefix(PREFIX),"indirect_blr_count":indirect,"direct_jetski_calls":calls})
        out={"binary":a.binary,"sha256":hashlib.sha256(b).hexdigest(),"symbol_count":len(rows),"group_function_counts":dict(counts),
             "cross_group_direct_bl_sites":[{"from":x,"to":y,"sites":cross[(x,y)]} for x in GROUPS for y in GROUPS if x!=y],
             "functions":funcs,"limitations":"Direct ARM64 BL to known function starts only. No resolution of BLR dispatch, stored callbacks, inlined code or script/model-directed tool invocation. Negative results do not prove unreachability."}
    a.output.write_text(json.dumps(out,indent=2)+"\n")
    print("selected",len(funcs),"group counts",counts,"cross",cross)
if __name__=="__main__":main()
