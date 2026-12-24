#!/usr/bin/env bash
# Host test of the kernel selector's build-time parts: lib.sh (manifest + prebuilt checks, the shipped 6.12 zip against
# its SHA256SUMS pin), package.sh (the 5.4 package, the shipped 6.12 package and the installed manifest, on fake images
# made with mkbootimg, AVB-signed with the repo's test key; a disabled entry through a synthetic manifest), customize.sh
# (input checks, sepolicy rules, on a stand-in policy), twrp/verify.sh,
# the target/a52sxq/installer/customize.sh image check and the keep-the-selected-kernel step it adds to the ROM zip
# (zip layout, updater-script lines, twrp/keep-kernel.sh in a stand-in recovery root: decision table, the install,
# every failure), and that the TWRP script lines match the in-ROM updater's.
# Needs mkbootimg, unpack_bootimg, avbtool, zip/unzip. Nothing here touches a phone or the real work dir.
#   target/a52sxq/patches/kernel_selector/test/run.sh
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
KSEL="$(cd "$HERE/.." && pwd)"
SRC_DIR="$(cd "$KSEL/../../../.." && pwd)"
export SRC_DIR
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
PASS=0
FAIL=0
ok() { PASS=$((PASS + 1)); }
bad() { FAIL=$((FAIL + 1)); echo "FAIL: $*"; }
eq() { if [ "$2" = "$3" ]; then ok; else bad "$1: expected <$3>, got <$2>"; fi; }
has() { if grep -q -F -- "$3" <<< "$2"; then ok; else bad "$1: <$3> not in output"; fi; }
for t in mkbootimg unpack_bootimg avbtool zip unzip sha256sum signapk openssl; do
    command -v "$t" > /dev/null || { echo "missing tool: $t"; exit 2; }
done

# all_signed <kernels dir> <label>: every kernel zip in it verifies (zipsig.py: what a recovery checks), at least one
all_signed() {
    local z n=0
    for z in "$1"/*.zip; do
        [ -f "$z" ] || continue
        n=$((n + 1))
        python3 -I "$KSEL/zipsig.py" "$z" "$SRC_DIR/security/aosp_testkey.x509.pem" && ok || bad "$2: ${z##*/} is not signed"
    done
    [ "$n" -gt 0 ] || bad "$2: no kernel zip to check"
}
# same_entries <prebuilt> <shipped>: signing added the certificate entry and changed no file's bytes. signapk writes no
# unix modes, so nothing may depend on one: only the two entries its consumers make executable themselves may have had
# it (bin/a52boot: the installer's chmod; update-binary: the recovery and twrp/keep-kernel.sh)
same_entries() {
    python3 -I - "$1" "$2" << 'PYEOF'
import sys, zipfile
def read(path):
    with zipfile.ZipFile(path) as z:
        return {i.filename: z.read(i) for i in z.infolist()}, {i.filename for i in z.infolist() if i.external_attr >> 16 & 0o111 and not i.is_dir()}
(src, execs), (out, _) = read(sys.argv[1]), read(sys.argv[2])
out.pop("META-INF/com/android/otacert", None)
# signapk writes no directory entries; one may go only if it is empty and files under it are still there
for n in [n for n in src if n.endswith("/") and not src[n] and n not in out and any(o.startswith(n) and not o.endswith("/") for o in out)]:
    del src[n]
differ = sorted(n for n in set(src) | set(out) if src.get(n) != out.get(n))
lost = sorted(execs - {"bin/a52boot", "META-INF/com/google/android/update-binary"})
sys.exit(0 if not differ and not lost else f"differ: {differ}, executables that lose their mode: {lost}")
PYEOF
}

# shellcheck source=/dev/null
source "$KSEL/lib.sh"

# ---------------------------------------------------------------- lib.sh: the source manifest
C="$KSEL/kernels.conf"
python3 -B "$HERE/notes.py" && ok || bad "kernel notes"
eq "real kernels.conf" "$(KSEL_CHECK_CONF "$C"; echo "rc=$?")" "rc=0"
# owner 2026-12-19: 6.12 + SUSFS is the default, the ROM zip's own images; 5.4 stays a choice (source=rom)
eq "default kernel" "$(KSEL_DEFAULT_ID "$C")" "6.12-susfs"
eq "5.4 is the build's own kernel, not the default" "$(KSEL_ROM_ID "$C") $(KSEL_GET "$C" 5.4 default)" "5.4 "
sed 's/^\[6.12\]$/[6.12]\ndefault=1/' "$C" > "$T/def2.conf"
eq "two defaults refused" "$(KSEL_CHECK_CONF "$T/def2.conf"; echo "rc=$?")" "more than one entry with default=1
rc=1"
sed '/^\[6.12-susfs\]$/,$ s/^enabled=1$/enabled=0/' "$C" > "$T/def3.conf"
eq "disabled default refused" "$(KSEL_CHECK_CONF "$T/def3.conf"; echo "rc=$?")" "[6.12-susfs] the default kernel cannot be disabled
rc=1"
eq "no default=1: the source=rom entry" "$(sed '/^default=/d' "$C" > "$T/def4.conf"; KSEL_DEFAULT_ID "$T/def4.conf")" "5.4"
# the checks below up to the "default 6.12 + SUSFS" section are of the layout with 5.4 as the default
C="$T/kernels-rom.conf"
sed '/^default=/d' "$KSEL/kernels.conf" > "$C"
export KSEL_TEST_CONF="$C"
eq "ids" "$(KSEL_IDS "$C" | tr '\n' ' ')" "5.4 6.12 6.12-susfs "
# 6.12-susfs: the same release as 6.12, told apart by ro.boot.a52sxq.susfs=1. Wired with enabled=0 until its zip is
# there; every expectation below that depends on it follows the entry's enabled= (SUS), so enabling it needs no edit here
SUS="$(KSEL_GET "$C" 6.12-susfs enabled)"
FSUS="$(KSEL_GET "$C" 6.12-susfs file)"
eq "6.12-susfs file" "$FSUS" "a52s-k612-oneui9-susfs-twrp.zip"
eq "6.12-susfs label" "$(KSEL_GET "$C" 6.12-susfs label)" "6.12 + SUSFS (KernelSU root): default, recommended"
eq "6.12-susfs preferred" "$(KSEL_GET "$C" 6.12-susfs preferred)" "1"
sed 's/^\[6.12\]$/[6.12]\npreferred=1/' "$C" > "$T/pref2.conf"
eq "two preferred refused" "$(KSEL_CHECK_CONF "$T/pref2.conf"; echo "rc=$?")" "[6.12-susfs] preferred=1 is already set on [6.12]
rc=1"
sed 's/^\[5.4\]$/[5.4]\npreferred=1/' "$C" > "$T/pref3.conf"
eq "preferred on the ROM kernel refused" "$(KSEL_CHECK_CONF "$T/pref3.conf"; echo "rc=$?")" "[5.4] preferred=1 is for a prebuilt entry
rc=1"
eq "6.12-susfs notes" "$(KSEL_GET "$C" 6.12-susfs notes)" "Linux 6.12, the kernel this ROM installs by default. Root (ReSukiSU) and SUSFS root hiding built in. Random restarts reported on some phones; fix not confirmed yet."
eq "6.12-susfs experimental" "$(KSEL_GET "$C" 6.12-susfs experimental)" "1"
eq "6.12-susfs: same uname pattern as 6.12" "$(KSEL_GET "$C" 6.12-susfs uname)" "$(KSEL_GET "$C" 6.12 uname)"
eq "6.12-susfs marker" "$(KSEL_GET "$C" 6.12-susfs marker)" "ro.boot.a52sxq.susfs=1"
eq "6.12 is not the kernel that sets it" "$(KSEL_GET "$C" 6.12 marker_absent)" "ro.boot.a52sxq.susfs=1"
eq "6.12 marker (key prefix: marker is not marker_absent)" "$(KSEL_GET "$C" 6.12 marker)" "ro.boot.a52sxq.k612vb=1"
eq "6.12-susfs has no marker_absent" "$(KSEL_GET "$C" 6.12-susfs marker_absent)" ""
if [ "$SUS" = 1 ]; then
    XF="kernel-6.12-susfs.zip "; XKEPT="6.12-susfs "; XRUN=1
    eq "6.12-susfs slot (enabled)" "$(ls "$KSEL/prebuilt/6.12-susfs" | LC_ALL=C sort | tr '\n' ' ')" "PROVENANCE.txt SHA256SUMS $FSUS "
    eq "6.12-susfs SHA256SUMS pins only the zip" "$(sed -E 's/^[0-9a-f]{64}  //' "$KSEL/prebuilt/6.12-susfs/SHA256SUMS")" "$FSUS"
    eq "6.12-susfs zip passes" "$(KSEL_CHECK_PREBUILT "$KSEL" "$C" 6.12-susfs; echo "rc=$?")" "rc=0"
    grep -q -i "zip pending" "$KSEL/prebuilt/6.12-susfs/PROVENANCE.txt" && bad "6.12-susfs enabled with the PROVENANCE stub" || ok
    [ "$(cut -d ' ' -f 1 "$KSEL/prebuilt/6.12-susfs/SHA256SUMS")" != "$(cut -d ' ' -f 1 "$KSEL/prebuilt/6.12/SHA256SUMS")" ] && ok || bad "6.12-susfs is the 6.12 zip"
    XLOG="6.12-susfs (SUSFS_SIZE bytes) "
else
    XF=""; XKEPT=""; XRUN=0; XLOG="6.12-susfs (disabled) "
    eq "6.12-susfs slot (disabled: the stub only)" "$(ls "$KSEL/prebuilt/6.12-susfs" | tr '\n' ' ')" "PROVENANCE.txt "
    has "6.12-susfs stub says so" "$(cat "$KSEL/prebuilt/6.12-susfs/PROVENANCE.txt")" "zip pending"
    has "6.12-susfs: without its zip the enabled-entry check refuses" "$(KSEL_CHECK_PREBUILT "$KSEL" "$C" 6.12-susfs)" "is missing"
fi
eq "rom id" "$(KSEL_ROM_ID "$C")" "5.4"
eq "6.12 ships enabled" "$(KSEL_GET "$C" 6.12 enabled)" "1"
F612="$(KSEL_GET "$C" 6.12 file)"
eq "6.12 file" "$F612" "a52s-k612-oneui9-twrp.zip"
# the disabled-entry path (enabled=0: wired, not shipped, the zip may be absent) is kept alive by a synthetic manifest
DIS_SED='/^\[6\.12\]$/,$ s/^enabled=1$/enabled=0/'
sed "$DIS_SED" "$C" > "$T/disabled.conf"
eq "disabled conf is valid" "$(KSEL_CHECK_CONF "$T/disabled.conf"; echo "rc=$?")" "rc=0"
eq "disabled conf: 6.12 off" "$(KSEL_GET "$T/disabled.conf" 6.12 enabled)" "0"
eq "disabled conf: 5.4 on" "$(KSEL_GET "$T/disabled.conf" 5.4 enabled)" "1"
eq "value with =" "$(printf '[a]\nnotes=x=y\n' > "$T/n.conf"; KSEL_GET "$T/n.conf" a notes)" "x=y"
eq "key prefix not matched" "$(printf '[a]\nlabelx=1\nlabel=L\n' > "$T/n.conf"; KSEL_GET "$T/n.conf" a label)" "L"
broken() { # <what> <sed expression> <expected message part>
    sed "$2" "$C" > "$T/b.conf"
    local m
    m="$(KSEL_CHECK_CONF "$T/b.conf")" && bad "$1: accepted" || has "$1" "$m" "$3"
}
broken "two rom entries" 's/^source=prebuilt$/source=rom/' "not exactly one"
broken "no rom entry" 's/^source=rom$/source=prebuilt/' "not exactly one"
broken "rom disabled" '0,/^enabled=1$/s//enabled=0/' "cannot be disabled"
broken "bad enabled" '/^\[6\.12\]$/,$ s/^enabled=.*/enabled=no/' "[6.12] enabled must be 0 or 1"
broken "no enabled" '/^\[6\.12\]$/,$ { /^enabled=/d }' "[6.12] enabled must be 0 or 1"
broken "prebuilt without uname" '/^uname=/d' "no uname pattern"
broken "bad file name" 's/^file=.*/file=..\/x.zip/' "bad file"
broken "duplicate id" 's/^\[6\.12\]$/[5.4]/' "duplicate ids"
broken "bad id" 's/^\[6\.12\]$/[6 12]/' "bad id"
broken "bad marker" 's/^marker=.*/marker=persist.x=1/' "marker must be"
broken "bad marker_absent" 's/^marker_absent=.*/marker_absent=susfs/' "marker_absent must be"
broken "same uname, not told apart" '/^marker_absent=/d' "[6.12] and [6.12-susfs] share a uname pattern"
broken "same uname, the wrong property excluded" 's/^marker_absent=.*/marker_absent=ro.boot.a52sxq.susfs=2/' "share a uname pattern"
broken "marker excluded by itself" 's/^marker_absent=.*/marker_absent=ro.boot.a52sxq.k612vb=1/' "could never be the running kernel"
broken "marker_absent on the ROM's own kernel" '0,/^enabled=1$/s//enabled=1\nmarker_absent=ro.boot.x=1/' "marker_absent is for prebuilt"
broken "id that names the way-back zip" 's/^\[6\.12-susfs\]$/[5.4-restore]/' "bad id [5.4-restore]"
sed -e 's/^uname=6.*/uname=6\\.12\\.[0-9]+-susfs.*/' -e '/^marker_absent=/d' "$C" > "$T/b.conf"
sed -i '0,/^uname=6.*-susfs.*/s//uname=6\\.12\\.[0-9]+.*/' "$T/b.conf"
eq "different uname patterns need no marker_absent" "$(KSEL_CHECK_CONF "$T/b.conf"; echo "rc=$?")" "rc=0"
broken "bad backups" 's/^backups=.*/backups=..\/x/' "backups must be a directory name"
broken "hidden backups" 's/^backups=.*/backups=.x/' "backups must be a directory name"
broken "backups on the ROM's own kernel" '0,/^enabled=1$/s//enabled=1\nbackups=x/' "backups must be a directory name"
eq "6.12 backups" "$(KSEL_GET "$C" 6.12 backups)" "a52s-k612-backup"

# ---------------------------------------------------------------- lib.sh: prebuilt zips
P="$T/patch"
mkdir -p "$P/prebuilt/6.12"
cp "$C" "$P/kernels.conf"
CMD612="console=null androidboot.a52sxq.k612vb=1 rdinit=/ksuinit"
CMDSUS="console=null androidboot.a52sxq.k612vb=1 androidboot.a52sxq.susfs=1"
mkak() { # <conf text> [vendor command line] [id] [where the marker lives: cmdline | image | dtb]
    local id="${3:-6.12}" f
    f="$(KSEL_GET "$C" "$id" file)"
    rm -rf "$T/ak" && mkdir -p "$T/ak/META-INF/com/google/android" "$T/ak/kernel" "$P/prebuilt/$id"
    echo '#!/system/bin/sh' > "$T/ak/META-INF/com/google/android/update-binary"
    printf '%s\n' "$1" > "$T/ak/a52s-k612.conf"
    echo "$id" > "$T/ak/kernel/dtbo.raw"
    case "${4:-cmdline}" in
        cmdline) printf '%s\n' "${2-$CMD612}" > "$T/ak/kernel/vendor-cmdline.txt" ;;
        image) echo "console=null" > "$T/ak/kernel/vendor-cmdline.txt"; { head -c 5000 /dev/urandom; printf '%s' "$2"; head -c 300 /dev/urandom; } > "$T/ak/kernel/Image" ;;
        dtb) echo "console=null" > "$T/ak/kernel/vendor-cmdline.txt"; { head -c 500 /dev/urandom; printf '%s' "$2"; } > "$T/ak/kernel/vendor_boot.dtb" ;;
    esac
    rm -f "$P/prebuilt/$id/$f"
    (cd "$T/ak" && zip -q -r "$P/prebuilt/$id/$f" .)
    (cd "$P/prebuilt/$id" && sha256sum "$f" > SHA256SUMS)
    echo "test" > "$P/prebuilt/$id/PROVENANCE.txt"
}
pre() { KSEL_CHECK_PREBUILT "$P" "$P/kernels.conf" 6.12; }
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=none'
eq "good AK zip" "$(pre; echo "rc=$?")" "rc=0"
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=vendor'
has "vendor add-on refused" "$(pre)" "read-only"
mkak $'MODE=akrestore\nKREL=6.12.81-qgki\nADDON=none'
has "restore zip refused" "$(pre)" "MODE=ak"
mkak $'MODE=ak\nKREL=5.4.302\nADDON=none'
has "wrong kernel refused" "$(pre)" "does not match uname"
# the zip must be its entry's kernel: 6.12 and 6.12-susfs have one release, the command line marker tells them apart
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=none' "console=null"
has "6.12 zip without its marker refused" "$(pre)" "does not set androidboot.a52sxq.k612vb=1"
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=none' "$CMDSUS"
has "the SUSFS kernel in the 6.12 slot refused" "$(pre)" "sets androidboot.a52sxq.susfs=1 (marker_absent"
presus() { KSEL_CHECK_PREBUILT "$P" "$P/kernels.conf" 6.12-susfs; }
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=none' "$CMDSUS" 6.12-susfs
eq "good SUSFS zip (same KREL as the 6.12 zip)" "$(presus; echo "rc=$?")" "rc=0"
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=none' "$CMD612" 6.12-susfs
has "the plain 6.12 kernel in the SUSFS slot refused" "$(presus)" "does not set androidboot.a52sxq.susfs=1"
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=none' "androidboot.a52sxq.susfs=1" 6.12-susfs image
eq "marker in the kernel image's built-in command line" "$(presus; echo "rc=$?")" "rc=0"
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=none' "androidboot.a52sxq.susfs=1" 6.12-susfs dtb
eq "marker in the device tree" "$(presus; echo "rc=$?")" "rc=0"
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=vendor' "$CMDSUS" 6.12-susfs
has "SUSFS zip with a vendor add-on refused" "$(presus)" "read-only"
rm -rf "$P/prebuilt/6.12-susfs"
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=none'
echo x >> "$P/prebuilt/6.12/a52s-k612-oneui9-twrp.zip"
has "checksum mismatch refused" "$(pre)" "does not match SHA256SUMS"
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=none'
rm "$P/prebuilt/6.12/PROVENANCE.txt"
has "no provenance refused" "$(pre)" "PROVENANCE"
rm -f "$P/prebuilt/6.12/a52s-k612-oneui9-twrp.zip"
has "missing zip refused" "$(pre)" "is missing"
# the shipped 6.12 zip: present, pinned by SHA256SUMS, passes every check; a pin that does not match it is refused
eq "shipped slot" "$(ls "$KSEL/prebuilt/6.12" | LC_ALL=C sort | tr '\n' ' ')" "PROVENANCE.txt SHA256SUMS $F612 "
eq "shipped SHA256SUMS pins only the zip" "$(sed -E 's/^[0-9a-f]{64}  //' "$KSEL/prebuilt/6.12/SHA256SUMS")" "$F612"
eq "shipped 6.12 zip passes" "$(KSEL_CHECK_PREBUILT "$KSEL" "$C" 6.12; echo "rc=$?")" "rc=0"
R="$T/realpin"
mkdir -p "$R/prebuilt/6.12"
ln -s "$KSEL/prebuilt/6.12/$F612" "$R/prebuilt/6.12/$F612"
cp "$KSEL/prebuilt/6.12/PROVENANCE.txt" "$R/prebuilt/6.12/"
sed -E 's/^[0-9a-f]{64}/'"$(printf '0%.0s' {1..64})"'/' "$KSEL/prebuilt/6.12/SHA256SUMS" > "$R/prebuilt/6.12/SHA256SUMS"
has "shipped zip with another pin refused" "$(KSEL_CHECK_PREBUILT "$R" "$C" 6.12)" "does not match SHA256SUMS"
: > "$R/prebuilt/6.12/SHA256SUMS"
has "shipped zip without a pin refused" "$(KSEL_CHECK_PREBUILT "$R" "$C" 6.12)" "SHA256SUMS does not list"

