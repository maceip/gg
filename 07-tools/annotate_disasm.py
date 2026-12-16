#!/usr/bin/env python3
"""Annotate a raw llvm-objdump listing with Go symbol names and split by package."""
import csv, re, os, gzip, sys, collections

SYM = sys.argv[1] if len(sys.argv) > 1 else "/tmp/jetski_syms/symbols.csv"
RAW = sys.argv[2] if len(sys.argv) > 2 else "/tmp/full_raw.s"
OUT = sys.argv[3] if len(sys.argv) > 3 else "/tmp/full_annotated"
os.makedirs(OUT, exist_ok=True)

# --- load symbol map ---
addr2 = {}
rows = list(csv.DictReader(open(SYM)))
for r in rows:
    addr2[int(r["address"], 16)] = r["name"]
print(f"[+] {len(addr2)} symbol addresses")

def family(name):
    if name.startswith("google3/third_party/jetski/"):
        p = name[len("google3/third_party/jetski/"):].split("/")[0]
        bucket = {
            "language_server": "01-jetski-language_server",
            "cortex": "02-jetski-cortex",
            "gateway": "03-jetski-gateway-admin",
            "admin_controls": "03-jetski-gateway-admin",
            "model_api": "04-jetski-model_api",
            "modelapiinterface": "04-jetski-model_api",
            "enterprise": "05-jetski-protos-and-state",
            "jetbox_state_pb": "05-jetski-protos-and-state",
            "jetbox_summaries_pb": "05-jetski-protos-and-state",
        }.get(p, "06-jetski-other")
        return bucket
    if name.startswith("google3/gdm/security/agi_control/"):
        return "07-agi_control-monitoring"
    if name.startswith("google3/google/"):
        return "08-google-api-protos"
    n = name[len("google3/"):] if name.startswith("google3/") else name
    if n.startswith("cloud/developer_experience/"):
        return "09-codeassist-converters"
    if n.startswith("third_party/jetski_prod/"):
        return "06-jetski-other"
    if n.startswith("third_party/"):
        return "10-third_party"
    if name.startswith(("google3/third_party/golang/", "google3/third_party/cel/",
                        "google3/third_party/protobuf/", "google3/learning/",
                        "google3/devtools/")):
        return "11-vendored-libs"
    return "12-go-stdlib-and-other"

# --- pass 1: decide file per address ---
print("[+] pass 1: assigning addresses to output files")
addr_file = {}
counts = collections.Counter()
for i, r in enumerate(rows):
    a = int(r["address"], 16)
    fam = family(r["name"])
    addr_file[a] = fam
    counts[fam] += 1
print(f"[+] {len(counts)} output groups")

# --- pass 2: stream raw disassembly, emit labels ---
addr_re = re.compile(r"^\s*([0-9a-f]{6,16}):\s")
handles, gzips = {}, {}
def fh(fam):
    if fam not in handles:
        base = os.path.join(OUT, fam.replace("/", "__"))
        handles[fam] = open(base + ".s", "w")
        gzips[fam] = base + ".s"
    return handles[fam]

print("[+] pass 2: streaming and annotating")
n_ins = n_lab = 0
cur_fam = None
with open(RAW, "r", errors="replace") as f:
    for line in f:
        m = addr_re.match(line)
        if m:
            a = int(m.group(1), 16)
            name = addr2.get(a)
            if name is not None:
                fam = addr_file.get(a, "09-other")
                out = fh(fam)
                out.write(f"\n# ====== 0x{a:x}  {name} ======\n")
                n_lab += 1
                cur_fam = fam
        if cur_fam:
            handles[cur_fam].write(line)
            n_ins += 1
print(f"[+] wrote {n_lab} function labels over {n_ins} instruction lines")

# --- index ---
with open(os.path.join(OUT, "SYMBOL-INDEX.txt"), "w") as idx:
    idx.write("# addr\tsize\tfile\tname\n")
    for r in rows:
        fam = addr_file.get(int(r["address"], 16), "09-other")
        idx.write(f"{r['address']}\t{r['size']}\t{fam}.s\t{r['name']}\n")
for k, v in handles.items():
    v.close()
print("[+] done ->", OUT)
for p in sorted(gzips.values()):
    print(f"    {os.path.getsize(p)/1e6:8.1f} MB  {os.path.basename(p)}")
