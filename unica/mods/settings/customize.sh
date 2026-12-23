if [ ! "$(GET_PROP "system" "ro.build.version.rom")" ]; then
    SET_PROP "system" "ro.build.version.rom" "$ROM_VERSION"
fi

# Show battery regulatory info in Settings
# Requires SEM_BATTERY_PROPERTY_IC_AUTHENTICATION_RESULT support
if [ "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_BATTERY_SUPPORT_BSOH_SETTINGS")" ]; then
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_BATTERY_SUPPORT_BSOH_SETTINGS" --delete
fi
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SETTINGS_ENABLE_EU_BATTERY_REGULATORY" "TRUE"

SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali/android/app/Instrumentation.smali" "replace" \
    'newApplication(Ljava/lang/Class;Landroid/content/Context;)Landroid/app/Application;' \
    'invoke-virtual {p0, p1}, Landroid/app/Application;->attach(Landroid/content/Context;)V' \
    '    invoke-virtual {p0, p1}, Landroid/app/Application;->attach(Landroid/content/Context;)V\n\n    invoke-static {p1}, Lcom/samsung/android/core/compat/SamsungPropsHooks;->init(Landroid/content/Context;)V' \
    > /dev/null
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali/android/app/Instrumentation.smali" "replace" \
    'newApplication(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)Landroid/app/Application;' \
    'invoke-virtual {p0, p3}, Landroid/app/Application;->attach(Landroid/content/Context;)V' \
    '    invoke-virtual {p0, p3}, Landroid/app/Application;->attach(Landroid/content/Context;)V\n\n    invoke-static {p3}, Lcom/samsung/android/core/compat/SamsungPropsHooks;->init(Landroid/content/Context;)V' \
    > /dev/null

DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk"

# Add backend hooks for Settings toggles that live outside SecSettings.
DECODE_APK "system" "system/framework/framework.jar"
EVAL "mkdir -p \"$APKTOOL_DIR/system/framework/framework.jar/smali_classes7/com/samsung/android/core/compat\""
EVAL "cp -f \"$MODPATH/framework.jar/FloatingFeatureHooks.smali\" \"$APKTOOL_DIR/system/framework/framework.jar/smali_classes7/com/samsung/android/core/compat/FloatingFeatureHooks.smali\""

SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/feature/SemFloatingFeature.smali" "replace" \
    'getBoolean(Ljava/lang/String;)Z' \
    '.locals 1' \
    '.locals 2'
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/feature/SemFloatingFeature.smali" "replace" \
    'getBoolean(Ljava/lang/String;)Z' \
    'iget-object p0, p0, Lcom/samsung/android/feature/SemFloatingFeature;->mFeatureList:Ljava/util/Hashtable;' \
    'invoke-static {p1}, Lcom/samsung/android/core/compat/FloatingFeatureHooks;->onGetBoolean(Ljava/lang/String;)Ljava/lang/Boolean;\n\n    move-result-object v1\n\n    if-eqz v1, :sec_ext_ff_bool\n\n    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z\n\n    move-result p0\n\n    return p0\n\n    :sec_ext_ff_bool\n    iget-object p0, p0, Lcom/samsung/android/feature/SemFloatingFeature;->mFeatureList:Ljava/util/Hashtable;'
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/feature/SemFloatingFeature.smali" "replace" \
    'getInt(Ljava/lang/String;)I' \
    '.locals 1' \
    '.locals 2'
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/feature/SemFloatingFeature.smali" "replace" \
    'getInt(Ljava/lang/String;)I' \
    'iget-object p0, p0, Lcom/samsung/android/feature/SemFloatingFeature;->mFeatureList:Ljava/util/Hashtable;' \
    'invoke-static {p1}, Lcom/samsung/android/core/compat/FloatingFeatureHooks;->onGetInt(Ljava/lang/String;)Ljava/lang/Integer;\n\n    move-result-object v1\n\n    if-eqz v1, :sec_ext_ff_int\n\n    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I\n\n    move-result p0\n\n    return p0\n\n    :sec_ext_ff_int\n    iget-object p0, p0, Lcom/samsung/android/feature/SemFloatingFeature;->mFeatureList:Ljava/util/Hashtable;'
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/feature/SemFloatingFeature.smali" "replace" \
    'getString(Ljava/lang/String;)Ljava/lang/String;' \
    '.locals 1' \
    '.locals 2'
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/feature/SemFloatingFeature.smali" "replace" \
    'getString(Ljava/lang/String;)Ljava/lang/String;' \
    'iget-object p0, p0, Lcom/samsung/android/feature/SemFloatingFeature;->mFeatureList:Ljava/util/Hashtable;' \
    'invoke-static {p1}, Lcom/samsung/android/core/compat/FloatingFeatureHooks;->onGetString(Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object v1\n\n    if-eqz v1, :sec_ext_ff_string\n\n    move-object p0, v1\n\n    return-object p0\n\n    :sec_ext_ff_string\n    iget-object p0, p0, Lcom/samsung/android/feature/SemFloatingFeature;->mFeatureList:Ljava/util/Hashtable;'

