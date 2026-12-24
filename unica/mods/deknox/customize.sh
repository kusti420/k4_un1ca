# Fix SDHMS crash loop: siop_default.xml references OverheatComplexType.DEX which doesn't exist in the enum
DECODE_APK "system" "system/priv-app/SamsungDeviceHealthManagerService/SamsungDeviceHealthManagerService.apk" || return 1
_SDHMS_XML="$APKTOOL_DIR/system/priv-app/SamsungDeviceHealthManagerService/SamsungDeviceHealthManagerService.apk/assets/siop_default.xml"
if grep -q '<DEX ' "$_SDHMS_XML" 2>/dev/null; then
    LOG "- Removing unsupported DEX overheat complex type from SDHMS siop_default.xml"
    sed -i '/<DEX /d' "$_SDHMS_XML"
else
    LOG "- siop_default.xml: DEX entry not found (already removed or not present)"
fi
unset _SDHMS_XML

# Nuke Knox HDM version (HdmManager method body differs in t2s vs S26U)
DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk" || return 1
_HDM_SMALI="$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/smali_classes3/com/samsung/android/knox/hdm/HdmManager.smali"
LOG "- Nuking getHdmVersion() in /system/system/priv-app/SecSettings/SecSettings.apk/HdmManager.smali"
python3 - "$_HDM_SMALI" << 'PYEOF'
import sys, re
path = sys.argv[1]
with open(path) as f:
    content = f.read()
old = re.search(
    r'(\.method public static getHdmVersion\(\)Ljava/lang/String;\n    \.locals \d+\n\n'
    r'    sget-object v0, Lcom/samsung/android/knox/hdm/HdmManager;->TAG:Ljava/lang/String;\n\n'
    r'    const-string v1, "getHdmVersion\(\) on HdmManager\.java"\n\n'
    r'    invoke-static \{v0, v1\}, Landroid/util/Log;->d\(Ljava/lang/String;Ljava/lang/String;\)I\n)'
    r'.*?(\n    return-object v0\n\.end method)',
    content, re.DOTALL
)
if not old:
    print('WARNING: getHdmVersion pattern not found', file=sys.stderr)
    sys.exit(1)
new_body = (old.group(1) +
    '\n    const/4 v0, 0x0' +
    old.group(2))
content = content[:old.start()] + new_body + content[old.end():]
content = re.sub(
    r'(\.method public static getHdmVersion\(\)Ljava/lang/String;\n    )\.locals \d+',
    r'\1.locals 2',
    content, count=1
)
with open(path, 'w') as f:
    f.write(content)
PYEOF
[ $? -ne 0 ] && { LOG "\033[0;31m! ERROR: HdmManager getHdmVersion() fix failed\033[0m"; return 1; }
unset _HDM_SMALI

# Alert center "AI privacy alerts" switch: setChecked() calls the KmxService provider
# (content://com.samsung.android.kmxservice.ai.privacy) without a try/catch. KmxService is
# deleted below (Knox Matrix), so toggling it crashed Settings with "Unknown authority".
# Hide the switch when the provider is absent and guard the call.
_PAS_SMALI="$(find "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" -path '*/smali*/com/samsung/android/settings/privacy/alertcenter/SecurityDashboardPrivacyAlertsSwitchController.smali' | head -1)"
LOG "- Guarding the AI privacy alerts switch (KmxService provider) in SecSettings"
python3 - "$_PAS_SMALI" << 'PYEOF'
import sys, re
path = sys.argv[1]
s = open(path).read()
C = 'Lcom/samsung/android/settings/privacy/alertcenter/SecurityDashboardPrivacyAlertsSwitchController;'
m = re.search(r'\.method public getAvailabilityStatus\(\)I\n.*?\.end method', s, re.S)
if not m or 'FeatureUtils;->alertCenterSupport:Z' not in m.group(0):
    sys.exit('getAvailabilityStatus anchor not found')