# ---------------------------------------------------------------- package.sh on fake images
export TARGET_CODENAME=a52sxq
W="$T/work_dir"
FW_DIR="$T/fw"
TARGET_FIRMWARE="SM-A528B/BTU/0"; TARGET_FIRMWARE_PATH="SM-A528B_BTU"
TMP_DIR="$T/tmp"
mkdir -p "$W/kernel" "$W/system/system/etc" "$FW_DIR/$TARGET_FIRMWARE_PATH/kernel" "$TMP_DIR"
WORK_DIR="$W"
export TARGET_BOOT_PARTITION_SIZE=4194304 TARGET_VENDOR_BOOT_PARTITION_SIZE=2097152 TARGET_DTBO_PARTITION_SIZE=1048576
mkimg() { # <dir> <patch level>
    mkdir -p "$1/src"
    { head -c 70000 /dev/urandom; printf 'Linux version 5.4.302-bone-machine-qgki (builder@host) (clang) #1 SMP PREEMPT\n'; head -c 9000 /dev/urandom; } > "$1/src/Image"
    head -c 30000 /dev/urandom > "$1/src/ramdisk"
    mkbootimg --header_version 3 --kernel "$1/src/Image" --ramdisk "$1/src/ramdisk" --os_version 11.0.0 \
        --os_patch_level "$2" -o "$1/boot.img"
}
mkimg "$FW_DIR/$TARGET_FIRMWARE_PATH/kernel" 2023-11
mkimg "$T/ours" 2023-11
head -c 4096 /dev/urandom > "$T/vr"; head -c 2048 /dev/urandom > "$T/dtb"
mkbootimg --header_version 3 --vendor_boot "$T/ours/vendor_boot.img" --vendor_ramdisk "$T/vr" --dtb "$T/dtb" --pagesize 4096
head -c 50000 /dev/urandom > "$T/ours/dtbo.img"
reset_work() {
    cp -f "$T/ours/boot.img" "$T/ours/vendor_boot.img" "$T/ours/dtbo.img" "$W/kernel/"
    rm -rf "$W/system/system/etc/kernels"
    : > "$T/meta"
}
# build-system stand-ins (scripts/utils): only what package.sh calls
LOG() { echo "$*" >> "$T/log"; }
LOGE() { echo "E: $*" >> "$T/log"; }
EVAL() { eval "$1" >> "$T/log" 2>&1; }
ABORT() { echo "ABORT: $1" >> "$T/log"; return 1; }
SET_METADATA() { echo "$*" >> "$T/meta"; echo "metadata log $*"; }
GET_PROP() { [ "$2" = ro.build.version.rom ] && echo "9.3.999-test"; }
export -f LOG LOGE
ROM_VERSION=unused
# install_utils.sh's own SIGN_IMAGE_WITH_AVB / GET_DEVICE_FROM_MOUNTPOINT, without its build_utils.sh (dependency
# check, external/make.sh --check-tools: it would build the tool chain in a fresh checkout)
cat > "$T/install_utils.sh" << 'EOF'
source "$SRC_DIR/scripts/utils/common_utils.sh"
eval "$(sed -n '/^_GET_PARTITION_SIZE()/,/^}/p; /^GET_DEVICE_FROM_MOUNTPOINT()/,/^}/p; /^SIGN_IMAGE_WITH_AVB()/,/^}/p' "$SRC_DIR/scripts/utils/install_utils.sh")"
declare -F SIGN_IMAGE_WITH_AVB GET_DEVICE_FROM_MOUNTPOINT _GET_PARTITION_SIZE > /dev/null
EOF
export KSEL_INSTALL_UTILS="$T/install_utils.sh"
run_pkg() { # runs package.sh in a subshell with the build's errexit
    ( set -e; source "$KSEL/package.sh" ) >> "$T/log" 2>&1
}
export DEBUG=true ROM_IS_OFFICIAL=false TARGET_DISABLE_AVB_SIGNING=false TARGET_USE_DYNAMIC_PARTITIONS=true

reset_work
: > "$T/log"
run_pkg; RC=$?; eq "package.sh runs" "$RC" "0"; [ "$RC" = 0 ] || tail -n 20 "$T/log"
K="$W/system/system/etc/kernels"
eq "files" "$(ls "$K" | LC_ALL=C sort | tr '\n' ' ')" "kernel-5.4.zip ${XF}kernel-6.12.zip kernels.conf "
all_signed "$K" "debug build"
for p in boot vendor_boot dtbo; do
    avbtool info_image --image "$W/kernel/$p.img" > /dev/null 2>&1 && ok || bad "$p.img not AVB-signed in the work dir"
done
eq "boot padded to its partition" "$(stat -c %s "$W/kernel/boot.img")" "$TARGET_BOOT_PARTITION_SIZE"
mkdir -p "$T/z" && (cd "$T/z" && unzip -q "$K/kernel-5.4.zip")
eq "zip contents" "$(cd "$T/z" && find . -type f | LC_ALL=C sort | tr '\n' ' ')" \
    "./META-INF/com/android/otacert ./META-INF/com/google/android/update-binary ./META-INF/com/google/android/updater-script ./README.txt ./SHA256SUMS ./boot.img ./dtbo.img ./kernel.prop ./vendor_boot.img ./verify.sh "
for p in boot vendor_boot dtbo; do
    cmp -s "$T/z/$p.img" "$W/kernel/$p.img" && ok || bad "$p.img in the zip differs from the work dir's"
done
cmp -s "$T/z/META-INF/com/google/android/update-binary" "$SRC_DIR/prebuilts/bootable/deprecated-ota/updater" && ok || bad "update-binary is not the ROM's updater"
(cd "$T/z" && sha256sum --quiet -c SHA256SUMS) && ok || bad "SHA256SUMS"
US="$(cat "$T/z/META-INF/com/google/android/updater-script")"
grep -q "@[A-Z_]*@" <<< "$US" && bad "placeholder left in updater-script" || ok
has "device assert" "$US" 'getprop("ro.product.device") == "a52sxq"'
has "boot device" "$US" 'package_extract_file("boot.img", "/dev/block/bootdevice/by-name/boot")'
has "vendor_boot device" "$US" 'package_extract_file("vendor_boot.img", "/dev/block/bootdevice/by-name/vendor_boot")'
has "dtbo device" "$US" 'package_extract_file("dtbo.img", "/dev/block/bootdevice/by-name/dtbo")'
has "boot sha in script" "$US" "\"$(sha256sum "$W/kernel/boot.img" | cut -d ' ' -f 1)\""
has "normal boot verification is required" "$US" '"normal-boot") == "0" || abort('
(
    export K4_KSEL_TESTMODE=1 K4_KEEP_TEST_ROOT="$T/flag-test"
    mkdir -p "$K4_KEEP_TEST_ROOT/bin"
    param="$K4_KEEP_TEST_ROOT/param"
    printf '\002\252\125' > "$param"
    sh "$T/z/verify.sh" check-boot-flag || exit 1
    [ "$(od -An -tx1 "$param" | tr -d '[:space:]')" = 02aa55 ] || exit 1
    printf '\007' > "$param"
    if sh "$T/z/verify.sh" check-boot-flag || sh "$T/z/verify.sh" normal-boot; then exit 1; fi
    [ "$(od -An -tx1 "$param" | tr -d '[:space:]')" = 07 ] || exit 1
    printf '\002\252\125' > "$param"
    printf '#!/bin/sh\necho 1; exit 1\n' > "$K4_KEEP_TEST_ROOT/bin/od"
    chmod +x "$K4_KEEP_TEST_ROOT/bin/od"
    if PATH="$K4_KEEP_TEST_ROOT/bin:$PATH" sh "$T/z/verify.sh" normal-boot; then exit 1; fi
    rm "$K4_KEEP_TEST_ROOT/bin/od"
    printf '#!/bin/sh\nexit 0\n' > "$K4_KEEP_TEST_ROOT/bin/sync"
    chmod +x "$K4_KEEP_TEST_ROOT/bin/sync"
    export PATH="$K4_KEEP_TEST_ROOT/bin:$PATH"
    sh "$T/z/verify.sh" normal-boot &&
        [ "$(od -An -tx1 "$param" | tr -d '[:space:]')" = 01aa55 ] || exit 1
    printf '#!/bin/sh\ncat >/dev/null\n' > "$K4_KEEP_TEST_ROOT/bin/dd"
    chmod +x "$K4_KEEP_TEST_ROOT/bin/dd"
    printf '\002' > "$param"
    PATH="$K4_KEEP_TEST_ROOT/bin:$PATH" sh "$T/z/verify.sh" normal-boot && exit 1
    # A cached 1 left by an attempt whose sync failed must sync again, not pass (#10584).
    rm "$K4_KEEP_TEST_ROOT/bin/dd"
    printf '\001' > "$param"
    printf '#!/bin/sh\nexit 1\n' > "$K4_KEEP_TEST_ROOT/bin/sync"
    ! sh "$T/z/verify.sh" normal-boot || exit 1
    sh "$T/z/verify.sh" check-boot-flag
) && ok || bad "packaged helper must verify the flag after writing it"
eq "edify parentheses balance" "$(tr -cd '(' <<< "$US" | wc -c)" "$(tr -cd ')' <<< "$US" | wc -c)"
has "kernel.prop" "$(cat "$T/z/kernel.prop")" "kernel=5.4.302-bone-machine-qgki"
has "README restore name" "$(cat "$T/z/README.txt")" "/data/ota_package/kernel-5.4-restore.zip"
M="$K/kernels.conf"
eq "manifest default" "$(KSEL_GET "$M" 5.4 default)" "1"
eq "manifest uname" "$(KSEL_GET "$M" 5.4 uname)" '5\.4\.302-bone-machine-qgki'
eq "manifest package" "$(KSEL_GET "$M" 5.4 package)" "kernel-5.4.zip"
eq "manifest size" "$(KSEL_GET "$M" 5.4 size)" "$(stat -c %s "$K/kernel-5.4.zip")"
eq "manifest sha" "$(KSEL_GET "$M" 5.4 sha256)" "$(sha256sum "$K/kernel-5.4.zip" | cut -d ' ' -f 1)"
eq "manifest boot sha" "$(KSEL_GET "$M" 5.4 boot_sha256)" "$(sha256sum "$W/kernel/boot.img" | cut -d ' ' -f 1)"
eq "manifest dtbo sha" "$(KSEL_GET "$M" 5.4 dtbo_sha256)" "$(sha256sum "$W/kernel/dtbo.img" | cut -d ' ' -f 1)"
eq "6.12 listed, enabled" "$(KSEL_GET "$M" 6.12 enabled)" "1"
eq "6.12 not the default" "$(KSEL_GET "$M" 6.12 default)" "0"
eq "6.12 experimental" "$(KSEL_GET "$M" 6.12 experimental)" "1"
eq "6.12 package" "$(KSEL_GET "$M" 6.12 package)" "kernel-6.12.zip"
same_entries "$KSEL/prebuilt/6.12/$F612" "$K/kernel-6.12.zip" && ok || bad "kernel-6.12.zip is not the prebuilt zip"
eq "6.12 size" "$(KSEL_GET "$M" 6.12 size)" "$(stat -c %s "$K/kernel-6.12.zip")"
eq "6.12 sha is the signed zip's" "$(KSEL_GET "$M" 6.12 sha256)" "$(sha256sum "$K/kernel-6.12.zip" | cut -d ' ' -f 1)"
eq "6.12 has no image hashes" "$(KSEL_GET "$M" 6.12 boot_sha256)" ""
eq "6.12 notes (Settings' confirm dialog)" "$(KSEL_GET "$M" 6.12 notes)" "$(KSEL_GET "$C" 6.12 notes)"
[ -n "$(KSEL_GET "$M" 6.12 notes)" ] && ok || bad "6.12 has no notes"
eq "5.4 notes" "$(KSEL_GET "$M" 5.4 notes)" "$(KSEL_GET "$C" 5.4 notes)"
eq "6.12 uname" "$(KSEL_GET "$M" 6.12 uname)" '6\.12\.[0-9]+.*'
eq "6.12 marker" "$(KSEL_GET "$M" 6.12 marker)" "ro.boot.a52sxq.k612vb=1"
eq "5.4 marker" "$(KSEL_GET "$M" 5.4 marker)" "ro.boot.a52sxq.k54=1"
strings "$W/kernel/vendor_boot.img" | grep -q "androidboot.a52sxq.k54=1" && ok || bad "vendor_boot command line has no 5.4 marker"
eq "6.12 marker_absent" "$(KSEL_GET "$M" 6.12 marker_absent)" "ro.boot.a52sxq.susfs=1"
eq "6.12-susfs listed" "$(KSEL_IDS "$M" | tr '\n' ' ')" "5.4 6.12 6.12-susfs "
eq "6.12-susfs enabled as in kernels.conf" "$(KSEL_GET "$M" 6.12-susfs enabled)" "$SUS"
eq "6.12-susfs package" "$(KSEL_GET "$M" 6.12-susfs package)" "$([ "$SUS" = 1 ] && echo kernel-6.12-susfs.zip)"
eq "6.12-susfs not the default" "$(KSEL_GET "$M" 6.12-susfs default)" "0"
eq "6.12-susfs uname" "$(KSEL_GET "$M" 6.12-susfs uname)" '6\.12\.[0-9]+.*'
eq "6.12-susfs marker" "$(KSEL_GET "$M" 6.12-susfs marker)" "ro.boot.a52sxq.susfs=1"
eq "6.12-susfs has no marker_absent" "$(KSEL_GET "$M" 6.12-susfs marker_absent)" ""
eq "6.12-susfs backups" "$(KSEL_GET "$M" 6.12-susfs backups)" "a52s-k612-backup"
eq "6.12-susfs notes (Settings' confirm dialog)" "$(KSEL_GET "$M" 6.12-susfs notes)" "$(KSEL_GET "$C" 6.12-susfs notes)"
eq "6.12-susfs label" "$(KSEL_GET "$M" 6.12-susfs label)" "6.12 + SUSFS (KernelSU root): default, recommended"
eq "installed: 6.12-susfs preferred" "$(KSEL_GET "$M" 6.12-susfs preferred)" "1"
eq "installed: 5.4 not preferred" "$(KSEL_GET "$M" 5.4 preferred)" ""
grep -q '^#' <(sed -n '/^\[5\.4\]$/,$p' "$M") && bad "installed manifest: a comment inside the blocks" || ok
grep -q "^metadata log " "$M" && bad "metadata log in installed manifest" || ok
eq "6.12 backups" "$(KSEL_GET "$M" 6.12 backups)" "a52s-k612-backup"
eq "5.4 has no backups" "$(KSEL_GET "$M" 5.4 backups)" ""
grep -q -x -E "$(KSEL_GET "$M" 5.4 uname)" <<< "5.4.302-bone-machine-qgki" && ok || bad "5.4 pattern does not match its release"
grep -q -x -E "$(KSEL_GET "$M" 5.4 uname)" <<< "5x4.302-bone-machine-qgki" && bad "5.4 pattern is not literal" || ok
has "metadata dir" "$(cat "$T/meta")" "system system/etc/kernels 0 0 755 u:object_r:kernel_pkg_file:s0"
has "metadata zip" "$(cat "$T/meta")" "system system/etc/kernels/kernel-5.4.zip 0 0 644 u:object_r:kernel_pkg_file:s0"
has "metadata 6.12 zip" "$(cat "$T/meta")" "system system/etc/kernels/kernel-6.12.zip 0 0 644 u:object_r:kernel_pkg_file:s0"
has "metadata conf" "$(cat "$T/meta")" "system system/etc/kernels/kernels.conf 0 0 644 u:object_r:kernel_pkg_file:s0"
has "log line" "$(cat "$T/log")" "Kernel selector: 5.4 ("
has "log line 6.12" "$(cat "$T/log")" "bytes) 6.12 ($(stat -c %s "$K/kernel-6.12.zip") bytes) ${XLOG/SUSFS_SIZE/$(stat -c %s "$K/kernel-6.12-susfs.zip" 2> /dev/null)}- default 5.4"
SIG1="$(sha256sum "$W/kernel/boot.img")"
# a second run (images already signed) keeps them byte for byte
run_pkg; eq "second run" "$?" "0"
eq "signing is done once" "$(sha256sum "$W/kernel/boot.img")" "$SIG1"

