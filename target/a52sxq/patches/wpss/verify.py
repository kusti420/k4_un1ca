"""Check the A52s WPSS layout after vendor files have been staged."""
import hashlib
from pathlib import Path
import re
import sys

FILES = {"wpss.mdt", *(f"wpss.b{i:02}" for i in range(8))}
SELECTORS = {(model, rev) for model, revisions in
             (("a528b", range(2, 12)), ("a528n", range(1, 8))) for rev in revisions}
TRIGGER = re.compile(r"on fs && property:ro\.boot\.rp=([1-9][0-9]*) && property:ro\.boot\.em\.model=SM-(A528[BN])")


def read_groups(vendor):
    groups = {}
    key = None
    for raw in (vendor / "etc/init/wifi_firmware.rc").read_text().splitlines():
        line = raw.partition("#")[0].strip()
        if not line:
            continue
        if line == "on early-init":
            key = None
            continue
        match = TRIGGER.fullmatch(line)
        if match:
            rev, model = match.groups()
            key = model.lower(), int(rev)
            if key in groups:
                raise ValueError(f"duplicate WPSS selector {key}")
            groups[key] = {}
            continue
        if key is None or not line.startswith("mount "):
            raise ValueError(f"unexpected WPSS rule {line}")
        _, kind, src, dst, mode = line.split()
        name = Path(dst).name
        if (kind, dst, mode) != ("none", f"/vendor/firmware/{name}", "bind") or name in groups[key]:
            raise ValueError(f"{key} invalid mount {line}")
        if not re.fullmatch(r"/vendor/firmware/wlan/a528[bn]/rev[0-9]+/wpss\.(mdt|b0[0-7])", src):
            raise ValueError(f"{key} invalid WPSS source {src}")
        groups[key][name] = vendor / src.removeprefix("/vendor/")
    if groups.keys() != SELECTORS:
        raise ValueError(f"unexpected or missing selectors {groups.keys() ^ SELECTORS}")
    return groups


def check_set(key, files):
    mdt = files["wpss.mdt"].read_bytes()
    # These split A52s images carry a 340-byte ELF header and program table,
    # then b01 with a SHA-384 table starting at byte 168. Slot 1 is reserved.
    if len(mdt) != 7188 or mdt[:340] != files["wpss.b00"].read_bytes() or mdt[340:] != files["wpss.b01"].read_bytes():
        raise ValueError(f"{key} split header does not match {files['wpss.mdt']}")
    for i in (0, 2, 3, 4, 5, 6, 7):
        path = files[f"wpss.b{i:02}"]
        start = 340 + 168 + i * 48
        if hashlib.sha384(path.read_bytes()).digest() != mdt[start:start + 48]:
            raise ValueError(f"{key} WPSS slot {i} does not match {path}")


def check(vendor):
    groups = read_groups(vendor)
    base = {name: vendor / "firmware" / name for name in FILES}
    check_set("unmounted", base)
    for key, mounts in groups.items():
        required = {"wpss.b01", "wpss.mdt"} if key == ("a528n", 1) else FILES
        if mounts.keys() != required:
            raise ValueError(f"{key} unexpected or missing mounts {mounts.keys() ^ required}")
        model, rev = key
        if mounts["wpss.mdt"] != vendor / f"firmware/wlan/{model}/rev{rev}/wpss.mdt":
            raise ValueError(f"{key} wrong firmware revision")
        check_set(key, {**base, **mounts})
    print(f"WPSS verified base and {len(groups)} selectors with {sum(map(len, groups.values()))} mounts")


if __name__ == "__main__":
    check(Path(sys.argv[1]))
