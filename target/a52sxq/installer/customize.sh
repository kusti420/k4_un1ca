# The bundled bone-machine kernel (patches/kernel_bone_machine) ships its own dtbo.img built from its sources.
if [ -f "$SRC_DIR/target/$TARGET_CODENAME/patches/kernel_bone_machine/disable" ]; then
    LOG "- Downloading A528NKSS7GYI1_kernel.tar"
    DOWNLOAD_FILE \
        "https://github.com/UN1CA/proprietary_vendor_samsung_sm7325/releases/download/A528NKSS7GYI1_KOO_OKR/A528NKSS7GYI1_kernel.tar" \
        "$TMP_DIR/A528NKSS7GYI1_kernel.tar" || return 1

    LOG "- Extracting dtbo.img.lz4"
    EVAL "cd \"$TMP_DIR\"; tar -xf \"A528NKSS7GYI1_kernel.tar\" \"dtbo.img.lz4\"" || return 1
    EVAL "rm -f \"$TMP_DIR/A528NKSS7GYI1_kernel.tar\"" || return 1

    LOG "- Decompressing dtbo.img.lz4"
    EVAL "lz4 -d -f --rm \"$TMP_DIR/dtbo.img.lz4\" \"$TMP_DIR/dtbo.img\"" || return 1

    "$SRC_DIR/scripts/unsign_bin.sh" "$TMP_DIR/dtbo.img" || return 1

    if ! $TARGET_DISABLE_AVB_SIGNING; then
        LOG "- Signing dtbo.img with AVB"
        EVAL "avbtool add_hash_footer --image \"$TMP_DIR/dtbo.img\" --partition_size \"25165824\" --partition_name \"dtbo\" --hash_algorithm \"sha256\" --algorithm \"SHA256_RSA4096\" --key \"$SRC_DIR/security/avb/testkey_rsa4096.pem\"" || return 1
    fi
else
    LOG "- Keeping the dtbo.img of the bundled bone-machine kernel"
fi

