"""Append reviewed stock-only PLMNs without reserializing any donor rows."""
import hashlib
import json
import os
from pathlib import Path
import stat
import sys
import tempfile
import xml.etree.ElementTree as ET
import zipfile
import zlib

# MNC width matters. Never match an alternate spelling or a partial group.
CODES = """
310120 311870 312530 376360 44007 44008 44052 44053 44055 44056
44070 44071 44072 44073 44074 44075 44076 44077 44078 44079
44088 44089 44170 70800 712030
""".split()
# Canonical records match both FWK4 and AGYA2. Do not copy credentials into git.
REVIEWED = "5686dfc668bc3cdc8a5fe3bbaa8e0eb1fca4b32f86ff8cbb80c57ff36d63990f"


def parse(data):
    root = ET.fromstring(data)
    if root.tag != "apns" or root.get("version") != "8":
        raise ValueError("unreviewed APN schema")
    groups = {}
    for row in root:
        if row.tag != "apn" or len(row) or len(row.attrib["mcc"]) != 3:
            raise ValueError("unreviewed APN record")
        code = row.attrib["mcc"] + row.attrib["mnc"]
        groups.setdefault(code, []).append(row.attrib)
    return root, groups


def restore(stock, data):
    _, source = parse(stock)
    root, current = parse(data)
    rows = [row for code in CODES for row in source[code]]
    encoded = json.dumps(rows, sort_keys=True, separators=(",", ":")).encode()
    if hashlib.sha256(encoded).hexdigest() != REVIEWED:
        raise ValueError("stock profiles changed, review before adding")
    additions = []
    for code in CODES:
        if code not in current:
            additions.extend(source[code])
        elif current[code] != source[code]:
            raise ValueError("donor now defines " + code)
    if not additions:
        return data
    prefix, end, tail = data.rpartition(b"</apns>")
    if not end or tail.strip():
        raise ValueError("unexpected APN footer")
    extra = b"".join(b"  " + ET.tostring(ET.Element("apn", r), encoding="utf-8")
                     + b"\n" for r in additions)
    result = prefix + extra + end + tail
    merged, _ = parse(result)
    if [r.attrib for r in merged] != [r.attrib for r in root] + additions:
        raise ValueError("APN round trip changed records")
    return result


def main(stock, target):
    if target.is_symlink() or target.samefile(stock):
        raise ValueError("expected separate APN work file")
    original = target.read_bytes()
    result = restore(stock.read_bytes(), original)
    # Samsung stores the sum of two independent CRCs. Keep the provider gate
    # tied to the exact packaged input, including the framework resource.
    with zipfile.ZipFile(target.parents[1] / "framework/framework-res.apk") as apk:
        effective = zlib.crc32(result) + zlib.crc32(apk.read("res/xml/apns.xml"))
    patch = Path(__file__).with_name("0001-refresh-stock-apns.patch").read_text()
    if patch.count(f"+    const-wide v2, {effective:#x}L\n") != 1:
        raise ValueError("review provider signature for changed APN inputs")
    if result == original:
        return
    with tempfile.NamedTemporaryFile(dir=target.parent, delete=False) as out:
        path = Path(out.name)
        try:
            out.write(result)
            out.flush()
            os.fchmod(out.fileno(), stat.S_IMODE(target.stat().st_mode))
            out.close()
            os.replace(path, target)
            if target.read_bytes() != result:
                raise ValueError("APN output did not persist")
        finally:
            path.unlink(missing_ok=True)


if __name__ == "__main__":
    main(*map(Path, sys.argv[1:]))