SMALI_PATCH "system" "system/framework/services.jar" \
    'smali_classes2/com/android/server/wm/WindowManagerService$SettingsObserver.smali' "replace" \
    '<init>(Lcom/android/server/wm/WindowManagerService;)V' \
    'disable_secure_windows' \
    'sec_ext_secure_ss'
SMALI_PATCH "system" "system/framework/services.jar" \
    'smali_classes2/com/android/server/wm/WindowManagerService$SettingsObserver.smali' "replace" \
    '<init>(Lcom/android/server/wm/WindowManagerService;)V' \
    'invoke-static {v9}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;' \
    'invoke-static {v9}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;'
SMALI_PATCH "system" "system/framework/services.jar" \
    'smali_classes2/com/android/server/wm/WindowManagerService$SettingsObserver.smali' "replace" \
    'updateDisableSecureWindows()V' \
    'if-nez v0, :cond_0' \
    'goto :cond_0'
SMALI_PATCH "system" "system/framework/services.jar" \
    'smali_classes2/com/android/server/wm/WindowManagerService$SettingsObserver.smali' "replace" \
    'updateDisableSecureWindows()V' \
    'disable_secure_windows' \
    'sec_ext_secure_ss'
SMALI_PATCH "system" "system/framework/services.jar" \
    'smali_classes2/com/android/server/wm/WindowManagerService$SettingsObserver.smali' "replace" \
    'updateDisableSecureWindows()V' \
    'invoke-static {v0, v2, v1}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)I' \
    'invoke-static {v0, v2, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I'

SMALI_PATCH "system" "system/framework/services.jar" \
    "smali_classes2/com/android/server/wm/ScreenRecordingCallbackController.smali" "replace" \
    'dispatchCallbacks(Landroid/util/ArraySet;Z)V' \
    '.locals 5' \
    '.locals 8'
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali_classes2/com/android/server/wm/ScreenRecordingCallbackController.smali" "replace" \
    'dispatchCallbacks(Landroid/util/ArraySet;Z)V' \
    'invoke-virtual {p1}, Landroid/util/ArraySet;->isEmpty()Z' \
    'iget-object v5, p0, Lcom/android/server/wm/ScreenRecordingCallbackController;->mWms:Lcom/android/server/wm/WindowManagerService;\n\n    iget-object v5, v5, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;\n\n    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;\n\n    move-result-object v5\n\n    const-string v6, "sec_ext_ss_detection"\n\n    const/4 v7, 0x0\n\n    invoke-static {v5, v6, v7}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I\n\n    move-result v5\n\n    if-eqz v5, :sec_ext_ss_detection_callbacks\n\n    const/4 p2, 0x0\n\n    :sec_ext_ss_detection_callbacks\n    invoke-virtual {p1}, Landroid/util/ArraySet;->isEmpty()Z'
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali_classes2/com/android/server/wm/WindowManagerService.smali" "replace" \
    'notifyScreenshotListeners(I)Ljava/util/List;' \
    '.locals 4' \
    '.locals 7'
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali_classes2/com/android/server/wm/WindowManagerService.smali" "replace" \
    'notifyScreenshotListeners(I)Ljava/util/List;' \
    'iget-object v0, p0, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;' \
    'iget-object v4, p0, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;\n\n    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;\n\n    move-result-object v4\n\n    const-string v5, "sec_ext_ss_detection"\n\n    const/4 v6, 0x0\n\n    invoke-static {v4, v5, v6}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I\n\n    move-result v4\n\n    if-eqz v4, :sec_ext_ss_detection_notify\n\n    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;\n\n    move-result-object p0\n\n    return-object p0\n\n    :sec_ext_ss_detection_notify\n    const/4 v2, 0x1\n\n    iget-object v0, p0, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;'
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali_classes2/com/android/server/wm/WindowManagerService.smali" "replace" \
    'registerScreenRecordingCallback(Landroid/window/IScreenRecordingCallback;)Z' \
    '.locals 8' \
    '.locals 11'
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali_classes2/com/android/server/wm/WindowManagerService.smali" "replace" \
    'registerScreenRecordingCallback(Landroid/window/IScreenRecordingCallback;)Z' \
    'iget-object p0, p0, Lcom/android/server/wm/WindowManagerService;->mScreenRecordingCallbackController:Lcom/android/server/wm/ScreenRecordingCallbackController;' \
    'iget-object v8, p0, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;\n\n    invoke-virtual {v8}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;\n\n    move-result-object v8\n\n    const-string v9, "sec_ext_ss_detection"\n\n    const/4 v10, 0x0\n\n    invoke-static {v8, v9, v10}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I\n\n    move-result v8\n\n    if-eqz v8, :sec_ext_ss_detection_register\n\n    return v10\n\n    :sec_ext_ss_detection_register\n    iget-object p0, p0, Lcom/android/server/wm/WindowManagerService;->mScreenRecordingCallbackController:Lcom/android/server/wm/ScreenRecordingCallbackController;'