# Kernel selector (target/a52sxq/patches/kernel_selector): /system/etc/kernels/kernel-<default>.zip is the "back to the
# ROM's kernel" package and must hold exactly the boot/vendor_boot/dtbo this zip installs (package.sh AVB-signed them
# once in the work dir, so create_target_files_zip.sh left them alone). The hashes come from the work dir's manifest:
# a zip made from an older target-files zip than the work dir fails here (rebuild the target-files zip first).
if [ ! -f "$SRC_DIR/target/$TARGET_CODENAME/patches/kernel_selector/disable" ]; then
    KSEL_CONF="$WORK_DIR/system/system/etc/kernels/kernels.conf"
    if [ ! -f "$KSEL_CONF" ]; then
        LOGE "kernel_selector: ${KSEL_CONF//$SRC_DIR\//} not found"
        return 1
    fi
    KSEL_ROM="$(awk '/^\[/ { id = substr($0, 2, length($0) - 2) } $0 == "default=1" { print id; exit }' "$KSEL_CONF")"
    for p in boot vendor_boot dtbo; do
        KSEL_WANT="$(awk -v id="$KSEL_ROM" -v k="${p}_sha256=" '/^\[/ { s = ($0 == "[" id "]"); next } s && index($0, k) == 1 { print substr($0, length(k) + 1); exit }' "$KSEL_CONF")"
        KSEL_GOT="$(sha256sum "$TMP_DIR/$p.img" 2> /dev/null | cut -d " " -f 1)"
        if [ -z "$KSEL_WANT" ] || [ "$KSEL_GOT" != "$KSEL_WANT" ]; then
            LOGE "kernel_selector: $p.img of this zip ($KSEL_GOT) is not the one in /system/etc/kernels/kernel-$KSEL_ROM.zip ($KSEL_WANT)"
            return 1
        fi
    done
    LOG "- boot/vendor_boot/dtbo are the kernel selector's $KSEL_ROM package images"

    # The selected kernel survives the update (also when /data is locked: then the kernel INSTALLED on the phone, read
    # from its partitions before anything is written, decides): after this zip wrote its own boot/vendor_boot/dtbo, the updater-script
    # asks kernels/keep-kernel.sh (rules in that file) whether Settings has another built-in kernel selected, and if so
    # has it install THIS build's package of that kernel from the freshly written system image (checked against
    # kernels/kernels.conf, the installed manifest) and renew /data/ota_package/kernel-<default>-restore.zip. Any
    # failure writes the three images again. A phone on the default kernel sees and gets nothing new.
    KSEL_DIR="$SRC_DIR/target/$TARGET_CODENAME/patches/kernel_selector"
    # shellcheck source=/dev/null
    source "$KSEL_DIR/lib.sh" || return 1
    KSEL_KEPT=""
    for id in $(KSEL_IDS "$KSEL_CONF"); do
        [ "$(KSEL_GET "$KSEL_CONF" "$id" enabled)" = 1 ] || continue
        KSEL_WANT="$(KSEL_GET "$KSEL_CONF" "$id" sha256)"
        KSEL_GOT="$(sha256sum "$(dirname "$KSEL_CONF")/$(KSEL_GET "$KSEL_CONF" "$id" package)" 2> /dev/null | cut -d " " -f 1)"
        if [ -z "$KSEL_WANT" ] || [ "$KSEL_GOT" != "$KSEL_WANT" ]; then
            LOGE "kernel_selector: the $id package ($KSEL_GOT) is not the one in kernels.conf ($KSEL_WANT)"
            return 1
        fi
        [ "$id" = "$KSEL_ROM" ] || KSEL_KEPT+="$id "
    done
    mkdir -p "$TMP_DIR/kernels" || return 1
    cp -f "$KSEL_CONF" "$TMP_DIR/kernels/kernels.conf" || return 1
    cat "$KSEL_DIR/twrp/board.sh" "$KSEL_DIR/twrp/keep-kernel.sh" > "$TMP_DIR/kernels/keep-kernel.sh" || return 1
    KSEL_KEEP_PROP > "$TMP_DIR/kernels/keep-kernel.prop" || return 1
    for p in bin/a52_bpfcheck etc/bpf/a52_netd.o; do
        [ ! -f "$WORK_DIR/system/system/$p" ] || cp -f "$WORK_DIR/system/system/$p" "$TMP_DIR/kernels/" || return 1
    done
    KSEL_DEVS=()
    for p in boot vendor_boot dtbo; do
        KSEL_GOT="$(GET_DEVICE_FROM_MOUNTPOINT "/$p")" || return 1
        KSEL_GOT="${KSEL_GOT#\"}"
        KSEL_DEVS+=("${KSEL_GOT%\"}")
    done
    KSEL_EDIFY="$(KSEL_KEEP_EDIFY "$KSEL_CONF" "$(grep "^version" <<< "$BUILD_INFO" | cut -d "=" -f 2 -s)" "${KSEL_DEVS[@]}")"
    # The installed kernel is identified from the boot/vendor_boot partitions BEFORE this zip writes any image (the
    # Settings choice in /data is not readable when /data is locked in the recovery): that step goes in front of the
    # first image write.
    KSEL_IDENT="$(KSEL_IDENT_EDIFY "${KSEL_DEVS[0]}" "${KSEL_DEVS[1]}")"
    if [ -z "$KSEL_EDIFY" ] || [ -z "$KSEL_IDENT" ]; then
        LOGE "kernel_selector: cannot write the keep-the-selected-kernel step"
        return 1
    fi
    cp "$KSEL_DIR/twrp/rootfree-ota.sh" "$TMP_DIR/kernels/rootfree-ota.sh" || return 1
    cp "$(dirname "$KSEL_CONF")/kernel-5.4.zip" "$TMP_DIR/kernels/kernel-5.4.zip" || return 1
    KSEL_ROOTFREE=0
    if [ "$(KSEL_GET "$KSEL_CONF" 5.4-rootfree enabled)" = 1 ]; then
        KSEL_ROOTFREE=1
        cp "$(dirname "$KSEL_CONF")/kernel-5.4-rootfree.zip" "$TMP_DIR/kernels/kernel-5.4-rootfree.zip" || return 1
    fi
    python3 - "$TMP_DIR/META-INF/com/google/android/updater-script" "$KSEL_EDIFY" "$KSEL_IDENT" "$KSEL_ROOTFREE" "${KSEL_DEVS[@]}" << 'PY' || return 1
import sys
p, block, ident, rootfree, boot, vendor, dtbo = sys.argv[1:]
s = open(p).read()
marker = "set_progress(1.000000);"
if s.count(marker) != 1 or marker not in s.splitlines():
    raise SystemExit("set_progress marker not unique")
for img in ("boot.img", "vendor_boot.img", "dtbo.img"):
    if s.count('package_extract_file("%s", ' % img) != 1:
        raise SystemExit(img + " is not written exactly once before the keep step")
if "k4-keep-kernel.sh" in s:
    raise SystemExit("keep step already present")
