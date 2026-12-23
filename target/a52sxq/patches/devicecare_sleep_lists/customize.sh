# See module.prop. Device Care (com.samsung.android.lool) builds every sleeping-app Add list in jc/e.c(II) from the FAS
# cache that jc/e.e() loads from SemAppRestrictionManager.getAllList(); every add goes through ed/z.c(...).
# smali/com/samsung/android/sm/battery/ui/setting/*.smali is generated from src/com/samsung/android/sm/battery/ui/setting/RestrictListFilter.java by src/build.sh
# (javac + d8 + baksmali; run it with SRC_DIR pointing at a tree that has out/tools/bin/apktool.jar).
# ed/z.c() runs on Device Care's UI thread for the Add/Done buttons and the app battery switch, so RestrictListFilter.enter()
# moves the allowlist/MARs wait to a background thread there and re-enters c() on the UI thread with the prepared list
# (enter() returns null = the stock body returns at once). Off the UI thread (ExternalBatteryProvider) it prepares inline.
DEVICECARE="system/priv-app/SmartManager_v5/SmartManager_v5.apk"
DECODE_APK "system" "$DEVICECARE" || ABORT "Failed to decode $DEVICECARE"
LOG "- Listing every restrictable app in the sleeping-app Add lists"
DST="$APKTOOL_DIR/system/${DEVICECARE//system\//}/smali/com/samsung/android/sm/battery/ui/setting"
mkdir -p "$DST"
for sleep_class in "$SRC_DIR/target/a52sxq/patches/devicecare_sleep_lists/smali/com/samsung/android/sm/battery/ui/setting/"*.smali; do
    sleep_dst="$DST/${sleep_class##*/}"
    [ ! -e "$sleep_dst" ] || grep -Fxq '.source "RestrictListFilter.java"' "$sleep_dst" \
        || ABORT "Unexpected Device Care class at $sleep_dst"
    cp -f "$sleep_class" "$sleep_dst" || ABORT "Cannot install $sleep_dst"