SMALI_PATCH "system" "system/framework/services.jar" \
    "smali_classes2/com/android/server/pm/PackageManagerService.smali" "replace" \
    'verifyReplacingVersionCode(Landroid/content/pm/PackageInfoLite;JI)Landroid/util/Pair;' \
    'invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;' \
    'invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;\n\n    iget-object v12, v2, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;\n\n    invoke-virtual {v12}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;\n\n    move-result-object v12\n\n    const-string v13, "sec_ext_allow_downgrade"\n\n    const/4 v14, 0x0\n\n    invoke-static {v12, v13, v14}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I\n\n    move-result v12\n\n    if-eqz v12, :sec_ext_allow_downgrade\n\n    const v12, 0x100080\n\n    or-int/2addr v3, v12\n\n    :sec_ext_allow_downgrade'
# Allow installing apps below MIN_INSTALLABLE_TARGET_SDK unless "sec_ext_allow_sdkbypass" is set to 0 (on by default,
# so users can install old apps out of the box; the UN1CA Settings switch reads the same default).
# Registers/labels differ per source build: anchor on the MIN_INSTALLABLE_TARGET_SDK check,
# append three registers past .locals and resolve the low register holding "this".
INSTALL_HELPER_SMALI="$(cd "$APKTOOL_DIR/system/framework/services.jar" && \
    find . -path "./smali*/com/android/server/pm/InstallPackageHelper.smali" | sed "s|^\./||")"
if [ ! "$INSTALL_HELPER_SMALI" ] || ! python3 - "$APKTOOL_DIR/system/framework/services.jar/$INSTALL_HELPER_SMALI" <<'PYEOF'
import re, sys
path = sys.argv[1]
src = open(path).read()
sig = ".method public final preparePackage(Lcom/android/server/pm/InstallRequest;)V\n"
start = src.find(sig)
end = src.find("\n.end method", start)
if start < 0 or end < 0 or src.count(sig) != 1:
    sys.exit("preparePackage(InstallRequest) not found")
body = src[start:end]
if "sec_ext_allow_sdkbypass" in body:
    sys.exit(0)
locals_m = re.search(r"\n    \.locals (\d+)\n", body)
this_m = re.search(r"\n    move-object(?:/from16)? (v\d+), p0\n", body)
gate = re.compile(
    r"\n    if-nez (v\d+), (:cond_\w+)\n"
    r"(?=\n    invoke-interface \{v\d+\}, Lcom/android/internal/pm/parsing/pkg/ParsedPackage;->getTargetSdkVersion\(\)I\n"
    r"\n    move-result \1\n"
    r"\n    sget v\d+, Lcom/android/server/pm/PackageManagerService;->MIN_INSTALLABLE_TARGET_SDK:I\n)")
