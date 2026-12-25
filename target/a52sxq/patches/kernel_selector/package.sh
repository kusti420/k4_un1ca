# Kernel selector, build-time part 2 (target/a52sxq/patches/kernel_selector, see module.prop): sourced from
# target/a52sxq/post_mods.sh, i.e. after every target patch, ROM patch and ROM mod. It cannot run from the patch's
# customize.sh: unica/patches/proca, unica/patches/legacy and unica/mods/erofs rewrite work_dir/kernel/boot.img and
# vendor_boot.img after the target patches, and the package must hold the images the ROM zip really installs.
#
# 1. Signs work_dir/kernel/{boot,vendor_boot,dtbo}.img with AVB now, with the same SIGN_IMAGE_WITH_AVB
#    create_target_files_zip.sh would use (it skips images that already have a footer). avbtool picks a random salt per
#    signing, so signing here, once, is what makes the target-files images and this package byte-identical.
# 2. Packs them into /system/etc/kernels/kernel-<id>.zip, a TWRP zip (the ROM zip's own edify updater writes the three
#    partitions, verifies them by sha256 and resets the "boot to recovery" param flag), signed like the ROM zip.
# 3. Copies every enabled prebuilt kernel zip (customize.sh checked it) to /system/etc/kernels/kernel-<id>.zip.
# 4. Writes /system/etc/kernels/kernels.conf (read by Settings, KernelModel) with package, size and sha256 filled in.
# target/a52sxq/installer/customize.sh later checks that the ROM zip's three images are the ones packaged here.
KSEL_DIR="$SRC_DIR/target/$TARGET_CODENAME/patches/kernel_selector"
# shellcheck source=/dev/null
source "$KSEL_DIR/lib.sh"
# (KSEL_TEST_CONF: only test/run.sh, for its checks of the layout with the 5.4 entry as the default)
KSEL_CONF="${KSEL_TEST_CONF:-$KSEL_DIR/kernels.conf}"
KSEL_MSG="$(KSEL_CHECK_CONF "$KSEL_CONF")" || ABORT "kernel_selector: kernels.conf: $KSEL_MSG"
KSEL_ROM="$(KSEL_ROM_ID "$KSEL_CONF")"
# the default kernel: the one whose images the ROM zip itself writes (owner 2026-12-19: 6.12 + SUSFS). When it is not
# the source=rom entry it is a MODE=ak prebuilt, applied here to the ROM's own images with that zip's bin/a52boot (what
# the zip would do on the phone); the source=rom entry's package keeps the images as they were before.
KSEL_DEF="$(KSEL_DEFAULT_ID "$KSEL_CONF")"
KSEL_OUT="$WORK_DIR/system/system/etc/kernels"
KSEL_TMP="$TMP_DIR/kernel_selector"
KSEL_PARTS="boot vendor_boot dtbo"

# the source=rom (5.4) entry is the bone-machine kernel; without it target/a52sxq/installer/customize.sh would flash another dtbo
[ ! -f "$SRC_DIR/target/$TARGET_CODENAME/patches/kernel_bone_machine/disable" ] || \
    ABORT "kernel_selector: needs patches/kernel_bone_machine (the ROM zip swaps dtbo.img without it)"
[ -n "${TARGET_DISABLE_AVB_SIGNING:-}" ] || ABORT "kernel_selector: TARGET_DISABLE_AVB_SIGNING is not set"
for p in $KSEL_PARTS; do
    [ -f "$WORK_DIR/kernel/$p.img" ] || ABORT "kernel_selector: work_dir/kernel/$p.img not found"
done

EVAL "rm -rf \"$KSEL_TMP\" && mkdir -p \"$KSEL_TMP/zip/META-INF/com/google/android\" \"$KSEL_TMP/unpack\""

