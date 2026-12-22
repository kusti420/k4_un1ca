SKIPUNZIP=1

# See module.prop. Three parts, one owner each:
#   1. this file + abyss.rc + prebuilt/   native side: binaries, library, init script
#      (abyss.rc is dormant until persist.abyss.enabled=1: Settings switch in settings_entry.sh + settings/)
#   2. sepolicy.sh + sepolicy/            SELinux policy (sourced below)
#   3. app/                               entry app org.ichthys.abyss (app/install.sh, sourced below)
#
# prebuilt/ holds IchthysOS build outputs (PROVENANCE.txt, SHA256SUMS); nothing is built here.
ABYSS_PRE="$MODPATH/prebuilt"
[ -f "$MODPATH/abyss.rc" ] || ABORT "abyss: abyss.rc missing"
# Dormant by default (test/run.sh has the full check): no action may hang on a boot stage.
grep "^on " "$MODPATH/abyss.rc" | grep -q -v "^on property:" && \
    ABORT "abyss: abyss.rc has an action on a boot stage, Abyss must leave no trace until it is turned on"
grep -q "^on property:persist.abyss.enabled=1$" "$MODPATH/abyss.rc" || ABORT "abyss: abyss.rc has no arm action"
[ -f "$ABYSS_PRE/SHA256SUMS" ] || ABORT "abyss: prebuilt/SHA256SUMS missing"
(cd "$ABYSS_PRE" && sha256sum --quiet --strict -c SHA256SUMS) || ABORT "abyss: prebuilt/ does not match prebuilt/SHA256SUMS"

# /system_ext is a directory of the system image on this target (work_dir/system/system/system_ext) unless the
# target builds a system_ext partition.
if $TARGET_OS_BUILD_SYSTEM_EXT_PARTITION; then
    ABYSS_EXT_DIR="$WORK_DIR/system_ext"
    ABYSS_EXT_PART="system_ext"
    ABYSS_EXT_PFX=""
else
    ABYSS_EXT_DIR="$WORK_DIR/system/system/system_ext"
    ABYSS_EXT_PART="system"
    ABYSS_EXT_PFX="system/system_ext/"
fi
ABYSS_SYS="$WORK_DIR/system/system"
# BEGIN display recovery
# The allocator stays up during Abyss. The composer can also die before
# its stop is reaped. Neither should start SurfaceFlinger on Abyss's DRM
# device. Restore ordinary recovery from the beginning of leave.
# Only system init should evaluate the system-private Abyss state.
# Vendor services emit an event without reading any framework properties.
abyss_sf="$WORK_DIR/system/system/etc/init/surfaceflinger.rc"
[ "$(sha256sum < "$abyss_sf")" = "cf1ec7f4ecbe2b89ea229df374ba57a53d446e63b0f9df282053d5e21bca3887  -" ] ||
    ABORT "abyss: review changed SurfaceFlinger recovery policy"
printf '\n' >> "$abyss_sf" || ABORT "abyss: SurfaceFlinger action separator"
for abyss_hal in allocator composer; do
    abyss_rc="$WORK_DIR/vendor/etc/init/vendor.qti.hardware.display.$abyss_hal-service.rc"
    case "$abyss_hal" in
        allocator) abyss_hash=5f1d3dbdd7c2ca4ffbcdfd54883f5d6f1b98fe0eed6f0f0c84f67644da828f78 ;;
        composer) abyss_hash=3c9608c7ba15731bf8170407470ed5cdf66d6ed91087cfcb1c70ad8bc08ac87f ;;
    esac
    [ "$(sha256sum < "$abyss_rc")" = "$abyss_hash  -" ] ||
        ABORT "abyss: review changed $abyss_hal recovery policy"
    abyss_event="abyss-$abyss_hal-recover"
    sed -i "s/^    onrestart restart surfaceflinger$/    onrestart trigger $abyss_event/" "$abyss_rc" ||
        ABORT "abyss: $abyss_hal recovery hook"
    for abyss_state in "" off leaving; do
        printf '\non %s && property:sys.abyss.state=%s\n    restart surfaceflinger\n' \
            "$abyss_event" "$abyss_state" >> "$abyss_sf" ||
            ABORT "abyss: $abyss_hal recovery actions"
    done
