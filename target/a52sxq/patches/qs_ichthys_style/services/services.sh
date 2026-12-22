# Auto-brightness minimum floor in system_server (services.jar), sourced at the end of qs_ichthys_style/customize.sh.
# Helper: services/K4AutoBrightnessFloor.smali, generated from services/src by services/build.sh (host test of the
# maths: services/src/test/run.sh).
#
# == FLOOR ==
# IchthysOS semantics (frameworks/base AutomaticBrightnessController): Settings.System, per user,
# auto_brightness_min_floor_enabled (int 0/1) and auto_brightness_min_floor (float, LINEAR brightness 0..1, the space
# of mScreenAutoBrightness). When enabled and > 0, the automatic brightness never goes below the floor; the floor is
# itself bounded by the current range (HBM min .. getCurrentBrightnessMax, so thermal/HBM limits still win). Auto path
# only: manual brightness never passes through updateAutoBrightness. Inert until the keys are set, so it ships always.
# Seam: Samsung's AutomaticBrightnessController.updateAutoBrightness(Z) is the single place the applied auto value
# (mScreenAutoBrightness) is computed: getBrightness(pkg, lux, category) -> MathUtils.constrain(value, HBM min, max)
# -> v2, which is stored, logged and sent to DisplayPowerController. Right after that constrain the patch adds
#     invoke-static {p0, v1, v2}, K4AutoBrightnessFloor;->apply(ABC, BrightnessRangeController, F)F ; move-result v2
# (v1 holds the BrightnessRangeController there and is read again as such right after; v2 is the new value). apply()
# returns the value unchanged on any Throwable. The helper registers one ContentObserver per controller instance
# (DisplayPowerController rebuilds it) on the first apply, both keys, USER_ALL; a change re-reads the active user on the
# controller's mHandler and calls updateAutoBrightness(true) so it applies at once (only while the light sensor is on).
# The whole anchor (range-controller load .. constrain .. move-result v2) is matched as one block inside that method
# and must occur exactly once; every member the helper links against is checked here. Any mismatch ABORTs the build.
# == /FLOOR ==
SERVICES="system/framework/services.jar"
DECODE_APK "system" "$SERVICES" || ABORT "Failed to decode $SERVICES"
LOG "- Auto-brightness minimum floor (Settings.System auto_brightness_min_floor[_enabled]) in AutomaticBrightnessController"
python3 - "$APKTOOL_DIR/system/${SERVICES//system\//}" "$SRC_DIR/target/a52sxq/patches/qs_ichthys_style/services/K4AutoBrightnessFloor.smali" << 'PYEOF' || ABORT "Failed to add the auto-brightness minimum floor"
import glob, os, re, shutil, sys
root, helper = sys.argv[1], sys.argv[2]
D = "com/android/server/display/"
ABC = "Lcom/android/server/display/AutomaticBrightnessController;"
BRC = "Lcom/android/server/display/BrightnessRangeController;"
HBMC = "Lcom/android/server/display/HighBrightnessModeController;"

def one(name):
    hits = glob.glob(root + "/smali*/" + D + name + ".smali")
    assert len(hits) == 1, "%s: %d copies" % (name, len(hits))
    return hits[0]

def need(text, line, what):
    assert re.search(r"^" + re.escape(line) + r"$", text, re.M), "%s: %r missing" % (what, line)

abc_path = one("AutomaticBrightnessController")
s = open(abc_path).read()
# Members K4AutoBrightnessFloor links against (src/stubs mirrors exactly these).
need(s, ".field public final mContext:Landroid/content/Context;", "ABC")
need(s, ".field public final mHandler:Lcom/android/server/display/AutomaticBrightnessController$AutomaticBrightnessHandler;", "ABC")
need(s, ".field public mLightSensorEnabled:Z", "ABC")
need(open(one("AutomaticBrightnessController$AutomaticBrightnessHandler")).read(), ".super Landroid/os/Handler;", "ABC handler")
b = open(one("BrightnessRangeController")).read()
need(b, ".field public final mHbmController:" + HBMC, "BrightnessRangeController")
need(b, ".method public final getCurrentBrightnessMax()F", "BrightnessRangeController")
need(open(one("HighBrightnessModeController")).read(), ".field public final mBrightnessMin:F", "HighBrightnessModeController")

