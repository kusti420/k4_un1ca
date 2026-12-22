# One UTC stamp per build: tags the odm fingerprint and the display id below (minute resolution, same value in both)
BUILD_STAMP="$(date -u +%Y%m%d%H%M)"

FINGERPRINT="$(GET_PROP "odm" "ro.odm.build.fingerprint")"
[ "$FINGERPRINT" ] || ABORT "ro.odm.build.fingerprint not found"
# brand/product/device:release/id/incremental:type/tags -> tag the incremental with ".<stamp>" (13 chars). It must
# change with every build (PackageManager treats a changed partition fingerprint as a system update: dexopt/caches),
# and the whole value must stay within PROP_VALUE_MAX (91 usable; 85 with the stock S26U value).
FINGERPRINT="$(sed -E "s|^([^:]*:[^:]*):(.*)$|\1.$BUILD_STAMP:\2|" <<< "$FINGERPRINT")"
[ "${#FINGERPRINT}" -le 91 ] || ABORT "ro.odm.build.fingerprint too long (${#FINGERPRINT} > 91): $FINGERPRINT"
SET_PROP "odm" "ro.odm.build.fingerprint" "$FINGERPRINT"
unset FINGERPRINT

# Human-readable build identity: target/a52sxq/version holds the ROM's own version (major bumped to 1 once the port
# was judged daily-driver ready, 2026-10-04). Shows up as the Build number in Settings > About phone and in
# ro.build.version.rom_release; the shared zips are named a52sxq_OneUI<version>.zip.
ROM_RELEASE="$(tr -d '[:space:]' < "$SRC_DIR/target/$TARGET_CODENAME/version" 2> /dev/null)"
if [ "$ROM_RELEASE" ]; then
    # the de-Googled variant (target/a52sxq/patches/degoogle enabled) is marked in the version string
    [ -f "$SRC_DIR/target/$TARGET_CODENAME/patches/degoogle/disable" ] || ROM_RELEASE="${ROM_RELEASE}-degoogled"
    SET_PROP "system" "ro.build.version.rom_release" "$ROM_RELEASE"
    # ROM_VERSION is "<version>-<commit>[-dirty]" (unica/configs/version.sh): the Settings row shows the commit part
    SET_PROP "system" "ro.build.version.rom_commit" "${ROM_VERSION#*-}"
    # shown by the UN1CA Settings "ROM version" row (settings mod ROMVersionPreferenceController)
    SET_PROP "system" "ro.build.version.rom_name" "a52sxq_OneUI${ROM_RELEASE}"
    # the source defines ro.build.display.id in both system and product; init's merged map lets product win
    for part in system product; do
        SET_PROP "$part" "ro.build.display.id" "a52sxq_OneUI${ROM_RELEASE}.${BUILD_STAMP} ($(GET_PROP "system" "ro.build.id"))"
    done
    unset part
fi
unset ROM_RELEASE BUILD_STAMP