# the installer check (target/a52sxq/installer/customize.sh) against these images
IC="$(awk '/^# Kernel selector \(target\/a52sxq\/patches\/kernel_selector\)/ { on = 1 } on { print } on && /^fi$/ { exit }' "$SRC_DIR/target/a52sxq/installer/customize.sh")"
[ -n "$IC" ] && ok || bad "installer block not found"
# (the block also adds the keep-the-selected-kernel step: it needs the zip's updater-script, the build info and
# install_utils.sh's GET_DEVICE_FROM_MOUNTPOINT, as in scripts/internal/build_full_ota_zip.sh)
inst_check() { ( TMP_DIR="$T/zipdir"; BUILD_INFO="version=9.3.999-test+"; source "$T/install_utils.sh"; eval "f() { $IC
}"; f ) >> "$T/log" 2>&1; }
mkdir -p "$T/zipdir/META-INF/com/google/android" && cp "$W/kernel/"*.img "$T/zipdir/"
printf updater > "$T/zipdir/META-INF/com/google/android/update-binary"
mkscript() {
    printf '%s\n' '# --- Start patching dynamic partitions ---' 'update_dynamic_partitions(...);' 'ui_print("Patching system image unconditionally...");' \
        'ui_print("Full Patching dtbo.img img...");' 'package_extract_file("dtbo.img", "/dev/block/bootdevice/by-name/dtbo");' \
        'ui_print("Full Patching vendor_boot.img img...");' 'package_extract_file("vendor_boot.img", "/dev/block/bootdevice/by-name/vendor_boot");' \
        'ui_print("Installing boot image...");' 'package_extract_file("boot.img", "/dev/block/bootdevice/by-name/boot");' \
        'show_progress(0.100000, 10);' 'set_progress(1.000000);' 'ui_print(" ");' \
        > "$T/zipdir/META-INF/com/google/android/updater-script"
}
mkscript
cp "$T/ours/dtbo.img" "$T/zipdir/dtbo.img"
inst_check; eq "installer check: other dtbo" "$?" "1"
[ -e "$T/zipdir/kernels" ] && bad "installer check: keep step added despite the mismatch" || ok
cp "$W/kernel/dtbo.img" "$T/zipdir/dtbo.img"
: > "$T/log"
inst_check; RC=$?; eq "installer check: same images" "$RC" "0"; [ "$RC" = 0 ] || tail -n 20 "$T/log"
has "installer log" "$(cat "$T/log")" "The updater-script keeps the kernel selected in Settings (6.12 ${XKEPT}over the default 5.4)"
# the AROMA kernel page (aroma/): its update-binary in front, the real updater renamed, the payload, the plan inputs
MG="$T/zipdir/META-INF/com/google/android"
eq "aroma: real updater kept as update-binary-k4" "$(cat "$MG/update-binary-k4")" "updater"
cmp -s "$MG/update-binary" "$KSEL/aroma/update-binary" && [ -x "$MG/update-binary" ] && ok || bad "aroma: update-binary is not the front end"
cmp -s "$MG/k4/aroma_installer-arm64" "$KSEL/aroma/aroma_installer-arm64" && bash "$KSEL/test/answer-source.sh" && ok || bad "aroma: binary or input receipts missing"
[ -f "$MG/aroma-config" ] && [ -f "$MG/aroma/themes/materialize_teal_dark/theme.prop" ] && ok || bad "aroma: config/theme missing"
eq "aroma: plan inputs" "$(sed -n 's/^version=//p' "$T/zipdir/kernels/aroma.prop")" "9.3.999-test+"
grep -q '^boot=/' "$T/zipdir/kernels/aroma.prop" && grep -q '^vendor_boot=/' "$T/zipdir/kernels/aroma.prop" && ok || bad "aroma: devices missing"

# ---------------------------------------------------------------- the ROM zip keeps the selected kernel
# 1. what the installer block put into the zip directory (layout, manifest, the updater-script lines)
ZD="$T/zipdir"
US="$(cat "$ZD/META-INF/com/google/android/updater-script")"
# Run the final extraction checks and restore the pre-finalization fixture for the tests below.
(
    TMP_DIR=$ZD
    BUILD_INFO=super_partition_size=10643046400
    LOG() { :; }
    finalize_readback() {
        source <(sed -n '/^DATA_CHECK_EDIFY=/,/^unset DATA_CHECK_EDIFY/p' "$SRC_DIR/target/a52sxq/installer/customize.sh")
    }
    finalize_readback
) || bad "finalize kernel writes"
checked=$(cat "$ZD/META-INF/com/google/android/updater-script")
for part in boot vendor_boot dtbo; do
    size=$(stat -c %s "$ZD/$part.img")
    hash=$(sha256sum "$ZD/$part.img" | cut -d ' ' -f1)
    capacity="\"capacity\", \"/dev/block/bootdevice/by-name/$part\", \"$size\""
    eq "capacity of $part checked once before metadata changes" "$(sed '/# --- Start patching dynamic partitions ---/,$d' <<< "$checked" | grep -Fc "$capacity")" 1
    needle="\"readback\", \"/dev/block/bootdevice/by-name/$part\", \"$size\", \"$hash\""
    eq "readback of every $part write" "$(grep -Fc "$needle" <<< "$checked")" "$((2 + XRUN))"
done
printf '%s\n' "$US" > "$ZD/META-INF/com/google/android/updater-script"
eq "zip: kernels/ holds the script, its answer file's defaults, the manifest and the AROMA page's plan inputs" "$(ls "$ZD/kernels" | tr '\n' ' ')" "aroma.prop keep-kernel.prop keep-kernel.sh kernel-5.4.zip kernels.conf rootfree-ota.sh "
cat "$KSEL/twrp/board.sh" "$KSEL/twrp/keep-kernel.sh" | cmp -s "$ZD/kernels/keep-kernel.sh" - && ok || bad "zip: keep-kernel.sh is not twrp/keep-kernel.sh"
cmp -s "$ZD/kernels/kernels.conf" "$K/kernels.conf" && ok || bad "zip: kernels.conf is not the installed manifest"
# the package the keep step installs is the one in the new system image, checked against this manifest: it must name
# the pinned prebuilt zip (prebuilt/6.12/SHA256SUMS) and this build's own 5.4 package
eq "zip: manifest pins the shipped 6.12 zip" "$(KSEL_GET "$ZD/kernels/kernels.conf" 6.12 sha256)" "$(sha256sum "$K/kernel-6.12.zip" | cut -d ' ' -f 1)"
same_entries "$KSEL/prebuilt/6.12/$F612" "$K/kernel-6.12.zip" && ok || bad "zip: the system image's 6.12 package is not that zip"
eq "zip: manifest pins this build's 5.4 package" "$(KSEL_GET "$ZD/kernels/kernels.conf" 5.4 sha256)" "$(sha256sum "$K/kernel-5.4.zip" | cut -d ' ' -f 1)"
eq "zip: manifest carries the backup directory" "$(KSEL_GET "$ZD/kernels/kernels.conf" 6.12 backups)" "a52s-k612-backup"
eq "zip: one early-board fallback" "$(find "$ZD" -name '*.zip' | wc -l)" "1"
cmp -s "$ZD/kernels/kernel-5.4.zip" "$K/kernel-5.4.zip" && ok || bad "early board package differs from installed 5.4"
eq "script: keep script extracted twice: before the first image write (identify) and by the keep step" "$(grep -c -F 'package_extract_file("kernels/keep-kernel.sh", "/tmp/k4-keep-kernel.sh")' <<< "$US")" "2"
eq "script: identify once" "$(grep -c -F '"preflight"' <<< "$US")" "1"
has "script: identify reads boot and vendor_boot as they are" "$US" 'run_program("/system/bin/sh", "/tmp/k4-keep-kernel.sh", "preflight", "/tmp/k4-keep-kernels.conf", "/dev/block/bootdevice/by-name/boot", "/dev/block/bootdevice/by-name/vendor_boot") == 0 || abort('
has "script: manifest extracted" "$US" 'package_extract_file("kernels/kernels.conf", "/tmp/k4-keep-kernels.conf") &&'
has "script: answer file defaults extracted" "$US" 'package_extract_file("kernels/keep-kernel.prop", "/tmp/k4-keep-kernel.prop") &&'
has "script: probe" "$US" '   run_program("/system/bin/sh", "/tmp/k4-keep-kernel.sh", "probe", "/tmp/k4-keep-kernels.conf", "9.3.999-test+") == 0 then'
has "script: keep?" "$US" 'if file_getprop("/tmp/k4-keep-kernel.prop", "keep") == "6.12" then'
# Legacy keep failures use their recovery fallback. The preflight must succeed before any partition writes.
for phase in prepare54 write54; do
    eq "script: one checked early-board $phase" "$(grep -c "run_program(.*\"$phase\".*) *==" <<< "$US")" 1
done
eq "all recovery program results are checked" "$(grep -c 'run_program(.*) *==' <<< "$US")" "$((8 + XRUN))"
eq "script: run_program calls: identify, prepare54, write54, probe, install and restore-installed per enabled kernel, normal boot" "$(grep -c 'run_program(' <<< "$US")" "$((8 + XRUN))"
eq "script: a block for 6.12-susfs only when it is enabled" "$(grep -c -F 'file_getprop("/tmp/k4-keep-kernel.prop", "keep") == "6.12-susfs"' <<< "$US")" "$XRUN"
eq "script: no origin explanations on screen (owner 2026-12-20)" "$(grep -c '"from")' <<< "$US")" 0
if grep -qF "Installing kernel " <<< "$US"; then bad "unexpected kernel phase output"; else ok; fi
has "script: install" "$US" '  if run_program("/system/bin/sh", "/tmp/k4-keep-kernel.sh", "install", "/tmp/k4-keep-kernels.conf", "6.12", "9.3.999-test+") == 0 && file_getprop('
has "script: kept?" "$US" '== 0 && file_getprop("/tmp/k4-keep-kernel.prop", "result") == "kept" then'
has "script: failure warning" "$US" 'ui_print("WARNING: 6.12 not installed.");'
has "script: failure outcome" "$US" 'ui_print("Installed default kernel 5.4.");'
has "script: failure: where to retry" "$US" 'ui_print("K4_UN1CA Settings > UI > Change kernel");'
has "script: failure log" "$US" 'ui_print("Log: /cache/recovery/k4-keep-kernel.log");'
has "script: missing?" "$US" 'if file_getprop("/tmp/k4-keep-kernel.prop", "state") == "missing" then'
has "script: missing outcome" "$US" 'ui_print("Kernel choice not in this build.");'
has "script: locked or unknown?" "$US" 'if file_getprop("/tmp/k4-keep-kernel.prop", "state") == "locked" || file_getprop("/tmp/k4-keep-kernel.prop", "state") == "unknown" then'
has "script: unknown outcome is loud" "$US" 'ui_print("WARNING: installed kernel unknown.");'
eq "script: no ui_print over 40 columns outside the abort and error help lines" "$(grep -o 'ui_print("[^"]*")' <<< "$US" | awk 'length > 52' | wc -l)" 0
for p in boot vendor_boot dtbo; do
    eq "script: $p written by the ROM, and again only in the failure branch" \
        "$(grep -c -F "package_extract_file(\"$p.img\", \"/dev/block/bootdevice/by-name/$p\")" <<< "$US")" "$((2 + XRUN))"
done
# order: every image write of the ROM itself comes before the keep step, the keep step before the end
ln_of() { grep -n -F -- "$1" <<< "$US" | head -n "${2:-1}" | tail -n 1 | cut -d : -f 1; }
[ "$(ln_of '"preflight"')" -lt "$(ln_of 'update_dynamic_partitions(')" ] && ok || bad "script: super metadata touched before preflight"
[ "$(ln_of '"normal-boot"')" -gt "$(ln_of '"unknown"')" ] && [ "$(ln_of '"normal-boot"')" -lt "$(ln_of 'set_progress(1.000000);')" ] && ok || bad "final flag check misplaced"
L_IDENT="$(ln_of 'kernels/keep-kernel.sh')"
L_KEEP="$(ln_of 'kernels/keep-kernel.sh' 2)"
[ "$(ln_of 'kernels/keep-kernel.prop')" -lt "$(ln_of '"probe"')" ] && [ "$(ln_of '"probe"')" -lt "$(ln_of 'file_getprop("/tmp/k4-keep-kernel.prop"')" ] && ok || bad "script: defaults, probe, file_getprop are not in this order"
for p in boot vendor_boot dtbo; do
    [ "$(ln_of "package_extract_file(\"$p.img\"")" -lt "$L_KEEP" ] && ok || bad "script: $p.img is written after the keep step"
    [ "$(ln_of "package_extract_file(\"$p.img\"")" -gt "$(ln_of '"preflight"')" ] && ok || bad "script: $p.img is written before the identify step"
    [ "$(ln_of "package_extract_file(\"$p.img\"" 2)" -gt "$(ln_of 'not installed.")')" ] && ok || bad "script: 2nd $p.img write is not in the failure branch"
done
[ "$(ln_of 'set_progress(1.000000);')" -gt "$(ln_of '"unknown"')" ] && [ "$(ln_of '"unknown"')" -gt "$L_KEEP" ] && ok || bad "script: keep step is not before set_progress"
eq "script: if/endif balance" "$(grep -c -E '^ *if .* (then|&&)$' <<< "$US")" "$(grep -c -E '^ *endif;$' <<< "$US")"
eq "script: parentheses balance" "$(tr -cd '(' <<< "$US" | wc -c)" "$(tr -cd ')' <<< "$US" | wc -c)"
eq "script: quotes balance on every line" "$(awk '{ n = gsub(/"/, "\""); if (n % 2) c++ } END { print c + 0 }' <<< "$US")" "0"
# a second run on the same script (a zip directory reused) is refused, not doubled
inst_check_again() { ( TMP_DIR="$T/zipdir"; BUILD_INFO="version=9.3.999-test+"; source "$T/install_utils.sh"; eval "f() { $IC
}"; f ) >> "$T/log" 2>&1; }
inst_check_again; eq "installer: keep step not added twice" "$?" "1"
# only the default built in: no per-kernel block, the probes stay harmless
sed '/^\[6\.12\]$/,$ { s/^enabled=1$/enabled=0/; /^package=/d }' "$K/kernels.conf" > "$T/e0.conf"
E0="$(KSEL_KEEP_EDIFY "$T/e0.conf" 9.3.1 /dev/block/a /dev/block/b /dev/block/c)"
grep -q '"keep")' <<< "$E0" && bad "edify: block for a disabled kernel" || ok
has "edify: probe stays" "$E0" '"probe"'
has "edify: missing stays" "$E0" '"missing"'
eq "edify: bad version refused" "$(KSEL_KEEP_EDIFY "$K/kernels.conf" 'a"b' /dev/block/a /dev/block/b /dev/block/c 2> /dev/null; echo "rc=$?")" "rc=1"
eq "edify: bad device refused" "$(KSEL_KEEP_EDIFY "$K/kernels.conf" 9.3.1 '/dev/block/a"' /dev/block/b /dev/block/c 2> /dev/null; echo "rc=$?")" "rc=1"
sed 's/^label=6.12 without SUSFS (root as a module)$/label=6 "x"/' "$K/kernels.conf" > "$T/e1.conf"
# owner 2026-12-20: labels are not printed by the keep step any more (ids only), so a quote in one cannot break it
eq "edify: no label text in the script" "$(KSEL_KEEP_EDIFY "$T/e1.conf" 9.3.1 /dev/block/a /dev/block/b /dev/block/c | grep -c -F '6 "x"')" "0"

# 2. keep-kernel.sh in a stand-in recovery root (K4_KEEP_TESTMODE): decision table, the install, every failure.
# The 6.12 package is a stand-in whose installer (same calling convention as the shipped one: a shell
# update-binary <api> <fd> <zip>) records what it saw and does what $K4_FAKE says.
KK="$KSEL/twrp/keep-kernel.sh"
sh -n "$KK" && ok || bad "keep-kernel.sh: syntax"
eq "shipped 6.12 installer is a shell script (run with sh, as keep-kernel.sh does)" \
    "$(unzip -p "$KSEL/prebuilt/6.12/$F612" META-INF/com/google/android/update-binary | head -c 2)" "#!"
unzip -p "$KSEL/prebuilt/6.12/$F612" META-INF/com/google/android/update-binary | grep -q -F 'OUTFD=$2' && ok || bad "shipped 6.12 installer: fd is not argument 2"
unzip -p "$KSEL/prebuilt/6.12/$F612" META-INF/com/google/android/update-binary | grep -q -F 'ZIPFILE=$3' && ok || bad "shipped 6.12 installer: zip is not argument 3"
has "shipped 6.12 installer backs up to the directory the manifest names" \
    "$(unzip -p "$KSEL/prebuilt/6.12/$F612" META-INF/com/google/android/update-binary)" "/$(KSEL_GET "$C" 6.12 backups)/"
FK="$T/fake612"
mkdir -p "$FK/META-INF/com/google/android"
cat > "$FK/META-INF/com/google/android/update-binary" << 'EOF'
#!/system/bin/sh
R=$K4_KEEP_TEST_ROOT
B=$R/dev/block/by-name/boot
if [ -f "$R/labels" ]; then
    printf "modes %s %s\n" "$(stat -c %a "$R/data/ota_package/kernel-5.4-restore.zip")" "$(stat -c %a "$3")" >> "$R/labels"
fi
{
	echo "args=$1|$2|$3"
	echo "boot_target=$K4_ROM_BOOT_TARGET"
	echo "zipsha=$(sha256sum "$3" | cut -d ' ' -f 1)"
	echo "boot_before=$(cat "$B")"
	echo "restore_sha=$(sha256sum "$R/data/ota_package/kernel-5.4-restore.zip" | cut -d ' ' -f 1)"
	echo "backups_before=$(ls "$R/cache/a52s-k612-backup" 2> /dev/null | tr '\n' ' ')"
} > "$R/fake.log"
if [ -n "$2" ]; then printf 'ui_print fake 6.12 installer\nui_print\n' >> "/proc/self/fd/$2"; else echo "fake 6.12 installer"; fi
mkdir -p "$R/cache/a52s-k612-backup/20261201-120000"
echo "kernel: Linux version 5.4.302" > "$R/cache/a52s-k612-backup/20261201-120000/info.txt"
V=$R/dev/block/by-name/vendor_boot
cmd=androidboot.a52sxq.k612vb=1
case "$3:$K4_FAKE" in
    *-susfs.zip:plain) ;;
    *-susfs.zip:*|*:susfs) cmd="$cmd androidboot.a52sxq.susfs=1";;
esac
{ printf 'VNDRBOOT\004'; dd if=/dev/zero bs=1 count=19 2>/dev/null; } > "$V"
printf '%s\000' "$cmd" >> "$V"
dd if=/dev/zero bs=1 count=2048 >> "$V" 2>/dev/null
case $K4_FAKE in
ok|plain|susfs) echo "hdr Linux version 6.12.81-4k-gabc (builder) #1" > "$B";;
lie) ;;
stale)
    { printf 'ANDROID!\020'; dd if=/dev/zero bs=1 count=31 2>/dev/null
      printf '\003'; dd if=/dev/zero bs=1 count=4071 2>/dev/null
      echo "Linux version 6.12.81-old (stale)"; } > "$B";;
truncated) echo "half-written" > "$B";;
missing) rm "$B";;
other) echo "hdr Linux version 5.10.1-x (builder) #1" > "$B";;
kill)
    # Only the keep-kernel.sh that kk() started: the parent of an orphan is the user's systemd.
    [ "$PPID" = "$(cat "$K4_KEEP_TEST_PID")" ] || { echo "parent $PPID is not the script under test"; exit 1; }
    : > "$K4_KEEP_TEST_PID.killed"
    kill -9 "$PPID"; sleep 1;;
*) echo "half-written" > "$B"; exit 1;;
esac
exit 0
EOF
(cd "$FK" && zip -q -r "$T/fake612.zip" .)
SIMCONF="$T/sim.conf"
# (the stand-in manifest: this build's 5.4 block, 6.12 with the stand-in package, 6.12-susfs listed and disabled)
sed -e '/^\[6\.12-susfs\]$/,$ { s/^enabled=1$/enabled=0/; /^package=/d; /^size=/d; /^sha256=/d }' \
    -e '/^\[6\.12\]$/,/^\[6\.12-susfs\]$/ { s/^size=.*/size='"$(stat -c %s "$T/fake612.zip")"'/; s/^sha256=.*/sha256='"$(sha256sum "$T/fake612.zip" | cut -d ' ' -f 1)"'/ }' "$K/kernels.conf" > "$SIMCONF"
