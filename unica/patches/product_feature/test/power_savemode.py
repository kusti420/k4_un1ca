#!/usr/bin/env python3
"""A target without hotspot power save (A52s stock) must not get it from a One UI 9 source.

Runs the POWER_SAVEMODE block of customize.sh, with the real SMALI_PATCH, on the
donor's methods and then executes them: whatever the chip reports, feature 3
(hotspot power save) has to be off and the other features unchanged.
"""
import itertools
import pathlib
import re
import shutil
import subprocess
import tempfile

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[3]
AP = "smali/com/samsung/android/server/wifi/ap/"
FAILED = []


def check(name, got, want):
    if got != want:
        FAILED.append(f"{name}: expected {want}, got {got}")


def block():
    text = (HERE.parent / "customize.sh").read_text()
    head = "# SEC_PRODUCT_FEATURE_WLAN_SUPPORT_MOBILEAP_POWER_SAVEMODE\n"
    assert text.count(head) == 1
    start = text.index(head)
    return text[start:text.index("\n# SEC_PRODUCT_FEATURE_", start + len(head))]


def run(tmp, target, sdk):
    d = tmp / "apktool/system/framework/semwifi-service.jar" / AP
    d.mkdir(parents=True)
    shutil.copy(HERE / "fixtures/SemWifiApChipInfo.smali", d)
    (d / "SemSoftApConfiguration.smali").write_text(
        '.class public L;\n.method public a()V\n    const-string v0, "SPF_POWER_SAVEMODE=true\\n"\n.end method\n')
    script = f'''set -e
LOG() {{ :; }}; LOGW() {{ :; }}; LOGE() {{ echo "$*" >&2; }}; LOG_MISSING_PATCHES() {{ exit 9; }}
_CHECK_NON_EMPTY_PARAM() {{ [ -n "$2" ]; }}; IS_VALID_PARTITION_NAME() {{ :; }}; DECODE_APK() {{ :; }}
EVAL() {{ eval "$1"; }}
APPLY_PATCH() {{ echo "$3" >> "{tmp}/applied"; }}
SRC_DIR="{ROOT}"
source "{ROOT}/scripts/utils/smali_utils.sh"
APKTOOL_DIR="{tmp}/apktool"; OUT_DIR="{tmp}"; MODPATH=m
SOURCE_PLATFORM_SDK_VERSION={sdk}
SOURCE_WLAN_SUPPORT_MOBILEAP_POWER_SAVEMODE=true
TARGET_WLAN_SUPPORT_MOBILEAP_POWER_SAVEMODE={target}
'''
    # SDK < 37 takes the donor-patch path, which also removes classes not in this fixture
    r = subprocess.run(["bash", "-c", script + block()], capture_output=True, text=True)
    assert r.returncode == 0, r.stderr + r.stdout
    return (d / "SemWifiApChipInfo.smali").read_text(), (d / "SemSoftApConfiguration.smali").read_text()


def execute(smali, signature, args, fields, chip):
    """The few instructions these two methods use."""
    body = smali.split(".method public " + signature, 1)[1].split(".end method", 1)[0]
    code = [line.strip() for line in body.splitlines() if line.strip() and not line.strip().startswith(".")]
    labels = {}
    for i, line in enumerate(code):
        if line.startswith(":"):
            labels[line] = i
    reg, result, pc = dict(args), None, 0
    for _ in range(200):
        line, pc = code[pc], pc + 1
        op, _, rest = line.partition(" ")
        a = [x.strip() for x in rest.split(",")]
        if line.startswith(":") or op in ("nop", "new-instance"):
            continue
        if op.startswith("const-string"):
            reg[a[0]] = ""
        elif op.startswith("const"):
            reg[a[0]] = int(a[1], 16)
        elif op == "if-eq":
            pc = labels[a[2]] if reg[a[0]] == reg[a[1]] else pc
        elif op in ("if-eqz", "if-nez"):
            pc = labels[a[1]] if bool(reg[a[0]]) == (op == "if-nez") else pc
        elif op == "goto":
            pc = labels[a[0]]
        elif op.startswith(("iget", "sget")):
            name = a[-1].split("->")[1].split(":")[0]
            reg[a[0]] = fields.get(name, True)
        elif op.startswith("invoke"):
            result = chip if "isSupportedSoftApPowerSave" in line else 0
        elif op.startswith("move-result"):
            reg[a[0]] = result
        elif op.startswith("return"):
            return bool(reg[a[0]])
        else:
            raise AssertionError("unknown instruction: " + line)
    raise AssertionError("no return")


for target, sdk in (("false", 37), ("true", 37)):
    with tempfile.TemporaryDirectory() as t:
        chip_info, config = run(pathlib.Path(t), target, sdk)
    have = target == "true"
    check(f"target={target}: SPF string", re.search(r"SPF_POWER_SAVEMODE=(\w+)", config)[1], target)
    for flag, chip in itertools.product((False, True), repeat=2):
        case = f"target={target} mSupportPowerSave={flag} chip={chip}"
        fields = {"mSupportPowerSave": flag, "mSemWifiApChipSupportInfo": True}
        reports = flag or chip
        for feature, want in ((0, False), (1, True), (2, True), (3, have and reports)):
            got = execute(chip_info, "supportThisSoftApFeature(I)Z", {"p0": 1, "p1": feature}, fields, chip)
            check(f"{case} feature {feature}", got, want)
        got = execute(chip_info, "supportSoftApPowerSave()Z", {"p0": 1}, fields, chip)
        check(f"{case} supportSoftApPowerSave", got, have and reports)

print("\n".join(FAILED) if FAILED else "PASS")
raise SystemExit(bool(FAILED))