done
unset sleep_class sleep_dst
JC="$(find "$APKTOOL_DIR/system/${DEVICECARE//system\//}" -path "*/smali*/jc/e.smali" -type f)"
[ "$JC" ] && [ "$(wc -l <<< "$JC")" -eq 1 ] || ABORT "jc/e.smali not found"
# (already-patched checks keep the patch re-runnable on the same decode)
grep -q -F 'Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->canList(' "$JC" || SMALI_PATCH "system" "$DEVICECARE" \
    "smali/jc/e.smali" "replace" \
    'c(II)Ljava/util/ArrayList;' \
    'invoke-virtual {v2, p1, v5, v7}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->canRestrict(ILjava/lang/String;I)Z' \
    'invoke-static {v2, p1, v5, v7}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->canList(Lcom/samsung/android/sdhms/SemAppRestrictionManager;ILjava/lang/String;I)Z' \
    || ABORT "Failed to patch the Add list filter"
grep -q -F 'Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->getAllList(' "$JC" || SMALI_PATCH "system" "$DEVICECARE" \
    "smali/jc/e.smali" "replace" \
    'e()V' \
    'invoke-virtual {v0}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->getAllList()Ljava/util/List;' \
    'invoke-static {v0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->getAllList(Lcom/samsung/android/sdhms/SemAppRestrictionManager;)Ljava/util/List;' \
    || ABORT "Failed to patch the FAS cache loader"
python3 - "$APKTOOL_DIR/system/${DEVICECARE//system\//}" << 'PYEOF' || ABORT "Failed to hook the sleeping-app add handler"
import glob, sys
root = sys.argv[1]
# The helper reads kc.d.a (package) and kc.d.c (uid) directly, like Device Care's own code does.
d = glob.glob(root + "/smali*/kc/d.smali")
assert len(d) == 1, "kc/d.smali: %d" % len(d)
ds = open(d[0]).read()
assert ".field public a:Ljava/lang/String;" in ds and ".field public c:I" in ds, "kc.d fields changed"
f = glob.glob(root + "/smali*/ed/z.smali")
assert len(f) == 1, "ed/z.smali: %d" % len(f)
s = open(f[0]).read()
SIG = ".method public final c(Landroid/content/Context;Ljava/util/List;IZLjava/lang/String;)V\n"
HOOK = ("    invoke-static/range {p0 .. p5}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->enter("
        "Led/z;Landroid/content/Context;Ljava/util/List;IZLjava/lang/String;)Ljava/util/List;\n\n"
        "    move-result-object p2\n\n"
        "    if-nez p2, :sec_ext_restrict\n\n"
        "    return-void\n\n"
        "    :sec_ext_restrict\n")
assert s.count(SIG) == 1, "ed/z.c: %d" % s.count(SIG)
start = s.index(SIG)
end = s.index(".end method", start)
body = s[start:end]
UPDATE = ("    invoke-virtual {v9, v4, v0}, Lcom/samsung/android/sm/common/utils/AppRestrictUtil;->updateRestrictionInfo("
          "Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;Ljava/util/List;)Z\n")
FINISH = ("    move-result v6\n\n"
          "    move-object/from16 v0, p2\n\n"
          "    invoke-static {v0, v9, v6, v2}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->finish("
          "Ljava/util/List;Lcom/samsung/android/sdhms/SemAppRestrictionManager;ZLjava/lang/String;)Ljava/util/List;\n\n"
          "    move-result-object p2\n")
TAIL = "\n    :cond_b\n    new-instance v0, Ljava/util/ArrayList;"
assert body.count(UPDATE) == 1 and body.count(TAIL) == 1, "stock batch update changed"
if body.count(HOOK) == 1 and UPDATE + FINISH + TAIL in body:
    print("ed/z.c: already hooked"); sys.exit(0)
assert UPDATE + TAIL in body and ".locals 16\n" in body, "unexpected ed/z.c layout"
body = body.replace(HOOK, "", 1)
assert "RestrictListFilter;" not in body, "unexpected hook"
body = body.replace(UPDATE, UPDATE + FINISH)
lines = body.split("\n")
assert lines[1].strip().startswith(".locals"), "ed/z.c: no .locals line"
# the hook clobbers no local; the stock body starts by reading p3/p4/p5 and then p2.isEmpty()
assert lines[3] == "    move/from16 v0, p3", "ed/z.c: first instruction changed: %r" % lines[3]
# insert right after ".locals N" and its blank line, before the first instruction
body = "\n".join(lines[:2]) + "\n\n" + HOOK + "\n".join(lines[2:]).lstrip("\n")
s = s[:start] + body + s[end:]
open(f[0], "w").write(s)
PYEOF
unset DEVICECARE DST JC

# Apps Samsung protects from deep sleep (mars_list adjust restriction 21 and the server's exception list): the longer Add
# lists ask canRestrictWithReason, which answers 0 for them. The refusal and the one-time release of apps added that way
# belong to MARs (services.jar, src/services/).
SERVICES="system/framework/services.jar"
DECODE_APK "system" "$SERVICES" || ABORT "Failed to decode $SERVICES"
LOG "- MARs: protected apps cannot be deep slept by hand"
python3 - "$APKTOOL_DIR/system/framework/services.jar" "$SRC_DIR/target/a52sxq/patches/devicecare_sleep_lists/smali-services" << 'PYSERVICES' || ABORT "Failed to apply the deep sleep guard"
import glob, os, re, shutil, sys
root, helpers = sys.argv[1:]
G = "Lcom/android/server/am/K4DeepSleepGuard;"

def one(cls):
    hits = glob.glob(root + "/smali*/" + cls + ".smali")
    assert len(hits) == 1, "%s: %d" % (cls, len(hits))
    return hits[0]

# every services.jar member the guard links to must be there, public, with this descriptor
helper = os.path.join(helpers, "com/android/server/am/K4DeepSleepGuard.smali")
text = open(helper).read()
refs = set(re.findall(r"L(com/android/server/[\w/$]+);->([\w$]+)(:\S+|\(\S*)", text))
assert len(refs) >= 10, "guard references: %d" % len(refs)
for cls, name, desc in refs:
    if cls.endswith("/K4DeepSleepGuard"):
        continue
    kind = "method" if desc.startswith("(") else "field"
    found = re.search(r"^\.%s public [\w -]*?%s%s($| )" % (kind, re.escape(name), re.escape(desc)), open(one(cls)).read(), re.M)
    assert found, "%s;->%s%s is gone or not public" % (cls, name, desc)

def method(path, sig):
    s = open(path).read()
    heads = re.findall(r"^\.method [^\n]*\b%s$" % re.escape(sig), s, re.M)
    assert len(heads) == 1, "%s: %d" % (sig, len(heads))
    start = s.index(heads[0] + "\n")
    end = s.index(".end method", start)
    body = s[start:end]
    return s, start, end, body

def at_top(path, sig, locals_, hook):
    s, start, end, body = method(path, sig)
    head = "%s\n    .locals %d\n\n" % (body.split("\n", 1)[0], locals_)
    assert body.startswith(head), sig + ": unexpected layout"
    if body.startswith(head + hook):
        return
    assert "K4DeepSleepGuard" not in body, sig + ": unexpected hook"
    open(path, "w").write(s[:start] + head + hook + "\n" + body[len(head):] + s[end:])

at_top(one("com/android/server/am/ActivityManagerService"), "canRestrictWithReason(ILjava/lang/String;I)J", 10,
       "    invoke-static {p1, p2, p3}, " + G + "->reason(ILjava/lang/String;I)J\n\n"
       "    move-result-wide v0\n\n"
       "    const-wide/16 v2, 0x0\n\n"
       "    cmp-long p0, v0, v2\n\n"
       "    if-eqz p0, :k4_stock\n\n"
       "    return-wide v0\n\n"
       "    :k4_stock\n")
at_top(one("com/android/server/am/MARsPolicyManager"), "disablePackageList(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;", 13,
       "    invoke-static {p1, p2}, " + G + "->allowed(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;\n\n"
       "    move-result-object p2\n")

# Every write of the doze allowlist voids "Device Care owes this app Unrestricted back".
idle = one("com/android/server/DeviceIdleController")
for sig, locals_, arg in (("removePowerSaveWhitelistAppInternal(Ljava/lang/String;ILcom/android/server/DeviceIdleController$TargetPkg;)Z", 8, "Ljava/lang/String;"),
                          ("addPowerSaveWhitelistAppsInternal(Ljava/util/List;ILcom/android/server/DeviceIdleController$TargetPkg;)I", 13, "Ljava/util/List;")):
    at_top(idle, sig, locals_,
           "    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;\n\n"
           "    move-result-object v0\n\n"
           "    invoke-static {v0, p1}, " + G + "->forgetUnrestricted(Landroid/content/Context;" + arg + ")V\n")

s, start, end, body = method(one("com/android/server/am/mars/MARsUtils"), "updateMARsTargetPackages(Ljava/util/ArrayList;)V")
assert len(re.findall(r"^    return-void$", body, re.M)) == 1, "updateMARsTargetPackages: not one return"
FREE = "    invoke-static {}, " + G + "->freeOnce()V\n\n    return-void\n"
if FREE not in body:
    assert "K4DeepSleepGuard" not in body, "updateMARsTargetPackages: unexpected hook"
    body = body.replace("\n    return-void\n", "\n" + FREE)
open(one("com/android/server/am/mars/MARsUtils"), "w").write(s[:start] + body + s[end:])

# The server's exception list arrives after the boot load: release again when it has (success path only).
path = one("com/android/server/am/mars/database/scpm/deepsleep/ScpmPolicyForDeepSleep")
s, start, end, body = method(path, "setSCPMPolicy(Landroid/os/ParcelFileDescriptor;)V")
assert len(re.findall(r"^    return-void$", body, re.M)) == 2, "setSCPMPolicy: not two returns"
if FREE not in body:
    assert "K4DeepSleepGuard" not in body, "setSCPMPolicy: unexpected hook"
    body = body.replace("\n    return-void\n", "\n" + FREE, 1)
    open(path, "w").write(s[:start] + body + s[end:])

# the guard goes into the last dex (classes.dex has no room to spare)
dirs = sorted((d for d in glob.glob(root + "/smali_classes*") if os.path.isdir(d)),
              key=lambda d: int(os.path.basename(d)[len("smali_classes"):]))
dst = os.path.join(dirs[-1] if dirs else root + "/smali", "com/android/server/am")
os.makedirs(dst, exist_ok=True)
shutil.copyfile(helper, os.path.join(dst, "K4DeepSleepGuard.smali"))
PYSERVICES
unset SERVICES