S54="$(KSEL_GET "$SIMCONF" 5.4 sha256)"
RT="$T/rec"
sim() { # <state text or "-" for no file>: a fresh stand-in root
    chmod -R u+rwX "$RT" 2> /dev/null; rm -rf "$RT"
    mkdir -p "$RT/data/ota_package" "$RT/cache/recovery" "$RT/tmp" "$RT/dev/block/by-name" "$RT/system/system/etc/kernels"
    printf '\001tail' > "$RT/dev/block/by-name/param"
    cp "$K/kernel-5.4.zip" "$RT/system/system/etc/kernels/"
    cp "$T/fake612.zip" "$RT/system/system/etc/kernels/kernel-6.12.zip"
    cp "$SIMCONF" "$RT/system/system/etc/kernels/kernels.conf"
    echo "hdr Linux version 5.4.302-bone-machine-qgki (builder) #1" > "$RT/dev/block/by-name/boot"
    echo "the previous build's 5.4 package" > "$RT/data/ota_package/kernel-5.4-restore.zip"
    [ "$1" = "-" ] || printf '%b' "$1" > "$RT/data/ota_package/kernel-switch.state"
}
# (sh writes down its own pid and then becomes keep-kernel.sh: same process, same pid)
kk() { PATH="${KKPATH:-$PATH}" K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT="$RT" K4_KEEP_TEST_PID="$T/kk.pid" K4_FAKE="${FAKE:-ok}" \
    sh -c 'echo $$ > "$K4_KEEP_TEST_PID"; exec sh "$@"' kk "$KK" "$@" > "$RT/out" 2>&1; }
st() { cat "$RT/data/ota_package/kernel-switch.state" 2> /dev/null; }
snap() { (cd "$RT" && find . -type f ! -name out ! -name k4-keep-kernel.prop -exec sha256sum {} + | LC_ALL=C sort); }
pget() { sed -n "s/^$1=//p" "$RT/tmp/k4-keep-kernel.prop" 2> /dev/null; }
props() { tr '\n' ' ' < "$RT/tmp/k4-keep-kernel.prop" 2> /dev/null; }
# the probe answers in /tmp/k4-keep-kernel.prop and ALWAYS exits 0 ("no" is the normal answer; the updater logs a
# non-zero exit of run_program as an error)
want() { # <what> <state> <expected answer>: and unless something is missing the probe leaves no trace
    sim "$2"
    local before; before="$(snap)"
    kk probe "$SIMCONF" 9.3.170; eq "probe: $1: exit" "$?" "0"
    eq "probe: $1: silent" "$(cat "$RT/out")" ""
    eq "probe: $1" "$(props)" "$3"
    case "$3" in *state=missing*) ;; *) eq "probe: $1: nothing written" "$(snap)" "$before" ;; esac
}
NONE="keep= state=none result= "
KEEP="keep=6.12 state=selected result= "
want "no state file (never switched, or data wiped)" "-" "$NONE"
want "empty state" "" "$NONE"
want "default selected" "selected=5.4\n" "$NONE"
want "6.12 selected" "selected=6.12\n" "$KEEP"
want "6.12 selected, banner not yet acknowledged" "selected=6.12\nresult=done\nresultId=6.12\n" "$KEEP"
want "6.12 selected, back to 5.4 pending" "selected=6.12\npending=5.4\nboot=b\nfrom=6.12.81\n" "$NONE"
want "5.4 selected, 6.12 pending" "selected=5.4\npending=6.12\nboot=b\n" "$KEEP"
want "6.12 pending only (first switch)" "pending=6.12\nboot=b\n" "$KEEP"
want "later line wins (5.4)" "selected=6.12\nselected=5.4\n" "$NONE"
want "later line wins (6.12)" "selected=5.4\nselected=6.12\n" "$KEEP"
want "CRLF and trailing blanks" "selected=6.12 \r\n" "$KEEP"
want "empty pending falls back to selected" "pending=\nselected=6.12\n" "$KEEP"
want "a failed switch (selected follows what runs)" "result=failed\nresultId=6.12\nselected=5.4\n" "$NONE"
want "not a kernel id" "selected=6.12;reboot\n" "$NONE"
want "key prefix is not the key" "xselected=6.12\nselectedx=6.12\n" "$NONE"
want "the last update was interrupted (keepResult=running left over): tried again" "selected=6.12\nkeep=6.12\nkeepResult=running\nkeepRom=9.3.169\n" "$KEEP"
want "a kernel this build does not have" "selected=7.0\n" "keep= state=missing result= "
has "missing: recorded" "$(st)" "keepWhy=unavailable"
has "missing: build recorded" "$(st)" "keepRom=9.3.170"
has "missing: selection kept" "$(st)" "selected=7.0"
if [ "$(id -u)" != 0 ]; then
    sim "selected=6.12\n"; chmod 000 "$RT/data/ota_package/kernel-switch.state"
    kk probe "$SIMCONF" 9.3.170; eq "probe: the state file is there and does not open: exit" "$?" "0"
    eq "probe: the state file is there and does not open" "$(props)" "keep= state=locked result= "
    # names encrypted too: entries, none of which opens (files and directories)
    sim "-"; rm "$RT/data/ota_package/kernel-5.4-restore.zip"
    echo x > "$RT/data/ota_package/Xk3+aa,bb"; mkdir "$RT/data/ota_package/q9_Zz"; chmod 000 "$RT/data/ota_package/Xk3+aa,bb" "$RT/data/ota_package/q9_Zz"
    BEFORE="$(ls -la "$RT/data/ota_package")"
    kk probe "$SIMCONF" 9.3.170; eq "probe: entries, none opens: exit" "$?" "0"
    eq "probe: entries, none opens" "$(props)" "keep= state=locked result= "
    eq "probe: locked: nothing written" "$(ls -la "$RT/data/ota_package")" "$BEFORE"
    chmod 700 "$RT/data/ota_package/q9_Zz"
    kk probe "$SIMCONF" 9.3.170
    eq "probe: one entry opens (not locked, nothing selected)" "$(props)" "$NONE"
fi
sim "-"; rm "$RT/data/ota_package/kernel-5.4-restore.zip"
kk probe "$SIMCONF" 9.3.170; eq "probe: empty /data/ota_package (nothing ever selected)" "$?$(props)" "0$NONE"
rmdir "$RT/data/ota_package"
kk probe "$SIMCONF" 9.3.170; eq "probe: no /data/ota_package (data formatted)" "$?$(props)" "0$NONE"
# 6.12 selected but disabled (or package-less) in the new build: nothing to keep, reported as missing
sed '/^\[6\.12\]$/,/^\[6\.12-susfs\]$/ { s/^enabled=1$/enabled=0/; /^package=/d; /^sha256=/d; /^size=/d }' "$SIMCONF" > "$T/sim-dis.conf"
sim "selected=6.12\n"
kk probe "$T/sim-dis.conf" 9.4.0; eq "probe: disabled in the new build" "$?$(props)" "0keep= state=missing result= "
has "missing: disabled recorded" "$(st | tr '\n' ' ')" "keep=6.12 keepResult=failed keepWhy=unavailable keepRom=9.4.0"
kk install "$T/sim-dis.conf" 6.12 9.4.0; eq "install: disabled kernel refused" "$?" "2"
eq "install: disabled kernel: not kept" "$(pget result)" ""
[ -e "$RT/fake.log" ] && bad "install: disabled kernel's installer ran" || ok
kk probe "$T/nope.conf" 9.3.170; eq "probe: no manifest (a broken zip: an error)" "$?" "2"
kk bogus "$SIMCONF"; eq "usage" "$?" "2"
# the defaults the zip carries for the answer file say "nothing to do", in the probe's own format
eq "zip: answer file defaults" "$(tr '\n' ' ' < "$ZD/kernels/keep-kernel.prop")" "$NONE"

# the install: way back first, this build's package, its own installer on the NEW images, state
sim "selected=6.12\n"
mkdir -p "$RT/cache/a52s-k612-backup/20261101-100000" "$RT/cache/a52s-k612-backup/20261110-100000" "$RT/cache/a52s-k612-backup/20261120-100000" "$RT/cache/a52s-k612-backup/notaset"
for d in 20261101-100000 20261110-100000 20261120-100000; do echo "kernel: Linux version 5.4.302" > "$RT/cache/a52s-k612-backup/$d/info.txt"; done
mkdir -p "$RT/cache/other-backup/20261101-100000"; echo x > "$RT/cache/other-backup/20261101-100000/info.txt"
chmod 0640 "$RT/data/ota_package/kernel-switch.state"
state_meta="$(stat -c '%u:%g:%a' "$RT/data/ota_package/kernel-switch.state")"
ln "$RT/data/ota_package/kernel-switch.state" "$T/old-state"
# A PC user cannot chown to Android's system:cache or set its SELinux label.
# Only this clean-install fixture supplies those two Android operations.
mkdir "$T/label-tools"
cat > "$T/label-tools/chown" <<'LABEL'
#!/bin/sh
[ "$#" = 2 ] && [ -f "$2" ] || exit 1
case $2 in
"$K4_KEEP_TEST_ROOT"/data/ota_package/*.zip) ;;
"$K4_KEEP_TEST_ROOT"/data/ota_package/kernel-switch.state.*)
    [ "${0##*/}" = chown ] || exit 1
    exec /usr/bin/chown "$@" ;;
*) exit 1;;
esac
case ${0##*/}:$1 in
chown:1000:2001|chcon:u:object_r:ota_package_file:s0) ;;
*) exit 1;;
esac
echo "${0##*/} ${2##*/}" >> "$K4_KEEP_TEST_ROOT/labels"
LABEL
chmod +x "$T/label-tools/chown"
ln -s chown "$T/label-tools/chcon"
KKPATH="$T/label-tools:$PATH" kk install "$SIMCONF" 6.12 9.3.170-abc; RC=$?; eq "install: kept" "$RC" "0"; [ "$RC" = 0 ] || cat "$RT/out"
eq "install: both staged files receive Android owner, mode and label" "$(cat "$RT/labels")" "chown kernel-5.4-restore.zip
chcon kernel-5.4-restore.zip
chown kernel-6.12.zip
chcon kernel-6.12.zip
modes 644 644"
FL="$(cat "$RT/fake.log" 2> /dev/null)"
has "full install owns the boot target" "$FL" "boot_target=outer"
has "install: installer called as a recovery calls it (api, no fd here, the staged zip)" "$FL" "args=3||$RT/data/ota_package/kernel-6.12.zip"
has "install: the zip it ran is this build's package" "$FL" "zipsha=$(KSEL_GET "$SIMCONF" 6.12 sha256)"
has "install: it saw the ROM's freshly written images (its backup is the new build's)" "$FL" "boot_before=hdr Linux version 5.4.302-bone-machine-qgki"
has "install: the way back was this build's before the kernel went in" "$FL" "restore_sha=$S54"
has "install: cache sets intact before installer" "$FL" "backups_before=20261101-100000 20261110-100000 20261120-100000 notaset "
eq "install: backups after" "$(ls "$RT/cache/a52s-k612-backup" | tr '\n' ' ')" "20261101-100000 20261110-100000 20261120-100000 20261201-120000 notaset "
[ -d "$RT/cache/other-backup/20261101-100000" ] && ok || bad "install: pruned a directory the manifest does not name"
eq "install: restore zip is this build's" "$(sha256sum "$RT/data/ota_package/kernel-5.4-restore.zip" | cut -d ' ' -f 1)" "$S54"
eq "install: /data/ota_package afterwards" "$(ls "$RT/data/ota_package" | tr '\n' ' ')" "kernel-5.4-restore.zip kernel-switch.state "
eq "install: state" "$(st | tr '\n' ' ')" "selected=6.12 keep=6.12 keepResult=kept keepRom=9.3.170-abc "
eq "install: answer for the updater-script" "$(props)" "keep=6.12 state=selected result=kept "
LG="$(cat "$RT/cache/recovery/k4-keep-kernel.log")"
has "install: log, in progress" "$LG" "marking the install as in progress"
has "install: log, state while it runs" "$LG" "state file: keep=6.12 keepResult=running keepRom=9.3.170-abc"
has "install: log, state at the end" "$LG" "state file: keep=6.12 keepResult=kept keepRom=9.3.170-abc"
grep -q -i -E "failed|interrupted|error" <<< "$LG" && bad "install: the log of a good run has alarming words: $(grep -i -E "failed|interrupted|error" <<< "$LG" | head -n 2)" || ok
eq "install: owner group and mode stay" "$(stat -c '%u:%g:%a' "$RT/data/ota_package/kernel-switch.state")" "$state_meta"
eq "install: original inode remains intact" "$(cat "$T/old-state")" "selected=6.12"
has "install: output, way back" "$(cat "$RT/out")" "way back: $RT/data/ota_package/kernel-5.4-restore.zip (this build's 5.4 kernel, verified)"
has "install: output, installer" "$(cat "$RT/out")" "running the 6.12 package's own installer on the new images:"
has "install: output, nested lines" "$(cat "$RT/out")" "fake 6.12 installer"
has "install: output, result" "$(cat "$RT/out")" "boot partition: Linux 6.12.81-4k-gabc"
has "install: log copied for the user" "$(cat "$RT/cache/recovery/k4-keep-kernel.log")" "the 6.12 installer returned 0"
[ -e "$RT/tmp/k4-keep-kernel" ] && bad "install: work dir left in /tmp" || ok
# again on the same build (the zip flashed twice): the fresh restore zip is not copied again, same outcome
echo "hdr Linux version 5.4.302-bone-machine-qgki (builder) #1" > "$RT/dev/block/by-name/boot"
kk install "$SIMCONF" 6.12 9.3.170-abc; eq "install: second run" "$?" "0"
has "install: second run reuses the restore zip" "$(cat "$RT/cache/recovery/k4-keep-kernel.log")" "is already this build's"
eq "install: state not grown" "$(st | wc -l)" "4"
# with the recovery's pipe: our lines and the package's go to the same fd
sim "pending=6.12\nboot=b1\nfrom=5.4.302\nselected=5.4\n"
( exec 9> "$RT/pipe"; K4_KEEP_TEST_OUTFD=9 kk install "$SIMCONF" 6.12 9.3.170 ); eq "install: pending switch, with fd" "$?" "0"
has "install: fd passed on" "$(cat "$RT/fake.log")" "args=3|9|"
eq "install: no chatter on screen (owner 2026-12-20)" "$(grep -c 'running the 6.12 package' "$RT/pipe")" 0
has "install: nested ui_print on the same pipe" "$(cat "$RT/pipe")" "ui_print fake 6.12 installer"
eq "install: pending kept for Settings to decide" "$(st | tr '\n' ' ')" "pending=6.12 boot=b1 from=5.4.302 selected=5.4 keep=6.12 keepResult=kept keepRom=9.3.170 "

# No valid result channel: do not run the nested installer or claim success.
sim "selected=6.12\n"
mkdir "$RT/tmp/k4-keep-kernel.prop"
kk probe "$SIMCONF" 9.3.170
eq "probe: result path unwritable" "$?" 2
kk install "$SIMCONF" 6.12 9.3.170
eq "install: result path unwritable" "$?" 1
[ ! -e "$RT/fake.log" ] && ok || bad "install: ran without a result channel"
eq "install: failed publication leaves selection untouched" "$(st)" "selected=6.12"

# failures: exit 1 (the updater-script then writes the default images again), recorded, selection kept
failcase() { # <what> <expected why> <expected output part> [ran: 1 = the package's installer must have run]
    kk install "$SIMCONF" 6.12 9.3.170; eq "fail: $1: exit" "$?" "1"
    has "fail: $1: recorded" "$(st | tr '\n' ' ')" "keep=6.12 keepResult=failed keepWhy=$2 keepRom=9.3.170 "
    has "fail: $1: selection kept" "$(st)" "selected=6.12"
    has "fail: $1: says why" "$(cat "$RT/out")" "ERROR: $3"
    eq "fail: $1: answer for the updater-script" "$(props)" "keep=6.12 state=selected result=failed "
    [ -e "$RT/data/ota_package/kernel-6.12.zip" ] || [ -e "$RT/data/ota_package/kernel-6.12.zip.part" ] && bad "fail: $1: staged package left" || ok
    if [ "${4:-0}" = 1 ]; then [ -e "$RT/fake.log" ] && ok || bad "fail: $1: installer did not run"
    else [ -e "$RT/fake.log" ] && bad "fail: $1: installer ran" || ok; fi
    has "fail: $1: log copied" "$(cat "$RT/cache/recovery/k4-keep-kernel.log" 2> /dev/null)" "keepWhy=$2"
}
sim "selected=6.12\n"; FAKE=fail failcase "the package's installer fails" installer "the 6.12 package's installer failed (exit 1)" 1
eq "fail: installer: the way back is this build's all the same" "$(sha256sum "$RT/data/ota_package/kernel-5.4-restore.zip" | cut -d ' ' -f 1)" "$S54"
sim "selected=6.12\n"; FAKE=lie failcase "installer says ok, boot still holds 5.4" verify "the boot partition holds Linux 5.4.302-bone-machine-qgki after the install, not a 6.12 kernel" 1
sim "selected=6.12\n"; FAKE=other failcase "installer wrote another kernel" verify "the boot partition holds Linux 5.10.1-x" 1
for broken in truncated missing stale; do
    sim "selected=6.12\n"
    FAKE=$broken failcase "installer returned success with $broken boot" verify "cannot read the installed kernel release" 1
done
sim "selected=6.12\n"; echo "# another build" >> "$RT/system/system/etc/kernels/kernels.conf"
failcase "system image of another build (stale mount)" system "the system image's kernel list is not this zip's"
sim "selected=6.12\n"; rm -rf "$RT/system/system/etc/kernels"
failcase "no kernels in the system image" system "the new system image cannot be mounted or has no /system/etc/kernels"
sim "selected=6.12\n"; rm "$RT/system/system/etc/kernels/kernel-6.12.zip"
failcase "package missing" package "this build's kernel packages are missing in the system image"
sim "selected=6.12\n"; echo x >> "$RT/system/system/etc/kernels/kernel-6.12.zip"
failcase "package damaged" package "the 6.12 package in the system image does not match its checksum"
sim "selected=6.12\n"; echo x >> "$RT/system/system/etc/kernels/kernel-5.4.zip"
failcase "default package damaged: no way back, no install" restore "this build's 5.4 package could not be copied"
for shape in directory link; do
    sim "selected=6.12\n"
    dest="$RT/data/ota_package/kernel-5.4-restore.zip"
    rm "$dest"
    if [ "$shape" = directory ]; then
        mkdir "$dest"
    else
        ln -s "$RT/system/system/etc/kernels/kernel-5.4.zip" "$dest"
    fi
    failcase "restore path is a $shape" restore "this build's 5.4 package could not be copied"
