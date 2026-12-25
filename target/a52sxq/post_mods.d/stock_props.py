"""stock_props.py [--odm] STOCK WORK: no property the A52s' own vendor or odm sets may be missing from the ROM.

Exit 1 and one line per property. Changed values are not judged.
"""
import pathlib, sys

FILES = ("odm/etc/build.prop", "vendor/build.prop", "vendor/default.prop")
GONE = {"ro.hwui.use_vulkan": "empty on stock, dropped by patches/hwui_vulkan_default"}


def props(path):
    lines = path.read_text(encoding="utf-8", errors="replace").split("\n")
    return dict(l.strip().split("=", 1) for l in lines if "=" in l and not l.lstrip().startswith("#"))


def lost(stock, work, files=FILES):
    want, have = {}, {}
    for f in files:
        assert (stock / f).is_file() and (work / f).is_file(), f"cannot look: {f} missing in stock or in the ROM"
        want.update({k: (f, v) for k, v in props(stock / f).items()})
        have.update(props(work / f))
    assert want, "cannot look: stock sets no property"
    return [f"{f}: {k}={v}" for k, (f, v) in want.items() if k not in have and k not in GONE]


if __name__ == "__main__":
    args = [a for a in sys.argv[1:] if a != "--odm"]
    files = FILES[:1] if "--odm" in sys.argv else FILES
    try:
        bad = lost(pathlib.Path(args[0]), pathlib.Path(args[1]), files)
    except AssertionError as e:
        sys.exit(f"stock_props: {e}")
    if bad:
        sys.exit("stock_props: stock property lost\n  " + "\n  ".join(bad))
    print(f"stock_props: every stock property of {', '.join(files)} is there")