# Run after the mount/device checks, before destructive super metadata or any image writes.
lines = s.split("\n")
start = "# --- Start patching dynamic partitions ---"
if lines.count(start) != 1:
    raise SystemExit("dynamic partition start marker not unique")
# Do not wrap a misplaced write in a selector branch or run finalization
# before the original image writes have finished.
for img in ("boot.img", "vendor_boot.img", "dtbo.img"):
    pos = s.index('package_extract_file("%s", ' % img)
    if not s.index(start) < pos < s.index(marker):
        raise SystemExit("Misplaced kernel image write: " + img)
# Source verification can invoke block_image_recover. Guard that path first.
early = "# --- Before incremental source verification ---"
late = "# --- Before incremental cache check ---"
incremental = early in lines
if not (lines.count(early) == lines.count(late) <= 1):
    raise SystemExit('Invalid incremental source/cache marker count')
prepare = ""
# mode=own (keep-kernel.sh preflight): the installed kernel is the user's own and stays; this zip writes no boot,
# vendor_boot or dtbo. keep-kernel.sh enables that mode only when it finds this exact guard in the updater-script.
own = 'file_getprop("/tmp/k4-kernel-mode.prop", "mode") == "own"'
legacy = 'file_getprop("/tmp/k4-kernel-mode.prop", "mode") == "legacy"'
protected = 'file_getprop("/tmp/k4-kernel-mode.prop", "mode") == "rootfree"'
board = 'file_getprop("/tmp/k4-kernel-mode.prop", "mode") == "board54"'
runner = 'run_program("/system/bin/sh", "/tmp/k4-rootfree-ota.sh", "%s", "/tmp/k4-keep-kernels.conf", "%s", "%s", "%s")' % ("%s", vendor, dtbo, boot)
# Both 5.4 modes bypass every default write and the legacy fallback.
choices = [(board, '54', [])]
if rootfree == "1":
    choices.append((protected, '', ['  assert(package_extract_file("kernels/kernel-5.4-rootfree.zip", "/tmp/k4-rootfree.zip"));']))
ident += '\nassert(' + ' || '.join([legacy, own] + [c[0] for c in choices]) + ');'
for condition, suffix, extra in choices:
    stage = '\nif ' + condition + ' then\n' + '\n'.join([
        '  assert(package_extract_file("kernels/rootfree-ota.sh", "/tmp/k4-rootfree-ota.sh"));',
        *extra,
        '  assert(package_extract_file("kernels/kernel-5.4.zip", "/tmp/k4-rooted-restore.zip"));',
        '  ' + runner % ('prepare'+suffix) + ' == "0" || abort("5.4 package or partition verification failed before writing the ROM.");',
        'endif;'])
    if suffix:
        ident += stage  # before incremental block_image_recover, no persistent staging
    else:
        prepare += stage
for img in ("boot.img", "vendor_boot.img", "dtbo.img"):
    rows = [i for i, line in enumerate(lines) if line.startswith('package_extract_file("%s", ' % img)]
    if len(rows) != 1:
        raise SystemExit("unexpected standalone partition write: " + img)
    i = rows[0]
    # mode=own: keep-kernel.sh preflight already said so on screen; nothing more per image
    keep = 'if ' + own + ' then\n  "";\nelse\n'
    skip = ' || '.join(c[0] for c in choices)
    lines[i] = ('if ' + skip + ' then\n  "";\nelse\n' +
                keep + '  assert(' + legacy + ');\n  ' + lines[i] + '\nendif;\nendif;')
block = 'assert(' + legacy + ' || ' + own + ');\n' + block
for condition, suffix, _ in choices:
    block = ('if ' + condition + ' then\n  ' + runner % ('write'+suffix) +
             ' == "0" || abort("5.4 write or readback failed. Stay in recovery and retry the same ROM.");\n' +
             'else\n' + block + '\nendif;')
# A manual install need not have gone through Ota.script(). Finish both
# rooted and root-free installs only after checking the next boot target.
block += '\nrun_program("/system/bin/sh", "/tmp/k4-keep-kernel.sh", "normal-boot", "/tmp/k4-keep-kernels.conf") == "0" || abort("ROM written, but normal boot could not be verified. Stay in recovery and save the log.");'
if incremental:
    if not (lines.index(early) < lines.index(late) < lines.index(start)):
        raise SystemExit('Invalid incremental source/cache marker order')
    # Reserve rollback storage after source verification, before sizing patch space.
    lines.insert(lines.index(late) + 1, prepare)
    lines.insert(lines.index(early) + 1, ident)
else:
    lines.insert(lines.index(start) + 1, ident + prepare)