done
# END display recovery
# BEGIN netd recovery
# During Abyss netd stays up but the framework belongs to the explicit leave
# sequence. A bare restart starts a stopped zygote, even overriding a stop
# pending reap. Match the lifecycle at event dispatch. Preserve stock recovery
# outside Abyss, including before first enable and after disarm (empty state).
ABYSS_NETD="$ABYSS_SYS/etc/init/netd.rc"
[ "$(grep -Fxc '    onrestart restart zygote' "$ABYSS_NETD")" = 1 ] &&
    [ "$(grep -Fxc 'service netd /system/bin/netd' "$ABYSS_NETD")" = 1 ] &&
    [ "$(grep -Fc 'abyss-netd-recover' "$ABYSS_NETD")" = 0 ] ||
    ABORT "abyss: unexpected netd recovery policy"
sed -i '/^service netd \/system\/bin\/netd$/,/^$/s/^    onrestart restart zygote$/    onrestart trigger abyss-netd-recover/' "$ABYSS_NETD" ||
    ABORT "abyss: netd recovery hook"
[ "$(grep -Fxc '    onrestart trigger abyss-netd-recover' "$ABYSS_NETD")" = 1 ] ||
    ABORT "abyss: expected a zygote restart in the netd service"
cat >> "$ABYSS_NETD" <<'NETD_RC' || ABORT "abyss: netd recovery actions"

on abyss-netd-recover && property:sys.abyss.state=
    restart zygote

on abyss-netd-recover && property:sys.abyss.state=off
    restart zygote
NETD_RC
# END netd recovery
# The host fixture exercises the edit above. Verify the complete donor policy
# here too, including other handlers and the untouched secondary zygote.
[ "$(sha256sum < "$ABYSS_NETD")" = "e0a2e6b7982276177bdfeffc6ab135b2a5be913cee983a6767a81b9c86912cc8  -" ] ||
    ABORT "abyss: netd.rc changed, review all recovery actions"
[ -d "$ABYSS_EXT_DIR/bin" ] && [ -d "$ABYSS_EXT_DIR/etc/init" ] || ABORT "abyss: ${ABYSS_EXT_DIR//$WORK_DIR/}/bin or etc/init not found"

# --- what the prebuilts need from this image -----------------------------------------------------------------------
# abyssd: libbinder_ndk liblog libcrypto libaudioroute libtinyalsa. abyss-btd: libaaudio libbinder_ndk libcrypto liblog
# libvndksupport + libstatssocket (statsd APEX: reachable from a /system_ext/bin binary because linker.config.pb lists
# it in requireLibs). libaudioroute: libcutils libexpat liblog libutils libtinyalsa libc++.
for f in libbinder_ndk.so liblog.so libcrypto.so libtinyalsa.so libaaudio.so libvndksupport.so libcutils.so libexpat.so libutils.so libc++.so; do
    [ -f "$ABYSS_SYS/lib64/$f" ] || ABORT "abyss: /system/lib64/$f not in the image"
done
grep -q -a -F "libstatssocket.so" "$ABYSS_SYS/etc/linker.config.pb" || \
    ABORT "abyss: libstatssocket.so not in /system/etc/linker.config.pb (abyss-btd could not load it outside the APEX)"
[ -e "$ABYSS_SYS/lib64/libaudioroute.so" ] && ! cmp -s "$ABYSS_PRE/system/lib64/libaudioroute.so" "$ABYSS_SYS/lib64/libaudioroute.so" && \
    ABORT "abyss: the image now has its own /system/lib64/libaudioroute.so, drop the prebuilt one"
