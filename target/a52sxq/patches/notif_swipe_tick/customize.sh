# See module.prop.
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk" || ABORT "notif_swipe_tick: failed to decode SystemUI.apk"
LOG "- Notification swipe: a tap where the motor has no TICK primitive"
python3 - "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk" << 'PYEOF' || ABORT "notif_swipe_tick: smali patch failed"
import glob, re, sys
MNG = "com/android/systemui/statusbar/notification/stack/MagneticNotificationRowManagerImpl"
HELPER = "com/android/systemui/statusbar/VibratorHelper"
H = "L" + HELPER + ";"

def load(name):
    hits = glob.glob(sys.argv[1] + "/smali*/" + name + ".smali")
    assert len(hits) == 1, "%s: %d" % (name, len(hits))
    return hits[0], open(hits[0]).read()

_, helper = load(HELPER)
for need in (".method public final hasVibrator()Z", ".method public final isSupportDCMotorHapticFeedback()Z",
             ".method public final vibrateButton()V", ".field public final mVibrator:Landroid/os/Vibrator;"):
    assert len(re.findall("^" + re.escape(need) + "$", helper, re.M)) == 1, "VibratorHelper: " + need

path, s = load(MNG)
m = re.findall(r"^\.method public final playThresholdHaptics\(\)V\n.*?^\.end method$", s, re.M | re.S)
assert len(m) == 1, "playThresholdHaptics: %d" % len(m)
head = ".method public final playThresholdHaptics()V\n    .locals 3\n"
add = f"""
    iget-object v0, p0, L{MNG};->vibratorHelper:{H}

    invoke-virtual {{v0}}, {H}->hasVibrator()Z

    move-result v1

    if-eqz v1, :cond_k4_primitive

    invoke-virtual {{v0}}, {H}->isSupportDCMotorHapticFeedback()Z

    move-result v1

    if-eqz v1, :cond_k4_primitive

    const/4 v1, 0x7

    filled-new-array {{v1}}, [I

    move-result-object v1

    iget-object v2, v0, {H}->mVibrator:Landroid/os/Vibrator;

    invoke-virtual {{v2, v1}}, Landroid/os/Vibrator;->areAllPrimitivesSupported([I)Z

    move-result v1

    if-nez v1, :cond_k4_primitive

    invoke-virtual {{v0}}, {H}->vibrateButton()V

    return-void

    :cond_k4_primitive
"""
if m[0].startswith(head + add):
    print("  - playThresholdHaptics already patched")
    sys.exit(0)
code = [l.strip() for l in m[0].split("\n") if l.strip() and not l.strip().startswith(".line")]
C = "Landroid/os/VibrationEffect$Composition;"
assert code == [
    ".method public final playThresholdHaptics()V", ".locals 3",
    "invoke-static {}, Landroid/os/VibrationEffect;->startComposition()" + C, "move-result-object v0",
    "const/4 v1, 0x7", "const/high16 v2, 0x3f800000    # 1.0f",
    "invoke-virtual {v0, v1, v2}, " + C + "->addPrimitive(IF)" + C, "move-result-object v0",
    "invoke-virtual {v0}, " + C + "->compose()Landroid/os/VibrationEffect;", "move-result-object v0",
    "iget-object p0, p0, L" + MNG + ";->vibratorHelper:" + H,
    "invoke-virtual {p0, v0}, " + H + "->vibrate(Landroid/os/VibrationEffect;)V", "return-void", ".end method",
], "playThresholdHaptics changed: " + "\n".join(code)
assert m[0].startswith(head) and s.count(m[0]) == 1
open(path, "w").write(s.replace(m[0], head + add + m[0][len(head):]))
print("  - playThresholdHaptics: tap on a DC motor without the primitive")
PYEOF
