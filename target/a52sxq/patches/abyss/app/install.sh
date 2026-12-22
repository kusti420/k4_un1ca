# Abyss entry app + control center (org.ichthys.abyss, uid system). Sourced from ../customize.sh:
#     source "$MODPATH/app/install.sh"
# Same mechanism as ../../ota_updater/customize.sh: the committed smali (app/build.sh makes it from app/src) plus
# res and the manifest are laid out as an apktool project in $APKTOOL_DIR; make_rom's apktool build step assembles
# the APK and signs it with the ROM platform key (scripts/apktool.sh), which unica/patches/signature makes
# PackageManager accept as the platform signature, so android:sharedUserId="android.uid.system" holds and the app
# runs in the system_app SELinux domain (the rules for it are in this patch's sepolicy part).
#
# Paths the app expects from the rest of this patch (must not change, abyssd uses the same):
#   sys.abyss.request / sys.abyss.state / persist.abyss.*          properties (abyss.rc + property contexts)
#   /data/misc/abyss/{conf,handoff,out,store}  02770 system:system  (abyss.rc mkdir, only once Abyss is turned on)
#   persist.abyss.enabled                      the master switch (abyss.rc); while it is not 1 the app shows one line
#                                              and neither Enter nor its settings pages
#   /system_ext/etc/abyss/features             = /system/system_ext/etc/abyss/features on this ROM (optional: the
#                                                app falls back to its built-in list when the file is absent)
ABYSS_APP_DIR="priv-app/AbyssEntry"
ABYSS_APP_APK="$ABYSS_APP_DIR/AbyssEntry.apk"
ABYSS_APP_PACKAGE="org.ichthys.abyss"

[ -f "$MODPATH/app/smali/org/ichthys/abyss/EntryActivity.smali" ] || ABORT "abyss: app smali missing, run app/build.sh"
ABYSS_SDK="$(GET_PROP "system" "ro.build.version.sdk")"
ABYSS_RELEASE="$(GET_PROP "system" "ro.build.version.release")"
ABYSS_TAG="$(GET_PROP "system" "ro.build.version.incremental")"
[ -n "$ABYSS_SDK" ] && [ -n "$ABYSS_RELEASE" ] && [ -n "$ABYSS_TAG" ] || ABORT "abyss: build props missing"
# make sure the source framework is installed for apktool before the app is built
DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk" || ABORT "abyss: failed to decode SecSettings"

LOG "- Creating $ABYSS_APP_PACKAGE (/system/$ABYSS_APP_APK)"
APKTOOL_PROJECT="$APKTOOL_DIR/system/$ABYSS_APP_APK" APP_SDK="$ABYSS_SDK" APP_RELEASE="$ABYSS_RELEASE" APP_TAG="$ABYSS_TAG" \
    bash "$MODPATH/app/project.sh" || ABORT "abyss: could not lay out the app project"
SET_METADATA "system" "system/$ABYSS_APP_DIR" 0 0 755 "u:object_r:system_file:s0"
SET_METADATA "system" "system/$ABYSS_APP_APK" 0 0 644 "u:object_r:system_file:s0"

# Privileged permissions the manifest requests. The system uid passes the checks by uid, but with
# ro.control_privapp_permissions=enforce an unlisted one stops the boot.
ABYSS_PERM_XML="system/etc/permissions/privapp-permissions-$ABYSS_APP_PACKAGE.xml"
cp -f "$MODPATH/app/privapp-permissions-$ABYSS_APP_PACKAGE.xml" "$WORK_DIR/system/$ABYSS_PERM_XML" || ABORT "abyss: privapp permissions"
SET_METADATA "system" "$ABYSS_PERM_XML" 0 0 644 "u:object_r:system_file:s0"
for p in $(sed -n 's/.*<uses-permission android:name="\(android\.permission\.[A-Z_]*\)".*/\1/p' "$MODPATH/app/AndroidManifest.xml"); do
    case "$p" in
        *.WRITE_SECURE_SETTINGS|*.READ_WIFI_CREDENTIAL|*.READ_PRIVILEGED_PHONE_STATE|*.MODIFY_PHONE_STATE)
            grep -q "<permission name=\"$p\"" "$WORK_DIR/system/$ABYSS_PERM_XML" || ABORT "abyss: $p is not in the privapp allowlist" ;;
    esac
done

ABYSS_PRELOAD="$WORK_DIR/system/system/etc/sysconfig/allowed-system-preload-apps.xml"
[ -f "$ABYSS_PRELOAD" ] || ABORT "abyss: no allowed-system-preload-apps.xml"
if ! grep -q "<allowed-system-preload package=\"$ABYSS_APP_PACKAGE\"" "$ABYSS_PRELOAD"; then
    [ "$(grep -c "^</config>" "$ABYSS_PRELOAD")" = "1" ] || ABORT "abyss: unexpected allowlist layout"
    EVAL "sed -i \"s|^</config>|    <allowed-system-preload package=\\\"$ABYSS_APP_PACKAGE\\\"/>\n</config>|\" \"$ABYSS_PRELOAD\""
fi
grep -q "<allowed-system-preload package=\"$ABYSS_APP_PACKAGE\"" "$ABYSS_PRELOAD" || ABORT "abyss: allowlist not patched"

LOG "- AbyssEntry: app, privapp permissions and preload allowlist added"
unset ABYSS_APP_DIR ABYSS_APP_APK ABYSS_APP_PACKAGE ABYSS_SDK ABYSS_RELEASE ABYSS_TAG ABYSS_PERM_XML ABYSS_PRELOAD p