avail = f'''.method public getAvailabilityStatus()I
    .locals 2

    sget-boolean v0, Lcom/samsung/android/settings/privacy/alertcenter/FeatureUtils;->alertCenterSupport:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, {C}->mContext:Landroid/content/Context;

    invoke-virtual {{v0}}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.samsung.android.kmxservice.ai.privacy"

    const/4 p0, 0x0

    invoke-virtual {{v0, v1, p0}}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    return p0

    :cond_0
    const/4 p0, 0x3

    return p0
.end method'''
s = s[:m.start()] + avail + s[m.end():]
call = ('    invoke-virtual {v0, v1, v4, v2, v3}, Landroid/content/ContentResolver;->call'
        '(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;\n')
if s.count(call) != 1:
    sys.exit('setChecked provider call anchor not found')
s = s.replace(call, '    :try_start_k4pa\n' + call + '    :try_end_k4pa\n'
              '    .catch Ljava/lang/IllegalArgumentException; {:try_start_k4pa .. :try_end_k4pa} :catch_k4pa\n\n'
              '    :catch_k4pa\n')
open(path, 'w').write(s)
PYEOF
[ $? -ne 0 ] && { LOG "\033[0;31m! ERROR: AI privacy alerts switch fix failed\033[0m"; return 1; }
unset _PAS_SMALI

# Nuke Knox DualDAR and HDM version in SecSettingsIntelligence
DECODE_APK "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" || return 1
_SSI_DIR="$APKTOOL_DIR/system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk"
LOG "- Nuking getDualDARVersion() in /system/system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk"
python3 - "$_SSI_DIR/smali_classes2/com/samsung/android/knox/ddar/DualDARPolicy.smali" << 'PYEOF'
import sys
path = sys.argv[1]
with open(path) as f:
    content = f.read()
old = '    const-string v0, "1.9.0"\n\n    return-object v0\n.end method'
new = '    const/4 v0, 0x0\n\n    return-object v0\n.end method'
if old not in content:
    print('WARNING: DualDARPolicy getDualDARVersion pattern not found', file=sys.stderr)
    sys.exit(1)
with open(path, 'w') as f:
    f.write(content.replace(old, new, 1))
PYEOF
[ $? -ne 0 ] && { LOG "\033[0;31m! ERROR: SecSettingsIntelligence DualDARPolicy fix failed\033[0m"; return 1; }

LOG "- Nuking getHdmVersion() in /system/system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk"
python3 - "$_SSI_DIR/smali_classes2/com/samsung/android/knox/hdm/HdmManager.smali" << 'PYEOF'
import sys, re
path = sys.argv[1]
with open(path) as f:
    content = f.read()
old = re.search(
    r'(\.method public static getHdmVersion\(\)Ljava/lang/String;\n    \.locals \d+\n\n'
    r'    sget-object v0, Lcom/samsung/android/knox/hdm/HdmManager;->TAG:Ljava/lang/String;\n\n'
    r'    const-string v1, "getHdmVersion\(\) on HdmManager\.java"\n\n'
    r'    invoke-static \{v0, v1\}, Landroid/util/Log;->d\(Ljava/lang/String;Ljava/lang/String;\)I\n)'
    r'.*?(\n    return-object v0\n\.end method)',
    content, re.DOTALL
)
if not old:
    print('WARNING: getHdmVersion pattern not found', file=sys.stderr)
    sys.exit(1)
new_body = (old.group(1) +
    '\n    const/4 v0, 0x0' +
    old.group(2))
content = content[:old.start()] + new_body + content[old.end():]
content = re.sub(
    r'(\.method public static getHdmVersion\(\)Ljava/lang/String;\n    )\.locals \d+',
    r'\1.locals 2',
    content, count=1
)
with open(path, 'w') as f:
    f.write(content)
PYEOF
[ $? -ne 0 ] && { LOG "\033[0;31m! ERROR: SecSettingsIntelligence HdmManager fix failed\033[0m"; return 1; }
unset _SSI_DIR