# Keymaster binds keys to the boot header's OS version / patch level (raising them is a one-way key upgrade): the
# packaged boot.img must carry exactly the stock firmware's values, like the ROM zip's.
KSEL_STOCK_BOOT="$FW_DIR/$(cut -d "/" -f 1 <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 <<< "$TARGET_FIRMWARE")/kernel/boot.img"
[ -f "$KSEL_STOCK_BOOT" ] || ABORT "kernel_selector: stock boot.img not found ($KSEL_STOCK_BOOT)"
KSEL_HDR="$(unpack_bootimg --boot_img "$WORK_DIR/kernel/boot.img" --out "$KSEL_TMP/unpack" 2>&1 | grep -E "^os (version|patch level):" || true)"
KSEL_STOCK_HDR="$(unpack_bootimg --boot_img "$KSEL_STOCK_BOOT" --out "$KSEL_TMP/unpack-stock" 2>&1 | grep -E "^os (version|patch level):" || true)"
[ -n "$KSEL_HDR" ] && [ "$KSEL_HDR" = "$KSEL_STOCK_HDR" ] || \
    ABORT "kernel_selector: boot.img header differs from the stock one\n  ours:  ${KSEL_HDR//$'\n'/, }\n  stock: ${KSEL_STOCK_HDR//$'\n'/, }"
KSEL_SPL="$(sed -n 's/^os patch level: //p' <<< "$KSEL_HDR")"
[ -f "$KSEL_TMP/unpack/kernel" ] || ABORT "kernel_selector: no kernel in boot.img"
KSEL_KREL="$(strings -n 20 "$KSEL_TMP/unpack/kernel" | grep -o -m 1 -E "Linux version [0-9][^ ]*" | head -n 1 | cut -d " " -f 3 || true)"
[[ "$KSEL_KREL" =~ ^[0-9]+\.[0-9]+\.[0-9]+[A-Za-z0-9._+-]*$ ]] || ABORT "kernel_selector: cannot read the kernel release from boot.img ($KSEL_KREL)"
# the release as a regex (Java / grep -E) that matches only itself
KSEL_UNAME="$(sed 's/[].[^$*+?(){}|\\]/\\&/g' <<< "$KSEL_KREL")"
grep -q -x -E -- "$KSEL_UNAME" <<< "$KSEL_KREL" || ABORT "kernel_selector: uname pattern $KSEL_UNAME"

# The ROM kernel's boot marker (kernels.conf [<rom>] marker=ro.boot.X=V) goes on the vendor_boot command line as
# androidboot.X=V, before the images are signed and packaged, so the ROM zip and the package carry it alike. Settings
# (KernelModel.running) falls back to it when the release matches no pattern: root hiding (SUSFS set_uname) can make
# uname/os.version look like any kernel, the boot properties it cannot change. The 6.12 packages replace the vendor
# command line, so a 6.12 boot never carries it; the root-free package derives from these images and is told apart by
# its own marker (KernelModel checks ro.boot.a52sxq.rootfree first).
# The source=rom entry's own copy of the images: they stay as the ROM built them (plus its marker) for its package.
KSEL_RIMG="$KSEL_TMP/rom-images"
EVAL "mkdir -p \"$KSEL_RIMG\"" || ABORT "kernel_selector: cannot create $KSEL_RIMG"
for p in $KSEL_PARTS; do EVAL "cp -f \"$WORK_DIR/kernel/$p.img\" \"$KSEL_RIMG/$p.img\"" || ABORT "kernel_selector: cannot copy $p.img"; done
KSEL_ROM_MARKER="$(KSEL_GET "$KSEL_CONF" "$KSEL_ROM" marker)"
if [ -n "$KSEL_ROM_MARKER" ]; then
    python3 - "$KSEL_RIMG/vendor_boot.img" "androidboot.${KSEL_ROM_MARKER#ro.boot.}" << 'PYEOF' || ABORT "kernel_selector: cannot add the boot marker to vendor_boot.img"
import struct, sys
path, marker = sys.argv[1], sys.argv[2].encode()
body = bytearray(open(path, "rb").read())
assert body[:8] == b"VNDRBOOT" and struct.unpack_from("<I", body, 8)[0] in (3, 4), "expected vendor_boot v3/v4"
cmd, sep, padding = bytes(body[28:2076]).partition(b"\0")
assert sep and not any(padding), "ambiguous vendor command line"
key = marker.split(b"=")[0] + b"="
if marker in cmd.split():
    print("  - boot marker already there"); sys.exit(0)
