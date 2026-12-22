#!/usr/bin/env python3
"""Build the 6.x variant of the Qualcomm perf HAL's targetresourceconfigs.xml (see perf_nodes_6x, customize.sh).

    perf_nodes_6x.py <commonresourceconfigs.xml> <targetresourceconfigs.xml> <perf_nodes_6x> <out.xml>

The output is the stock target file with one <Config MajorValue MinorValue Node/> override per table line: an
all-targets Node override the stock file already has for that resource is rewritten in place, the others are added
before </PerfResources>. Exits non-zero (the build aborts) when a table line does not match the stock files or the
result does not resolve exactly as intended.
"""
import re
import sys
import xml.etree.ElementTree as ET

TARGET = "yupik"


def resolve(common_path, target_path):
    """(major, minor) -> [node, supported] as the HAL resolves it for TARGET: the common file, then the target
    file's Config entries in file order (entries for another Target skipped)."""
    res = {}
    major = None
    for e in ET.parse(common_path).getroot().iter():
        if e.tag == "Major":
            major = int(e.get("OpcodeValue"), 16)
        elif e.tag == "Minor":
            res[(major, int(e.get("OpcodeValue"), 16))] = [e.get("Node"), e.get("Supported", "yes").lower() != "no"]
    for e in ET.parse(target_path).getroot().iter("Config"):
        if e.get("Target") not in (None, TARGET):
            continue
        k = (int(e.get("MajorValue"), 16), int(e.get("MinorValue"), 16))
        if k not in res:
            sys.exit("target file overrides unknown resource %#x/%#x" % k)
        if e.get("Node") is not None:
            res[k][0] = e.get("Node")
        if e.get("Supported") is not None:
            res[k][1] = e.get("Supported").lower() != "no"
    return res


def read_table(path):
    rows = []
    for n, line in enumerate(open(path), 1):
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        f = line.split()
        if len(f) != 4 or not all(re.fullmatch(r"0x[0-9A-Fa-f]+", x) for x in f[:2]) or \
                not all(re.fullmatch(r"/[A-Za-z0-9_./%-]+", x) for x in f[2:]):
            sys.exit("perf_nodes_6x line %d: want <Major> <Minor> <5.4 node> <6.x node>: %s" % (n, line))
        rows.append((int(f[0], 16), int(f[1], 16), f[2], f[3]))
    if not rows or len({r[:2] for r in rows}) != len(rows):
        sys.exit("perf_nodes_6x: empty or a resource listed twice")
    return rows


def main():
    if len(sys.argv) != 5:
        sys.exit(__doc__)
    common, target, table, out = sys.argv[1:5]
    rows = read_table(table)
    before = resolve(common, target)
    for ma, mi, old, new in rows:
        if (ma, mi) not in before:
            sys.exit("resource %#x/%#x is not in commonresourceconfigs.xml" % (ma, mi))
        node, supported = before[(ma, mi)]
        if node != old:
            sys.exit("resource %#x/%#x resolves to %s on 5.4, perf_nodes_6x says %s" % (ma, mi, node, old))
        if not supported:
            sys.exit("resource %#x/%#x is marked unsupported for %s" % (ma, mi, TARGET))
        if old == new:
            sys.exit("resource %#x/%#x: the 6.x node equals the 5.4 node" % (ma, mi))
        # the HAL fills the same placeholders into either path
        if re.findall(r"%.|cpu0", old) != re.findall(r"%.|cpu0", new):
            sys.exit("resource %#x/%#x: the 6.x node has other placeholders than the 5.4 node" % (ma, mi))

    lines = open(target).read().split("\n")
    todo = {(ma, mi): new for ma, mi, old, new in rows}
    for i, l in enumerate(lines):
        m = re.fullmatch(r'(\s*<Config MajorValue="(0x[0-9A-Fa-f]+)" MinorValue="(0x[0-9A-Fa-f]+)" Node=")([^"]+)(" />.*)', l)
        if m and (int(m.group(2), 16), int(m.group(3), 16)) in todo:
            lines[i] = m.group(1) + todo.pop((int(m.group(2), 16), int(m.group(3), 16))) + m.group(5)
    add = ["        <!-- 6.x kernel nodes (target/a52sxq/patches/kernel_6x_mode/perf_nodes_6x) -->"]
    for ma, mi, old, new in rows:
        if (ma, mi) in todo:
            add.append('        <Config MajorValue="0x%X" MinorValue="0x%X" Node="%s" />' % (ma, mi, new))
    end = [i for i, l in enumerate(lines) if l.strip() == "</PerfResources>"]
    if len(end) != 1:
        sys.exit("targetresourceconfigs.xml: expected exactly one </PerfResources> line")
    lines[end[0]:end[0]] = add + [""]
    with open(out, "w") as f:
        f.write("\n".join(lines))

    after = resolve(common, out)
    want = {k: list(v) for k, v in before.items()}
    for ma, mi, old, new in rows:
        want[(ma, mi)] = [new, True]
    if after != want:
        bad = sorted(k for k in want if after.get(k) != want[k])
        sys.exit("the 6.x file does not resolve as intended: " + ", ".join("%#x/%#x" % k for k in bad))
    print("    %d perf HAL resources moved to their 6.x nodes" % len(rows))


if __name__ == "__main__":
    main()