# Nuke Knox DualDAR and HDM version in knoxsdk.jar
DECODE_APK "system" "system/framework/knoxsdk.jar" || return 1
_KNOX_DIR="$APKTOOL_DIR/system/framework/knoxsdk.jar"
LOG "- Nuking getDualDARVersion() in /system/system/framework/knoxsdk.jar"
python3 - "$_KNOX_DIR/smali/com/samsung/android/knox/ddar/DualDARPolicy.smali" << 'PYEOF'
import sys
path = sys.argv[1]
with open(path) as f:
    content = f.read()
old = '    const-string v0, "1.9.0"\n\n    return-object v0\n.end method'
new = '    const/4 v0, 0x0\n\n    return-object v0\n.end method'
if old not in content:
    print('WARNING: knoxsdk DualDARPolicy getDualDARVersion pattern not found', file=sys.stderr)
    sys.exit(1)
with open(path, 'w') as f:
    f.write(content.replace(old, new, 1))
PYEOF
[ $? -ne 0 ] && { LOG "\033[0;31m! ERROR: knoxsdk DualDARPolicy fix failed\033[0m"; return 1; }

LOG "- Nuking getHdmVersion() in /system/system/framework/knoxsdk.jar"
python3 - "$_KNOX_DIR/smali/com/samsung/android/knox/hdm/HdmManager.smali" << 'PYEOF'
import sys, re
path = sys.argv[1]
with open(path) as f:
    content = f.read()
old = re.search(
    r'(\.method public static greylist getHdmVersion\(\)Ljava/lang/String;\n    \.locals \d+\n\n'
    r'    sget-object v0, Lcom/samsung/android/knox/hdm/HdmManager;->TAG:Ljava/lang/String;\n\n'
    r'    const-string v1, "getHdmVersion\(\) on HdmManager\.java"\n\n'
    r'    invoke-static \{v0, v1\}, Landroid/util/Log;->d\(Ljava/lang/String;Ljava/lang/String;\)I\n)'
    r'.*?(\n    return-object v0\n\.end method)',
    content, re.DOTALL
)
if not old:
    print('WARNING: knoxsdk getHdmVersion pattern not found', file=sys.stderr)
    sys.exit(1)
new_body = (old.group(1) +
    '\n    const/4 v0, 0x0' +
    old.group(2))
content = content[:old.start()] + new_body + content[old.end():]
content = re.sub(
    r'(\.method public static greylist getHdmVersion\(\)Ljava/lang/String;\n    )\.locals \d+',
    r'\1.locals 2',
    content, count=1
)
with open(path, 'w') as f:
    f.write(content)
PYEOF
[ $? -ne 0 ] && { LOG "\033[0;31m! ERROR: knoxsdk HdmManager fix failed\033[0m"; return 1; }
unset _KNOX_DIR

# Nuke Knox DualDAR and HDM version in StorageManager
DECODE_APK "system_ext" "priv-app/StorageManager/StorageManager.apk" || return 1
_SM_DIR="$APKTOOL_DIR/system_ext/priv-app/StorageManager/StorageManager.apk"
LOG "- Nuking getDualDARVersion() in /system_ext/priv-app/StorageManager/StorageManager.apk"
python3 - "$_SM_DIR/smali/com/samsung/android/knox/ddar/DualDARPolicy.smali" << 'PYEOF'
import sys
path = sys.argv[1]
with open(path) as f:
    content = f.read()
old = '    const-string v0, "1.9.0"\n\n    return-object v0\n.end method'
new = '    const/4 v0, 0x0\n\n    return-object v0\n.end method'
if old not in content:
    print('WARNING: StorageManager DualDARPolicy getDualDARVersion pattern not found', file=sys.stderr)
    sys.exit(1)
with open(path, 'w') as f:
    f.write(content.replace(old, new, 1))
PYEOF
[ $? -ne 0 ] && { LOG "\033[0;31m! ERROR: StorageManager DualDARPolicy fix failed\033[0m"; return 1; }

LOG "- Nuking getHdmVersion() in /system_ext/priv-app/StorageManager/StorageManager.apk"
python3 - "$_SM_DIR/smali/com/samsung/android/knox/hdm/HdmManager.smali" << 'PYEOF'
import sys, re
path = sys.argv[1]
with open(path) as f:
    content = f.read()
