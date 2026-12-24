#!/usr/bin/env python3
"""The 6.x top-app CPU share: one value in init and in HYPER's 6.x config, 6.x only, stock file untouched.

Runs the HYPER vendor file step of customize.sh itself on a small stock-like file (or on the file named in argv[1]).
"""
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

here = Path(__file__).resolve().parent.parent
rc = (here / "a52sxq_kernel_6x.rc").read_text()
build = (here / "customize.sh").read_text()
NODE = "/dev/cpuctl/top-app/cpu.shares"

writes = []
trigger = None
for line in rc.splitlines():
    if line.startswith("on "):
        trigger = line
    elif NODE in line and not line.lstrip().startswith("#"):
        writes.append((trigger, line.split()))
assert len(writes) == 1, f"expected one init write of {NODE}, found {writes}"
trigger, words = writes[0]
assert trigger == ("on early-boot && property:ro.boot.a52sxq.k612vb=1 && property:sys.a52sxq.k6x_perf=on"), trigger
assert words[:2] == ["write", NODE] and len(words) == 3, words
share = int(words[2])
assert 1024 < share <= 262144, share


def resource(name, path, default):
    return ('    {\n      "Name": "%s",\n      "BoostPath" : "%s",\n      "DefaultValue": "%s",\n'
            '      "MaxValue": "99999",\n      "MinValue": "1"\n    }' % (name, path, default))


DDR = "/sys/class/devfreq/soc:qcom,cpu4-cpu-ddr-latfloor/"
SHARES = [("DEX2OAT_SHARE", "/dev/cpuctl/dex2oat/cpu.shares"), ("TOPAPP_SHARE", NODE),
          ("FOREGROUND_SHARE", "/dev/cpuctl/foreground/cpu.shares")]


def fixture(shares, default="1024"):
    ddr = ['    {\n      "Name": "%s",\n      "BoostPath" : "%s%s",\n      "DefaultValue": "0"\n    }' % (n, DDR, f)
           for n, f in (("DDRMinFreq", "min_freq"), ("DDRMaxFreq", "max_freq"))]
    return '{\n  "Resources": [\n' + ",\n".join(ddr + [resource(n, p, default) for n, p in shares]) + "\n  ]\n}\n"


start = build.index('HYPV="$WORK_DIR/vendor/etc/hyper/config_vendor.json"')
end = build.index('SET_METADATA "vendor" "etc/k6x/hyper/config_vendor.json"')


def run(stock):
    with tempfile.TemporaryDirectory() as tmp:
        w = Path(tmp)
        (w / "vendor/etc/hyper").mkdir(parents=True)
        (w / "vendor/etc/k6x/hyper").mkdir(parents=True)
        (w / "vendor/etc/init/hw").mkdir(parents=True)
        modes = "".join(f"    {t} {DDR}{n}\n" for t in ("chmod 0664", "chown root system")
                        for n in ("min_freq", "max_freq"))
        (w / "vendor/etc/init/hw/init.samsung.rc").write_text("on boot\n" + modes)
        src = w / "vendor/etc/hyper/config_vendor.json"
        src.write_text(stock)
        script = ('ABORT() { echo "ABORT: $*" >&2; exit 1; }\nWORK_DIR="$1" SRC="$2" K6X="$1/vendor/etc/k6x"\n'
                  + build[start:end])
        r = subprocess.run(["bash", "-c", script, "t", str(w), str(here)], capture_output=True, text=True)
        assert src.read_text() == stock, "the stock (5.4) file was changed"
        out = w / "vendor/etc/k6x/hyper/config_vendor.json"
        return r, out.read_text() if out.exists() else ""


stock = Path(sys.argv[1]).read_text() if len(sys.argv) > 1 else fixture(SHARES)
r, text = run(stock)
assert r.returncode == 0, r.stderr


def defaults(s):
    found = {}

    def walk(o):
        if isinstance(o, dict):
            if str(o.get("BoostPath", "")).endswith("/cpu.shares"):
                found[o["Name"]] = o["DefaultValue"]
            o = list(o.values())
        if isinstance(o, list):
            for v in o:
                walk(v)
    walk(json.loads(s))
    return found


before, after = defaults(stock), defaults(text)
assert before["TOPAPP_SHARE"] == "1024", before
assert after == {**before, "TOPAPP_SHARE": str(share)}, (share, after)
changed = [b for a, b in zip(stock.splitlines(), text.splitlines()) if a != b]
assert len(changed) == 3 and len(stock.splitlines()) == len(text.splitlines()), changed

for what, bad in (("no top-app resource", fixture([SHARES[0], SHARES[2]])),
                  ("another stock default", fixture(SHARES, "2048"))):
    assert run(bad)[0].returncode != 0, f"build must stop: {what}"
print(f"top-app cpu.shares {share}: init and HYPER agree, 6.x only, stock file untouched, 2 abort cases")
