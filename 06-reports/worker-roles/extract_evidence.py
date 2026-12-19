#!/usr/bin/env python3
"""Read-only scan of an installed Jet Ski binary; offsets are file offsets, not VM addresses."""
import argparse, hashlib, json, mmap, re
from collections import Counter
from pathlib import Path

ANCHORS = {
    "native_coordinator": "You are the coordinator:",
    "native_worker_helpers": "You can kill and switch the model of the agents you added yourself",
    "native_non_cascade": "Killing you does not kill the helpers",
    "native_tool_authority": "worker may `kill` only the workers it added",
    "native_channel_rules": "## Channels\n\nWhen the `swarm` tool offers",
    "native_monitor": "# You are the swarm's stall monitor",
    "native_narrator": "# You are the swarm's narrator",
    "native_coordinator_only_error": "only the coordinator may do this",
    "native_mid_turn_model_error": "worker %q is mid-turn",
    "native_live_limit": "workers can be live at once (the coordinator is not counted",
    "native_tool_exclusion": "minus subagents, direct",
    "swe_loop": "## SWE Team Loop",
    "role_declarations": "You are a Teamwork agent with roles:",
    "teamwork_spawn_policy": "Spawn policy: `orchestrator_only`",
    "teamwork_retirement": "Iron rule",
    "teamwork_succession_16": "Spawn count: [N] / 16",
    "teamwork_succession_32": "**Threshold reached**: Your cumulative sub-agent spawn count",
    "proof_partition": "If `num_nodes` is above 16",
    "proof_leaf_templates": "teamwork_explorer: Context:",
    "pipeline_updater": "teamwork_pipeline_updater",
    "sentinel_routes": "## Routing Decision Table",
    "native_named_reuse": "Every `waiting` worker except the narrator",
    "native_kill_terminal": "A killed worker cannot be revived",
    "native_model_default": "Leaving `model` off runs the worker on your own model",
}

def main():
    p=argparse.ArgumentParser()
    p.add_argument("binary", nargs="?", default="/Applications/Antigravity.app/Contents/Resources/bin/language_server")
    p.add_argument("-o", "--output", default=str(Path(__file__).with_name("evidence-2.41.1.json")))
    args=p.parse_args()
    with open(args.binary,"rb") as f, mmap.mmap(f.fileno(),0,access=mmap.ACCESS_READ) as data:
        evidence={}
        for label, anchor in ANCHORS.items():
            evidence[label]={"anchor":anchor,"offsets":[f"0x{m.start():x}" for m in re.finditer(re.escape(anchor.encode()), data)]}
        packages=[]
        for m in re.finditer(rb"You are a Teamwork agent with roles: ([a-z_, ]+)\.",data):
            packages.append({"offset":f"0x{m.start():x}","roles":m.group(1).decode().split(", ")})
        roles=sorted({r for p in packages for r in p["roles"]})
        out={"binary":args.binary,"sha256":hashlib.sha256(data).hexdigest(),"size_bytes":len(data),
             "offset_kind":"physical file byte offset, not virtual address",
             "anchors":evidence,"teamwork_role_declarations":packages,"distinct_declared_roles":roles,
             "limitations":"Strings show compiled-in text, not enablement, actual invocation, or live authorization. No binary code executed."}
    Path(args.output).write_text(json.dumps(out,indent=2)+"\n")
    print(f"{len(packages)} declarations, {len(roles)} roles; {sum(bool(v['offsets']) for v in evidence.values())}/{len(evidence)} anchors found")
if __name__ == "__main__": main()
