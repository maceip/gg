#!/usr/bin/env python3
"""Static extractor: Go pclntab function graph + embedded protobuf FileDescriptorSet
from a stripped Go Mach-O. Pure-stdlib; no execution of the target."""
import struct, sys, re, json, os

BIN = sys.argv[1] if len(sys.argv) > 1 else "/Applications/Antigravity.app/Contents/Resources/bin/language_server"
OUT = sys.argv[2] if len(sys.argv) > 2 else "/tmp/jetski_extract"

data = open(BIN, "rb").read()
os.makedirs(OUT, exist_ok=True)

# ---------------- Mach-O 64 parse (to locate named sections) ----------------
MH_MAGIC_64 = 0xFEEDFACF
LC_SEGMENT_64 = 0x19
magic, cputype, cpusub, filetype, ncmds, sizeofcmds, flags, reserved = struct.unpack_from("<IIIIIIII", data, 0)
assert magic == MH_MAGIC_64, hex(magic)
off = 32
sections = {}   # (seg,sect) -> (fileoff, size, addr)
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from("<II", data, off)
    if cmd == LC_SEGMENT_64:
        segname = data[off+8:off+24].split(b"\0")[0].decode()
        vmaddr, vmsize, fileoff, filesize, maxprot, initprot, nsects, sflags = struct.unpack_from("<QQQQIIII", data, off+24)
        so = off + 72
        for _ in range(nsects):
            sectname = data[so:so+16].split(b"\0")[0].decode()
            sseg = data[so+16:so+32].split(b"\0")[0].decode()
            addr, size, s_off, align, reloff, nreloc, sflags, r1, r2, r3 = struct.unpack_from("<QQIIIIIIII", data, so+32)
            sections[(sseg, sectname)] = (s_off, size, addr)
            so += 80
    off += cmdsize

def sec(name_seg, name_sect):
    return sections.get((name_seg, name_sect))

print("[*] interesting sections:")
for k in sorted(sections):
    if "go" in k[1].lower() or "pcln" in k[1].lower() or "cstring" in k[1].lower() or "rodata" in k[1].lower():
        print("   ", k, "off=0x%x size=0x%x" % (sections[k][0], sections[k][1]))

# ---------------- Go pclntab / funcnametab ----------------
# __lrodata_gopcln holds the pcHeader + ftab + funcnametab + cutab + filetab + pctab
gopcln = sec("__TEXT", "__lrodata_gopcln")
assert gopcln, "no gopcln section"
p_off, p_size, p_addr = gopcln
pcln = data[p_off:p_off+p_size]
print("[*] gopcln at file 0x%x size 0x%x" % (p_off, p_size))

# Find pcHeader magic: uint32 in {0xfffffff0,0xfffffff1,0xfffffff2,0xfffffff3,0xfffffffa,0xfffffffb}
MAGICS = {0xfffffff0: "go1.18", 0xfffffff1: "go1.20", 0xfffffff2: "go1.23",
          0xfffffff3: "go1.24+", 0xfffffffa: "go1.16", 0xfffffffb: "go1.2"}
hdr_at = None
for i in range(0, min(len(pcln), 0x200), 4):
    m = struct.unpack_from("<I", pcln, i)[0]
    if m in MAGICS:
        hdr_at = i
        break
if hdr_at is None:
    # fall back: scan the whole section
    for i in range(0, len(pcln)-4, 4):
        m = struct.unpack_from("<I", pcln, i)[0]
        if m in MAGICS:
            hdr_at = i
            break
print("[*] pcHeader magic", hex(struct.unpack_from('<I',pcln,hdr_at)[0]) if hdr_at is not None else None,
      MAGICS.get(struct.unpack_from('<I',pcln,hdr_at)[0]) if hdr_at is not None else "")