# abyss-btd reads these compiled-in paths; they must come from One UI's own (untouched) Bluetooth APEX.
[ -f "$ABYSS_SYS/apex/com.android.bt.apex" ] || ABORT "abyss: /system/apex/com.android.bt.apex not found"
# abyssd's default mixer file and routes (abyssd/src/audio.rs).
ABYSS_MIXER="$WORK_DIR/vendor/etc/mixer_paths.xml"
[ -f "$ABYSS_MIXER" ] || ABORT "abyss: /vendor/etc/mixer_paths.xml not found"
for p in "deep-buffer-playback headphones" "headset" "deep-buffer-playback bt-a2dp" "bt-a2dp" \
    "compress-offload-playback headphones" "compress-offload-playback bt-a2dp"; do
    grep -q -F "<path name=\"$p\">" "$ABYSS_MIXER" || ABORT "abyss: mixer path \"$p\" not in /vendor/etc/mixer_paths.xml"
done

# --- every service abyss.rc stops or starts must exist (a renamed service would be a silent no-op) --------------------
# Not checked: statsd, media.swcodec, media.transcoding (defined inside compressed APEXes) and abyss.rc's own four.
ABYSS_RC_DIRS=("$ABYSS_SYS/etc/init" "$ABYSS_EXT_DIR/etc/init" "$WORK_DIR/vendor/etc/init" "$WORK_DIR/product/etc/init")
while read -r s; do
    case "$s" in
        abyssd|abyss-btd|abyss-net|abyss-guard|statsd|media.swcodec|media.transcoding) continue ;;
    esac
    grep -r -q -E "^service[[:space:]]+${s//./\\.}[[:space:]]" "${ABYSS_RC_DIRS[@]}" 2> /dev/null || \
        ABORT "abyss: service \"$s\" (abyss.rc) is not defined in this image, review abyss.rc"
done < <(sed -n -E "s/^[[:space:]]+(stop|start|restart)[[:space:]]+([^[:space:]]+).*/\2/p" "$MODPATH/abyss.rc" | LC_ALL=C sort -u)
# Stock rc lines abyss.rc relies on or repeats.
grep -q "^ro.zygote=zygote64$" "$WORK_DIR/vendor/default.prop" "$WORK_DIR/vendor/build.prop" 2> /dev/null || \
    ABORT "abyss: ro.zygote is not zygote64 (abyss.rc has no zygote_secondary)"
grep -q "^on property:init.svc.audioserver=stopped" "$ABYSS_SYS/etc/init/audioserver.rc" || \
    ABORT "abyss: audioserver.rc no longer bounces the audio HAL when audioserver stops"
grep -q "^on property:init.svc.zygote=stopped" "$ABYSS_SYS/etc/init/init.sysfw.rc" && grep -q "softdog disable" "$ABYSS_SYS/etc/init/init.sysfw.rc" || \
    ABORT "abyss: init.sysfw.rc no longer disables the softdog when the zygote is stopped"
grep -q "freezer/olaf/freezer.state THAWED" "$ABYSS_SYS/etc/init/bootchecker.rc" || \
    ABORT "abyss: bootchecker.rc changed (freezer thaw on zygote restart), review abyss.rc"
grep -q "panel0-backlight/brightness" "$WORK_DIR/vendor/etc/init/hw/init.samsung.display.rc" || \
    ABORT "abyss: vendor init.samsung.display.rc no longer sets up panel0-backlight/brightness"
grep -q "/sys/power/volkey_wakeup" "$WORK_DIR/vendor/etc/init/hw/init.samsung.rc" || \
    ABORT "abyss: vendor init.samsung.rc no longer sets up /sys/power/volkey_wakeup"

