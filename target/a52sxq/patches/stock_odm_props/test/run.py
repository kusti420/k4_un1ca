#!/usr/bin/env python3
"""stock_odm_props: the real customize.sh and SET_PROP on the real odm files or a fixture; the lost-property check finds a planted loss.

--before: judge the ROM's odm without the patch (must fail).
"""
import os, pathlib, subprocess, sys, tempfile
M = pathlib.Path(__file__).resolve().parents[1]; ROOT = M.parents[3]
sys.path.insert(0, str(M.parents[1] / "post_mods.d")); sys.dont_write_bytecode = True
import stock_props as s
FW = next((p for p in (pathlib.Path(os.environ.get("FW_DIR") or "/none"), ROOT / "out/fw",
           pathlib.Path.home() / "agents/claude-handoff/oneui9-205-private/out/fw") if (p / "SM-A528B_BTU/odm").is_dir()), None)
KEY = "ro.vendor.qti.va_odm.support"; ODM = s.FILES[0]
stock, donor = f"ro.odm.build.id=A\n{KEY}=1\n", "ro.odm.build.id=B\n# end of file\n"
if FW: stock, donor = ((FW / p / ODM).read_text() for p in ("SM-A528B_BTU", "SM-S948B_EUX"))
SE = "system/system/system_ext/etc/selinux"
LABEL = f"{KEY}       u:object_r:vendor_exported_odm_prop:s0 exact bool\n"; RULE = "(allow vendor_init vendor_exported_odm_prop (property_service (set)))\n"

if FW:   # the S26 firmware the ROM takes both files from: a wrong place or wording must fail here, not in the build (2026-12-25)
    D = FW / "SM-S948B_EUX" / SE.removeprefix("system/system/")
    LABEL, RULE = ((D / n).read_text() for n in ("system_ext_property_contexts", "system_ext_sepolicy.cil"))


def build(stock=stock, donor=donor, label=LABEL, rule=RULE, patch=True):
    with tempfile.TemporaryDirectory() as d:
        w, f = pathlib.Path(d) / "w", pathlib.Path(d) / "fw/SM-A528B_BTU"
        files = {w / ODM: donor, f / ODM: stock, w / SE / "system_ext_property_contexts": label, w / SE / "system_ext_sepolicy.cil": rule}
        for p, t in files.items(): p.parent.mkdir(parents=True, exist_ok=True); p.write_text(t)
        rc = 0; err = ""
        if patch:
            r = subprocess.run(["bash", "-c", '. "$SRC_DIR/scripts/utils/common_utils.sh"; LOG() { :; }; LOGW() { :; }; LOGE() { echo "$1" >&2; }; ABORT() { echo "$1" >&2; exit 9; }; . "%s"' % (M / "customize.sh")],
                               capture_output=True, text=True, env=dict(PATH="/usr/bin:/bin", WORK_DIR=str(w), FW_DIR=d + "/fw", SRC_DIR=str(ROOT), TARGET_FIRMWARE="SM-A528B/BTU/1", TARGET_OS_BUILD_SYSTEM_EXT_PARTITION="false"))
            rc, err = r.returncode, r.stderr
        return rc, s.lost(f, w, (ODM,)), (w / ODM).read_text(), err


before = build(patch=False)[1]; assert before == [f"{ODM}: {KEY}=1"], before
if "--before" in sys.argv: sys.exit("FAIL without the patch, lost: " + ", ".join(before))
rc, bad, text, err = build(); assert rc == 0 and not bad and text.count(KEY + "=1") == 1, (rc, bad, err)
assert all(l in text for l in donor.split("\n")), "a donor line changed"
for name, change in dict(value=dict(stock=stock.replace(KEY + "=1", KEY + "=0")), gone=dict(stock=stock.replace(KEY, "ro.x")), label=dict(label=""), rule=dict(rule=""),
                         another=dict(stock=stock + "\nro.vendor.new=1\n")).items():
    got = build(**change); assert got[0] == 9, (name, got)
if FW:   # vendor too, against the last build's vendor when there is one
    work = FW.parent / "target/a52sxq/work_dir"
    if (work / s.FILES[1]).is_file():
        now = [l for l in s.lost(FW / "SM-A528B_BTU", work) if KEY not in l]; assert not now, now
print("OK, 5 bad inputs stop the build,", "real firmware files" if FW else "fixture only, no firmware here")