hits = gate.findall(body)
if not locals_m or not this_m or len(hits) != 1:
    sys.exit("unexpected preparePackage shape (locals=%s this=%s gates=%d)" % (bool(locals_m), bool(this_m), len(hits)))
n = int(locals_m.group(1))
flag, label = hits[0]
this = this_m.group(1)
if int(flag[1:]) > 15 or int(this[1:]) > 15:
    sys.exit("preparePackage registers out of iget-object range")
r0, r1, r2 = "v%d" % n, "v%d" % (n + 1), "v%d" % (n + 2)
hook = (
    "\n    if-nez %(flag)s, %(label)s\n"
    "\n    iget-object %(flag)s, %(this)s, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;\n"
    "\n    invoke-virtual {%(flag)s}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;\n"
    "\n    move-result-object %(r0)s\n"
    "\n    const-string %(r1)s, \"sec_ext_allow_sdkbypass\"\n"
    "\n    const/16 %(r2)s, 0x1\n"
    "\n    invoke-static/range {%(r0)s .. %(r2)s}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I\n"
    "\n    move-result %(r0)s\n"
    "\n    if-nez %(r0)s, %(label)s\n"
) % dict(flag=flag, label=label, this=this, r0=r0, r1=r1, r2=r2)
body = gate.sub(lambda m: hook, body, count=1)
body = body.replace("\n    .locals %d\n" % n, "\n    .locals %d\n" % (n + 3), 1)
open(path, "w").write(src[:start] + body + src[end:])
print("    - Patched SDK bypass in preparePackage (.locals %d -> %d, gate %s/%s)" % (n, n + 3, flag, label))
PYEOF
then
    ABORT "Failed to patch InstallPackageHelper.preparePackage SDK bypass"
fi
unset INSTALL_HELPER_SMALI

ASKS_SMALI="$APKTOOL_DIR/system/framework/services.jar/smali/com/android/server/asks/ASKSManagerService.smali"
ASKS_POLICY_METHOD='getUnknownAppsDataFromXML(ILjava/util/ArrayList;Ljava/util/HashMap;Z)V'
if ! sed -n '/^\.method.*getUnknownAppsDataFromXML(/,/^\.end method/p' "$ASKS_SMALI" | \
        grep -q 'ro.build.official.release'; then
    ASKS_POLICY_METHOD='getPolicyFilePath(IZ)Ljava/lang/String;'
fi
# Some One UI 9 builds (e.g. S25) moved the body of refreshInstalledUnknownList_NEW()
# into a locked refreshInstalledUnknownList_NEWInner() helper
ASKS_REFRESH_METHOD='refreshInstalledUnknownList_NEW()V'
if ! sed -n '/^\.method.* refreshInstalledUnknownList_NEW()V/,/^\.end method/p' "$ASKS_SMALI" | \
        grep -q 'ro.build.official.release'; then
    ASKS_REFRESH_METHOD='refreshInstalledUnknownList_NEWInner()V'
fi

SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/asks/ASKSManagerService.smali" "replace" \
    "$ASKS_POLICY_METHOD" \
    'ro.build.official.release' \
    'persist.sys.asks_check'
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/asks/ASKSManagerService.smali" "replace" \
    "$ASKS_POLICY_METHOD" \
    'false' \
    'true'
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/asks/ASKSManagerService.smali" "replace" \
    "$ASKS_REFRESH_METHOD" \
    'ro.build.official.release' \
    'persist.sys.asks_check'
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/asks/ASKSManagerService.smali" "replace" \
    "$ASKS_REFRESH_METHOD" \
    'false' \
    'true'
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/asks/ASKSManagerService.smali" "replace" \
    'verifyASKStokenForPackage(Ljava/lang/String;Ljava/lang/String;J[Landroid/content/pm/Signature;Ljava/lang/String;Ljava/lang/String;Z)I' \
    'ro.build.official.release' \
    'persist.sys.asks_check'
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/asks/ASKSManagerService.smali" "replace" \
    'verifyASKStokenForPackage(Ljava/lang/String;Ljava/lang/String;J[Landroid/content/pm/Signature;Ljava/lang/String;Ljava/lang/String;Z)I' \
    'invoke-static {v6}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;' \
    'const-string/jumbo v10, "true"\n\n    invoke-static {v6, v10}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;'
