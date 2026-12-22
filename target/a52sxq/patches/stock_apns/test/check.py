"""Independent comparison using original input order within each network."""
from collections import defaultdict
from pathlib import Path
import sys
import xml.etree.ElementTree as ET
import zlib


def groups(path):
    result = defaultdict(list)
    root = ET.parse(path).getroot()
    if root.tag != "apns" or root.get("version") != "8":
        raise ValueError("unexpected schema")
    for row in root:
        result[row.attrib["mcc"], row.attrib["mnc"]].append(row.attrib)
    return dict(result)


stock, donor, output = map(Path, sys.argv[1:4])
mode = sys.argv[4]
a, b, actual = map(groups, (stock, donor, output))
missing = a.keys() - b.keys()
if len(missing) != 25 or sum(len(a[k]) for k in missing) != 153:
    sys.exit("review changed stock coverage")
if mode in ("changed", "conflict"):
    tree = ET.parse(donor)
    root = tree.getroot()
    if mode == "changed":
        root.set("version", "9")
    else:
        ET.SubElement(root, "apn", mcc="708", mnc="00", type="default")
    tree.write(output)
    sys.exit(0)
lost = a.keys() - actual.keys()
if mode == "before":
    if lost != missing or actual != b:
        sys.exit("invalid baseline")
    print("baseline missing", len(lost), "groups")
    sys.exit(0)
if mode != "after" or lost:
    sys.exit(f"missing stock groups: {len(lost)}")
if actual != {**a, **b}:
    sys.exit("donor record changed or restoration incomplete")
raw, data = donor.read_bytes(), output.read_bytes()
if not data.startswith(raw.rsplit(b"</apns>", 1)[0]) or zlib.crc32(raw) == zlib.crc32(data):
    sys.exit("donor bytes changed or update checksum collision")
print("retained", sum(map(len, b.values())), "donor records, restored 153, missing 0")