sig = ".method public final updateAutoBrightness(Z)V\n"
assert s.count(sig) == 1, "updateAutoBrightness(Z)V: %d" % s.count(sig)
start = s.index(sig)
end = s.index("\n.end method\n", start)
body = s[start:end]
m = re.match(re.escape(sig) + r"    \.locals (\d+)\n", body)
assert m, "updateAutoBrightness: no .locals"
# p0 = v<locals>; invoke-static {p0, v1, v2} (35c) needs every register below v16.
assert int(m.group(1)) <= 15, "updateAutoBrightness: .locals %s, p0 out of 4-bit range" % m.group(1)
anchor = (
    "    iget-object v1, p0, " + ABC + "->mBrightnessRangeController:" + BRC + "\n\n"
    "    iget-object v2, v1, " + BRC + "->mHbmController:" + HBMC + "\n\n"
    "    iget v2, v2, " + HBMC + "->mBrightnessMin:F\n\n"
    "    invoke-virtual {v1}, " + BRC + "->getCurrentBrightnessMax()F\n\n"
    "    move-result v3\n\n"
    "    invoke-static {v0, v2, v3}, Landroid/util/MathUtils;->constrain(FFF)F\n\n"
    "    move-result v2\n\n")
call = ("    invoke-static {p0, v1, v2}, Lcom/android/server/display/K4AutoBrightnessFloor;->apply(" + ABC + BRC + "F)F\n\n"
        "    move-result v2\n\n")
# What follows the anchor: v1 is read again as the range controller (so it still holds it at the call).
after = "    iget v3, p0, " + ABC + "->mScreenAutoBrightness:F\n\n    iget-object v4, v1, " + BRC + "->mHbmController:" + HBMC + "\n"
assert body.count(anchor) == 1, "updateAutoBrightness: constrain anchor found %d times" % body.count(anchor)
i = start + body.index(anchor) + len(anchor)
n = s.count("K4AutoBrightnessFloor;->apply(")
if s[i:].startswith(call):
    assert n == 1, "K4AutoBrightnessFloor.apply referenced %d times" % n
    assert s[i + len(call):].startswith(after), "updateAutoBrightness: unexpected code after the floor call"
    print("  - updateAutoBrightness already floored")
else:
    assert n == 0, "K4AutoBrightnessFloor.apply already referenced elsewhere (%d)" % n
    assert s[i:].startswith(after), "updateAutoBrightness: unexpected code after the constrain anchor"
    s = s[:i] + call + s[i:]
    open(abc_path, "w").write(s)
    print("  - AutomaticBrightnessController.updateAutoBrightness -> K4AutoBrightnessFloor.apply after the range constrain")

# Match the entire register flow: arg1 is the user ID, arg2 is the serial.
handler = one("DisplayPowerController$DisplayControllerHandler")
text = open(handler).read()
sig = ".method public final handleMessage(Landroid/os/Message;)V\n"
assert text.count(sig) == 1, "unexpected DisplayControllerHandler.handleMessage"
start = text.index(sig)
body = text[start:text.index("\n.end method\n", start)]
switch = """    iget v0, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    const-string/jumbo v2, "Switching user newUserId="

    const-string v3, " userSerial="

    const-string v7, " newBrightness="

    invoke-static {v0, p1, v2, v3, v7}, Lcom/android/internal/util/jobs/ArrayUtils$$ExternalSyntheticOutline1;->m(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/server/power/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

"""
assert body.count(switch) == 1, "unexpected display user switch"
i = start + body.index(switch) + len(switch)
call = "    invoke-static {v1, v0}, Lcom/android/server/display/K4AutoBrightnessFloor;->userSwitched(" + ABC + "I)V\n\n"
existing = text[i:].startswith(call)
assert text.count("K4AutoBrightnessFloor;->userSwitched(") == int(existing), "unexpected floor switch call"
assert text[i + (len(call) if existing else 0):].startswith("    const/4 v2, 0x2\n\n    if-eqz v1, "), "unexpected switch tail"
if not existing:
    open(handler, "w").write(text[:i] + call + text[i:])
    print("  - DisplayControllerHandler.handleMessage -> K4AutoBrightnessFloor.userSwitched")

h = open(helper).read()
assert ".method public static userSwitched(" + ABC + "I)V\n" in h, "helper smali: no userSwitched()"
assert "\n.class public final Lcom/android/server/display/K4AutoBrightnessFloor;\n" in h, "helper smali: wrong class"
assert ".method public static apply(" + ABC + BRC + "F)F\n" in h, "helper smali: no apply()"
assert "<clinit>" not in h, "helper smali: has a static initializer"
dirs = sorted((d for d in glob.glob(root + "/smali_classes*") if re.fullmatch(r"smali_classes\d+", os.path.basename(d))),
              key=lambda d: int(os.path.basename(d)[len("smali_classes"):]))
dst = os.path.join(dirs[-1] if dirs else root + "/smali", D)
for old in glob.glob(root + "/smali*/" + D + "K4AutoBrightnessFloor*.smali"):
    os.remove(old)
os.makedirs(dst, exist_ok=True)
shutil.copyfile(helper, os.path.join(dst, "K4AutoBrightnessFloor.smali"))
print("  - K4AutoBrightnessFloor.smali -> %s" % os.path.relpath(dst, root))
PYEOF
unset SERVICES