unset ASKS_SMALI ASKS_POLICY_METHOD ASKS_REFRESH_METHOD

LOG_STEP_IN "- Adding UN1CA Settings"

# Dynamically patch SecSettings
# - Add missing/non-xml files in place
# - Patch existing files
#   - Use the first line of the file to tell sed how to apply the rest of the content
#   - Files under *res/values* go through merge_values.py, which keeps every byte of our lines
while IFS= read -r f; do
    f="${f//$MODPATH\/SecSettings.apk\//}"

    if [ ! -f "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f" ] || \
            [[ "$f" != *".xml" ]]; then
        LOG "- Adding \"$f\" to /system/system/priv-app/SecSettings.apk"
        EVAL "mkdir -p \"$(dirname "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f")\""
        EVAL "cp -a \"$MODPATH/SecSettings.apk/${f//\$/\\$}\" \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/${f//\$/\\$}\""
    else
        LOG "- Patching \"$f\" in /system/system/priv-app/SecSettings.apk"
        if [[ "$f" == *"res/values"* ]]; then
            python3 "$MODPATH/merge_values.py" "$MODPATH/SecSettings.apk/$f" \
                "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f" || ABORT "SecSettings: cannot merge $f"
            continue
        fi
        PATCH_INST="$(head -n 1 "$MODPATH/SecSettings.apk/$f")"
        CONTENT="$(tail -n +2 "$MODPATH/SecSettings.apk/$f")"
        CONTENT="$(sed -e "s/\"/\\\\\"/g" -e "s/\\$/\\\\$/g" -e "s/ /\\\ /g" -e "s/\\\\n/\\\\\\\\\n/g" <<< "$CONTENT")"
        CONTENT="$(sed -E ':a;N;$!ba;s/\r{0,1}\n/\\n/g' <<< "$CONTENT")"
        EVAL "sed -i \"$PATCH_INST $CONTENT\" \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f\""
    fi
done < <(find "$MODPATH/SecSettings.apk" -type f)

python3 "$MODPATH/check_homepage.py" "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/res/xml/sec_top_level_settings.xml" \
    || ABORT "SecSettings: invalid RegiStar homepage rows"

# The hand-written controllers (src/, compiled by src/build.sh against stubs of this SecSettings build) call methods of
# a minified app: if a source firmware renames one, Settings would crash when the page opens. Check every reference now.
python3 - "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" "$MODPATH/SecSettings.apk" \
    $(find "$MODPATH/SecSettings.apk" \( -path "*com/samsung/android/settings/display/gpudriver/GpuDriver*.smali" \
        -o -path "*com/samsung/android/settings/extended/integrity/*.smali" \
        -o -path "*com/samsung/android/settings/extended/kernel/Kernel*.smali" \
        -o -path "*com/samsung/android/settings/extended/EmptyGroups.smali" \)) << 'PYEOF' \
    || ABORT "SecSettings: a UN1CA controller references a method this SecSettings build does not have"
import glob, os, re, sys
apk, mod, files = sys.argv[1], sys.argv[2], sys.argv[3:]
idx = {}
for root in (apk, mod):
    for p in glob.glob(root + "/smali*/**/*.smali", recursive=True):
        cls = p.split("/smali", 1)[1].split("/", 1)[1][:-6]
        idx.setdefault(cls, p)
def info(cls):
    s = open(idx[cls]).read()
    sup = re.search(r"^\.super L([^;]+);", s, re.M)
    meths = set(m.group(1) + m.group(2) for m in re.finditer(r"^\.method [^\n]*? ([^ (]+)(\([^\n]*)$", s, re.M))
    fields = set(m.group(1) for m in re.finditer(r"^\.field [^\n]*? ([^ :]+):", s, re.M))
    return (sup.group(1) if sup else None), meths, fields
bad = 0
refs = set()
for f in files:
    refs |= set(re.findall(r"L([^;\s]+);->([^\s]+)", open(f).read()))