# pcHeader (go1.18+):
#  magic u32, pad1 u8, pad2 u8, minLC u8, ptrSize u8,
#  nfunc int(ptrSize), nfiles uint(ptrSize),
#  funcnameOffset uintptr, cuOffset uintptr, filetabOffset uintptr,
#  pctabOffset uintptr, pclnOffset uintptr
base = hdr_at
magic_v = struct.unpack_from("<I", pcln, base)[0]
pad1, pad2, minLC, ptrSize = struct.unpack_from("<BBBB", pcln, base+4)
assert ptrSize == 8, ptrSize
p = base + 8
nfunc = struct.unpack_from("<q", pcln, p)[0]; p += 8
nfiles = struct.unpack_from("<q", pcln, p)[0]; p += 8
funcnameOffset = struct.unpack_from("<q", pcln, p)[0]; p += 8
cuOffset = struct.unpack_from("<q", pcln, p)[0]; p += 8
filetabOffset = struct.unpack_from("<q", pcln, p)[0]; p += 8
pctabOffset = struct.unpack_from("<q", pcln, p)[0]; p += 8
pclnOffset = struct.unpack_from("<q", pcln, p)[0]; p += 8
print(f"[+] pcHeader: magic={hex(magic_v)} minLC={minLC} ptrSize={ptrSize} "
      f"nfunc={nfunc} nfiles={nfiles}")
print(f"    funcnameOffset={funcnameOffset} cuOffset={cuOffset} "
      f"filetabOffset={filetabOffset} pctabOffset={pctabOffset} pclnOffset={pclnOffset}")

# funcnametab is a blob of NUL-terminated names
fn_start = base + funcnameOffset
fn_end = base + cuOffset if cuOffset > funcnameOffset else len(pcln)
funcnametab = pcln[fn_start:fn_end]
names = [s.decode("utf-8", "replace") for s in funcnametab.split(b"\0") if s]
print(f"[+] funcnametab: {len(names)} names")

open(os.path.join(OUT, "go_functions.txt"), "w").write("\n".join(sorted(set(names))) + "\n")

# ftab: array of nfunc {entryoff uint32? , funcoff int32} -- go1.18+ uses
#   type functab struct { entryoff uint32; funcoff int32 }
ftab = base + pclnOffset
print(f"[+] ftab at {ftab}")

# Build a package histogram from the names (strip function suffix)
pkgs = {}
for n in names:
    # go func names look like: pkg/path.(*Type).Method  or pkg/path.Func
    # strip a trailing -fm etc.
    key = n
    m = re.match(r"^(.*?)[.(]", n)
    if m:
        key = m.group(1)
    pkgs[key] = pkgs.get(key, 0) + 1

# Better: group by import path (drop the final symbol)
import collections
pkgcount = collections.Counter()
for n in names:
    # split at last '/' then drop symbol
    if "/" in n:
        pkg = n.split("/")[0] + "/" + "/".join(n.split("/")[1:]).split(".")[0]
    else:
        pkg = n.split(".")[0]
    pkgcount[pkg] += 1

with open(os.path.join(OUT, "go_packages.txt"), "w") as f:
    for k, v in pkgcount.most_common():
        f.write(f"{v:6d}  {k}\n")
print(f"[+] package histogram: {len(pkgcount)} packages")

# ---------------- Embedded protobuf FileDescriptorProto ----------------
# FileDescriptorProto field 1 = name (string, wire 2) => tag 0x0A
# We look for 0x0A <varint len> <ascii path ending in .proto>
def read_varint(buf, i):
    r = 0; s = 0
    while i < len(buf):
        b = buf[i]; i += 1
        r |= (b & 0x7F) << s
        if not (b & 0x80):
            return r, i
        s += 7
    return None, i

def find_tagged_string(buf, start, end, want_substr):
    """find 0x0A varint-len string containing want_substr"""
    hits = []
    i = start
    while True:
        j = buf.find(b"\x0a", i, end)
        if j < 0: break
        ln, k = read_varint(buf, j+1)
        if ln is None or ln <= 0 or ln > 512 or k+ln > len(buf):
            i = j+1; continue
        s = buf[k:k+ln]
        if want_substr.encode() in s:
            try: name = s.decode("utf-8")
            except: i = j+1; continue
            if name.endswith(".proto") or name.endswith(".textproto"):
                hits.append((j, name, k+ln))
        i = j+1
    return hits

# --- minimal protobuf decoder ---
def dec_varint(buf, i):
    return read_varint(buf, i)