done
sim "selected=6.12\n"; rm "$RT/data/ota_package/kernel-5.4-restore.zip"; mkdir "$RT/data/ota_package/kernel-5.4-restore.zip.part"
failcase "restore zip cannot be written: no way back, no install" restore "this build's 5.4 package could not be copied to $RT/data/ota_package/kernel-5.4-restore.zip (the way back): not installing 6.12 without it"
sim "selected=6.12\n"; mkdir -p "$T/dfbin"; printf '#!/bin/sh\necho "Filesystem 1024-blocks Used Available Capacity Mounted on"\necho "/dev/x 100 90 10 90%% /data"\n' > "$T/dfbin/df"; chmod +x "$T/dfbin/df"
KKPATH="$T/dfbin:$PATH" failcase "data full" space "not enough free space in /data: 0 MB free"
# Only enough room for the package plus the normal safety reserve.
sim "selected=6.12\n"
cp "$K/kernel-5.4.zip" "$RT/data/ota_package/kernel-5.4-restore.zip"
free_kb=$((16384 + ($(stat -c %s "$T/fake612.zip") + 1023) / 1024))
printf '#!/bin/sh\necho "/dev/x 99999 0 %s 0%% /data"\n' "$free_kb" > "$T/dfbin/df"
KKPATH="$T/dfbin:$PATH" kk install "$SIMCONF" 6.12 9.3.170
eq "space: already verified restore needs no second copy" "$?" 0
has "space: kernel kept" "$(props)" "result=kept"
sim "selected=6.12\n"
cp "$K/kernel-5.4.zip" "$RT/data/ota_package/kernel-5.4-restore.zip"
cp "$T/fake612.zip" "$RT/data/ota_package/kernel-6.12.zip"
printf interrupted > "$RT/data/ota_package/kernel-5.4-restore.zip.part"
printf interrupted > "$RT/data/ota_package/kernel-6.12.zip.part"
printf '#!/bin/sh\necho "/dev/x 99999 0 16384 0%% /data"\n' > "$T/dfbin/df"
KKPATH="$T/dfbin:$PATH" kk install "$SIMCONF" 6.12 9.3.170
eq "space: interrupted retry with both verified packages" "$?" 0
has "space: retry kernel kept" "$(props)" "result=kept"
for partial in kernel-5.4-restore.zip.part kernel-6.12.zip.part; do
    [ ! -e "$RT/data/ota_package/$partial" ] && ok || bad "space: orphaned $partial"
done
printf '#!/bin/sh\necho "/dev/x 99999 0 %s 0%% /data"\n' "$free_kb" > "$T/dfbin/df"
sim "selected=6.12\n"
KKPATH="$T/dfbin:$PATH" failcase "space: previous restore needs replacing" space "not enough free space"

sim "selected=6.12\n"; printf 'PK-not-a-zip' > "$RT/system/system/etc/kernels/kernel-6.12.zip"
sed -e '/^\[6\.12\]$/,/^\[6\.12-susfs\]$/ { s/^sha256=.*/sha256='"$(sha256sum "$RT/system/system/etc/kernels/kernel-6.12.zip" | cut -d ' ' -f 1)"'/ }' "$SIMCONF" > "$T/sim-bad.conf"
cp "$T/sim-bad.conf" "$RT/system/system/etc/kernels/kernels.conf"
kk install "$T/sim-bad.conf" 6.12 9.3.170; eq "fail: package without an installer: exit" "$?" "1"
has "fail: package without an installer: recorded" "$(st)" "keepWhy=package"
# killed half-way (battery, a recovery crash): must not read as kept
sim "selected=6.12\n"; ( FAKE=kill kk install "$SIMCONF" 6.12 9.3.170 ) 2> /dev/null; [ "$?" != 0 ] && ok || bad "interrupted: exit 0"
[ -e "$T/kk.pid.killed" ] && ok || bad "interrupted: keep-kernel.sh was never killed"
eq "interrupted: state says in progress (Settings reads a leftover as interrupted)" "$(st | tr '\n' ' ')" "selected=6.12 keep=6.12 keepResult=running keepRom=9.3.170 "
eq "interrupted: not kept for the updater-script (it writes the default kernel again)" "$(props)" "keep=6.12 state=selected result= "
# called for a kernel that is not selected: refused before anything is touched
sim "selected=5.4\n"; BEFORE="$(snap)"
kk install "$SIMCONF" 6.12 9.3.170; eq "install: not selected" "$?" "2"
eq "install: not selected: nothing written" "$(snap)" "$BEFORE"

# 2b. two built-in kernels with ONE release (6.12 and 6.12-susfs, here both enabled, each with its own stand-in
# package): the keep step goes by the id in the state file and installs exactly that id's package; the boot partition
# check (the release) passes for either and is not what decides
FKS="$T/fake612s"
mkdir -p "$FKS" && cp -a "$FK/." "$FKS/" && echo "the SUSFS build" > "$FKS/which.txt"
(cd "$FKS" && zip -q -r "$T/fake612s.zip" .)
SIM2="$T/sim2.conf"
{
    sed '/^\[6\.12-susfs\]$/,$d' "$SIMCONF"
    printf '%s\n' "[6.12-susfs]" "label=6.12 + SUSFS (experimental)" "default=0" 'uname=6\.12\.[0-9]+.*' "marker=ro.boot.a52sxq.susfs=1" \
        "backups=a52s-k612-backup" "enabled=1" "experimental=1" "package=kernel-6.12-susfs.zip" "size=$(stat -c %s "$T/fake612s.zip")" \
        "sha256=$(sha256sum "$T/fake612s.zip" | cut -d ' ' -f 1)" "notes=n"
} > "$SIM2"
eq "two 6.12 kernels: the stand-in manifest lists both" "$(KSEL_IDS "$SIM2" | tr '\n' ' ')" "5.4 6.12 6.12-susfs "
[ "$(KSEL_GET "$SIM2" 6.12 sha256)" != "$(KSEL_GET "$SIM2" 6.12-susfs sha256)" ] && ok || bad "two 6.12 kernels: stand-in packages are the same"
sim2() { sim "$1"; cp "$T/fake612s.zip" "$RT/system/system/etc/kernels/kernel-6.12-susfs.zip"; cp "$SIM2" "$RT/system/system/etc/kernels/kernels.conf"; }
E2="$(KSEL_KEEP_EDIFY "$SIM2" 9.3.180 /dev/block/a /dev/block/b /dev/block/c)"
has "edify: block for 6.12" "$E2" 'if file_getprop("/tmp/k4-keep-kernel.prop", "keep") == "6.12" then'
has "edify: block for 6.12-susfs" "$E2" 'if file_getprop("/tmp/k4-keep-kernel.prop", "keep") == "6.12-susfs" then'
has "edify: 6.12-susfs install line" "$E2" '  if run_program("/system/bin/sh", "/tmp/k4-keep-kernel.sh", "install", "/tmp/k4-keep-kernels.conf", "6.12-susfs", "9.3.180") == 0 && file_getprop('
if grep -qF "Installing kernel " <<< "$E2"; then bad "unexpected kernel phase output"; else ok; fi
eq "edify: run_program calls: the probe, one install and one restore-installed each" "$(grep -c 'run_program(' <<< "$E2")" "5"
eq "edify: if/endif balance" "$(grep -c -E '^ *if .* (then|&&)$' <<< "$E2")" "$(grep -c -E '^ *endif;$' <<< "$E2")"
want2() { # <what> <state> <expected keep id or "">
    sim2 "$2"
    kk probe "$SIM2" 9.3.180; eq "two 6.12 kernels: probe: $1: exit" "$?" "0"
    eq "two 6.12 kernels: probe: $1" "$(props)" "keep=$3 state=$([ -n "$3" ] && echo selected || echo none) result= "
}
want2 "6.12-susfs selected" "selected=6.12-susfs\n" "6.12-susfs"
want2 "6.12 selected" "selected=6.12\n" "6.12"
want2 "6.12 selected, 6.12-susfs pending (a direct switch)" "selected=6.12\npending=6.12-susfs\nboot=b\n" "6.12-susfs"
want2 "6.12-susfs selected, 6.12 pending (a direct switch back)" "selected=6.12-susfs\npending=6.12\nboot=b\n" "6.12"
want2 "6.12-susfs selected, back to 5.4 pending" "selected=6.12-susfs\npending=5.4\nboot=b\n" ""
sim2 "selected=6.12-sus\n"; kk probe "$SIM2" 9.3.180
eq "two 6.12 kernels: an id that only starts like one is neither" "$(props)" "keep= state=missing result= "
for variant in 6.12 6.12-susfs; do
    sim2 "selected=$variant\n"
    wrong=plain
    [ "$variant" = 6.12 ] && wrong=susfs
    FAKE=$wrong kk install "$SIM2" "$variant" 9.3.180
    eq "wrong vendor_boot for $variant: exit" "$?" 1
    has "wrong vendor_boot for $variant: reason" "$(st)" "keepWhy=verify"
    has "wrong vendor_boot for $variant: fallback" "$(props)" "result=failed"
done
# the install with 6.12-susfs selected: its package, not 6.12's
sim2 "selected=6.12-susfs\n"
kk install "$SIM2" 6.12 9.3.180; eq "two 6.12 kernels: install 6.12 while 6.12-susfs is selected: refused" "$?" "2"
[ -e "$RT/fake.log" ] && bad "two 6.12 kernels: the 6.12 installer ran for a 6.12-susfs selection" || ok
kk install "$SIM2" 6.12-susfs 9.3.180; RC=$?; eq "two 6.12 kernels: install 6.12-susfs: kept" "$RC" "0"; [ "$RC" = 0 ] || cat "$RT/out"
FL="$(cat "$RT/fake.log" 2> /dev/null)"
has "two 6.12 kernels: the staged zip is named after the id" "$FL" "args=3||$RT/data/ota_package/kernel-6.12-susfs.zip"
has "two 6.12 kernels: the zip it ran is the 6.12-susfs package" "$FL" "zipsha=$(KSEL_GET "$SIM2" 6.12-susfs sha256)"
has "two 6.12 kernels: the way back was this build's first" "$FL" "restore_sha=$S54"
eq "two 6.12 kernels: state" "$(st | tr '\n' ' ')" "selected=6.12-susfs keep=6.12-susfs keepResult=kept keepRom=9.3.180 "
eq "two 6.12 kernels: answer for the updater-script" "$(props)" "keep=6.12-susfs state=selected result=kept "
eq "two 6.12 kernels: /data/ota_package afterwards (the staged kernel-6.12-susfs.zip is gone)" "$(ls "$RT/data/ota_package" | tr '\n' ' ')" "kernel-5.4-restore.zip kernel-switch.state "
has "two 6.12 kernels: output names the kernel" "$(cat "$RT/out")" "running the 6.12-susfs package's own installer on the new images:"
has "two 6.12 kernels: log" "$(cat "$RT/cache/recovery/k4-keep-kernel.log")" "the 6.12-susfs installer returned 0"
# and the other way round
sim2 "selected=6.12\n"
kk install "$SIM2" 6.12-susfs 9.3.180; eq "two 6.12 kernels: install 6.12-susfs while 6.12 is selected: refused" "$?" "2"
kk install "$SIM2" 6.12 9.3.180; eq "two 6.12 kernels: install 6.12: kept" "$?" "0"
has "two 6.12 kernels: the zip it ran is the 6.12 package" "$(cat "$RT/fake.log")" "zipsha=$(KSEL_GET "$SIM2" 6.12 sha256)"
eq "two 6.12 kernels: state (6.12)" "$(st | tr '\n' ' ')" "selected=6.12 keep=6.12 keepResult=kept keepRom=9.3.180 "
# failures of the 6.12-susfs install: recorded under its id, its staged zip removed
sim2 "selected=6.12-susfs\n"; FAKE=fail kk install "$SIM2" 6.12-susfs 9.3.180; eq "two 6.12 kernels: installer fails: exit" "$?" "1"
eq "two 6.12 kernels: installer fails: state" "$(st | tr '\n' ' ')" "selected=6.12-susfs keep=6.12-susfs keepResult=failed keepWhy=installer keepRom=9.3.180 "
eq "two 6.12 kernels: installer fails: answer" "$(props)" "keep=6.12-susfs state=selected result=failed "
[ -e "$RT/data/ota_package/kernel-6.12-susfs.zip" ] && bad "two 6.12 kernels: staged package left after a failure" || ok
sim2 "selected=6.12-susfs\n"; FAKE=lie kk install "$SIM2" 6.12-susfs 9.3.180; eq "two 6.12 kernels: boot still holds 5.4: exit" "$?" "1"
has "two 6.12 kernels: boot still holds 5.4: says so" "$(cat "$RT/out")" "after the install, not a 6.12-susfs kernel"
# the 6.12 package swapped in under the 6.12-susfs name: the manifest's checksum for THAT id refuses it
sim2 "selected=6.12-susfs\n"; cp "$T/fake612.zip" "$RT/system/system/etc/kernels/kernel-6.12-susfs.zip"
kk install "$SIM2" 6.12-susfs 9.3.180; eq "two 6.12 kernels: the other kernel's zip under this id: exit" "$?" "1"
has "two 6.12 kernels: the other kernel's zip under this id: refused by checksum" "$(st)" "keepWhy=package"
[ -e "$RT/fake.log" ] && bad "two 6.12 kernels: the other kernel's installer ran" || ok
# 6.12-susfs selected, the new build has it disabled (as this build does until its zip is proven): default stays
sim "selected=6.12-susfs\n"
kk probe "$SIMCONF" 9.3.180; eq "6.12-susfs selected, disabled in this build: missing" "$?$(props)" "0keep= state=missing result= "
has "6.12-susfs selected, disabled in this build: recorded" "$(st | tr '\n' ' ')" "keep=6.12-susfs keepResult=failed keepWhy=unavailable keepRom=9.3.180"
kk install "$SIMCONF" 6.12-susfs 9.3.180; eq "6.12-susfs disabled: install refused" "$?" "2"