assert b"AVBf" not in body[-64:], "vendor_boot.img is already signed"
assert key not in cmd, "vendor command line has another value for " + key.decode()
cmd = (cmd.rstrip() + b" " + marker).lstrip()
assert len(cmd) < 2048, "vendor command line full"
body[28:2076] = cmd.ljust(2048, b"\0")
open(path, "r+b").write(body)
print("  - vendor_boot command line + " + marker.decode())
PYEOF
fi
KSEL_DKREL="$KSEL_KREL"
if [ "$KSEL_DEF" = "$KSEL_ROM" ]; then
    for p in $KSEL_PARTS; do EVAL "cp -f \"$KSEL_RIMG/$p.img\" \"$WORK_DIR/kernel/$p.img\"" || ABORT "kernel_selector: cannot copy $p.img"; done
    KSEL_RIMG="$WORK_DIR/kernel"
else
    KSEL_MSG="$(KSEL_CHECK_PREBUILT "$KSEL_DIR" "$KSEL_CONF" "$KSEL_DEF")" || ABORT "kernel_selector: $KSEL_MSG"
    KSEL_DKREL="$(KSEL_AK_IMAGES "$KSEL_DIR/prebuilt/$KSEL_DEF/$(KSEL_GET "$KSEL_CONF" "$KSEL_DEF" file)" "$WORK_DIR/kernel" \
        "$KSEL_TMP/ak" "$WORK_DIR/vendor/etc" 2>> "$KSEL_TMP/ak.log")" || \
        ABORT "kernel_selector: cannot build the default $KSEL_DEF images: $(tail -n 3 "$KSEL_TMP/ak.log" 2> /dev/null)"
    # the keymaster rule above, for the images the ROM zip really writes
    KSEL_DHDR="$(unpack_bootimg --boot_img "$WORK_DIR/kernel/boot.img" --out "$KSEL_TMP/unpack-def" 2>&1 | grep -E "^os (version|patch level):" || true)"
    [ "$KSEL_DHDR" = "$KSEL_STOCK_HDR" ] || \
        ABORT "kernel_selector: the $KSEL_DEF boot.img header differs from the stock one\n  ours:  ${KSEL_DHDR//$'\n'/, }\n  stock: ${KSEL_STOCK_HDR//$'\n'/, }"
    KSEL_MK="$(KSEL_GET "$KSEL_CONF" "$KSEL_DEF" marker)"
    [ -z "$KSEL_MK" ] || [ "$(head -c 2076 "$WORK_DIR/kernel/vendor_boot.img" | tail -c 2048 | tr '\0' '\n' | head -n 1 | tr ' ' '\n' | grep -c -x -F -- "androidboot.${KSEL_MK#ro.boot.}" || true)" = 1 ] || \
        ABORT "kernel_selector: the $KSEL_DEF vendor_boot.img does not carry androidboot.${KSEL_MK#ro.boot.}"
    LOG "- Kernel selector: the ROM zip's images are now $KSEL_DEF (Linux $KSEL_DKREL)"
fi

# AVB signing and the recovery.fstab devices: the packaging step's own helpers (scripts/utils/install_utils.sh, which
# create_target_files_zip.sh and build_full_ota_zip.sh use), sourced once in a subshell (it is not loaded for modules).
# KSEL_INSTALL_UTILS: only test/run.sh points it elsewhere.
KSEL_DEVS="$(
    # shellcheck source=/dev/null
    source "${KSEL_INSTALL_UTILS:-$SRC_DIR/scripts/utils/install_utils.sh}" >&2 || exit 1
    if ! $TARGET_DISABLE_AVB_SIGNING; then
        for p in $KSEL_PARTS; do SIGN_IMAGE_WITH_AVB "$WORK_DIR/kernel/$p.img" >&2 || exit 1; done
        if [ "$KSEL_DEF" != "$KSEL_ROM" ]; then
            for p in $KSEL_PARTS; do SIGN_IMAGE_WITH_AVB "$KSEL_RIMG/$p.img" >&2 || exit 1; done
        fi
    fi
    # it prints the edify argument, quoted ("/dev/block/bootdevice/by-name/boot")
    for p in $KSEL_PARTS; do d="$(GET_DEVICE_FROM_MOUNTPOINT "/$p")" || exit 1; d="${d#\"}"; echo "$p=${d%\"}"; done
)" || ABORT "kernel_selector: AVB signing / recovery.fstab lookup (scripts/utils/install_utils.sh) failed"
if ! $TARGET_DISABLE_AVB_SIGNING; then
    for p in $KSEL_PARTS; do
        avbtool info_image --image "$WORK_DIR/kernel/$p.img" > /dev/null 2>&1 || ABORT "kernel_selector: $p.img has no AVB footer"
        avbtool info_image --image "$KSEL_RIMG/$p.img" > /dev/null 2>&1 || ABORT "kernel_selector: the $KSEL_ROM $p.img has no AVB footer"
    done
fi

KSEL_DEVICE="$TARGET_CODENAME"
KSEL_ROM_VERSION="$(GET_PROP "system" "ro.build.version.rom")"
[ -n "$KSEL_ROM_VERSION" ] || KSEL_ROM_VERSION="$ROM_VERSION"
EVAL "rm -rf \"$KSEL_OUT\" && mkdir -p \"$KSEL_OUT\""
SET_METADATA "system" "system/etc/kernels" 0 0 755 "u:object_r:kernel_pkg_file:s0" || ABORT "kernel_selector: failed to set package metadata"

# KSEL_SIGN <zip> <signed zip>: every kernel zip the ROM ships carries a whole-file signature, on every build: a recovery
# that checks signatures (K4) installs nothing else, and Settings' kernel switch hands it these zips. Same tool and key
# as the ROM zip (scripts/internal/build_full_ota_zip.sh).
KSEL_SIGN()
{
    signapk -w "$KSEL_KEY.x509.pem" "$KSEL_KEY.pk8" "$1" "$2" >&2
}

# KSEL_PACK <id> <image dir> <kernel release>: /system/etc/kernels/kernel-<id>.zip from <image dir>/{boot,vendor_boot,
# dtbo}.img; prints the problem when it fails. Every such package names the DEFAULT kernel's
# restore zip: that is the way back Settings keeps in /data/ota_package.
KSEL_PACK()
{
    local id="$1" dir="$2" krel="$3" zdir="$KSEL_TMP/zip-$1" p P DEV SIZE SHA sed
    rm -rf "$zdir" && mkdir -p "$zdir/META-INF/com/google/android" || return 1  # build time: the tool prints its error, ABORT stops the build
    sed=(-e "s|@KERNEL_ID@|$id|g" -e "s|@DEVICE@|$KSEL_DEVICE|g" -e "s|@KREL@|$krel|g" -e "s|@ROM_VERSION@|$KSEL_ROM_VERSION|g"
        -e "s|@LABEL@|$(KSEL_GET "$KSEL_CONF" "$id" label)|g" -e "s|@SPL@|$KSEL_SPL|g"
        -e "s|@RESTORE_NAME@|kernel-$KSEL_DEF-restore.zip|g")
    for p in $KSEL_PARTS; do
        P="$(tr "[:lower:]" "[:upper:]" <<< "$p")"
        DEV="$(sed -n "s|^$p=||p" <<< "$KSEL_DEVS")"
        [[ "$DEV" == /dev/block/* ]] || { echo "no recovery.fstab device for /$p ($DEV)"; return 1; }
        SIZE="$(stat -c %s "$dir/$p.img")" || return 1
        SHA="$(sha256sum "$dir/$p.img" | cut -d " " -f 1)" || return 1
        sed+=(-e "s|@DEV_$P@|$DEV|g" -e "s|@SIZE_$P@|$SIZE|g" -e "s|@SHA_$P@|$SHA|g")
        cp -a "$dir/$p.img" "$zdir/$p.img" || return 1  # build time: the tool prints its error, ABORT stops the build
    done
    sed "${sed[@]}" "$KSEL_DIR/twrp/updater-script.in" > "$zdir/META-INF/com/google/android/updater-script" || return 1  # build time: the tool prints its error, ABORT stops the build
    sed "${sed[@]}" "$KSEL_DIR/twrp/README.txt.in" > "$zdir/README.txt" || return 1  # build time: the tool prints its error, ABORT stops the build
    ! grep -q "@[A-Z_]*@" "$zdir/META-INF/com/google/android/updater-script" "$zdir/README.txt" || \
        { echo "unfilled placeholder in updater-script/README.txt"; return 1; }
    # Share recovery board detection without extracting an extra file in TWRP.
    cat "$KSEL_DIR/twrp/board.sh" "$KSEL_DIR/twrp/verify.sh" > "$zdir/verify.sh" || return 1
    cp -a "$SRC_DIR/prebuilts/bootable/deprecated-ota/updater" "$zdir/META-INF/com/google/android/update-binary" || return 1
    printf 'id=%s\nkernel=%s\nrom=%s\ndevice=%s\nos_patch_level=%s\n' "$id" "$krel" "$KSEL_ROM_VERSION" "$KSEL_DEVICE" "$KSEL_SPL" > "$zdir/kernel.prop"
    (cd "$zdir" && sha256sum boot.img vendor_boot.img dtbo.img verify.sh kernel.prop > SHA256SUMS) || return 1
    rm -f "$KSEL_TMP/unsigned.zip"
    (cd "$zdir" && find . -exec touch -h -d '2008-01-01 00:00:00 UTC' {} + && \
        zip -q -X -D -r -6 "$KSEL_TMP/unsigned.zip" META-INF boot.img vendor_boot.img dtbo.img verify.sh kernel.prop SHA256SUMS README.txt) || return 1  # build time: the tool prints its error, ABORT stops the build
    KSEL_SIGN "$KSEL_TMP/unsigned.zip" "$KSEL_OUT/kernel-$id.zip" || return 1  # build time: the tool prints its error, ABORT stops the build
    unzip -t -q "$KSEL_OUT/kernel-$id.zip" > /dev/null || { echo "kernel-$id.zip is damaged"; return 1; }
    rm -rf "$zdir"
}
KSEL_KEY="$SRC_DIR/security/"
$ROM_IS_OFFICIAL && KSEL_KEY+="unica_ota" || KSEL_KEY+="aosp_testkey"
KSEL_MSG="$(KSEL_PACK "$KSEL_ROM" "$KSEL_RIMG" "$KSEL_KREL")" || ABORT "kernel_selector: kernel-$KSEL_ROM.zip: $KSEL_MSG"
if [ "$KSEL_DEF" != "$KSEL_ROM" ]; then
    KSEL_MSG="$(KSEL_PACK "$KSEL_DEF" "$WORK_DIR/kernel" "$KSEL_DKREL")" || ABORT "kernel_selector: kernel-$KSEL_DEF.zip: $KSEL_MSG"
fi
# the image hashes of both sets for the manifest
for id in $KSEL_ROM $KSEL_DEF; do
    k="${id//[^A-Za-z0-9]/_}"
    d="$KSEL_RIMG"; [ "$id" = "$KSEL_ROM" ] || d="$WORK_DIR/kernel"
    for p in $KSEL_PARTS; do
        eval "KSEL_SHA_${k}_$p=\$(sha256sum \"\$d/\$p.img\" | cut -d ' ' -f 1)"
        eval "KSEL_SIZE_${k}_$p=\$(stat -c %s \"\$d/\$p.img\")"
    done
done

# the installed manifest
KSEL_INST="$KSEL_TMP/kernels.conf"
{
    KSEL_TETHERING "$WORK_DIR/system/system/etc/bpf/a52_netd.known" || ABORT "kernel_selector: cannot read the Tethering compatibility list"
    echo "# Built-in kernels (target/a52sxq/patches/kernel_selector), read by Settings > K4_UN1CA Settings > UI > Kernel."
    echo "# Generated at build time for K4_UN1CA $KSEL_ROM_VERSION; the [$KSEL_ROM] package holds this build's own kernel."
    for id in $(KSEL_IDS "$KSEL_CONF"); do
        echo
        echo "[$id]"
        echo "label=$(KSEL_GET "$KSEL_CONF" "$id" label)"
        echo "source=$(KSEL_GET "$KSEL_CONF" "$id" source)"
        en="$(KSEL_GET "$KSEL_CONF" "$id" enabled)"
        [ "$id" = "$KSEL_DEF" ] && echo "default=1" || echo "default=0"
        if [ "$id" = "$KSEL_ROM" ]; then
            echo "uname=$KSEL_UNAME"
            echo "kernel=$KSEL_KREL"
            [ -z "$(KSEL_GET "$KSEL_CONF" "$id" marker)" ] || echo "marker=$(KSEL_GET "$KSEL_CONF" "$id" marker)"
            pkg="kernel-$id.zip"
            src="$KSEL_OUT/$pkg"
        else
            echo "uname=$(KSEL_GET "$KSEL_CONF" "$id" uname)"
            [ -z "$(KSEL_GET "$KSEL_CONF" "$id" marker)" ] || echo "marker=$(KSEL_GET "$KSEL_CONF" "$id" marker)"
            [ -z "$(KSEL_GET "$KSEL_CONF" "$id" marker_absent)" ] || echo "marker_absent=$(KSEL_GET "$KSEL_CONF" "$id" marker_absent)"
            # the default's package is built from the ROM's images (KSEL_PACK): no backups of its own
            [ -z "$(KSEL_GET "$KSEL_CONF" "$id" backups)" ] || [ "$id" = "$KSEL_DEF" ] || echo "backups=$(KSEL_GET "$KSEL_CONF" "$id" backups)"
            [ "$(KSEL_GET "$KSEL_CONF" "$id" preferred)" != 1 ] || echo "preferred=1"
            pkg="kernel-$id.zip"
            src="$KSEL_DIR/prebuilt/$id/$(KSEL_GET "$KSEL_CONF" "$id" file)"
            if [ "$id" = "$KSEL_DEF" ]; then
                echo "kernel=$KSEL_DKREL"
                src="$KSEL_OUT/$pkg"
            elif [ "$en" = 1 ]; then
                KSEL_MSG="$(KSEL_CHECK_PREBUILT "$KSEL_DIR" "$KSEL_CONF" "$id")" || ABORT "kernel_selector: $KSEL_MSG"
                # as shipped in prebuilt/ it is unsigned; size= and sha256= below are the signed file's
                KSEL_SIGN "$src" "$KSEL_OUT/$pkg" || ABORT "kernel_selector: cannot sign $pkg"
                src="$KSEL_OUT/$pkg"
            fi
        fi
        echo "enabled=$en"
        echo "experimental=$(KSEL_GET "$KSEL_CONF" "$id" experimental)"
        if [ "$en" = 1 ]; then
            echo "package=$pkg"
            echo "size=$(stat -c %s "$src")"
            echo "sha256=$(sha256sum "$src" | cut -d " " -f 1)"
            SET_METADATA "system" "system/etc/kernels/$pkg" 0 0 644 "u:object_r:kernel_pkg_file:s0" >&2 || ABORT "kernel_selector: failed to set package metadata"
        fi
        if [ "$id" = "$KSEL_ROM" ] || [ "$id" = "$KSEL_DEF" ]; then
            k="${id//[^A-Za-z0-9]/_}"
            for p in $KSEL_PARTS; do eval "echo \"${p}_sha256=\$KSEL_SHA_${k}_$p\""; done
            for p in $KSEL_PARTS; do eval "echo \"${p}_size=\$KSEL_SIZE_${k}_$p\""; done
        fi
        echo "notes=$(KSEL_GET "$KSEL_CONF" "$id" notes)"
    done
} > "$KSEL_INST"
# Private opt-in uses the independently reviewed raw no-KSU Image. The ordinary build and default stay unchanged.
if [ -n "${K4_ROOTFREE_54_IMAGE:-}" ]; then
    if KSEL_IDS "$KSEL_CONF" | grep -Fxq 5.4-rootfree; then ABORT "kernel_selector: duplicate reserved 5.4-rootfree entry"; fi
    if $DEBUG && ! $ROM_IS_OFFICIAL; then ABORT "kernel_selector: root-free mode requires a signed build"; fi
    [[ -f "$K4_ROOTFREE_54_IMAGE" ]] || ABORT "kernel_selector: missing qualified root-free Image"
    python3 "$KSEL_DIR/rootfree.py" "$KSEL_OUT/kernel-$KSEL_ROM.zip" "$K4_ROOTFREE_54_IMAGE" \
        "$SRC_DIR/security/avb/testkey_rsa4096.pem" "$KSEL_TMP/rootfree.zip" "$KSEL_TMP/rootfree.conf" || ABORT "kernel_selector: root-free image qualification failed"
    KSEL_SIGN "$KSEL_TMP/rootfree.zip" "$KSEL_OUT/kernel-5.4-rootfree.zip" || ABORT "kernel_selector: root-free package signing failed"
    unzip -tq "$KSEL_OUT/kernel-5.4-rootfree.zip" >/dev/null || ABORT "kernel_selector: damaged root-free package"
    cat "$KSEL_TMP/rootfree.conf" >> "$KSEL_INST"
    echo "size=$(stat -c %s "$KSEL_OUT/kernel-5.4-rootfree.zip")" >> "$KSEL_INST"
    echo "sha256=$(sha256sum "$KSEL_OUT/kernel-5.4-rootfree.zip" | cut -d ' ' -f1)" >> "$KSEL_INST"
    SET_METADATA "system" "system/etc/kernels/kernel-5.4-rootfree.zip" 0 0 644 "u:object_r:kernel_pkg_file:s0" || ABORT "kernel_selector: failed to set package metadata"
fi
# the gate: whatever put a zip there, the build stops unless each one verifies
for pkg in "$KSEL_OUT"/*.zip; do
    KSEL_MSG="$(python3 -I "$KSEL_DIR/zipsig.py" "$pkg" "$KSEL_KEY.x509.pem" 2>&1)" || \
        ABORT "kernel_selector: shipped kernel zip without a valid signature: $KSEL_MSG"
done
# one zip under two ids (a copy dropped into the wrong prebuilt/<id>/) would make two entries install the same kernel
[ -z "$(sed -n 's/^sha256=//p' "$KSEL_INST" | sort | uniq -d)" ] || ABORT "kernel_selector: two entries ship the same package (sha256)"
EVAL "cp -f \"$KSEL_INST\" \"$KSEL_OUT/kernels.conf\""
SET_METADATA "system" "system/etc/kernels/kernels.conf" 0 0 644 "u:object_r:kernel_pkg_file:s0" || ABORT "kernel_selector: failed to set package metadata"

LOG "- Kernel selector: $(for id in $(KSEL_IDS "$KSEL_INST"); do
    [ "$(KSEL_GET "$KSEL_INST" "$id" enabled)" = 1 ] && echo -n "$id ($(stat -c %s "$KSEL_OUT/kernel-$id.zip") bytes) " || echo -n "$id (disabled) "
done)- default $KSEL_DEF = Linux $KSEL_DKREL, boot header $KSEL_SPL"
rm -rf "$KSEL_TMP"
for id in $KSEL_ROM $KSEL_DEF; do for p in $KSEL_PARTS; do unset "KSEL_SHA_${id//[^A-Za-z0-9]/_}_$p" "KSEL_SIZE_${id//[^A-Za-z0-9]/_}_$p"; done; done
unset KSEL_DIR KSEL_CONF KSEL_MSG KSEL_ROM KSEL_OUT KSEL_TMP KSEL_PARTS KSEL_STOCK_BOOT KSEL_HDR KSEL_STOCK_HDR KSEL_SPL \
    KSEL_KREL KSEL_UNAME KSEL_DEVICE KSEL_ROM_VERSION KSEL_DEVS KSEL_KEY KSEL_INST KSEL_DEF KSEL_RIMG KSEL_DKREL KSEL_DHDR KSEL_MK KSEL_ROM_MARKER p id en pkg src k d
unset -f KSEL_PACK KSEL_SIGN KSEL_AK_IMAGES KSEL_DEFAULT_ID KSEL_IDS KSEL_GET KSEL_ROM_ID KSEL_CHECK_CONF KSEL_CHECK_PREBUILT KSEL_KEEP_EDIFY KSEL_KEEP_PROP KSEL_IDENT_EDIFY