def parse_fields(buf):
    """yield (field_no, wire, value) — value is bytes for wire2, int for wire0"""
    i = 0
    out = []
    while i < len(buf):
        if i >= len(buf): break
        key, i = dec_varint(buf, i)
        if key is None: break
        fno, wire = key >> 3, key & 7
        if wire == 0:
            v, i = dec_varint(buf, i)
            if v is None: break
            out.append((fno, 0, v))
        elif wire == 1:
            if i+8 > len(buf): break
            out.append((fno, 1, buf[i:i+8])); i += 8
        elif wire == 2:
            ln, i = dec_varint(buf, i)
            if ln is None or i+ln > len(buf): break
            out.append((fno, 2, buf[i:i+ln])); i += ln
        elif wire == 5:
            if i+4 > len(buf): break
            out.append((fno, 5, buf[i:i+4])); i += 4
        else:
            break
    return out

def s(b):
    try: return b.decode("utf-8")
    except: return repr(b)

# FieldDescriptorProto label/type enums
LABEL = {1: "optional", 2: "required", 3: "repeated"}
TYPE = {1:"double",2:"float",3:"int64",4:"uint64",5:"int32",6:"fixed64",7:"fixed32",
        8:"bool",9:"string",10:"group",11:"message",12:"bytes",13:"uint32",14:"enum",
        15:"sfixed32",16:"sfixed64",17:"sint32",18:"sint64"}

def parse_field(buf):
    o = {"name":"", "number":0, "label":"", "type":"", "type_name":"", "json_name":""}
    for fno, wire, v in parse_fields(buf):
        if wire != 2 and fno in (1,2,6,10):
            continue
        if fno == 1 and wire == 2: o["name"] = s(v)
        elif fno == 3 and wire == 0: o["number"] = v
        elif fno == 4 and wire == 0: o["label"] = LABEL.get(v, str(v))
        elif fno == 5 and wire == 0: o["type"] = TYPE.get(v, str(v))
        elif fno == 6 and wire == 2: o["type_name"] = s(v)
        elif fno == 10 and wire == 2: o["json_name"] = s(v)
        elif fno == 2 and wire == 2: o["extendee"] = s(v)
        elif fno == 9 and wire == 0: o["oneof_index"] = v
    return o

def parse_msg(buf):
    o = {"name":"", "fields":[], "oneofs":[]}
    for fno, wire, v in parse_fields(buf):
        if fno == 1 and wire == 2: o["name"] = s(v)
        elif fno == 2 and wire == 2: o["fields"].append(parse_field(v))
        elif fno == 8 and wire == 2: o["oneofs"].append(s(v))   # oneof_decl = 8
        elif fno == 3 and wire == 2:  # nested_type
            n = parse_msg(v); o.setdefault("nested", []).append(n)
    o["fields"].sort(key=lambda f: f["number"])
    return o

def parse_enum(buf):
    o = {"name":"", "values":[]}
    for fno, wire, v in parse_fields(buf):
        if fno == 1 and wire == 2: o["name"] = s(v)
        elif fno == 2 and wire == 2:
            nm = num = None
            for a, b, c in parse_fields(v):
                if a == 1 and b == 2: nm = s(c)
                elif a == 2 and b == 0: num = c
            o["values"].append((nm, num))
    return o

def parse_method(buf):
    o = {"name":"", "input":"", "output":"", "client_streaming":False, "server_streaming":False}
    for fno, wire, v in parse_fields(buf):
        if fno == 1 and wire == 2: o["name"] = s(v)
        elif fno == 2 and wire == 2: o["input"] = s(v)
        elif fno == 3 and wire == 2: o["output"] = s(v)
        elif fno == 5 and wire == 0: o["client_streaming"] = bool(v)
        elif fno == 6 and wire == 0: o["server_streaming"] = bool(v)
    return o

def parse_service(buf):
    o = {"name":"", "methods":[]}
    for fno, wire, v in parse_fields(buf):
        if fno == 1 and wire == 2: o["name"] = s(v)
        elif fno == 2 and wire == 2: o["methods"].append(parse_method(v))
    return o

def parse_file(buf):
    o = {"name":"", "package":"", "deps":[], "messages":[], "enums":[], "services":[]}
    for fno, wire, v in parse_fields(buf):
        if fno == 1 and wire == 2: o["name"] = s(v)
        elif fno == 2 and wire == 2: o["package"] = s(v)
        elif fno == 3 and wire == 2: o["deps"].append(s(v))
        elif fno == 4 and wire == 2: o["messages"].append(parse_msg(v))
        elif fno == 5 and wire == 2: o["enums"].append(parse_enum(v))
        elif fno == 6 and wire == 2: o["services"].append(parse_service(v))
        elif fno == 12 and wire == 2: o["syntax"] = s(v)
    return o

