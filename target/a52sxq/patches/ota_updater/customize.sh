# See module.prop.
#
# Why /data/ota_package: TWRP 3.7.1 on this phone does not unlock CE storage, so /sdcard is unreadable there, but
# /data/ota_package (system:cache 0770, ota_package_file) is readable (tested 2026-11-17). /cache (575 MB) is too
# small for a 7 GB zip.
# Why the param byte: "reboot recovery" from Android makes the bootloader set byte 0 of the param partition to 2
# (PARAM_BOOT_RECOVERY_ENTER); it stays 2 until something writes 1 back. Stock recovery does, TWRP does not, so every
# reboot from TWRP lands in TWRP again (only download mode + a PC used to clear it). Writing 1 from TWRP and
# rebooting boots the system (tested 2026-11-17). The app puts that write first in the TWRP script.
APP_DIR="priv-app/SystemUpdater"
APP_APK="$APP_DIR/SystemUpdater.apk"
APP_PACKAGE="com.android.systemupdater"
OUT="$APKTOOL_DIR/system/$APP_APK"

[ -d "$MODPATH/smali/com/android/systemupdater" ] || ABORT "ota_updater: smali missing, run src/build.sh"
[ -f "$MODPATH/res/layout/base_activity_template.xml" ] || ABORT "ota_updater: res missing"
SDK="$(GET_PROP "system" "ro.build.version.sdk")"
RELEASE="$(GET_PROP "system" "ro.build.version.release")"
TAG="$(GET_PROP "system" "ro.build.version.incremental")"
[ -n "$SDK" ] && [ -n "$RELEASE" ] && [ -n "$TAG" ] || ABORT "ota_updater: build props missing"
# make sure the source framework is installed for apktool before the app is built
DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk" || ABORT "ota_updater: failed to decode SecSettings"

LOG "- Creating $APP_PACKAGE (/system/$APP_APK)"
EVAL "rm -rf \"$OUT\" && mkdir -p \"$OUT/original/META-INF\" && cp -a \"$MODPATH/smali\" \"$OUT/smali\" && cp -a \"$MODPATH/res\" \"$OUT/res\""
cat > "$OUT/apktool.yml" << YML
version: v3.0.3-8-c0886b27-SNAPSHOT
apkFileName: SystemUpdater.apk
usesFramework:
  ids:
  - 1
  tag: $TAG
sdkInfo:
  minSdkVersion: 34
  targetSdkVersion: 36
versionInfo:
  versionCode: 1
  versionName: 1.0
resourcesInfo:
  packageId: 127
  compactEntries: false
  keepRawValues: false
doNotCompress:
- arsc
YML
cat > "$OUT/AndroidManifest.xml" << XML
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android" android:compileSdkVersion="$SDK" android:compileSdkVersionCodename="$RELEASE" package="$APP_PACKAGE" platformBuildVersionCode="$SDK" platformBuildVersionName="$RELEASE">
    <uses-permission android:name="android.permission.INTERNET"/>
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE"/>
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_DATA_SYNC"/>
    <uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
    <uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED"/>
    <uses-permission android:name="android.permission.WAKE_LOCK"/>
    <uses-permission android:name="android.permission.REBOOT"/>
    <uses-permission android:name="android.permission.RECOVERY"/>
    <uses-permission android:name="android.permission.ACCESS_CACHE_FILESYSTEM"/>
    <application android:label="@string/STR_SWUPDATE_TITLE" android:icon="@mipmap/ic_launcher" android:theme="@style/Theme.SystemUpdater" android:allowBackup="false" android:usesCleartextTraffic="true">
        <activity android:name="com.android.systemupdater.MainActivity" android:exported="true" android:label="@string/STR_SWUPDATE_TITLE" android:configChanges="orientation|screenSize|screenLayout|smallestScreenSize|keyboardHidden"/>
        <service android:name="com.android.systemupdater.DownloadService" android:exported="false" android:foregroundServiceType="dataSync"/>
        <service android:name="com.android.systemupdater.CheckJobService" android:exported="false" android:permission="android.permission.BIND_JOB_SERVICE"/>
        <receiver android:name="com.android.systemupdater.BootReceiver" android:exported="false">
            <intent-filter>
                <action android:name="android.intent.action.BOOT_COMPLETED"/>
                <action android:name="android.intent.action.LOCALE_CHANGED"/>
                <action android:name="android.intent.action.MY_PACKAGE_REPLACED"/>
            </intent-filter>
        </receiver>
    </application>
</manifest>
XML
SET_METADATA "system" "system/$APP_DIR" 0 0 755 "u:object_r:system_file:s0"
SET_METADATA "system" "system/$APP_APK" 0 0 644 "u:object_r:system_file:s0"