# 2c. /data locked or without a recorded choice: the kernel INSTALLED on the phone decides (twrp/keep-kernel.sh identify
# reads the boot / vendor_boot partitions before the ROM zip writes them). Fake partitions: text with the kernel's
# "Linux version" string and its androidboot.* strings; with stale bytes an AVB footer (original_image_size) bounds the image.
mkpart() { # <file> <text> [stale text behind the image] -> a 64 KB partition image
    python3 -I -c '
import sys, struct
f, img, stale = sys.argv[1], sys.argv[2].encode(), sys.argv[3].encode()
body = img + b"\0" * 64
if stale:
    part = body + stale + b"\0" * (65536 - 64 - len(body) - len(stale))
    part += b"AVBf" + struct.pack(">II", 1, 0) + struct.pack(">Q", len(body)) + b"\0" * 44
else:
    part = body + b"\0" * (65536 - len(body))
open(f, "wb").write(part)
' "$1" "$2" "${3:-}"
}
L612="hdr Linux version 6.12.81-4k-gabc (builder) #1 SMP"
L54="hdr Linux version 5.4.302-bone-machine-qgki (builder) #1"
ident() { # <state text or "-"> <boot text> [vendor_boot text] [stale bytes in boot]: sim2 root, partitions, identify
    sim2 "$1"
    mkpart "$RT/dev/block/by-name/boot" "$2" "${4:-}"
    mkpart "$RT/dev/block/by-name/vendor_boot" "${3:-vendor_boot cmdline androidboot.hardware=qcom}"
    kk identify "$SIM2" /dev/block/by-name/boot /dev/block/by-name/vendor_boot; eq "identify: exit" "$?" "0"
}
identity() { tr '\n' ' ' < "$RT/tmp/k4-keep-kernel.ident"; }
# Root-free is a reserved positive boot identity, including on an update that omits its manifest entry.
rootfree_vendor() {
    mkbootimg --header_version 4 --vendor_boot "$RT/dev/block/by-name/vendor_boot" --vendor_ramdisk "$T/vr" \
        --dtb "$T/dtb" --vendor_cmdline "$1" --pagesize 4096
}
rootfree_guard() { kk preflight "$SIM2" /dev/block/by-name/boot /dev/block/by-name/vendor_boot; }
ident "-" "$L54"
param="$RT/dev/block/by-name/param"
printf '\002tail' > "$param"
rootfree_guard; eq "recovery flag valid before writes" "$?" 0
eq "preflight did not change flag" "$(od -An -N1 -tu1 "$param" | tr -d ' ')" 2
mkdir -p "$T/flag-tools"
printf '#!/bin/sh\nexit 0\n' > "$T/flag-tools/sync"
chmod +x "$T/flag-tools/sync"
KKPATH="$T/flag-tools:$PATH" kk normal-boot "$SIM2"; eq "normal boot verified" "$?" 0
printf '\001tail' | cmp - "$param" && ok || bad "flag or trailing bytes changed"
printf '#!/bin/sh\nexit 1\n' > "$T/flag-tools/dd"
chmod +x "$T/flag-tools/dd"
KKPATH="$T/flag-tools:$PATH" kk normal-boot "$SIM2"; eq "already normal requires no write" "$?" 0
printf '\002tail' > "$param"
KKPATH="$T/flag-tools:$PATH" kk normal-boot "$SIM2"; eq "failed write stops install" "$?" 1
printf '#!/bin/sh\nexit 0\n' > "$T/flag-tools/dd"
KKPATH="$T/flag-tools:$PATH" kk normal-boot "$SIM2"; eq "ignored write detected" "$?" 1
# A cached 1 left by an attempt whose sync failed must sync again, not pass (#10586).
printf '\001tail' > "$param"
printf '#!/bin/sh\nexit 1\n' > "$T/flag-tools/sync"
KKPATH="$T/flag-tools:$PATH" kk normal-boot "$SIM2"; eq "already normal still requires sync" "$?" 1
printf '#!/bin/sh\nexit 0\n' > "$T/flag-tools/sync"
printf '\007tail' > "$param"
rootfree_guard; eq "unrecognized flag refused before writes" "$?" 2
kk normal-boot "$SIM2"; eq "unknown flag refused at finish" "$?" 1
printf '\007tail' | cmp - "$param" && ok || bad "overwrote unknown flag"
: > "$param"
rootfree_guard; eq "empty param refused" "$?" 2
rm "$param"
rootfree_guard; eq "missing param refused" "$?" 2
ident "-" "$L54"
rootfree_vendor "androidboot.hardware=qcom androidboot.a52sxq.rootfree=1"
rootfree_guard; eq "marked root-free without target package: continues (no-block, owner 2026-12-19)" "$?" "0"
printf 'selected=5.4\n' > "$RT/data/ota_package/kernel-switch.state"
rootfree_guard; eq "stale rooted preference vs actual root-free boot: continues (no-block, owner 2026-12-19)" "$?" "0"
ident "selected=5.4-rootfree\n" "$L54"
rootfree_guard; eq "explicit root-free without target package: continues (no-block, owner 2026-12-19)" "$?" "0"
ident "pending=5.4-rootfree\nselected=5.4\n" "$L54"
rootfree_guard; eq "pending root-free: continues (no-block, owner 2026-12-19)" "$?" "0"
ident "selected=5.4-rootfree\npending=5.4\n" "$L54"
rootfree_guard; eq "unfinished restore does not clear recorded root-free protection: continues (no-block, owner 2026-12-19)" "$?" "0"
ident "selected=5.4\n" "$L54"
rootfree_guard; eq "completed deliberate return to rooted default allows OTA again" "$?" "0"
ident "-" "$L54 androidboot.a52sxq.rootfree=1" "vendor_boot" "androidboot.a52sxq.rootfree=1"
rootfree_vendor "foo=androidboot.a52sxq.rootfree=1 androidboot.a52sxq.rootfree=10"
rootfree_guard; eq "legacy 5.4, stale bytes and unrelated marker value allow OTA" "$?" "0"
cp "$SIM2" "$T/rootfree.conf"
printf '%s\n' '[5.4-rootfree]' 'uname=5\.4\..*' 'marker=ro.boot.a52sxq.rootfree=1' >> "$T/rootfree.conf"
kk identify "$T/rootfree.conf" /dev/block/by-name/boot /dev/block/by-name/vendor_boot
eq "same uname without positive identity remains legacy" "$(identity)" "kernel= kind=none release=5.4.302-bone-machine-qgki "
ident "-" "$L54"
rootfree_vendor "androidboot.hardware=qcom androidboot.a52sxq.rootfree=1"
kk identify "$T/rootfree.conf" /dev/block/by-name/boot /dev/block/by-name/vendor_boot
eq "positive root-free identity survives missing settings" "$(identity)" "kernel=5.4-rootfree kind=family release=5.4.302-bone-machine-qgki "
ident "-" "$L612 androidboot.a52sxq.k612vb=1"
eq "identify: 6.12 (marker in boot)" "$(identity)" "kernel=6.12 kind=family release=6.12.81-4k-gabc "
ident "-" "$L612" "androidboot.a52sxq.k612vb=1 androidboot.a52sxq.susfs=1"
eq "identify: 6.12-susfs (marker only in vendor_boot)" "$(identity)" "kernel=6.12-susfs kind=family release=6.12.81-4k-gabc "
ident "-" "$L612" "x androidboot.a52sxq.k612vb=1"
eq "identify: 6.12 (marker only in vendor_boot, no susfs)" "$(identity)" "kernel=6.12 kind=family release=6.12.81-4k-gabc "
ident "-" "hdr Linux version 6.12.40-old (b) #1"
eq "identify: an older 6.12 prebuilt without any marker: the plain family, not the sibling with a marker" "$(identity)" "kernel=6.12 kind=family release=6.12.40-old "
ident "-" "hdr Linux version 6.12.40-old (b) #1 androidboot.a52sxq.susfs=10"
eq "identify: marker values compare whole (susfs=10 is not susfs=1)" "$(identity)" "kernel=6.12 kind=family release=6.12.40-old "
ident "-" "$L54"
eq "identify: this build's 5.4" "$(identity)" "kernel= kind=none release=5.4.302-bone-machine-qgki "
ident "-" "hdr Linux version 5.4.250-older-build (b) #1"
eq "identify: an older default build is the default family" "$(identity)" "kernel= kind=none release=5.4.250-older-build "
ident "-" "$L612 androidboot.a52sxq.k612vb=1" "" "stale androidboot.a52sxq.susfs=1 Linux version 5.4.1"
eq "identify: stale bytes behind the AVB-bounded image are not read (not 6.12-susfs)" "$(identity)" "kernel=6.12 kind=family release=6.12.81-4k-gabc "
ident "-" "no readable release" "" "stale $L612"
eq "identify: no fallback to banner after AVB image end" "$(identity)" "kernel= kind=unreadable release= "
kk probe "$SIM2" 9.3.180
eq "probe: stale release cannot select a kernel" "$(props)" "keep= state=unknown result= "
# exact: the partition is this build's own boot.img (size + sha256 in the manifest)
sim2 "-"; mkpart "$RT/dev/block/by-name/boot" "$L612 androidboot.a52sxq.susfs=1"
sed -e "/^\[5\.4\]\$/,/^\[6\.12\]\$/ { s/^boot_sha256=.*/boot_sha256=$(sha256sum "$RT/dev/block/by-name/boot" | cut -d ' ' -f 1)/; s/^boot_size=.*/boot_size=65536/ }" "$SIM2" > "$T/sim3.conf"
grep -q '^boot_size=65536$' "$T/sim3.conf" && ok || bad "exact: no boot_size in the installed manifest (got '$(KSEL_GET "$SIM2" 5.4 boot_size)')"
kk identify "$T/sim3.conf" /dev/block/by-name/boot /dev/block/by-name/vendor_boot
eq "identify: exact match with this build's boot.img wins over the family" "$(identity)" "kernel= kind=exact release=6.12.81-4k-gabc "
sim2 "-"; rm -f "$RT/dev/block/by-name/boot"; kk identify "$SIM2" /dev/block/by-name/boot /dev/block/by-name/vendor_boot
eq "identify: boot partition unreadable" "$(identity)" "kernel= kind=unreadable release= "
eq "identify: leaves no work dir" "$([ -e "$RT/tmp/k4-keep-kernel" ] && echo left)" ""
eq "identify: output is silent" "$(cat "$RT/out")" ""

# real images (mkbootimg headers, avbtool footers): a 6.12 boot written over the ROM's padded, AVB-signed 5.4 boot leaves the
# OLD footer at the end of the partition (its original_image_size is the old, smaller image): identify must go by the
# Android header, not by that footer
RB="$T/realboot"
mkdir -p "$RB"
{ head -c 300000 /dev/urandom; printf 'Linux version 6.12.81-4k-gabc (builder@host) (clang) #1 SMP PREEMPT\n'; head -c 9000 /dev/urandom; } > "$RB/Image612"
head -c 30000 /dev/urandom > "$RB/ramdisk"
mkbootimg --header_version 3 --kernel "$RB/Image612" --ramdisk "$RB/ramdisk" --os_version 11.0.0 --os_patch_level 2023-11 -o "$RB/boot612.img"
cp "$T/ours/boot.img" "$RB/part-boot.img"
avbtool add_hash_footer --image "$RB/part-boot.img" --partition_size 4194304 --partition_name boot --hash_algorithm sha256 \
    --algorithm SHA256_RSA4096 --key "$SRC_DIR/security/avb/testkey_rsa4096.pem" > /dev/null 2>&1 && ok || bad "real boot: avbtool failed"
[ "$(stat -c %s "$RB/boot612.img")" -gt "$(avbtool info_image --image "$RB/part-boot.img" | sed -n 's/^Original image size: *\([0-9]*\) bytes/\1/p')" ] && ok || bad "real boot: the 6.12 image is not bigger than the old one (test premise)"
# the ROM's own signed boot.img, untouched in the partition: exact (genuine avbtool footer, the manifest's boot_size/sha256)
sim2 "-"
cp "$RB/part-boot.img" "$RT/dev/block/by-name/boot"
mkbootimg --header_version 3 --vendor_boot "$RT/dev/block/by-name/vendor_boot" --vendor_ramdisk "$T/vr" --dtb "$T/dtb" --pagesize 4096
sed -e "/^\[5\.4\]\$/,/^\[6\.12\]\$/ { s/^boot_sha256=.*/boot_sha256=$(sha256sum "$RB/part-boot.img" | cut -d ' ' -f 1)/; s/^boot_size=.*/boot_size=$(stat -c %s "$RB/part-boot.img")/ }" "$SIM2" > "$T/sim4.conf"
kk identify "$T/sim4.conf" /dev/block/by-name/boot /dev/block/by-name/vendor_boot
eq "real images: the ROM's own signed boot.img: exact" "$(identity)" "kernel= kind=exact release=5.4.302-bone-machine-qgki "
kk identify "$SIM2" /dev/block/by-name/boot /dev/block/by-name/vendor_boot
eq "real images: the old 5.4 boot, no exact pin: default family" "$(identity)" "kernel= kind=none release=5.4.302-bone-machine-qgki "
# the 6.12 boot written over it (old footer stays, banner is behind the old image's end)
dd if="$RB/boot612.img" of="$RT/dev/block/by-name/boot" conv=notrunc status=none
kk identify "$SIM2" /dev/block/by-name/boot /dev/block/by-name/vendor_boot
eq "real images: 6.12 over a bigger padded 5.4 partition with its old AVB footer: still 6.12" "$(identity)" "kernel=6.12 kind=family release=6.12.81-4k-gabc "
# the SUSFS marker in vendor_boot: command line (header), then dtb (behind the ramdisk); v3 and v4 headers
printf 'xx androidboot.a52sxq.k612vb=1 androidboot.a52sxq.susfs=1 yy' > "$RB/dtb-susfs"
for hv in 3 4; do
    mkbootimg --header_version $hv --vendor_boot "$RT/dev/block/by-name/vendor_boot" --vendor_ramdisk "$T/vr" --dtb "$RB/dtb-susfs" --pagesize 4096
    kk identify "$SIM2" /dev/block/by-name/boot /dev/block/by-name/vendor_boot
    eq "real images: SUSFS marker in the vendor_boot dtb (header v$hv)" "$(identity)" "kernel=6.12-susfs kind=family release=6.12.81-4k-gabc "
    mkbootimg --header_version $hv --vendor_boot "$RT/dev/block/by-name/vendor_boot" --vendor_ramdisk "$T/vr" --dtb "$T/dtb" \
        --vendor_cmdline "androidboot.a52sxq.k612vb=1 androidboot.a52sxq.susfs=1" --pagesize 4096
    kk identify "$SIM2" /dev/block/by-name/boot /dev/block/by-name/vendor_boot
    eq "real images: SUSFS marker in the vendor_boot command line (header v$hv)" "$(identity)" "kernel=6.12-susfs kind=family release=6.12.81-4k-gabc "
    for source in padding ramdisk substring; do
        echo rd > "$RB/marker-rd"
        marker=androidboot.a52sxq.susfs=1
        cmd=androidboot.a52sxq.k612vb=1
        vb="$RT/dev/block/by-name/vendor_boot"
        [ "$source" != ramdisk ] || echo "$marker" > "$RB/marker-rd"
        [ "$source" != substring ] || cmd="$cmd extra=$marker"
        mkbootimg --header_version "$hv" --vendor_boot "$vb" --vendor_ramdisk "$RB/marker-rd" --dtb "$T/dtb" --vendor_cmdline "$cmd" --pagesize 4096
        [ "$source" != padding ] || printf '%s' "$marker" | dd of="$vb" bs=1 seek=128 conv=notrunc status=none
        kk identify "$SIM2" /dev/block/by-name/boot /dev/block/by-name/vendor_boot
        eq "ignore SUSFS text in $source v$hv" "$(identity)" "kernel=6.12 kind=family release=6.12.81-4k-gabc "
    done
done
# a plain 6.12 vendor_boot over a larger old one that held the marker: stale bytes behind the header's length are ignored
mkbootimg --header_version 3 --vendor_boot "$RB/vb-big.img" --vendor_ramdisk "$T/vr" --dtb "$RB/dtb-susfs" --pagesize 4096
mkbootimg --header_version 3 --vendor_boot "$RB/vb-small.img" --vendor_ramdisk "$T/vr" --dtb "$T/dtb" --pagesize 4096
cp "$RB/vb-big.img" "$RT/dev/block/by-name/vendor_boot"; dd if="$RB/vb-small.img" of="$RT/dev/block/by-name/vendor_boot" conv=notrunc status=none
kk identify "$SIM2" /dev/block/by-name/boot /dev/block/by-name/vendor_boot
eq "real images: stale marker behind a smaller vendor_boot image: plain 6.12" "$(identity)" "kernel=6.12 kind=family release=6.12.81-4k-gabc "

# the decision (probe), unlocked and no recorded choice
pk() { kk probe "$SIM2" 9.3.181; eq "probe: $1: exit" "$?" "0"; eq "probe: $1" "$(props)" "$2"; }
FROM="from=installed"
ident "-" "$L612 androidboot.a52sxq.k612vb=1"; pk "no state file, 6.12 installed" "keep=6.12 state=selected result= $FROM "
ident "-" "$L612" "androidboot.a52sxq.susfs=1"; pk "no state file, 6.12-susfs installed" "keep=6.12-susfs state=selected result= $FROM "
ident "-" "$L54"; pk "no state file, default installed" "keep= state=none result= $FROM "
ident "pending=5.4\nboot=b\n" "$L612"; pk "Settings recorded the default (switch back pending): its choice wins over the installed 6.12" "keep= state=none result= "
ident "selected=6.12-susfs\n" "$L612 androidboot.a52sxq.k612vb=1"; pk "Settings recorded 6.12-susfs, 6.12 installed: the Settings choice wins" "keep=6.12-susfs state=selected result= "
ident "selected=6.12\n" "$L54"; pk "Settings recorded 6.12, 5.4 installed: the Settings choice wins" "keep=6.12 state=selected result= "
ident "selected=6.12;x\n" "$L612"; pk "garbage in the state file: the installed kernel" "keep=6.12 state=selected result= $FROM "
# the installed kernel is not shipped by this build (6.12-susfs is disabled in sim.conf)
sim "-"; mkpart "$RT/dev/block/by-name/boot" "$L612 androidboot.a52sxq.susfs=1"; mkpart "$RT/dev/block/by-name/vendor_boot" "x"
kk identify "$SIMCONF" /dev/block/by-name/boot /dev/block/by-name/vendor_boot
kk probe "$SIMCONF" 9.3.181; eq "probe: installed 6.12-susfs, not shipped by this build" "$(props)" "keep= state=missing result= $FROM "
# identify ran but could not read the partition, nothing recorded: neither known, loud
ident "-" "x"; rm -f "$RT/dev/block/by-name/boot"; kk identify "$SIM2" /dev/block/by-name/boot /dev/block/by-name/vendor_boot
pk "neither known" "keep= state=unknown result= "
if [ "$(id -u)" != 0 ]; then
    # FBE-locked /data (TWRP did not decrypt): the state file is there and does not open
    lockdata() { chmod 000 "$RT/data/ota_package/kernel-switch.state"; }
    ident "selected=6.12\n" "$L612 androidboot.a52sxq.k612vb=1"; lockdata
    pk "locked /data, 6.12 installed" "keep=6.12 state=selected result= $FROM "
    ident "selected=6.12-susfs\n" "$L612" "androidboot.a52sxq.susfs=1"; lockdata
    pk "locked /data, 6.12-susfs installed" "keep=6.12-susfs state=selected result= $FROM "
    ident "selected=6.12\n" "$L54"; lockdata
    pk "locked /data, default installed" "keep= state=none result= $FROM "
    ident "selected=6.12\n" "x"; rm -f "$RT/dev/block/by-name/boot"; kk identify "$SIM2" /dev/block/by-name/boot /dev/block/by-name/vendor_boot; lockdata
    pk "locked /data, boot unreadable: neither known" "keep= state=unknown result= "
    # the install with a locked /data: staged in /tmp, restore zip and state file not touched, this build's 6.12 on the new images
    ident "selected=6.12\n" "$L612 androidboot.a52sxq.k612vb=1"; lockdata
    echo "$L54" > "$RT/dev/block/by-name/boot"
    OLDRESTORE="$(sha256sum "$RT/data/ota_package/kernel-5.4-restore.zip" | cut -d ' ' -f 1)"
    kk install "$SIM2" 6.12 9.3.181; RC=$?; eq "install with locked /data: kept" "$RC" "0"; [ "$RC" = 0 ] || cat "$RT/out"
    has "install with locked /data: staged in /tmp" "$(cat "$RT/fake.log")" "args=3||$RT/tmp/k4-keep-kernel/stage/kernel-6.12.zip"
    has "install with locked /data: the package that ran is this build's 6.12" "$(cat "$RT/fake.log")" "zipsha=$(KSEL_GET "$SIM2" 6.12 sha256)"
    eq "install with locked /data: answer" "$(props)" "keep=6.12 state=selected result=kept "
    eq "install with locked /data: restore zip not touched" "$(sha256sum "$RT/data/ota_package/kernel-5.4-restore.zip" | cut -d ' ' -f 1)" "$OLDRESTORE"
    eq "install with locked /data: nothing new in /data/ota_package" "$(ls "$RT/data/ota_package" | tr '\n' ' ')" "kernel-5.4-restore.zip kernel-switch.state "
    chmod 600 "$RT/data/ota_package/kernel-switch.state"
    eq "install with locked /data: state file untouched" "$(st)" "selected=6.12"
    has "install with locked /data: says so" "$(cat "$RT/out")" "/data is locked here"
    [ -e "$RT/tmp/k4-keep-kernel" ] && bad "install with locked /data: work dir left" || ok
    # locked and the phone runs the default: a 6.12 install is refused
    ident "selected=6.12\n" "$L54"; lockdata
    kk install "$SIM2" 6.12 9.3.181; eq "install with locked /data: 6.12 is not what is installed: refused" "$?" "2"
fi
# no state file at all (data wiped, or never switched) with 6.12 installed: kept from the installed kernel, state file not created
ident "-" "$L612 androidboot.a52sxq.k612vb=1"
echo "$L54" > "$RT/dev/block/by-name/boot"
kk install "$SIM2" 6.12 9.3.181; RC=$?; eq "install, no state file, 6.12 installed: kept" "$RC" "0"; [ "$RC" = 0 ] || cat "$RT/out"
[ -e "$RT/data/ota_package/kernel-switch.state" ] && bad "install from the installed kernel created a state file" || ok
eq "install, no state file: restore zip renewed, staged package gone" "$(ls "$RT/data/ota_package" | tr '\n' ' ')" "kernel-5.4-restore.zip "
ident "-" "$L612 androidboot.a52sxq.k612vb=1"
kk install "$SIM2" 6.12-susfs 9.3.181; eq "install: another kernel than the installed one: refused" "$?" "2"

# 3. the in-ROM updater is not involved: its TWRP script installs the ROM zip and nothing else (the zip does the rest),
# so an update from a phone on the default kernel runs byte for byte what it ran before
eq "Ota.java: one install line" "$(grep -c '"install ' "$SRC_DIR/target/a52sxq/patches/ota_updater/src/com/android/systemupdater/Ota.java")" "1"
grep -q -i "kernel" "$SRC_DIR/target/a52sxq/patches/ota_updater/src/com/android/systemupdater/Ota.java" && bad "Ota.java mentions a kernel" || ok

# signed like any build on a release build; the gate stops a build whose signer leaves a zip unsigned
reset_work
( export DEBUG=false; run_pkg ); eq "release build" "$?" "0"
all_signed "$K" "release build"
mkdir -p "$T/bin"
printf '#!/bin/sh\n# signapk -w cert key in out\ncp "$4" "$5"\n' > "$T/bin/signapk"
chmod +x "$T/bin/signapk"
reset_work
: > "$T/log"
( export PATH="$T/bin:$PATH"; run_pkg ); eq "unsigned kernel zip: package.sh refuses" "$?" "1"
has "unsigned kernel zip: abort" "$(cat "$T/log")" "shipped kernel zip without a valid signature"
[ -e "$K/kernels.conf" ] && bad "unsigned kernel zip: manifest installed" || ok

