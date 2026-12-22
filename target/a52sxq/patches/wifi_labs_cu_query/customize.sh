# Channel-utilization (GET_CU) query: never sent to the supplicant (see module.prop). No new references.
DECODE_APK "system" "system/framework/semwifi-service.jar"
python3 - "$APKTOOL_DIR/system/framework/semwifi-service.jar" << 'PYEOF' || ABORT "Failed to patch SemSupplicantStaIfaceHal channel utilization"
import glob, sys
A = sys.argv[1]
MARK = "# k4 wifi_labs_cu_query"
f = glob.glob(A + "/smali*/com/samsung/android/server/wifi/halclient/SemSupplicantStaIfaceHal.smali")
if len(f) != 1:
    sys.exit(f"Expected one SemSupplicantStaIfaceHal, found {f}")
f = f[0]
s = open(f).read()
original = s
I = "Lcom/samsung/android/server/wifi/halclient/ISemSupplicantStaIfaceHal;"
for sig, call, new in (
    (".method public getChannelUtilization(Ljava/lang/String;)I",
     I + "->getChannelUtilization(Ljava/lang/String;)I",
     "    .locals 0\n\n    " + MARK + "\n    const/4 p0, -0x1\n\n    return p0\n"),
    (".method public getChannelUtilizationExtended(Ljava/lang/String;)Ljava/lang/String;",
     I + "->getChannelUtilizationExtended(Ljava/lang/String;)Ljava/lang/String;",
     "    .locals 0\n\n    " + MARK + "\n    const-string p0, \"-1\"\n\n    return-object p0\n"),
):
    if s.count(sig) != 1:
        sys.exit("Missing or duplicate method: " + sig)
    m0 = s.index(sig)
    m1 = s.index(".end method", m0)
    body = s[m0:m1]
    replacement = sig + "\n" + new
    if body == replacement:
        continue
    if MARK in body or call not in body or "handleNullHal" not in body:
        sys.exit("Unexpected method body: " + sig)
    s = s[:m0] + replacement + s[m1:]
if s == original:
    print("  - SemSupplicantStaIfaceHal already patched")
    sys.exit(0)
open(f, "w").write(s)
print("  - SemSupplicantStaIfaceHal.getChannelUtilization*: return not-available without a supplicant request")
PYEOF