s = "\n".join(lines)
open(p, "w").write(s.replace(marker, block + "\n" + marker))
PY
    # The kernel menu as an AROMA touch page (patches/kernel_selector/aroma, PROVENANCE.txt there): its update-binary
    # becomes the zip's and runs the real updater (renamed update-binary-k4) afterwards with the same arguments; it
    # asks keep-kernel.sh menu-plan for the options and the preselection, so the page and the volume-key menu agree.
    KSEL_AROMA="$KSEL_DIR/aroma"
    if [ ! -f "$KSEL_AROMA/disable" ]; then
        if ! (cd "$KSEL_AROMA" && sha256sum --quiet -c SHA256SUMS); then
            LOGE "kernel_selector: aroma/aroma_installer-arm64 does not match aroma/SHA256SUMS"
            return 1
        fi
        KSEL_GOT="$TMP_DIR/META-INF/com/google/android"
        if [ ! -f "$KSEL_GOT/update-binary" ] || [ -e "$KSEL_GOT/update-binary-k4" ] || [ -e "$KSEL_GOT/aroma" ]; then
            LOGE "kernel_selector: unexpected META-INF layout for the AROMA front end"
            return 1
        fi
        mv "$KSEL_GOT/update-binary" "$KSEL_GOT/update-binary-k4" || return 1
        install -m 0755 "$KSEL_AROMA/update-binary" "$KSEL_GOT/update-binary" || return 1
        install -m 0644 "$KSEL_AROMA/aroma-config" "$KSEL_GOT/aroma-config" || return 1
        cp -r "$KSEL_AROMA/aroma" "$KSEL_GOT/aroma" || return 1
        install -D -m 0755 "$KSEL_AROMA/aroma_installer-arm64" "$KSEL_GOT/k4/aroma_installer-arm64" || return 1
        printf 'boot=%s\nvendor_boot=%s\nversion=%s\n' "${KSEL_DEVS[0]}" "${KSEL_DEVS[1]}" \
            "$(grep "^version" <<< "$BUILD_INFO" | cut -d "=" -f 2 -s)" > "$TMP_DIR/kernels/aroma.prop" || return 1
        LOG "- Added the AROMA kernel page (update-binary runs update-binary-k4 afterwards)"
    fi
    unset KSEL_AROMA
    LOG "- The updater-script keeps the kernel selected in Settings (${KSEL_KEPT:-none: only the default is built in }over the default $KSEL_ROM)"
    unset KSEL_CONF KSEL_ROM KSEL_WANT KSEL_GOT KSEL_DIR KSEL_DEVS KSEL_EDIFY KSEL_IDENT KSEL_KEPT p id
    unset -f KSEL_IDS KSEL_GET KSEL_ROM_ID KSEL_CHECK_CONF KSEL_CHECK_PREBUILT KSEL_KEEP_EDIFY KSEL_KEEP_PROP KSEL_IDENT_EDIFY
fi

# De-Googled variant (target/a52sxq/patches/degoogle enabled): an install keeps /data, where Play Store may have placed
# updated copies of system apps that this build drops. Without their system counterparts the package manager keeps
# them as plain user apps that crash-loop (no GSF). Remove those copies during the install; the package manager drops
# the dead package records and their data on the next boot. The same holds for an updated GMS apex in
# /data/apex/active when the replaced system shipped that apex.
# Decided per package: a /data/app copy goes only when the system image being replaced shipped that package (the list
# below says where) and the new one does not. Everything else in /data was installed by the user (microG, Play Store,
# Photos, ...) and stays.
#
# One owner: degoogle/cleanup.sh (written below), and its one record /data/k4-degoogle-cleanup.list, the exact paths
# to delete. "plan" runs before anything is written and reads the INSTALLED product and system partitions; "apply"
# runs after the writes, is the only thing that deletes, and deletes only recorded paths.
#   no record, installed system shipped a copy    -> plan records that copy                        (pending)
#   no record, shipped none, or unreadable        -> nothing is recorded, nothing is deleted
#   pending, flash stopped, retried               -> plan keeps it and adds what is still readable
#   pending, a recorded path no longer exists     -> plan drops it (none left: no record)
#   pending, apply deleted every path             -> no record
#   pending, a path could not be deleted          -> pending, the next de-Googled flash tries again
# A Google build has no cleanup step and so leaves a pending record alone. That record cannot hit a later install:
# Android gives each installed copy a new random directory (and each apex version its own file name).
if [ ! -f "$SRC_DIR/target/$TARGET_CODENAME/patches/degoogle/disable" ]; then
    LOG "- Adding the de-Googled /data cleanup to the updater-script"
    # <package> <where a system image ships it>..., from the APK manifests of the port's Google build, the stock A52s
    # firmware and the S26 source. Relative to the installed partitions (product/, system/).
    DEGOOGLE_SHIPPED="$(cat << 'LIST'