for cls, mem in sorted(refs):
    if cls.startswith(("android/", "java/", "dalvik/", "org/json/")) or \
            cls.startswith(("com/samsung/android/settings/display/gpudriver/GpuDriver", "com/samsung/android/settings/extended/integrity/",
                            "com/samsung/android/settings/extended/kernel/Kernel", "com/samsung/android/settings/extended/EmptyGroups")):
        continue
    c, ok, chain = cls, False, []
    while c and c in idx:
        sup, meths, fields = info(c)
        if ("(" in mem and mem in meths) or ("(" not in mem and mem.split(":")[0] in fields):
            ok = True; break
        chain.append(c); c = sup
    fw = c and not c in idx  # walked into a framework superclass
    print(("OK   " if ok else ("FW?  " if fw else "MISS ")) + cls + "->" + mem + ("" if ok else "  (chain: %s -> %s)" % (" > ".join(chain), c)))
    bad += 0 if ok or fw else 1
sys.exit(1 if bad else 0)
PYEOF

# The SecDisplayUtils refresh-rate helpers take a Context on some One UI 9 builds (Fold8)
# but not on others (S25): match the ForceMaxRefreshRate controller calls to the source.
SEC_DISPLAY_UTILS="$(cd "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" && \
    find . -path "./smali*/com/samsung/android/settings/display/SecDisplayUtils.smali" | sed "s|^\./||")"
FORCE_MAX_RR="$(cd "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" && \
    find . -path "./smali*/com/samsung/android/settings/extended/ui/ForceMaxRefreshRatePreferenceController.smali" | sed "s|^\./||")"
if [ "$SEC_DISPLAY_UTILS" ] && [ "$FORCE_MAX_RR" ]; then
    SEC_DISPLAY_UTILS="$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$SEC_DISPLAY_UTILS"
    FORCE_MAX_RR="$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$FORCE_MAX_RR"
    if ! grep -q "^\.method.* getHighRefreshRateSeamlessType(Landroid/content/Context;I)I" "$SEC_DISPLAY_UTILS" && \
            grep -q "^\.method.* getHighRefreshRateSeamlessType(I)I" "$SEC_DISPLAY_UTILS"; then
        LOG "- Using getHighRefreshRateSeamlessType(I)I in ForceMaxRefreshRatePreferenceController"
        EVAL "sed -i 's|invoke-static {p2, p1}, Lcom/samsung/android/settings/display/SecDisplayUtils;->getHighRefreshRateSeamlessType(Landroid/content/Context;I)I|invoke-static {p1}, Lcom/samsung/android/settings/display/SecDisplayUtils;->getHighRefreshRateSeamlessType(I)I|' \"$FORCE_MAX_RR\""
    fi
    if ! grep -q "^\.method.* getHighRefreshRateMaxValue(Landroid/content/Context;)I" "$SEC_DISPLAY_UTILS" && \
            grep -q "^\.method.* getHighRefreshRateMaxValue()I" "$SEC_DISPLAY_UTILS"; then
        LOG "- Using getHighRefreshRateMaxValue()I in ForceMaxRefreshRatePreferenceController"
        EVAL "sed -i 's|invoke-static {p2}, Lcom/samsung/android/settings/display/SecDisplayUtils;->getHighRefreshRateMaxValue(Landroid/content/Context;)I|invoke-static {}, Lcom/samsung/android/settings/display/SecDisplayUtils;->getHighRefreshRateMaxValue()I|' \"$FORCE_MAX_RR\""
    fi
    for SDU_CALL in $(grep -o "SecDisplayUtils;->[A-Za-z0-9_]*([^)]*)[^ ]*" "$FORCE_MAX_RR" | sed "s/SecDisplayUtils;->//" | sort -u); do
        grep -q -F -- " $SDU_CALL" <(grep "^\.method" "$SEC_DISPLAY_UTILS") || \
            ABORT "SecDisplayUtils;->$SDU_CALL used by ForceMaxRefreshRatePreferenceController is missing in the source SecSettings"
    done
fi
unset SEC_DISPLAY_UTILS FORCE_MAX_RR SDU_CALL