# no AVB signing on targets that disable it
reset_work
( export TARGET_DISABLE_AVB_SIGNING=true; run_pkg ); eq "AVB disabled" "$?" "0"
cmp -s "$W/kernel/boot.img" "$T/ours/boot.img" && ok || bad "boot.img changed with AVB signing disabled"

# a boot.img header that differs from stock (patch level raised) stops the build
mkimg "$T/newer" 2024-01
reset_work
cp -f "$T/newer/boot.img" "$W/kernel/boot.img"
: > "$T/log"
# (run_pkg on its own: errexit is ignored inside a function called from an && / || list)
run_pkg; eq "patch level 2024-01 refused" "$?" "1"
has "patch level abort" "$(cat "$T/log")" "header differs from the stock one"
[ -d "$K" ] && bad "kernels dir written despite the abort" || ok

# ---------------------------------------------------------------- other manifests, on a copy of the patch
KSEL_REAL="$KSEL"
KSEL_COPY="$T/kcopy/target/a52sxq/patches/kernel_selector"
mkdir -p "$KSEL_COPY" && cp -a "$KSEL/." "$KSEL_COPY/"
sed -i '/^default=/d' "$KSEL_COPY/kernels.conf"
unset KSEL_TEST_CONF
mkdir -p "$T/kcopy/scripts" "$T/kcopy/prebuilts/bootable/deprecated-ota" "$T/kcopy/platform" "$T/kcopy/security"
cp -a "$SRC_DIR/scripts/." "$T/kcopy/scripts/"; cp -a "$SRC_DIR/platform/sm7325" "$T/kcopy/platform/"
cp -a "$SRC_DIR/target/a52sxq/config.sh" "$SRC_DIR/target/a52sxq/post_mods.sh" "$T/kcopy/target/a52sxq/"
cp -a "$SRC_DIR/prebuilts/bootable/deprecated-ota/updater" "$T/kcopy/prebuilts/bootable/deprecated-ota/"
cp -a "$SRC_DIR/security/avb" "$T/kcopy/security/"
ln -s "$SRC_DIR/security/aosp_testkey.x509.pem" "$SRC_DIR/security/aosp_testkey.pk8" "$T/kcopy/security/"
P="$KSEL_COPY"
# customize.sh (build-time part 1) on the copy: the input checks and the sepolicy rules, on a stand-in policy
CW="$T/cwork"
CIL="$CW/system/system/etc/selinux/plat_sepolicy.cil"
mkdir -p "$(dirname "$CIL")"
FC="$(dirname "$CIL")/plat_file_contexts"
reset_cil() {
    printf '(type %s)\n' system_app ota_package_file cache_recovery_file cache_file > "$CIL"
    printf '(typeattribute %s)\n(typeattributeset %s (system_file))\n' file_type file_type system_file_type system_file_type >> "$CIL"
    printf '/system/etc/aconfig(/.*)?  u:object_r:x:s0\n' > "$FC"
}
run_cust() { ( set -e; SRC_DIR="$T/kcopy"; MODPATH="$KSEL_COPY"; WORK_DIR="$CW"; source "$KSEL_COPY/customize.sh" ) >> "$T/log" 2>&1; }
rules() { grep -c '^(allow system_app ' "$CIL"; }

# a disabled prebuilt entry (the shipped 6.12 is enabled, so a synthetic manifest): listed with enabled=0 and no
# package, nothing shipped, and its zip need not exist
sed -i "$DIS_SED" "$KSEL_COPY/kernels.conf"
rm -f "$KSEL_COPY/prebuilt/6.12/$F612"
reset_work
: > "$T/log"
( export SRC_DIR="$T/kcopy"; run_pkg ); eq "disabled 6.12: package.sh" "$?" "0"
eq "disabled 6.12: not shipped" "$(ls "$K" | tr '\n' ' ')" "kernel-5.4.zip kernels.conf "
eq "disabled 6.12: listed" "$(KSEL_IDS "$K/kernels.conf" | tr '\n' ' ')" "5.4 6.12 6.12-susfs "
eq "disabled 6.12-susfs: enabled=0" "$(KSEL_GET "$K/kernels.conf" 6.12-susfs enabled)" "0"
eq "disabled 6.12-susfs: no package" "$(KSEL_GET "$K/kernels.conf" 6.12-susfs package)$(KSEL_GET "$K/kernels.conf" 6.12-susfs size)$(KSEL_GET "$K/kernels.conf" 6.12-susfs sha256)" ""
eq "disabled 6.12-susfs: marker kept (a hand-flashed one is recognised)" "$(KSEL_GET "$K/kernels.conf" 6.12-susfs marker)" "ro.boot.a52sxq.susfs=1"
eq "disabled 6.12: marker_absent kept" "$(KSEL_GET "$K/kernels.conf" 6.12 marker_absent)" "ro.boot.a52sxq.susfs=1"
eq "disabled 6.12: enabled=0" "$(KSEL_GET "$K/kernels.conf" 6.12 enabled)" "0"
eq "disabled 6.12: no package" "$(KSEL_GET "$K/kernels.conf" 6.12 package)" ""
eq "disabled 6.12: no size" "$(KSEL_GET "$K/kernels.conf" 6.12 size)" ""
eq "disabled 6.12: no sha" "$(KSEL_GET "$K/kernels.conf" 6.12 sha256)" ""
eq "disabled 6.12: uname kept (a hand-flashed one is recognised)" "$(KSEL_GET "$K/kernels.conf" 6.12 uname)" '6\.12\.[0-9]+.*'
eq "disabled 6.12: marker kept" "$(KSEL_GET "$K/kernels.conf" 6.12 marker)" "ro.boot.a52sxq.k612vb=1"
eq "disabled 6.12: 5.4 still packaged" "$(KSEL_GET "$K/kernels.conf" 5.4 package)" "kernel-5.4.zip"
has "disabled 6.12: log line" "$(cat "$T/log")" ") 6.12 (disabled) 6.12-susfs (disabled) - default 5.4"
grep -q "kernel-6.12-susfs.zip" "$T/meta" && bad "disabled 6.12-susfs: metadata for a zip that is not shipped" || ok
grep -q "kernel-6.12.zip" "$T/meta" && bad "disabled 6.12: metadata for a zip that is not shipped" || ok
reset_cil
: > "$T/log"
run_cust; eq "disabled 6.12: customize.sh" "$?" "0"
has "disabled 6.12: customize.sh log" "$(cat "$T/log")" "6.12 wired but disabled"
has "disabled 6.12-susfs: customize.sh log" "$(cat "$T/log")" "6.12-susfs wired but disabled"
eq "sepolicy rules added" "$(rules)" "7"
run_cust; eq "customize.sh twice" "$?" "0"
eq "sepolicy rules added once" "$(rules)" "7"
# /system/etc/kernels is not system_file: its own type, system_app the only domain granted it, never an app domain
eq "kernel_pkg_file declared once" "$(grep -c -x -F '(type kernel_pkg_file)' "$CIL")" "1"
eq "kernel_pkg_file: only system_app is granted it" "$(grep '^(allow ' "$CIL" | grep ' kernel_pkg_file ' | cut -d ' ' -f 2 | sort -u | tr '\n' ' ')" "system_app "
eq "kernel_pkg_file in file_type" "$(grep -c '^(typeattributeset file_type (kernel_pkg_file system_file))$' "$CIL")" "1"
eq "kernel_pkg_file in system_file_type" "$(grep -c '^(typeattributeset system_file_type (kernel_pkg_file system_file))$' "$CIL")" "1"
eq "file_contexts line" "$(grep -c '^/(system|system/system)/etc/kernels(/.\*)?  *u:object_r:kernel_pkg_file:s0$' "$FC")" "1"
# the line matches the installed paths with the label package.sh sets, and nothing else under /system/etc
FCRE="$(awk '/kernel_pkg_file/ { print $1 }' "$FC")"
for pth in /system/etc/kernels /system/etc/kernels/kernels.conf /system/etc/kernels/kernel-6.12.zip /system/system/etc/kernels/kernels.conf; do
    grep -q -E -x "$FCRE" <<< "$pth" && ok || bad "file_contexts does not match $pth"
done
for pth in /system/etc/kernels.conf /system/etc/kernelsX /system/etc/perfetto/kernels; do
    grep -q -E -x "$FCRE" <<< "$pth" && bad "file_contexts matches $pth" || ok
done
# a platform that already grants an app domain the type is refused
reset_cil; echo "(allow untrusted_app kernel_pkg_file (dir (read)))" >> "$CIL"
: > "$T/log"; run_cust; eq "customize.sh: kernel_pkg_file already in the policy without its rules" "$?" "1"
reset_cil; sed -i 's/^(typeattributeset system_file_type .*$/(typeattributeset system_file_type (system_file))\n(typeattributeset system_file_type (x))/' "$CIL"
: > "$T/log"; run_cust; eq "customize.sh: two system_file_type sets refused" "$?" "1"
has "two system_file_type sets abort" "$(cat "$T/log")" "no single system_file_type attribute set"
reset_cil
# the real policy, when a work dir with the built plat_sepolicy.cil and secilc are at hand (K4_POLICY_WD, SECILC):
# compile it as init does and ask the binary policy who can read the type
if [ -n "${K4_POLICY_WD:-}" ] && [ -x "${SECILC:-}" ] && [ -f "$K4_POLICY_WD/system/system/etc/selinux/plat_sepolicy.cil" ]; then
    RW="$T/realpol"; mkdir -p "$RW"
    # only the policy files (the work dir is some 13 GB)
    for d in system/system vendor product; do
        [ -d "$K4_POLICY_WD/$d/etc/selinux" ] || continue
        mkdir -p "$RW/$d/etc" && cp -a "$K4_POLICY_WD/$d/etc/selinux" "$RW/$d/etc/"
    done
    RCIL="$RW/system/system/etc/selinux/plat_sepolicy.cil"
    sed -i '/kernel_pkg_file/d' "$RCIL" "$RW/system/system/etc/selinux/plat_file_contexts"
    sed -i 's/(kernel_pkg_file /(/' "$RCIL"
    ( set -e; SRC_DIR="$T/kcopy"; MODPATH="$KSEL_COPY"; WORK_DIR="$RW"; source "$KSEL_COPY/customize.sh" ) >> "$T/log" 2>&1; eq "real policy: customize.sh" "$?" "0"
    VER="$(head -n 1 "$RW/vendor/etc/selinux/plat_sepolicy_vers.txt" | tr -d '[:space:]')"
    RA=("$RCIL" "$RW/system/system/etc/selinux/mapping/$VER.cil")
    [ -f "$RW/system/system/etc/selinux/mapping/$VER.compat.cil" ] && RA+=("$RW/system/system/etc/selinux/mapping/$VER.compat.cil")
    [ -f "$RW/product/etc/selinux/mapping/$VER.cil" ] && RA+=("$RW/product/etc/selinux/mapping/$VER.cil")
    RA+=("$RW/vendor/etc/selinux/plat_pub_versioned.cil" "$RW/vendor/etc/selinux/vendor_sepolicy.cil")
    # -N: the work dir's own policy has neverallow violations unrelated to this patch (vendor_wifi_version, gpudrv), so the
    # neverallow pass is off and the reachability checks below stand in for it
    "$SECILC" -m -M true -G -N -c 30 "${RA[@]}" -o "$RW/policy" -f /dev/null > "$RW/log" 2>&1; eq "real policy: secilc compiles" "$?" "0"
    SA="$(dirname "$(readlink -f "$SECILC")")/sepolicy-analyze"
    if [ -x "$SA" ] && [ -f "$RW/policy" ]; then
        # system_app is itself an appdomain member: every other app domain must be unable to reach it
        for d in "{ appdomain -system_app }" untrusted_app_all priv_app platform_app isolated_app ephemeral_app shell; do
            "$SA" "$RW/policy" neverallow -n "neverallow $d kernel_pkg_file:{ file dir } { read getattr open search };" > /dev/null 2>&1 && ok || bad "real policy: ${d} can reach kernel_pkg_file"
        done
        "$SA" "$RW/policy" neverallow -n "neverallow system_app kernel_pkg_file:file { read };" > /dev/null 2>&1 && bad "real policy: system_app cannot read kernel_pkg_file" || ok
        "$SA" "$RW/policy" neverallow -n "neverallow appdomain system_file:file { read };" > /dev/null 2>&1 && bad "real policy: sanity, apps read system_file" || ok
    fi
fi

# an enabled prebuilt is checked and shipped; a broken one stops the build
rm -rf "$KSEL_COPY/prebuilt/6.12-susfs"; mkdir -p "$KSEL_COPY/prebuilt/6.12-susfs"; echo "zip pending" > "$KSEL_COPY/prebuilt/6.12-susfs/PROVENANCE.txt"
sed -i '/^\[6\.12\]$/,/^\[6\.12-susfs\]$/ s/^enabled=0$/enabled=1/' "$KSEL_COPY/kernels.conf"
reset_work
: > "$T/log"
( export SRC_DIR="$T/kcopy"; run_pkg ); eq "enabled 6.12 without its zip refused" "$?" "1"
has "missing zip abort" "$(cat "$T/log")" "is missing"
: > "$T/log"
run_cust; eq "customize.sh: missing zip refused" "$?" "1"
has "customize.sh: missing zip abort" "$(cat "$T/log")" "is missing"
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=none'
reset_work
( export SRC_DIR="$T/kcopy"; run_pkg ); eq "enabled 6.12" "$?" "0"
eq "6.12 shipped (6.12-susfs wired, disabled: nothing of it)" "$(ls "$K" | tr '\n' ' ')" "kernel-5.4.zip kernel-6.12.zip kernels.conf "
eq "6.12 package line" "$(KSEL_GET "$K/kernels.conf" 6.12 package)" "kernel-6.12.zip"
eq "6.12 sha" "$(KSEL_GET "$K/kernels.conf" 6.12 sha256)" "$(sha256sum "$K/kernel-6.12.zip" | cut -d ' ' -f 1)"
: > "$T/log"
run_cust; eq "customize.sh: enabled 6.12" "$?" "0"
has "customize.sh: enabled log" "$(cat "$T/log")" "6.12 enabled ($F612)"
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=vendor'
reset_work
: > "$T/log"
( export SRC_DIR="$T/kcopy"; run_pkg ); eq "add-on zip refused" "$?" "1"
has "add-on zip abort" "$(cat "$T/log")" "read-only"
# a zip that is not the one SHA256SUMS pins stops both build-time parts, and no manifest is installed
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=none'
echo x >> "$KSEL_COPY/prebuilt/6.12/$F612"
reset_work
: > "$T/log"
( export SRC_DIR="$T/kcopy"; run_pkg ); eq "sha mismatch: package.sh refuses" "$?" "1"
has "sha mismatch: package.sh abort" "$(cat "$T/log")" "does not match SHA256SUMS"
if [ -e "$K/kernels.conf" ] || [ -e "$K/kernel-6.12.zip" ]; then bad "sha mismatch: manifest or 6.12 zip installed"; else ok; fi
: > "$T/log"
run_cust; eq "sha mismatch: customize.sh refuses" "$?" "1"
has "sha mismatch: customize.sh abort" "$(cat "$T/log")" "does not match SHA256SUMS"
# enabling 6.12-susfs = its zip + SHA256SUMS + PROVENANCE.txt in prebuilt/6.12-susfs and enabled=1 (here a synthetic zip)
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=none'
sed -i '/^\[6\.12-susfs\]$/,$ s/^enabled=0$/enabled=1/' "$KSEL_COPY/kernels.conf"
reset_work
: > "$T/log"
( export SRC_DIR="$T/kcopy"; run_pkg ); eq "enabled 6.12-susfs without its zip refused" "$?" "1"
has "6.12-susfs: missing zip abort" "$(cat "$T/log")" "[6.12-susfs] prebuilt/6.12-susfs/$FSUS is missing"
: > "$T/log"
run_cust; eq "customize.sh: 6.12-susfs missing zip refused" "$?" "1"
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=none' "$CMDSUS" 6.12-susfs
reset_work
: > "$T/log"
( export SRC_DIR="$T/kcopy"; run_pkg ); RC=$?; eq "enabled 6.12-susfs: package.sh" "$RC" "0"; [ "$RC" = 0 ] || tail -n 20 "$T/log"
eq "three kernels shipped" "$(ls "$K" | LC_ALL=C sort | tr '\n' ' ')" "kernel-5.4.zip kernel-6.12-susfs.zip kernel-6.12.zip kernels.conf "
eq "6.12-susfs package line" "$(KSEL_GET "$K/kernels.conf" 6.12-susfs package)" "kernel-6.12-susfs.zip"
all_signed "$K" "6.12-susfs as a prebuilt entry"
same_entries "$KSEL_COPY/prebuilt/6.12-susfs/$FSUS" "$K/kernel-6.12-susfs.zip" && ok || bad "kernel-6.12-susfs.zip is not its prebuilt zip"
same_entries "$KSEL_COPY/prebuilt/6.12/$F612" "$K/kernel-6.12.zip" && ok || bad "kernel-6.12.zip is not its prebuilt zip (next to 6.12-susfs)"
eq "6.12-susfs sha" "$(KSEL_GET "$K/kernels.conf" 6.12-susfs sha256)" "$(sha256sum "$K/kernel-6.12-susfs.zip" | cut -d ' ' -f 1)"
eq "6.12-susfs size" "$(KSEL_GET "$K/kernels.conf" 6.12-susfs size)" "$(stat -c %s "$K/kernel-6.12-susfs.zip")"
eq "6.12 sha (its own, next to 6.12-susfs)" "$(KSEL_GET "$K/kernels.conf" 6.12 sha256)" "$(sha256sum "$K/kernel-6.12.zip" | cut -d ' ' -f 1)"
eq "6.12 package line (next to 6.12-susfs)" "$(KSEL_GET "$K/kernels.conf" 6.12 package)" "kernel-6.12.zip"
eq "6.12-susfs enabled=1" "$(KSEL_GET "$K/kernels.conf" 6.12-susfs enabled)" "1"
has "6.12-susfs metadata" "$(cat "$T/meta")" "system system/etc/kernels/kernel-6.12-susfs.zip 0 0 644 u:object_r:kernel_pkg_file:s0"
has "three kernels: log line" "$(cat "$T/log")" "bytes) 6.12-susfs ($(stat -c %s "$K/kernel-6.12-susfs.zip") bytes) - default 5.4"
E3="$(KSEL_KEEP_EDIFY "$K/kernels.conf" 9.3.1 /dev/block/a /dev/block/b /dev/block/c)"
eq "three kernels: the ROM zip gets a keep block for each non-default one" "$(grep -c '"keep") == "6.12' <<< "$E3")" "2"
: > "$T/log"
run_cust; eq "customize.sh: enabled 6.12-susfs" "$?" "0"
has "customize.sh: 6.12-susfs enabled log" "$(cat "$T/log")" "6.12-susfs enabled ($FSUS)"
# the wrong kernel in the slot stops the build: the plain 6.12 zip under the SUSFS id, and one zip under both ids
mkak $'MODE=ak\nKREL=6.12.81-qgki\nADDON=none' "$CMD612" 6.12-susfs
reset_work
: > "$T/log"
( export SRC_DIR="$T/kcopy"; run_pkg ); eq "plain 6.12 zip as 6.12-susfs: package.sh refuses" "$?" "1"
has "plain 6.12 zip as 6.12-susfs: abort" "$(cat "$T/log")" "does not set androidboot.a52sxq.susfs=1"
[ -e "$K/kernels.conf" ] && bad "plain 6.12 zip as 6.12-susfs: manifest installed" || ok
sed -i -e '/^marker=ro.boot.a52sxq.susfs=1$/d' -e '/^marker_absent=/d' -e '/^\[6\.12-susfs\]$/,$ s/^uname=.*/uname=6\\.12\\.[0-9]+-?.*/' "$KSEL_COPY/kernels.conf"
cp "$KSEL_COPY/prebuilt/6.12/$F612" "$KSEL_COPY/prebuilt/6.12-susfs/$FSUS"
(cd "$KSEL_COPY/prebuilt/6.12-susfs" && sha256sum "$FSUS" > SHA256SUMS)
reset_work
: > "$T/log"
( export SRC_DIR="$T/kcopy"; run_pkg ); eq "one zip under two ids: package.sh refuses" "$?" "1"
has "one zip under two ids: abort" "$(cat "$T/log")" "two entries ship the same package"
[ -e "$K/kernels.conf" ] && bad "one zip under two ids: manifest installed" || ok