com.google.android.gms product/priv-app/GmsCore/GmsCore.apk product/apex/com.google.android.gmssystem*.apex
com.google.android.gsf system/system/system_ext/priv-app/GoogleServicesFramework/GoogleServicesFramework.apk
com.android.vending product/priv-app/Phonesky/Phonesky.apk
com.google.android.configupdater product/priv-app/ConfigUpdater/ConfigUpdater.apk
com.google.android.googlequicksearchbox product/priv-app/Velvet/Velvet.apk
com.google.android.apps.messaging product/priv-app/Messages/Messages.apk
com.google.android.apps.photos product/app/Photos/Photos.apk
com.google.android.tts product/app/SpeechServicesByGoogle/SpeechServicesByGoogle.apk
com.google.android.euicc system/system/priv-app/EuiccGoogle/EuiccGoogle.apk
com.google.android.projection.gearhead product/priv-app/AndroidAutoStub/AndroidAutoStub.apk
com.google.android.partnersetup product/priv-app/GooglePartnerSetup/GooglePartnerSetup.apk
com.google.android.apps.restore product/priv-app/GoogleRestore/GoogleRestore.apk
com.google.android.apps.turbo product/priv-app/Turbo/Turbo.apk
com.google.android.aicore product/priv-app/AICore/AICore.apk
com.google.android.as product/priv-app/AndroidSystemIntelligence/AndroidSystemIntelligence.apk
com.google.android.as.oss product/priv-app/PrivateComputeServices/PrivateComputeServices.apk
com.google.ambient.streaming product/priv-app/CrossDeviceServices/CrossDeviceServices.apk
com.google.android.apps.carrier.carrierwifi product/priv-app/CarrierWifi/CarrierWifi.apk
com.google.android.callcore product/priv-app/CallCore/CallCore.apk
com.google.android.mosey system/system/system_ext/priv-app/MoseyApp/MoseyApp.apk
com.google.android.verifier product/priv-app/AndroidDeveloperVerifier/AndroidDeveloperVerifier.apk
com.google.ar.core system/system/app/ARCore/ARCore.apk
com.google.android.syncadapters.calendar product/app/GoogleCalendarSyncAdapter/GoogleCalendarSyncAdapter.apk
com.google.android.gms.location.history product/app/GoogleLocationHistory/GoogleLocationHistory.apk
com.google.android.feedback system/system/system_ext/priv-app/GoogleFeedback/GoogleFeedback.apk
com.google.android.marvin.talkback system/system/app/TalkBack/TalkBack.apk
com.google.android.printservice.recommendation system/system/app/GooglePrintRecommendationService/GooglePrintRecommendationService.apk
com.google.android.apps.aiwallpapers product/priv-app/AiWallpaper/AiWallpaper.apk
com.google.android.glasses.core product/priv-app/AndroidGlassesCore/AndroidGlassesCore.apk
com.google.android.gms.supervision product/priv-app/FamilyLinkParentalControls/FamilyLinkParentalControls.apk
com.google.android.setupwizard system/system/system_ext/priv-app/SetupWizard/SetupWizard.apk
com.android.hotwordenrollment.okgoogle product/priv-app/HotwordEnrollmentOKGoogleEx3HEXAGON/HotwordEnrollmentOKGoogleEx3HEXAGON.apk product/priv-app/HotwordEnrollmentYGoogleEx6_WIDEBAND_LARGE/HotwordEnrollmentYGoogleEx6_WIDEBAND_LARGE.apk
com.android.hotwordenrollment.xgoogle product/priv-app/HotwordEnrollmentXGoogleEx3HEXAGON/HotwordEnrollmentXGoogleEx3HEXAGON.apk product/priv-app/HotwordEnrollmentXGoogleEx6_WIDEBAND_LARGE/HotwordEnrollmentXGoogleEx6_WIDEBAND_LARGE.apk
com.google.mainline.telemetry product/app/com.google.mainline.telemetry/com.google.mainline.telemetry.apk
com.google.mainline.adservices product/app/com.google.mainline.adservices/com.google.mainline.adservices.apk
LIST
)"
    if ! grep -qx "ro.build.version.rom_variant=degoogled" "$WORK_DIR/system/system/build.prop"; then
        LOGE "degoogle: the work dir is not a de-Googled build, cannot tell which packages it drops"
        return 1
    fi
    mkdir -p "$TMP_DIR/degoogle" || return 1
    # A package the new system still ships is not cleaned up.
    while read -r -a row; do
        for path in "${row[@]:1}"; do
            compgen -G "$WORK_DIR/$path" > /dev/null && continue 2
        done
        for path in "${row[@]:1}"; do
            echo "${row[0]} $path"
        done
    done <<< "$DEGOOGLE_SHIPPED" > "$TMP_DIR/degoogle/shipped.list" || return 1
    cat > "$TMP_DIR/degoogle/cleanup.sh" << 'SH' || return 1
