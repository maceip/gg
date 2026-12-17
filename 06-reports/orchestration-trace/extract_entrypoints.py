#!/usr/bin/env python3
"""Build-specific validation of recovered slash-command and AgentManager tables.
Fixed virtual addresses are valid only for the verified 2.41.1 SHA-256."""
import hashlib,json,mmap,struct,pathlib,sys
BINARY=sys.argv[1] if len(sys.argv)>1 else "/Applications/Antigravity.app/Contents/Resources/bin/language_server"
OUT=pathlib.Path(__file__).with_name("entrypoints-2.41.1.json")
HASH="452444bbb69646c8afea31e730710369c42be481ed10c4d7586c2ee8a0fab20e"
with open(BINARY,"rb") as f,mmap.mmap(f.fileno(),0,access=mmap.ACCESS_READ) as b:
    assert hashlib.sha256(b).hexdigest()==HASH,"addresses are build-specific"
    base=0x100000000
    def q(addr):return struct.unpack_from("<Q",b,addr-base)[0]
    def s(addr):
        ptr,n=q(addr),q(addr+8)
        if not n:return ""
        assert base<=ptr<base+len(b) and n<100000
        return b[ptr-base:ptr-base+n].decode()
    table=0x10cc67970
    assert q(table+8)==14
    entries=[]
    for i in range(q(table+8)):
        registration=q(q(table)+8*i)
        definition=q(registration)
        entries.append(dict(registration=hex(registration),definition=hex(definition),name=s(definition+16),description=s(definition+32),registration_callback=hex(q(q(registration+8)))))
    itab=0x10a54eba0
    methods=["CreateAgent","GetAgentState","GetTrajectory","KillAgent","ReviveAgent","RunAgent"]
    slots=[dict(slot=hex(24+8*i),method=m,target=hex(q(itab+24+8*i))) for i,m in enumerate(methods)]
    anchors={}
    for label,value in {"swarm_skill":"name: swarm\ndescription:", "workflow_skill":"name: run-workflow\ndescription:", "workflow_main_agents":"Workflow agents are main agents, not subagents.", "workflow_no_peer_visibility":"Agents do not see the script or each other.", "workflow_multi_use":"every agent ends when the workflow ends.", "workflow_finish":"The agent returns the result by calling its", "teamwork_router":"/teamwork` router"}.items():
        pat=value.encode(); i=0; hits=[]
        while (o:=b.find(pat,i))!=-1:
            hits.append(hex(o));i=o+len(pat)
        anchors[label]=dict(anchor=value,offsets=hits)
    assert any(e["name"]=="teamwork" for e in entries)
    assert not any(e["name"] in ("swarm","run-workflow") for e in entries)
    assert all(v["offsets"] for v in anchors.values())
    data=dict(sha256=HASH,static_system_slash_table=hex(table),system_slash_commands=entries,local_agent_manager_itab=hex(itab),slots=slots,anchors=anchors)
    OUT.write_text(json.dumps(data,indent=2)+"\n")
    print("Verified",len(entries),"system commands;",len(slots),"manager slots;",len(anchors),"prompt anchors")