old = re.search(
    r'(\.method public static getHdmVersion\(\)Ljava/lang/String;\n    \.locals \d+\n\n'
    r'    sget-object v0, Lcom/samsung/android/knox/hdm/HdmManager;->TAG:Ljava/lang/String;\n\n'
    r'    const-string v1, "getHdmVersion\(\) on HdmManager\.java"\n\n'
    r'    invoke-static \{v0, v1\}, Landroid/util/Log;->d\(Ljava/lang/String;Ljava/lang/String;\)I\n)'
    r'.*?(\n    return-object v0\n\.end method)',
    content, re.DOTALL
)
if not old:
    print('WARNING: StorageManager getHdmVersion pattern not found', file=sys.stderr)
    sys.exit(1)
new_body = (old.group(1) +
    '\n    const/4 v0, 0x0' +
    old.group(2))
content = content[:old.start()] + new_body + content[old.end():]
content = re.sub(
    r'(\.method public static getHdmVersion\(\)Ljava/lang/String;\n    )\.locals \d+',
    r'\1.locals 2',
    content, count=1
)
with open(path, 'w') as f:
    f.write(content)
PYEOF
[ $? -ne 0 ] && { LOG "\033[0;31m! ERROR: StorageManager HdmManager fix failed\033[0m"; return 1; }
unset _SM_DIR

# KnoxGuard
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxGuard"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.kgclient.xml"

# DualDAR
DELETE_FROM_WORK_DIR "system" "system/bin/dualdard"
DELETE_FROM_WORK_DIR "system" "system/etc/init/dualdard.rc"
# DELETE_FROM_WORK_DIR "system" "system/lib64/libdualdar.so"
# DELETE_FROM_WORK_DIR "system" "system/lib64/aidl_comm_ddar_client.so"
# DELETE_FROM_WORK_DIR "system" "system/lib64/vendor.samsung.hardware.tlc.ddar-V1-ndk.so"

# Blockchain
DELETE_FROM_WORK_DIR "system" "system/app/BlockchainBasicKit"
DELETE_FROM_WORK_DIR "system" "system/framework/service-samsung-blockchain.jar"
DELETE_FROM_WORK_DIR "system" "system/etc/sysconfig/preinstalled-packages-com.samsung.android.coldwalletservice.xml"
# DELETE_FROM_WORK_DIR "system" "system/lib64/libtlc_blockchain_comm.so"
# DELETE_FROM_WORK_DIR "system" "system/lib64/libtlc_blockchain_keystore.so"
# DELETE_FROM_WORK_DIR "system" "system/lib64/libtlc_blockchain_direct_comm.so"
# DELETE_FROM_WORK_DIR "system" "system/lib64/vendor.samsung.hardware.tlc.blockchain@1.0.so"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_BLOCKCHAIN_SERVICE" --delete

# Payment
# DELETE_FROM_WORK_DIR "system" "system/lib64/libtlc_payment_direct_comm.so"
# DELETE_FROM_WORK_DIR "system" "system/lib64/libtlc_payment_spay.so"
# DELETE_FROM_WORK_DIR "system" "system/lib64/libtlc_payment_comm.so"
# DELETE_FROM_WORK_DIR "system" "system/lib64/vendor.samsung.hardware.tlc.payment@1.0.so"

# MPOS
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.mpos.xml"
# DELETE_FROM_WORK_DIR "system" "system/lib64/libhidl_comm_mpos_tui_client.so"
# DELETE_FROM_WORK_DIR "system" "system/lib64/vendor.samsung.hardware.mpos-V1-ndk.so"
# DELETE_FROM_WORK_DIR "system" "system/lib64/vendor.samsung.hardware.tlc.mpos_tui@1.0.so"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxMposAgent"

