#!/usr/bin/env python3
"""What the ROM zip's updater-script prints on a successful install, line for line.

Owner 2026-12-20: "clean up the installer text ... ascii version nr, rom name, target device, and thats essentially
it". The real generator (scripts/internal/build_full_ota_zip.sh GENERATE_UPDATER_SCRIPT with the real PRINT_HEADER,
PRINT_ASSERTIONS and install-end.edify) renders the script, target/a52sxq/installer/customize.sh adds the kernel
selector step (as own-updater.py does), and own-updater.py's edify interpreter runs it on a supported A52s with /data
mounted. Checked for each success path (the ROM's kernel, a kept non-default kernel, mode=own):
  the screen is exactly the allowed lines (version art, ROM name, device) and no
  line is wider than the 40-column recovery console. The kernel menu's own lines are checked in menu-choice.sh.
A failing install still prints its error lines; this test is only about the success path.
  target/a52sxq/patches/kernel_selector/test/installer-screen.py
"""
import importlib.util
import pathlib
import subprocess
import sys
import tempfile

sys.dont_write_bytecode = True  # importing own-updater.py must not leave a __pycache__ in the tree
HERE = pathlib.Path(__file__).resolve().parent
SRC = HERE.parents[4]
spec = importlib.util.spec_from_file_location("own_updater", HERE / "own-updater.py")
ou = importlib.util.module_from_spec(spec)
spec.loader.exec_module(ou)

BUILD_INFO = """device=a52sxq
model=SM-A528B
version=9.3.230-e6df8e5e
name=Galaxy A52s 5G
oneui_version=90000
source_fingerprint=samsung/m3qxxx/qssi_64:17/CP2A.260605.016/S948BXXS4BZIG:user/release-keys
target_fingerprint=samsung/a52sxxqq/a52sxxq:14/UP1A.231005.007/A528BXXU5FWK4:user/release-keys"""

GEN = r'''
set -e
SRC_DIR=$1; TMP_DIR=$2; BUILD_INFO=$3
TARGET_CODENAME=a52sxq
TARGET_USE_DYNAMIC_PARTITIONS=true
b=$SRC_DIR/scripts/internal/build_full_ota_zip.sh
u=$SRC_DIR/scripts/utils/install_utils.sh
source <(sed -n '/^IS_VALID_PARTITION_NAME()/,/^}/p; /^_CHECK_NON_EMPTY_PARAM()/,/^}/p' "$SRC_DIR/scripts/utils/common_utils.sh")
source <(grep -E '^(PARTITIONS_LIST|KERNEL_BINS)=' "$u")
source <(sed -n '/^[A-Z_]*()$/,/^}/p' "$u")
source <(sed -n '/^PRINT_ERROR_HELP()/,/^}/p; /^GENERATE_UPDATER_SCRIPT()/,/^}/p' "$b")
LOG() { :; }; LOGE() { echo "$*" >&2; }; LOGW() { echo "$*" >&2; }
mkdir -p "$TMP_DIR/META-INF/com/google/android"
for p in system vendor product odm; do : > "$TMP_DIR/$p.transfer.list"; done
for i in boot vendor_boot dtbo; do : > "$TMP_DIR/$i.img"; done
GENERATE_UPDATER_SCRIPT
cat "$TMP_DIR/META-INF/com/google/android/updater-script"
'''

# 9.3.230 as outline digits, then the ROM name and the device.
ART = [
    "  ___     _____    ____   _____   ___",
    " / _ \\   |___ /   |___ \\ |___ /  / _ \\",
    "| (_) |    |_ \\     __) |  |_ \\ | | | |",
    " \\__, |   ___) |   / __/  ___) || |_| |",
    "   /_/ o |____/ o |_____||____/  \\___/",
]
HEAD = ART + ["K4_UN1CA for Galaxy A52s 5G"]


class Phone(ou.Edify):
    """A supported A52s in TWRP: the right model and bootloader, /data mounted, every step succeeds."""
    PROPS = {"ro.boot.em.model": "SM-A528B", "ro.product.device": "a52sxq", "ro.boot.bootloader": "A528BXXU8GYK1"}

    def call(self, name, args):
        if name == "getprop":
            return self.PROPS.get(args[0](), "")
        if name == "is_substring":
            a, b = args[0](), args[1]()
            return "t" if a in b else ""
        if name == "verify_no_downgrade":
            return ""  # no downgrade
        if name in ("is_mounted", "update_dynamic_partitions", "block_image_update", "delete_recursive"):
            return "t"
        return super().call(name, args)


def run(script, mode, keep):
    ou.Edify = Phone
    try:
        return ou.execute(script, mode, keep)
    finally:
        ou.Edify = Phone.__mro__[1]


def main():
    fails = 0

    def eq(name, got, want):
        nonlocal fails
        if got == want:
            print("PASS", name)
        else:
            fails += 1
            print("FAIL %s:\n  expected %r\n  got      %r" % (name, want, got))

    with tempfile.TemporaryDirectory() as d:
        d = pathlib.Path(d)
        gen = subprocess.run(["bash", "-c", GEN, "gen", str(SRC), str(d / "zip"), BUILD_INFO],
                             capture_output=True, text=True)
        if gen.returncode != 0:
            print("FAIL generator:", gen.stderr[-2000:])
            return 1
        ou.BASE = gen.stdout
        (d / "k").mkdir()
        script = ou.render(d / "k", "0")
        cases = [
            ("ROM's kernel", "legacy", "", HEAD),
            ("kept 6.12", "legacy", "6.12", HEAD),
            ("own kernel", "own", "", HEAD),
        ]
        for tag, mode, keep, want in cases:
            r = run(script, mode, keep)
            eq(tag + ": completes", r["end"], "completed")
            eq(tag + ": screen is only the allowed lines", r["ui"], want)
            eq(tag + ": no line over 40 columns", [l for l in r["ui"] if len(l) > 40], [])
        # every 9.3.2xx patch and the widest (9.3.444, 9.3.888) draw as art, never the plain fallback, within 40 columns
        bad = []
        for v in [*range(200, 300), 444, 888]:
            big = subprocess.run(["bash", "-c", GEN.replace("GENERATE_UPDATER_SCRIPT\ncat", "PRINT_HEADER \"$BUILD_INFO\"\n: cat"),
                                  "gen", str(SRC), str(d / "zip2"), BUILD_INFO.replace("9.3.230-e6df8e5e", "9.3.%d-x" % v)],
                                 capture_output=True, text=True).stdout
            rows = [l[len('ui_print("'):-len('");')].replace("\\\\", "\\") for l in big.splitlines() if l.startswith("ui_print(")]
            if len(rows) != 6 or any(len(l) > 40 for l in rows):
                bad.append(v)
        eq("9.3.200-299, 444, 888: 5 art rows + name and device, 40 columns", bad, [])
    print("all passed" if not fails else "%d failed" % fails)
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
