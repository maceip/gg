#!/usr/bin/env python3
"""Recover name -> (entry address, size) from a stripped Go Mach-O's pclntab ftab.
Produces a Ghidra/IDA/Binary-Ninja importable symbol map."""
import struct, sys, os

BIN = sys.argv[1]
OUT = sys.argv[2] if len(sys.argv) > 2 else "/tmp/jetski_syms"
os.makedirs(OUT, exist_ok=True)
data = open(BIN, "rb").read()

# --- Mach-O: find __TEXT,__lrodata_gopcln and __TEXT,__text ---
def macho_sections(buf):
    magic,_,_,_,ncmds,_,_,_ = struct.unpack_from("<IIIIIIII", buf, 0)
    assert magic == 0xFEEDFACF
    off, secs = 32, {}
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", buf, off)
        if cmd == 0x19:
            nsects = struct.unpack_from("<I", buf, off+64)[0]
            so = off + 72
            for _ in range(nsects):
                sect = buf[so:so+16].split(b"\0")[0].decode()
                seg  = buf[so+16:so+32].split(b"\0")[0].decode()
                addr, size, s_off = struct.unpack_from("<QQI", buf, so+32)
                secs[(seg, sect)] = (addr, size, s_off)
                so += 80
        off += cmdsize
    return secs

secs = macho_sections(data)
pcln_addr, pcln_size, pcln_off = secs[("__TEXT", "__lrodata_gopcln")]
text_addr, text_size, text_off = secs[("__TEXT", "__text")]
print(f"[+] gopcln  addr=0x{pcln_addr:x} size=0x{pcln_size:x} fileoff=0x{pcln_off:x}")
print(f"[+] text    addr=0x{text_addr:x} size=0x{text_size:x} fileoff=0x{text_off:x}")

pcln = data[pcln_off:pcln_off+pcln_size]

# --- pcHeader (go1.18+/magic 0xfffffff1) ---
hdr = None
for i in range(0, 0x200, 4):
    if struct.unpack_from("<I", pcln, i)[0] in (0xfffffff0, 0xfffffff1, 0xfffffff2, 0xfffffff3):
        hdr = i; break
magic  = struct.unpack_from("<I", pcln, hdr)[0]
p = hdr + 8
nfunc  = struct.unpack_from("<q", pcln, p)[0]; p += 8
nfiles = struct.unpack_from("<q", pcln, p)[0]; p += 8
offs = [struct.unpack_from("<q", pcln, p+8*k)[0] for k in range(6)]
print(f"[+] magic=0x{magic:x} nfunc={nfunc} nfiles={nfiles} offsets={offs}")

# Empirically (this build, flag nogolistexportnewformat): the 5 real table
# offsets are offs[1..5]; offs[0] is 0/padding. Validate by checking that
# a name table actually lives at the candidate.
funcname_off = offs[1] if offs[0] == 0 else offs[0]
cu_off, filetab_off, pctab_off, pcln_off_rel = offs[2], offs[3], offs[4], offs[5]
print(f"[+] funcnametab @ {funcname_off}   cutab @ {cu_off}   ftab @ {pcln_off_rel}")

funcnametab = pcln[funcname_off:cu_off]
print(f"[+] funcnametab bytes = {len(funcnametab)}")

# --- ftab: nfunc x {entryoff u32, funcoff u32}  (go1.18+ 8-byte entries) ---
# _func at funcoff: entryOff i32, nameOff i32, args i32, deferreturn u32,
#                  pcsp u32, pcfile u32, pcln u32, npcdata u32, cuOffset u32,
#                  startLine i32, funcID u8, flag u8, pad u8, nfuncdata u8
ftab = pcln_off_rel
ENT = 8
print(f"[+] reading {nfunc} ftab entries from {ftab}")
if ftab + nfunc*ENT > len(pcln):
    print("[!] ftab would overrun section; trying 12-byte entries")
    ENT = 12

def func_name_at(funcoff):
    # funcoff is an offset from the START OF THE FTAB to the _func struct.
    base = ftab + funcoff
    if base + 8 > len(pcln):
        return None
    nameOff = struct.unpack_from("<i", pcln, base + 4)[0]
    if nameOff < 0 or nameOff >= len(funcnametab):
        return None
    end = funcnametab.find(b"\0", nameOff)
    if end < 0: end = min(nameOff + 300, len(funcnametab))
    return funcnametab[nameOff:end].decode("utf-8", "replace")

# validate with the first few entries
for k in range(3):
    eo, fo = struct.unpack_from("<II", pcln, ftab + k*ENT)
    print(f"    probe[{k}] entryoff=0x{eo:x} funcoff=0x{fo:x} name={func_name_at(fo)!r}")

rows = []
prev_eo = None
for k in range(nfunc):
    base = ftab + k*ENT
    if base + ENT > len(pcln): break
    entryoff, funcoff = struct.unpack_from("<II", pcln, base)
    name = func_name_at(funcoff)
    if not name: continue
    rows.append((entryoff, name))

rows.sort()
print(f"[+] recovered {len(rows)} named functions")

# sizes from consecutive entryoff (last gets text end)
VBASE = text_addr   # entryoff is relative to runtime.text == __TEXT,__text vmaddr
lines_ida = []
lines_csv = ["address,size,name"]
prev_addr, prev_name = None, None
for i, (eo, name) in enumerate(rows):
    addr = VBASE + eo
    nxt = (VBASE + rows[i+1][0]) if i+1 < len(rows) else (text_addr + text_size)
    size = max(0, nxt - addr)
    lines_ida.append(f"0x{addr:016x} {size:8d} {name}")
    lines_csv.append(f"0x{addr:016x},{size},{name}")

open(os.path.join(OUT, "symbols_ida.txt"), "w").write("\n".join(lines_ida) + "\n")
open(os.path.join(OUT, "symbols.csv"), "w").write("\n".join(lines_csv) + "\n")
print(f"[+] wrote {len(lines_ida)} symbols to {OUT}/symbols_ida.txt and symbols.csv")

# quick sanity
if rows:
    print(f"[+] sample: {rows[0][1]} @ 0x{VBASE+rows[0][0]:x}")
    print(f"[+] sample: {rows[len(rows)//2][1]} @ 0x{VBASE+rows[len(rows)//2][0]:x}")
