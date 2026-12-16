#!/usr/bin/env python3
"""strip_hosts.py <hosts-file> <begin-marker> <end-marker>

Remove the marked containment block from a hosts file, leaving every other
line byte-identical. Writes a timestamped backup first. Used by
remove_containment.sh; safe to run directly.
"""
import sys, os, time

if len(sys.argv) != 4:
    print(__doc__)
    sys.exit(2)
hosts, begin, end = sys.argv[1], sys.argv[2], sys.argv[3]
begin, end = begin.strip(), end.strip()

lines = open(hosts).read().splitlines(keepends=True)
backup = f"{hosts}.jetski-harness.bak.{time.strftime('%Y%m%d%H%M%S')}"
open(backup, "w").write("".join(lines))

out, dropping, removed = [], False, 0
for ln in lines:
    if ln.strip() == begin:
        dropping = True
    if ln.strip() == end:
        if dropping:
            removed += 1
        dropping = False
        continue
    if dropping:
        removed += 1
        continue
    out.append(ln)

tmp = hosts + ".jetski-harness.new"
open(tmp, "w").write("".join(out))
os.replace(tmp, hosts)
print(f"[containment] removed {removed} marked line(s); backup: {backup}")