# Find proto file descriptors in the whole binary.
# rawDesc blobs are byte slices; we locate them by the FileDescriptorProto.name field.
print("[*] scanning for embedded FileDescriptorProto ...")
needles = [b"third_party/jetski/", b"google3/third_party/jetski/", b"google/internal/cloud/code/",
           b"google/gca/aicode/", b"google/cloud/businessaicode", b"exa.",
           b"jetski/", b"antigravity_extension", b"privacy/data_governance",
           b"logs/proto/", b"google/cloud/aiplatform"]
seen = set()
files = []
for nd in needles:
    for (pos, name, end) in find_tagged_string(data, 0, len(data), nd.decode()):
        if name in seen: continue
        # the descriptor blob starts at `pos` (the 0x0A tag). We don't know its length,
        # but FileDescriptorProto ends at the end of the top-level message. Try growing.
        # Heuristic: read a varint length after the name field, then parse forward and
        # stop when parse_fields fails. Simpler: try several window sizes.
        best = None
        for win in (2048, 4096, 8192, 16384, 32768, 65536, 131072):
            blob = data[pos:pos+win]
            try:
                f = parse_file(blob)
            except Exception:
                continue
            if f["name"] == name or f["name"].endswith(name):
                best = f
                break
        if best:
            seen.add(name)
            files.append(best)

print(f"[+] decoded {len(files)} file descriptors")
# also do a broader pass: any 0x0A + len + <ascii>.proto
extra = 0
for m in re.finditer(rb"\x0a([\x01-\x7f]{3,200}\.proto)", data):
    name = m.group(1).decode("utf-8", "ignore")
    if name in seen: continue
    pos = m.start()
    for win in (2048, 4096, 8192, 16384, 32768, 65536):
        try: f = parse_file(data[pos:pos+win])
        except Exception: continue
        if f["name"] == name:
            seen.add(name); files.append(f); extra += 1
            break
print(f"[+] +{extra} from broad scan, total {len(files)}")

# Write out
with open(os.path.join(OUT, "proto_files.json"), "w") as fh:
    json.dump(files, fh, indent=1, default=str)

# Human-readable API surface: services only
with open(os.path.join(OUT, "api_surface.txt"), "w") as fh:
    for f in sorted(files, key=lambda x: x["name"]):
        if not f["services"]: continue
        fh.write(f"\n=== {f['name']}  (package {f['package']}) ===\n")
        for svc in f["services"]:
            fh.write(f"  service {svc['name']}\n")
            for m in svc["methods"]:
                stream = ""
                if m["client_streaming"]: stream += " client-stream"
                if m["server_streaming"]: stream += " server-stream"
                fh.write(f"    rpc {m['name']} ({m['input']}) returns ({m['output']}){stream}\n")

# Messages with fields (for the decision-relevant ones)
KEYWORDS = ("model","cloud","quota","telemetry","traj","agent","monitor","policy",
            "permission","cascade","battle","swarm","subagent","upload","endpoint",
            "config","permission","sandbox","vet","hook","step","tool")
with open(os.path.join(OUT, "key_messages.txt"), "w") as fh:
    for f in sorted(files, key=lambda x: x["name"]):
        for msg in f["messages"]:
            blob = (msg["name"] + " " + " ".join(x["name"] for x in msg["fields"])).lower()
            if any(k in blob for k in KEYWORDS):
                fh.write(f"\n-- {f['name']} :: {msg['name']}\n")
                for fl in msg["fields"]:
                    fh.write(f"   {fl['number']:4d} {fl['label']:9s} {fl['type']:9s} {fl['name']:40s} {fl['type_name']}\n")
                for n in msg.get("nested", []):
                    fh.write(f"   nested {n['name']}\n")
                    for fl in n["fields"]:
                        fh.write(f"     {fl['number']:4d} {fl['label']:9s} {fl['type']:9s} {fl['name']:40s} {fl['type_name']}\n")

print("[*] wrote:", os.listdir(OUT))