# Settings > Display > Screen resolution (com.samsung.android.settings.display.controller): Samsung's Screen zoom only has
# WQHD/FHD/HD density ladders, so at 540p it would offer the HD+ densities (UI 4/3 too big). Swallow the
# Screen zoom click there with a toast; at Native/HD+ its ladders match our width-scaled densities.
if ! grep -q -r "ResolutionScaleUtils;->blockScreenZoomClick" \
        "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/"smali*/com/samsung/android/settings/display/controller/SecScreenSizePreferenceController.smali; then
    SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
        "smali_classes3/com/samsung/android/settings/display/controller/SecScreenSizePreferenceController.smali" "replace" \
        'handlePreferenceTreeClick(Landroidx/preference/Preference;)Z' \
        'invoke-virtual {p0}, Lcom/android/settings/core/BasePreferenceController;->getPreferenceKey()Ljava/lang/String;' \
        '    invoke-static {p0, p1}, Lcom/samsung/android/settings/display/controller/ResolutionScaleUtils;->blockScreenZoomClick(Lcom/android/settings/core/BasePreferenceController;Landroidx/preference/Preference;)Z\n\n    move-result v0\n\n    if-eqz v0, :sec_ext_screen_zoom_allowed\n\n    const/4 p0, 0x1\n\n    return p0\n\n    :sec_ext_screen_zoom_allowed\n    invoke-virtual {p0}, Lcom/android/settings/core/BasePreferenceController;->getPreferenceKey()Ljava/lang/String;' \
        > /dev/null
fi

# A second user or guest: K4 pages show no header without a row and close when no row is left (EmptyGroups.smali).
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "smali/com/android/settings/dashboard/DashboardFragment.smali" "replace" \
    'onResume()V' \
    'invoke-virtual {p0}, Lcom/android/settings/dashboard/DashboardFragment;->updatePreferenceStates()V' \
    '    invoke-virtual {p0}, Lcom/android/settings/dashboard/DashboardFragment;->updatePreferenceStates()V\n\n    invoke-static {p0}, Lcom/samsung/android/settings/extended/EmptyGroups;->apply(Lcom/android/settings/dashboard/DashboardFragment;)V' \
    > /dev/null

# Add UN1CA Settings SearchIndexableData registrations
LOG "- Patching \"smali_classes2/com/android/settings/search/SearchFeatureProviderImpl\$\$ExternalSyntheticLambda0.smali\" in /system/system/priv-app/SecSettings.apk"
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "smali_classes2/com/android/settings/search/SearchFeatureProviderImpl\$\$ExternalSyntheticLambda0.smali" "replace" \
    'invoke()Ljava/lang/Object;' \
    'return-object p0' \
    '    invoke-static {p0}, Lcom/samsung/android/settings/extended/search/ExtendedSearchIndexableResources;->register(Lcom/android/settingslib/search/SearchIndexableResourcesBase;)V\n\n    return-object p0' \
    > /dev/null

DECODE_APK "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk"
LOG "- Patching \"smali_classes2/com/samsung/android/settings/intelligence/search/categorizing/TopLevelKeysCollector.smali\" in /system/system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk"
SMALI_PATCH "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" \
    "smali_classes2/com/samsung/android/settings/intelligence/search/categorizing/TopLevelKeysCollector.smali" "replace" \
    '<init>(Landroid/content/Context;)V' \
    '.locals 37' \
    '.locals 38' \
    > /dev/null
SMALI_PATCH "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" \
    "smali_classes2/com/samsung/android/settings/intelligence/search/categorizing/TopLevelKeysCollector.smali" "replace" \
    '<init>(Landroid/content/Context;)V' \
    'filled-new-array/range {v1 .. v36}, [Ljava/lang/String;' \
    '    const-string v37, "top_level_extended"\n\n    filled-new-array/range {v1 .. v37}, [Ljava/lang/String;' \
    > /dev/null

# Show Vulkan renderer toggle if required
# (a target may already have chosen the default, e.g. a52sxq/patches/hwui_vulkan_default sets it to true)
if [[ "$(GET_PROP "vendor" "ro.hwui.use_vulkan")" != "true" ]] && [[ -z "$(GET_PROP "system" "persist.sys.hwui_vulkan")" ]]; then
    SET_PROP "system" "persist.sys.hwui_vulkan" "false"
fi

unset PATCH_INST CONTENT

LOG_STEP_OUT