# ---------------------------------------------------------------- default 6.12 + SUSFS (the real kernels.conf)
# package.sh applies the real 6.12-susfs zip to the ROM's images with the zip's own bin/a52boot (qemu-aarch64 on this
# host): the ROM zip writes 6.12 + SUSFS, kernel-6.12-susfs.zip holds exactly those images, kernel-5.4.zip the ROM's 5.4
rm -rf "$KSEL_COPY" && mkdir -p "$KSEL_COPY" && cp -a "$KSEL_REAL/." "$KSEL_COPY/"
vcmd() { python3 -c 'import sys; b=open(sys.argv[1],"rb").read(2076); print(b[28:].split(b"\0")[0].decode())' "$1"; }
dpkg() { # <label> <expected rc> [fstab /data options]
    reset_work
    mkdir -p "$W/vendor/etc"
    printf '/dev/block/bootdevice/by-name/userdata /data f2fs noatime %s\n' "${3:-wait,check,fileencryption=aes-256-xts:aes-256-cts:v2}" > "$W/vendor/etc/fstab.qcom"
    # the One UI vendor's unused fstab.emmc asks for wrapped keys; init uses fstab.qcom (as the zip checks)
    printf '/dev/block/bootdevice/by-name/userdata /data f2fs noatime wait,fileencryption=aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized+emmc_optimized+wrappedkey_v0\n' > "$W/vendor/etc/fstab.emmc"
    [ -z "${KSEL_REAL_FSTAB:-}" ] || cp -f "$KSEL_REAL_FSTAB"/fstab.* "$W/vendor/etc/"
    : > "$T/log"
    ( export SRC_DIR="$T/kcopy" TARGET_BOOT_PARTITION_SIZE=100663296 TARGET_VENDOR_BOOT_PARTITION_SIZE=100663296 \
        TARGET_DTBO_PARTITION_SIZE=25165824; run_pkg ); RC=$?
    eq "$1: package.sh" "$RC" "$2"; [ "$RC" = "$2" ] || tail -n 20 "$T/log"
}
if command -v qemu-aarch64 > /dev/null || [ "$(uname -m)" = aarch64 ]; then
    dpkg "default 6.12-susfs" 0
    KREL612="$(unzip -p "$KSEL_REAL/prebuilt/6.12-susfs/$FSUS" a52s-k612.conf | sed -n 's/^KREL=//p')"
    eq "default: files" "$(ls "$K" | LC_ALL=C sort | tr '\n' ' ')" "kernel-5.4.zip kernel-6.12-susfs.zip kernel-6.12.zip kernels.conf "
    all_signed "$K" "default 6.12-susfs"
    eq "default: one default=1, on 6.12-susfs" "$(grep -c '^default=1$' "$K/kernels.conf") $(KSEL_GET "$K/kernels.conf" 6.12-susfs default)" "1 1"
    eq "default: 5.4 default=0" "$(KSEL_GET "$K/kernels.conf" 5.4 default)" "0"
    eq "default: sources in the manifest (keep-kernel.sh identify)" "$(KSEL_GET "$K/kernels.conf" 5.4 source) $(KSEL_GET "$K/kernels.conf" 6.12-susfs source)" "rom prebuilt"
    eq "default: 5.4 still enabled, its own package" "$(KSEL_GET "$K/kernels.conf" 5.4 enabled) $(KSEL_GET "$K/kernels.conf" 5.4 package)" "1 kernel-5.4.zip"
    eq "default: 6.12-susfs kernel" "$(KSEL_GET "$K/kernels.conf" 6.12-susfs kernel)" "$KREL612"
    eq "default: 6.12-susfs keeps no backups (full images)" "$(KSEL_GET "$K/kernels.conf" 6.12-susfs backups)" ""
    [ "$(grep -a -c -F "Linux version $KREL612 " "$W/kernel/boot.img")" != 0 ] && ok || bad "default: the ROM zip's boot.img is not Linux $KREL612"
    VC="$(vcmd "$W/kernel/vendor_boot.img")"
    has "default: the ROM zip's vendor_boot carries the SUSFS marker" "$VC" "androidboot.a52sxq.susfs=1"
    grep -q -F "androidboot.a52sxq.k54=1" <<< "$VC" && bad "default: the 5.4 marker on the 6.12 images" || ok
    for p in boot vendor_boot dtbo; do
        avbtool info_image --image "$W/kernel/$p.img" > /dev/null 2>&1 && ok || bad "default: $p.img not AVB-signed"
        eq "default: manifest $p sha = the ROM zip's" "$(KSEL_GET "$K/kernels.conf" 6.12-susfs ${p}_sha256)" "$(sha256sum "$W/kernel/$p.img" | cut -d ' ' -f 1)"
        eq "default: kernel-6.12-susfs.zip $p = the ROM zip's" "$(unzip -p "$K/kernel-6.12-susfs.zip" $p.img | sha256sum | cut -d ' ' -f 1)" "$(sha256sum "$W/kernel/$p.img" | cut -d ' ' -f 1)"
        eq "default: kernel-5.4.zip $p = its manifest" "$(unzip -p "$K/kernel-5.4.zip" $p.img | sha256sum | cut -d ' ' -f 1)" "$(KSEL_GET "$K/kernels.conf" 5.4 ${p}_sha256)"
    done
    eq "default: boot_size" "$(KSEL_GET "$K/kernels.conf" 6.12-susfs boot_size)" "$(stat -c %s "$W/kernel/boot.img")"
    mkdir -p "$T/z54" && unzip -q -o "$K/kernel-5.4.zip" -d "$T/z54"
    [ "$(grep -a -c -F "Linux version 5.4.302-bone-machine-qgki " "$T/z54/boot.img")" != 0 ] && ok || bad "default: kernel-5.4.zip is not the ROM's 5.4"
    has "default: kernel-5.4.zip carries the 5.4 marker" "$(vcmd "$T/z54/vendor_boot.img")" "androidboot.a52sxq.k54=1"
    has "default: kernel-5.4.zip names the default's restore zip" "$(cat "$T/z54/README.txt")" "/data/ota_package/kernel-6.12-susfs-restore.zip"
    has "default: kernel-6.12-susfs.zip names its restore zip" "$(unzip -p "$K/kernel-6.12-susfs.zip" README.txt)" "/data/ota_package/kernel-6.12-susfs-restore.zip"
    eq "default: kernel-6.12-susfs.zip kernel.prop" "$(unzip -p "$K/kernel-6.12-susfs.zip" kernel.prop | sed -n 's/^kernel=//p')" "$KREL612"
    has "default: log line" "$(cat "$T/log")" "- default 6.12-susfs = Linux $KREL612"
    ED="$(KSEL_KEEP_EDIFY "$K/kernels.conf" 9.3.1 /dev/block/a /dev/block/b /dev/block/c)"
    eq "default: keep blocks for 5.4 and 6.12, none for the default" "$(grep -o '"keep") == "[^"]*"' <<< "$ED" | tr '\n' ' ')" '"keep") == "5.4" "keep") == "6.12" '
    has "default: the failure path writes the default" "$ED" "Installed default kernel 6.12-susfs."
    eq "default: manifest passes the selector's own reader" "$(KSEL_DEFAULT_ID "$K/kernels.conf")" "6.12-susfs"
    RF=$HOME/agents/claude-handoff/oneui9-205-private/out/target/a52sxq/work_dir/vendor/etc
    if [ -f "$RF/fstab.qcom" ]; then
        KSEL_REAL_FSTAB=$RF dpkg "the built ROM's own vendor fstabs ($RF)" 0
    else
        echo "NOTE: no built ROM vendor fstab at $RF: that case skipped"
    fi
    dpkg "wrapped keys" 1 "wait,fileencryption=aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized+wrappedkey_v0"
    has "wrapped keys: abort" "$(cat "$T/log")" "hardware-wrapped keys"
    [ -e "$K/kernels.conf" ] && bad "wrapped keys: manifest installed" || ok
else
    bad "default 6.12-susfs: no qemu-aarch64 to run the zip's bin/a52boot"
fi
KSEL="$KSEL_REAL"

# ---------------------------------------------------------------- 6.x-mode consumers next to the SUSFS build
# kernel_feature_check: KernelSU BUILT IN on a 6.x kernel (6.12-susfs) is "present", as on 5.4; the module forms of the
# plain 6.12 still are; only a 6.x kernel without any KernelSU is listed as differing
KC="$SRC_DIR/target/a52sxq/patches/kernel_feature_check/kernel_check"
sh -n "$KC" && ok || bad "kernel_check: syntax"
kc() { # <fake root> [uname] [k612vb]: the boot line's minor list
    KCHECK_ROOT="$1" KCHECK_UNAME="${2:-6.12.81-4k-gabc}" KCHECK_K612VB="${3-1}" sh "$KC" --boot 2> /dev/null | sed -n 's/.*sys.kernel_check.minor=\([^ ]*\).*/\1/p'
}
kcv() { KCHECK_ROOT="$1" KCHECK_UNAME="${2:-6.12.81-4k-gabc}" KCHECK_K612VB="${3-1}" sh "$KC" -v 2> /dev/null | grep ' kernelsu '; }
kroot() { # <name> <config.gz text or "-"> <kallsyms text or "-"> <modules text>
    mkdir -p "$T/kc/$1/proc"
    [ "$2" = "-" ] || printf '%b' "$2" | gzip > "$T/kc/$1/proc/config.gz"
    [ "$3" = "-" ] || printf '%b' "$3" > "$T/kc/$1/proc/kallsyms"
    printf '%b' "$4" > "$T/kc/$1/proc/modules"
}
MODS='ext4 1 0 - Live 0x0\n'
kroot builtin 'CONFIG_KSU=y\nCONFIG_KSU_SUSFS=y\n' - "$MODS"
case ",$(kc "$T/kc/builtin")," in *,kernelsu,*) bad "kernel_check: built-in KernelSU on 6.x listed as differing" ;; *) ok ;; esac
has "kernel_check: built-in KernelSU on 6.x: evidence" "$(kcv "$T/kc/builtin")" "ok       kernelsu          minor CONFIG_KSU=y (KernelSU built in)"
kroot hooks - '0 T ksu_handle_execveat\n0 T ringbuf_map_alloc\n' "$MODS"
has "kernel_check: built in, no config.gz: a hook in kallsyms" "$(kcv "$T/kc/hooks")" "ok       kernelsu          minor kallsyms ksu_handle_execveat"
kroot hooks54 - '0 T ksu_handle_stat\n' "$MODS"
has "kernel_check: the 5.4 hook, 5.4 mode" "$(kcv "$T/kc/hooks54" 5.4.302-bone-machine-qgki "")" "ok       kernelsu          minor kallsyms ksu_handle_stat"
kroot builtin54 'CONFIG_KSU=y\n' - "$MODS"
has "kernel_check: built in on 5.4 as before" "$(kcv "$T/kc/builtin54" 5.4.302-bone-machine-qgki "")" "ok       kernelsu"
kroot lkm '# CONFIG_KSU is not set\nCONFIG_DEBUG_INFO_BTF=y\n' - 'kernelsu 1 0 - Live 0x0\n'
has "kernel_check: plain 6.12 (KernelSU module) still present" "$(kcv "$T/kc/lkm")" "ok       kernelsu          minor /proc/modules kernelsu"
kroot none '# CONFIG_KSU is not set\nCONFIG_DEBUG_INFO_BTF=y\n' '0 T ringbuf_map_alloc\n' "$MODS"
case ",$(kc "$T/kc/none")," in *,kernelsu,*) ok ;; *) bad "kernel_check: a 6.x kernel without KernelSU is not listed" ;; esac
kroot blind - - ''
has "kernel_check: nothing readable is not checked, never MISSING" "$(kcv "$T/kc/blind")" "unknown  kernelsu"
# susfs_defaults: runs on a 6.x kernel with SUSFS (stand-in ksud, getprop, uname), never writes a kernel name on any
SD="$SRC_DIR/target/a52sxq/patches/susfs_defaults/susfs_defaults"
sh -n "$SD" && ok || bad "susfs_defaults: syntax"
sd() { # <uname -r> <k612vb> <susfs prop> <ksud has susfs: 1|0>: the ksud calls
    rm -rf "$T/sd"; mkdir -p "$T/sd/bin" "$T/sd/adb/ksu/bin"
    printf '#!/bin/sh\necho "$*" >> "%s/sd/calls"\n[ "$1 $2 $3" = "susfs show version" ] && { [ "%s" = 1 ] || exit 1; echo v2.3.0; }\nexit 0\n' "$T" "$4" > "$T/sd/adb/ksu/bin/ksud"
    printf '#!/bin/sh\ncase "$1" in ro.boot.a52sxq.k612vb) echo "%s";; ro.boot.a52sxq.susfs) echo "%s";; esac\n' "$2" "$3" > "$T/sd/bin/getprop"
    printf '#!/bin/sh\necho "%s"\n' "$1" > "$T/sd/bin/uname"
    chmod +x "$T/sd/bin/"* "$T/sd/adb/ksu/bin/ksud"
    sed "s|/data/adb|$T/sd/adb|g" "$SD" > "$T/sd/susfs_defaults"
    PATH="$T/sd/bin:$PATH" sh "$T/sd/susfs_defaults"; echo "rc=$?" >> "$T/sd/calls"
    cat "$T/sd/calls"
}
O="$(sd 6.12.81-4k-gabc 1 1 1)"
has "susfs_defaults on 6.12-susfs: runs" "$O" "susfs hide_sus_mnts_for_non_su_procs 1"
has "susfs_defaults on 6.12-susfs: seeds ksud's config" "$O" "susfs config hide_sus_mnts_for_non_su_procs add"
has "susfs_defaults on 6.12-susfs: stale spoof config removed" "$O" "susfs config uname remove"
has "susfs_defaults on 6.12-susfs: ends well" "$O" "rc=0"
grep -q "set_uname" <<< "$O" && bad "susfs_defaults sets a uname on 6.12-susfs" || ok
has "susfs_defaults on 6.12-susfs: the cleanup is in its log" "$(cat "$T/sd/adb/.susfs_defaults.log")" "v2: cleared stale uname/cmdline/sus_path susfs config"
grep -q "set_uname" <<< "$(sd 6.12.81-4k-gabc "" 1 1)" && bad "susfs_defaults sets a uname with only the susfs marker" || ok
grep -q "set_uname" <<< "$(sd 6.12.81-4k-gabc "" "" 1)" && bad "susfs_defaults sets a uname on a 6.x release without markers" || ok
O="$(sd 5.4.302-bone-machine-qgki "" "" 1)"
has "susfs_defaults on the ROM's 5.4: the saved spoof is removed" "$O" "susfs config uname remove"
grep -q "set_uname" <<< "$O" && bad "susfs_defaults sets a uname on the ROM's 5.4" || ok
O="$(sd 6.12.81-4k-gabc 1 "" 0)"
eq "susfs_defaults on the plain 6.12 (no SUSFS): asks for the version, nothing else" "$(tr '\n' ' ' <<< "$O")" "susfs show version rc=0 "

# ---------------------------------------------------------------- twrp/verify.sh
V="$KSEL/twrp/verify.sh"
head -c 3000 /dev/urandom > "$T/part"; head -c 1000 "$T/part" > "$T/img"
S="$(sha256sum "$T/img" | cut -d ' ' -f 1)"
K4_KSEL_TESTMODE=1 sh "$V" fits "$T/part" 1000 > /dev/null; eq "fits" "$?" "0"
K4_KSEL_TESTMODE=1 sh "$V" fits "$T/part" 4000 > /dev/null; eq "too small" "$?" "1"
sh "$V" check "$T/part" 1000 "$S" > /dev/null; eq "check prefix" "$?" "0"
sh "$V" check "$T/part" 1001 "$S" > /dev/null; eq "check wrong size" "$?" "1"
sh "$V" check "$T/part" 1000 "$S" "$T/part" 1000 "0000" > /dev/null; eq "check second mismatch" "$?" "1"
sh "$V" bogus > /dev/null; eq "usage" "$?" "2"

# ---------------------------------------------------------------- the TWRP script matches the in-ROM updater's
OTA="$SRC_DIR/target/a52sxq/patches/ota_updater/src/com/android/systemupdater/Ota.java"
KM="$SRC_DIR/unica/mods/settings/src/com/samsung/android/settings/extended/kernel/KernelModel.java"
for line in "set tw_screen_timeout_secs 0" "set tw_no_screen_timeout 1" \
    "cmd printf '\\\\001' | dd of=/dev/block/by-name/param bs=1 count=1 conv=notrunc" "reboot"; do
    grep -q -F -- "\"$line\\n\"" "$OTA" && ok || bad "Ota.java has no line $line"
    grep -q -F -- "\"$line\\n\"" "$KM" && ok || bad "KernelModel.java has no line $line"
done

for check in f042-board f042-rooted f042-zip f042-pin; do
    bash "$HERE/$check.sh" && ok || bad "$check"
done
python3 -P "$HERE/fixtures/boot-flag.py" && ok || bad "boot flag acceptance and readback"
python3 -P "$HERE/f092-cache.py" && ok || bad "cache backup retention"
echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
