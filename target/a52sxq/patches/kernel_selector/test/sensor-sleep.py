#!/usr/bin/env python3
"""The 6.12 packages must tell the sensor DSP that the phone sleeps.

Without smp2p_sleepstate the DSP keeps sending sensor data in standby and every message ends a suspend.
Both halves are needed: the module (loaded after smp2p) and an smp2p.ko that enables its wake source,
otherwise lift-to-wake and AOD tap could not wake the phone.

Usage: sensor-sleep.py [PACKAGE.zip ...]   default: both packages of this tree
"""
import pathlib, re, subprocess, sys, tempfile, zipfile

RAMDISK = "kernel/vendor-ramdisk-a52.cpio.lz4"
WAKE = "device_wakeup_enable"


def cpio(data):
    """name -> bytes of a newc archive. Raises on anything that is not one."""
    out, at = {}, 0
    while True:
        head = data[at:at + 110]
        if head[:6] not in (b"070701", b"070702"):
            raise ValueError(f"no cpio header at {at}")
        field = [int(head[6 + 8 * i:14 + 8 * i], 16) for i in range(13)]
        size, length = field[6], field[11]
        name = data[at + 110:at + 110 + length - 1].decode()
        start = (at + 110 + length + 3) & ~3
        if name == "TRAILER!!!":
            return out
        out[name] = data[start:start + size]
        at = (start + size + 3) & ~3


def imports(ko):
    with tempfile.NamedTemporaryFile(suffix=".ko") as f:
        f.write(ko)
        f.flush()
        r = subprocess.run(["readelf", "-Ws", f.name], capture_output=True, check=True)
    return {l.split()[-1] for l in r.stdout.decode().splitlines() if " UND " in l and l.split()[-1] != "UND"}


def problems(files, needed=imports):
    """What is wrong with this ramdisk, as a list of sentences."""
    bad = []
    mod = {n.rsplit("/", 1)[-1]: b for n, b in files.items() if n.endswith(".ko")}
    load = [l.strip().rsplit("/", 1)[-1] for n, b in files.items() if n.rsplit("/", 1)[-1] == "modules.load"
            for l in b.decode().splitlines() if l.strip()]
    if "smp2p.ko" not in mod or "smp2p.ko" not in load:
        return ["smp2p.ko is not in the ramdisk and modules.load"]
    if "smp2p_sleepstate.ko" not in mod:
        bad.append("smp2p_sleepstate.ko is not in the ramdisk")
    if "smp2p_sleepstate.ko" not in load:
        bad.append("smp2p_sleepstate.ko is not in modules.load")
    elif load.index("smp2p_sleepstate.ko") < load.index("smp2p.ko"):
        bad.append("smp2p_sleepstate.ko loads before smp2p.ko")
    if WAKE not in needed(mod["smp2p.ko"]):
        bad.append(f"smp2p.ko does not call {WAKE}: the DSP could not wake the phone")
    if "smp2p_sleepstate.ko" in mod:
        magic = [re.search(rb"vermagic=([^\0]+)", mod[m]) for m in ("smp2p.ko", "smp2p_sleepstate.ko")]
        if not all(magic) or magic[0][1] != magic[1][1]:
            bad.append("smp2p.ko and smp2p_sleepstate.ko are not built for the same kernel")
    return bad


def selftest():
    """Every rule must fire on its own fault, and only then."""
    ko = b"vermagic=6.12 x\0"
    good = {"lib/modules/smp2p.ko": ko, "lib/modules/smp2p_sleepstate.ko": ko,
            "lib/modules/modules.load": b"smp2p.ko\nsmp2p_sleepstate.ko\n"}
    yes, no = (lambda _: {WAKE}), (lambda _: set())
    assert problems(good, yes) == []
    faults = [
        ({k: v for k, v in good.items() if "sleepstate" not in k}, yes, "not in the ramdisk"),
        ({**good, "lib/modules/modules.load": b"smp2p.ko\n"}, yes, "not in modules.load"),
        ({**good, "lib/modules/modules.load": b"smp2p_sleepstate.ko\nsmp2p.ko\n"}, yes, "before"),
        (good, no, "could not wake"),
        ({**good, "lib/modules/smp2p_sleepstate.ko": b"vermagic=5.4 x\0"}, yes, "same kernel"),
        ({}, yes, "smp2p.ko is not"),
    ]
    for files, need, text in faults:
        got = problems(files, need)
        assert len(got) == 1 and text in got[0], (text, got)


def main():
    selftest()
    here = pathlib.Path(__file__).resolve().parent.parent / "prebuilt"
    todo = [pathlib.Path(a) for a in sys.argv[1:]] or [
        here / "6.12-susfs/a52s-k612-oneui9-susfs-twrp.zip", here / "6.12/a52s-k612-oneui9-twrp.zip"]
    failed = False
    for path in todo:
        with zipfile.ZipFile(path) as z:
            raw = subprocess.run(["lz4", "-dc"], input=z.read(RAMDISK), capture_output=True, check=True).stdout
        bad = problems(cpio(raw))
        failed |= bool(bad)
        print(f"{path.name}: " + ("; ".join(bad) if bad else "ok"))
    sys.exit(failed)


if __name__ == "__main__":
    main()