#!/system/bin/sh
# cleanup.sh plan <shipped list> | apply   (states: target/a52sxq/installer/customize.sh)
REC=/data/k4-degoogle-cleanup.list
STATE=/tmp/k4-degoogle.prop
MP=/tmp/k4-degoogle-old
# the /data copies of what the mounted (installed) system ships
copies() {
    while read -r p path; do
        for f in $MP/$path; do
            [ -f "$f" ] || continue
            for d in /data/app/*/$p-* /data/app/$p-*; do
                if [ -e "$d" ]; then printf '%s\n' "$d" || return 1; fi
            done
            case $f in
            *.apex)
                for d in /data/apex/active/com.google.android.gmssystem*; do
                    if [ -e "$d" ]; then printf '%s\n' "$d" || return 1; fi
                done
                ;;
            esac
        done
    done < "$1"
}
# what an earlier, unfinished install recorded and is still there
recorded() {
    [ -f $REC ] || return 0
    while IFS= read -r d; do
        if [ -e "$d" ]; then printf '%s\n' "$d" || return 1; fi
    done < $REC
}
case $1 in
plan)
    [ -f "$2" ] || exit 1
    had=0
    [ ! -f $REC ] || had=1
    unreadable=0
    slot=$(getprop ro.boot.slot_suffix)
    for part in product system; do
        dev=
        for n in "$part$slot" $part; do
            [ -e "/dev/block/mapper/$n" ] && { dev=/dev/block/mapper/$n; break; }
        done
        # read-only and without journal replay: an incremental update verifies these blocks afterwards
        if [ -n "$dev" ] && mkdir -p $MP/$part &&
            { mount -t erofs -o ro "$dev" $MP/$part || mount -t ext4 -o ro,noload "$dev" $MP/$part; }; then
            [ -f $MP/$part/etc/build.prop ] || [ -f $MP/$part/system/build.prop ] || unreadable=1
        else
            unreadable=1
        fi
    done
    # A failed scan stops the flash, but only after the unmount: a partition left mounted here keeps its mapping busy
    # and fails every retry until the recovery itself is restarted.
    scan=0
    { recorded && copies "$2"; } > $REC.all || scan=1
    for part in product system; do
        if grep -q " $MP/$part " /proc/mounts; then umount $MP/$part || exit 1; fi
    done
    [ $scan = 0 ] || exit 1
    sort -u $REC.all > $REC.new || exit 1
    rm -f $REC.all
    if [ -s $REC.new ]; then
        sync && mv -f $REC.new $REC && sync || exit 1
    else
        rm -f $REC.new $REC
    fi
    state=none
    [ $unreadable = 0 ] || [ $had = 1 ] || state=unknown
    [ ! -f $REC ] || [ $state = unknown ] || state=pending
    echo "state=$state" > $STATE || exit 1
    ;;
apply)
    [ -f $REC ] || exit 0
    left=0
    while IFS= read -r d; do
        case $d in
        *..*) ;;
        /data/app/*|/data/apex/active/com.google.android.gmssystem*)
            rm -rf "$d"
            [ ! -e "$d" ] || left=1
            ;;
        esac
    done < $REC
    [ $left = 0 ] && rm -f $REC
    ;;
*) exit 1 ;;
esac
SH
    DEGOOGLE_PLAN="$(cat << EDIFY
# De-Googled cleanup: decide from the installed system, before anything is written.
if is_mounted("/data") then
  assert(package_extract_file("degoogle/cleanup.sh", "/tmp/k4-degoogle.sh"));
  assert(package_extract_file("degoogle/shipped.list", "/tmp/k4-degoogle.list"));
  run_program("/system/bin/sh", "/tmp/k4-degoogle.sh", "plan", "/tmp/k4-degoogle.list") == "0" || abort("E3012: Cleanup check failed. No partitions were changed.");
  if file_getprop("/tmp/k4-degoogle.prop", "state") == "unknown" then
    ui_print("Cannot read the installed system.");
    ui_print("Google package cleanup skipped.");
  endif;
endif;
EDIFY
)"
    DEGOOGLE_APPLY="$(cat << 'EDIFY'
if is_mounted("/data") then
  run_program("/system/bin/sh", "/tmp/k4-degoogle.sh", "apply") == "0" || ui_print("WARNING: Google cleanup incomplete.");
else
  ui_print("WARNING: Data mount unavailable or unsafe. Google package cleanup skipped.");
endif;
EDIFY
)"
    python3 - "$TMP_DIR/META-INF/com/google/android/updater-script" "$DEGOOGLE_APPLY" << 'PY' || return 1
import sys
p, block = sys.argv[1], sys.argv[2]
s = open(p).read()
marker = "set_progress(1.000000);"
if s.count(marker) != 1 or marker not in s.splitlines():
    raise SystemExit("set_progress marker not unique")
open(p, "w").write(s.replace(marker, block + "\n" + marker))
PY
    # the plan goes in front of the first write; incremental source verification can already write
    python3 - "$TMP_DIR/META-INF/com/google/android/updater-script" "$DEGOOGLE_PLAN" << 'PLAN' || return 1
import sys
p, plan = sys.argv[1], sys.argv[2]
lines = open(p).read().split("\n")
start = "# --- Before incremental source verification ---"
if start not in lines:
    start = "# --- Start patching dynamic partitions ---"
if lines.count(start) != 1:
    raise SystemExit("dynamic partitions marker not unique")
lines.insert(lines.index(start) + 1, plan)
open(p, "w").write("\n".join(lines))
PLAN
    unset DEGOOGLE_SHIPPED row path DEGOOGLE_PLAN DEGOOGLE_APPLY
fi

# /data must be mounted in the recovery: install-end.edify clears the previous build's ART boot image and
# overlay idmap caches there, and the de-Googled cleanup above runs there. With a lock credential and an undecrypted
# TWRP /data those steps were silently skipped (stale boot image, "failed to parse idmap header", overlays unapplied
# until a reboot). Refuse to start instead of installing half a build.
LOG "- Adding the /data-mounted check to the updater-script"
DATA_CHECK_EDIFY="$(cat << 'EDIFY'
is_mounted("/data") || (
  ui_print(" ");
  ui_print("ERROR: /data is not mounted in the recovery.");
  ui_print("In TWRP, open Mount and select Data.");
  ui_print("Retry only if Data stays mounted.");
  ui_print("SD card and sideload installs also need Data.");
  ui_print("If mounting fails, save the recovery log");
  ui_print("before rebooting and share the mount error.");
  ui_print("E3010 alone does not identify the cause.");
  ui_print("Do not format Data or flash another boot");
  ui_print("image based on this message alone.");
  ui_print(" ");
  abort("E3010: /data must be mounted to install this build")
);
run_program("/system/bin/sh", "-c", "ok=1; while read -r dev path fs opts rest; do [ x$path = x/data ] || continue; [ $ok = 1 ] || exit 1; case $fs in tmpfs|ramfs|rootfs|devtmpfs|proc|sysfs) exit 1 ;; esac; case ,$opts, in *,ro,*) exit 1 ;; *,rw,*) ok=0 ;; *) exit 1 ;; esac; done < /proc/mounts || exit 1; exit $ok") == "0" || (
  ui_print("Cannot confirm one persistent, writable Data mount.");
  ui_print("Save the recovery log and check the Data mount.");
  abort("E3011: Writable Data required. No partitions were changed.")
);
EDIFY
)"
python3 - "$TMP_DIR/META-INF/com/google/android/updater-script" "$DATA_CHECK_EDIFY" "$(sed -n 's/^super_partition_size=//p' <<< "$BUILD_INFO")" << 'PY' || return 1
import hashlib, re, sys
from pathlib import Path
p, block, super_size = sys.argv[1:]
s = open(p).read()
marker = '# --- Before incremental source verification ---'
if marker not in s:
    marker = '# --- Start patching dynamic partitions ---'
if s.count(marker) != 1 or marker not in s.splitlines():
    raise SystemExit("dynamic partitions marker not unique")
# Source recovery can write blocks as well. Never insert preflight after
# any of the generated partition operations.
before = s.split(marker, 1)[0]
if re.search(r'\b(?:block_image_update|block_image_recover|update_dynamic_partitions)\s*\('
             r'|\bpackage_extract_file\s*\(\s*"[^"]+"\s*,\s*"/dev/block/', before):
    raise SystemExit("Partition operation before installer preflight")
# Recheck before late cleanup. A failed check after writes must warn and
# continue to kernel handoff instead of aborting the update.
guard = next(line for line in block.splitlines() if line.startswith('run_program('))
if not guard.endswith(" || ("):
    raise SystemExit('Unexpected Data mount guard')
s = s.replace('if is_mounted("/data") then', 'if is_mounted("/data") && ' + guard.removesuffix(' || (') + ' then')
s = s.replace(marker, block + "\n" + marker)

def capacity_check(partition, device, size):
    # Reject an undersized or unavailable target before changing super.
    # Images may occupy only a prefix of a larger partition.
    # TWRP mksh wraps numeric tests at 32 bits. Compare decimal lengths
    # and then equal-length digits, without evaluating blockdev output.
    capacity = (
        'run_program("/system/bin/sh", "-c", "test -b $1 && n=$(blockdev --getsize64 $1) || exit 1; '
        "case $n in ''|0*|*[!0-9]*) exit 1 ;; esac; lt='<'; "
        'test ${#n} -lt 19 || { test ${#n} -eq 19 && test $n $lt 9223372036854775808; } || exit 1; '
        'test ${#n} -gt ${#2} || { test ${#n} -eq ${#2} && { test $n = $2 || test $2 $lt $n; }; }", '
        f'"capacity", "{device}", "{size}") == "0" || '
        f'abort("Cannot verify capacity of {partition}. No partitions were changed. Save the recovery log.");'
    )
    return capacity

# Use the target-files geometry that produced the dynamic partition metadata.
if not super_size.isascii() or not super_size.isdecimal() or int(super_size) <= 0:
    raise SystemExit("Missing or invalid super_partition_size in build_info.txt")
targets = ["/dev/block/by-name/super"]
s = s.replace(marker, capacity_check("super", targets[0], int(super_size)) + "\n" + marker)

# Edify can continue after a failed extraction unless the result is checked.
# Cover both the initial kernel image writes and the kernel selector's fallback.
for image in ("boot.img", "vendor_boot.img", "dtbo.img"):
    partition = image.removesuffix(".img")
    device = "/dev/block/bootdevice/by-name/" + partition
    targets.append(device)
    extraction = f'package_extract_file("{image}", "{device}")'
    if extraction + ";" not in s:
        raise SystemExit(f"Installer has no write for {image}")
    # Verify exactly the bytes from this ZIP, including on the fallback path.
    # A shorter image can leave an unrelated tail on a larger partition.
    src = Path(p).parents[4] / image
    size = src.stat().st_size
    if not size:
        raise SystemExit(f"Empty kernel image: {image}")
    s = s.replace(marker, capacity_check(partition, device, size) + "\n" + marker)
    digest = hashlib.sha256()
    with src.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    verify = (
        'run_program("/system/bin/sh", "-c", "set -o pipefail && head -c $2 $1 | sha256sum | grep -q ^$3", '
        f'"readback", "{device}", "{size}", "{digest.hexdigest()}") == "0" || '
        f'abort("Failed to verify {partition}. Stay in recovery and retry the ROM.");'
    )
    s = s.replace(
        extraction + ";",
        f'{extraction} || abort("Failed to write {partition} from {image}");\n{verify}',
    )

# Equal capacities cannot distinguish aliases. Follow by-name links and
# compare the block major/minor numbers before any partition changes.
identity_check = (
    'run_program("/system/bin/sh", "-c", "seen=,; for dev do '
    'id=$(stat -L -c %t:%T $dev) || exit 1; '
    'case $id in :*|*:|*[!0-9a-fA-F:]*) exit 1 ;; *:*) ;; *) exit 1 ;; esac; '
    'case $seen in *,$id,*) exit 1 ;; esac; seen=$seen$id,; done", '
    '"identity", ' + ', '.join(f'"{target}"' for target in targets) + ') == "0" || '
    'abort("Cannot verify distinct partition targets. No partitions were changed.");'
)
s = s.replace(marker, identity_check + "\n" + marker)

# Detect unsupported recovery shells before the first partition change.
shell_check = (
    'run_program("/system/bin/sh", "-c", "set -o pipefail && ! (false | true)") == "0" || '
    'abort("Recovery cannot verify image reads. No partitions were changed.");'
)
s = s.replace(marker, shell_check + "\n" + marker)

open(p, "w").write(s)
PY
unset DATA_CHECK_EDIFY