# --- HOOK: SELinux policy (sepolicy.sh, sepolicy/) --------------------------------------------------------------------
# Must define the domains abyssd, abyss_net, abyss_btd and the types abyssd_exec, abyss_btd_exec.
# shellcheck disable=SC1091
[ -f "$MODPATH/sepolicy.sh" ] && . "$MODPATH/sepolicy.sh"
# abyss.rc starts its services with `seclabel`; without the domains `start abyssd` fails after the framework has
# been stopped and nothing brings Android back (the crash guard needs init.svc.abyssd=stopped).
for t in abyssd abyss_net abyss_btd abyss_guard abyssd_exec abyss_btd_exec abyss_guard_exec abyss_guard_socket abyss_etc_file; do
    grep -q -x -F "(type $t)" "$ABYSS_SYS/etc/selinux/plat_sepolicy.cil" "$ABYSS_EXT_DIR"/etc/selinux/*.cil 2> /dev/null || \
        ABORT "abyss: SELinux type $t is not defined (sepolicy.sh missing or incomplete); abyss.rc must not ship without it"
done

# --- binaries, library, features list, init script ---------------------------------------------------------------------
LOG "- Abyss: abyssd, abyss-btd, abyss-guard, libaudioroute.so, etc/abyss/features, abyss.rc"
EVAL "cp -f \"$ABYSS_PRE/system_ext/bin/abyssd\" \"$ABYSS_EXT_DIR/bin/abyssd\"" || ABORT "abyss: abyssd copy failed"
SET_METADATA "$ABYSS_EXT_PART" "${ABYSS_EXT_PFX}bin/abyssd" 0 2000 755 "u:object_r:abyssd_exec:s0"
EVAL "cp -f \"$ABYSS_PRE/system_ext/bin/abyss-btd\" \"$ABYSS_EXT_DIR/bin/abyss-btd\"" || ABORT "abyss: abyss-btd copy failed"
SET_METADATA "$ABYSS_EXT_PART" "${ABYSS_EXT_PFX}bin/abyss-btd" 0 2000 755 "u:object_r:abyss_btd_exec:s0"
grep -q " ./system_ext/bin/abyss-guard$" "$ABYSS_PRE/SHA256SUMS" || ABORT "abyss: prebuilt abyss-guard is not in prebuilt/SHA256SUMS"
EVAL "cp -f \"$ABYSS_PRE/system_ext/bin/abyss-guard\" \"$ABYSS_EXT_DIR/bin/abyss-guard\"" || ABORT "abyss: abyss-guard copy failed"
SET_METADATA "$ABYSS_EXT_PART" "${ABYSS_EXT_PFX}bin/abyss-guard" 0 2000 755 "u:object_r:abyss_guard_exec:s0"
EVAL "cp -f \"$ABYSS_PRE/system/lib64/libaudioroute.so\" \"$ABYSS_SYS/lib64/libaudioroute.so\"" || ABORT "abyss: libaudioroute.so copy failed"
SET_METADATA "system" "system/lib64/libaudioroute.so" 0 0 644 "u:object_r:system_lib_file:s0"
EVAL "mkdir -p \"$ABYSS_EXT_DIR/etc/abyss\" && cp -f \"$ABYSS_PRE/system_ext/etc/abyss/features\" \"$ABYSS_EXT_DIR/etc/abyss/features\"" || \
    ABORT "abyss: features copy failed"
SET_METADATA "$ABYSS_EXT_PART" "${ABYSS_EXT_PFX}etc/abyss" 0 0 755 "u:object_r:abyss_etc_file:s0"
SET_METADATA "$ABYSS_EXT_PART" "${ABYSS_EXT_PFX}etc/abyss/features" 0 0 644 "u:object_r:abyss_etc_file:s0"
EVAL "cp -f \"$MODPATH/abyss.rc\" \"$ABYSS_EXT_DIR/etc/init/abyss.rc\"" || ABORT "abyss: abyss.rc copy failed"
SET_METADATA "$ABYSS_EXT_PART" "${ABYSS_EXT_PFX}etc/init/abyss.rc" 0 0 644 "u:object_r:system_file:s0"

# --- HOOK: entry app (app/) ------------------------------------------------------------------------------------------
# app/install.sh adds /system_ext/priv-app/AbyssEntry (or wherever its owner puts it), its privapp permissions and the
# preload allowlist entry. It may use ABYSS_EXT_DIR / ABYSS_EXT_PART / ABYSS_EXT_PFX from above.
# shellcheck disable=SC1091
[ -f "$MODPATH/app/install.sh" ] && . "$MODPATH/app/install.sh"

# --- power menu button (power_menu.sh, power_menu/): needs app/AndroidManifest.xml -----------------------------------
[ -f "$MODPATH/power_menu.sh" ] && . "$MODPATH/power_menu.sh"

unset ABYSS_PRE ABYSS_EXT_DIR ABYSS_EXT_PART ABYSS_EXT_PFX ABYSS_SYS ABYSS_MIXER ABYSS_RC_DIRS f p s t