# Privileged permissions (REBOOT, RECOVERY: PowerManager.reboot("recovery") checks both; ACCESS_CACHE_FILESYSTEM -> gid cache for /data/ota_package and /cache/recovery)
PERM_XML="system/etc/permissions/privapp-permissions-$APP_PACKAGE.xml"
cat > "$WORK_DIR/system/$PERM_XML" << XML
<?xml version="1.0" encoding="utf-8"?>
<permissions>
    <privapp-permissions package="$APP_PACKAGE">
        <permission name="android.permission.REBOOT"/>
        <permission name="android.permission.RECOVERY"/>
        <permission name="android.permission.ACCESS_CACHE_FILESYSTEM"/>
    </privapp-permissions>
</permissions>
XML
SET_METADATA "system" "$PERM_XML" 0 0 644 "u:object_r:system_file:s0"

# The daily job runs before the first activity launch. POST_NOTIFICATIONS is a
# runtime permission, so give it a revocable default without overriding a denial.
PERM_XML="system/etc/default-permissions/default-permissions-$APP_PACKAGE.xml"
cat > "$WORK_DIR/system/$PERM_XML" << XML || ABORT "ota_updater: cannot write default notification grant"
<?xml version="1.0" encoding="utf-8"?>
<exceptions>
    <exception package="$APP_PACKAGE">
        <permission name="android.permission.POST_NOTIFICATIONS" fixed="false"/>
    </exception>
</exceptions>
XML
SET_METADATA "system" "$PERM_XML" 0 0 644 "u:object_r:system_file:s0"

PRELOAD_ALLOWLIST="$WORK_DIR/system/system/etc/sysconfig/allowed-system-preload-apps.xml"
[ -f "$PRELOAD_ALLOWLIST" ] || ABORT "ota_updater: no allowed-system-preload-apps.xml"
if ! grep -q "<allowed-system-preload package=\"$APP_PACKAGE\"" "$PRELOAD_ALLOWLIST"; then
    [ "$(grep -c "^</config>" "$PRELOAD_ALLOWLIST")" = "1" ] || ABORT "ota_updater: unexpected allowlist layout"
    EVAL "sed -i \"s|^</config>|    <allowed-system-preload package=\\\"$APP_PACKAGE\\\"/>\n</config>|\" \"$PRELOAD_ALLOWLIST\""
fi
grep -q "<allowed-system-preload package=\"$APP_PACKAGE\"" "$PRELOAD_ALLOWLIST" || ABORT "ota_updater: allowlist not patched"

# SELinux: the app is signed with the ROM platform key and targets SDK 36, so it runs as platform_app_36. Stock policy
# lets only system_server/gmscore/uncrypt into ota_package_file and only priv_app_all into cache_recovery_file.
# (platform_app and priv_app are the domains of apps that target 37 or newer: no rules for them.) A rule naming a missing type would stop the boot, so every type must exist first.
CIL="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
[ -f "$CIL" ] || ABORT "ota_updater: plat_sepolicy.cil not found"
SEAPP="$WORK_DIR/system/system/etc/selinux/plat_seapp_contexts"
grep -q "^user=_app seinfo=platform domain=platform_app_36 " "$SEAPP" && \
    grep -q "^user=_app minTargetSdkVersion=37 seinfo=platform domain=platform_app " "$SEAPP" || \
    ABORT "ota_updater: an app with targetSdkVersion 36 no longer runs as platform_app_36, review the SELinux rules"
for t in platform_app_36 ota_package_file cache_recovery_file cache_file; do
    grep -q -x -F "(type $t)" "$CIL" || ABORT "ota_updater: type $t not in plat_sepolicy.cil"
done
[ -z "$(tail -c 1 "$CIL")" ] || echo >> "$CIL"
# link: Ota.java publishes openrecoveryscript with Files.createLink, which never replaces another job
for d in platform_app_36; do
    for RULE in \
        "(allow $d ota_package_file (dir (ioctl read write getattr lock open watch watch_reads add_name remove_name search)))" \
        "(allow $d ota_package_file (file (ioctl read write create getattr setattr lock append map unlink rename open watch watch_reads)))" \
        "(allow $d cache_file (dir (getattr search)))" \
        "(allow $d cache_recovery_file (dir (ioctl read write getattr lock open add_name remove_name search)))" \
        "(allow $d cache_recovery_file (file (ioctl read write create getattr setattr lock append link unlink rename open)))"; do
        grep -q -x -F "$RULE" "$CIL" || echo "$RULE" >> "$CIL"
        grep -q -x -F "$RULE" "$CIL" || ABORT "ota_updater: sepolicy rule missing: $RULE"
    done
done
LOG "- SystemUpdater: app, privapp permissions, preload allowlist and sepolicy (ota_package, cache/recovery) added"
unset APP_DIR APP_APK APP_PACKAGE OUT SDK RELEASE TAG PERM_XML PRELOAD_ALLOWLIST CIL SEAPP RULE d t