# eSE COS
DELETE_FROM_WORK_DIR "system" "system/bin/sem_daemon"
DELETE_FROM_WORK_DIR "system" "system/etc/init/sem_early.rc"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.sem.factoryapp.xml"
DELETE_FROM_WORK_DIR "system" "system/lib64/libsec_sem.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libsec_semAidl.so"
# DELETE_FROM_WORK_DIR "system" "system/lib64/libsec_semRil.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libsec_semTlc.so"
# DELETE_FROM_WORK_DIR "system" "system/lib64/libspictrl.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/vendor.samsung.hardware.security.sem-V1-ndk.so"
DELETE_FROM_WORK_DIR "system" "system/priv-app/SEMFactoryApp"

# Weaver
# DELETE_FROM_WORK_DIR "system" "system/lib64/libhermes_cred.so"
# DELETE_FROM_WORK_DIR "system" "system/lib64/android.hardware.weaver-V2-ndk.so"

# HDM
DELETE_FROM_WORK_DIR "system" "system/priv-app/HdmApk"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.hdmapp.xml"

# WSM
DELETE_FROM_WORK_DIR "system" "system/etc/public.libraries-wsm.samsung.txt"
DELETE_FROM_WORK_DIR "system" "system/lib64/libhal.wsm.samsung.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/vendor.samsung.hardware.security.wsm.service-V1-ndk.so"

# Knox ZeroTrust
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.zt.framework.xml"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxZtFramework"

# Knox Matrix
DELETE_FROM_WORK_DIR "system" "system/bin/fabric_crypto"
DELETE_FROM_WORK_DIR "system" "system/etc/init/fabric_crypto.rc"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/FabricCryptoLib.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.kmxservice.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/vintf/manifest/fabric_crypto_manifest.xml"
DELETE_FROM_WORK_DIR "system" "system/framework/FabricCryptoLib.jar"
DELETE_FROM_WORK_DIR "system" "system/lib64/com.samsung.security.fabric.cryptod-V1-cpp.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/vendor.samsung.hardware.security.fkeymaster-V1-cpp.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/vendor.samsung.hardware.security.fkeymaster-V1-ndk.so"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KmxService"
# system_server records every camera, microphone, location... use of user apps for KmxService's "AI privacy" list and
# hands it over every 2 h. With the app gone the insert throws, the 2 h timer is only reset by a successful insert, and
# from then on every further use starts one more failing insert (213 a day on a daily phone). Do not record: the list has
# no other reader. The app-op itself (indicators, privacy dashboard) is noted by AppOpsService before this call.
DECODE_APK "system" "system/framework/framework.jar" || return 1
_KMX_SMALI="$(find "$APKTOOL_DIR/system/framework/framework.jar" -path '*/smali*/com/samsung/android/kmxservice/ai/privacy/PermissionDataController.smali' | head -1)"
LOG "- Not recording app-ops for the removed KmxService"
python3 "$SRC_DIR/unica/mods/deknox/no_kmx_recorder.py" "$_KMX_SMALI" || \
    { LOG "\033[0;31m! ERROR: KmxService app-op recorder fix failed\033[0m"; return 1; }
unset _KMX_SMALI

# Other Knox APKs
DELETE_FROM_WORK_DIR "system" "system/priv-app/KPECore"
# KnoxCore (com.samsung.android.knox.containercore) is kept: it hosts the Secure Folder
# move handlers (rcpcomponents.move.FileOperationsHandler + KnoxContentMgrDbProvider).
# Without it Gallery/My Files "Move to Secure Folder" fails with "Unable to move".
# DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxCore"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxERAgent"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxFrameBufferProvider"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxNetworkFilter"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxNeuralNetworkRuntime"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxPushManager"
DELETE_FROM_WORK_DIR "system" "system/priv-app/KnoxSandbox"
DELETE_FROM_WORK_DIR "system" "system/priv-app/knoxanalyticsagent"
DELETE_FROM_WORK_DIR "system" "system/priv-app/knoxvpnproxyhandler"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.knox.vpn.proxyhandler.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.analytics.uploader.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.app.networkfilter.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.er.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.kfbp.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.knnr.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.kpecore.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.pushmanager.xml"
DELETE_FROM_WORK_DIR "system" "system/etc/permissions/privapp-permissions-com.samsung.android.knox.sandbox.xml"
