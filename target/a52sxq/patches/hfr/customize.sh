# Adaptive motion smoothness is driven by SurfaceFlinger's own scheduler on this port: the One UI 9 (S26 Ultra)
# SurfaceFlinger ignores Samsung's HFR/passive mode hint (SurfaceComposerAIDL::notifyHFRmode only logs
# "VRR/HFR feature is not supported at SF, hfrMode : %d" and returns), so the stock "keep the rate stable at low
# brightness / low lux" protection never reaches the display and every 60 <-> 120 Hz switch is visible on the
# A52s AMOLED as a brightness/gamma flicker. With the old 250 ms idle / 300 ms touch timers SurfaceFlinger switched
# down after every short pause and back up on the next touch or frame, i.e. several times per scroll.
# Touch timer: every touch (PowerManagerService user activity -> SurfaceFlinger::notifyPowerBoost(INTERACTION) ->
# Scheduler::onTouchHint) boosts to the maximum of the primary range and keeps it for the timer length after the
# last touch. Idle timer: once nothing has been drawn for that long the scheduler drops to the policy minimum.
# So the panel switches at most once up per touch session and once down after it, instead of per gesture.
#
# Low-brightness hold: this panel has separate factory gamma per refresh rate, and below the device's own
# low-brightness threshold (RefreshRateConfig BrightnessThreshold low, TARGET_LCD_CONFIG_SEAMLESS_BRT, read by
# RefreshRateController.getBrightnessZone(); calibrator: brightness 1 -> 60 Hz 44% darker and redder, 8 -> 12%
# darker, 30+ equal) every 60 <-> 120 Hz switch is a visible colour flash. While Adaptive is on and the brightness
# the framework drives the panel with (RefreshRateController.mBrightness, manual and auto alike) is in that zone,
# the Adaptive mode vote itself (PRIORITY_REFRESH_RATE_MODE, 14, above every app request) becomes the single rate
# [max, max] and the idle vote stays off. Unknown brightness (-1) or no threshold keeps stock Adaptive.
# Caps win over the hold (Samsung max-rate token, the user's peak_refresh_rate, the low refresh rate token, power
# saving, skin thermal): inside DisplayModeDirector's arbitration the held rate is the highest panel rate every such
# cap allows, so a 60 Hz cap gives a constant 60. A render-rate-only cap leaves the panel at 120. dumpsys still
# shows the stored mode vote as [120,120]; the active mode is what counts.
# When Adaptive drops to 60 Hz is NOT decided by these two timers but by a system_server vote (SecAdaptiveTouchVote,
# below): any frame resets the idle timer, and frames without layer votes would otherwise pick 120 Hz again. That
# delay is user-selectable (Settings > Display > "Adaptive smoothness delay", ADAPTIVE_IDLE_CHOICES_MS, default
# ADAPTIVE_IDLE_DEFAULT_MS = 2 s; 3 s fixed up to 9.3.15, 2 s fixed in 9.3.16) and lives in the system property
# ADAPTIVE_IDLE_PROP: persist.sys.* is system_prop (plat_property_contexts), which system_app (SecSettings) may set
# and system_server reads without a Settings provider call under the PowerManagerService lock.
# The SurfaceFlinger timers are ro.surface_flinger.* props read once when it starts, so they cannot follow the
# setting; they only have to outlast the longest choice: until the vote arrives the touch boost keeps 120 Hz, and
# once the vote has made the primary range single-rate [60, 60] the same touch boost ("rank the primary range
# descending") yields 60 Hz, so an earlier vote cannot bounce back. 500 ms on top of the longest choice keeps the
# timer expiry and the vote from racing when both would otherwise fall on the same instant.
ADAPTIVE_IDLE_PROP="persist.sys.adaptive_idle_ms"
ADAPTIVE_IDLE_CHOICES_MS="1000 1500 2000 2500 3000"
ADAPTIVE_IDLE_DEFAULT_MS=2000
ADAPTIVE_IDLE_MIN_MS="$(tr " " "\n" <<< "$ADAPTIVE_IDLE_CHOICES_MS" | sort -n | head -n 1)"
ADAPTIVE_IDLE_MAX_MS="$(tr " " "\n" <<< "$ADAPTIVE_IDLE_CHOICES_MS" | sort -n | tail -n 1)"
[[ "$ADAPTIVE_IDLE_MIN_MS" =~ ^[1-9][0-9]*$ ]] && [[ "$ADAPTIVE_IDLE_MAX_MS" =~ ^[1-9][0-9]*$ ]] && \
    [ "$ADAPTIVE_IDLE_MIN_MS" -le "$ADAPTIVE_IDLE_DEFAULT_MS" ] && [ "$ADAPTIVE_IDLE_DEFAULT_MS" -le "$ADAPTIVE_IDLE_MAX_MS" ] && \
    grep -q -w "$ADAPTIVE_IDLE_DEFAULT_MS" <<< "$ADAPTIVE_IDLE_CHOICES_MS" || \
    ABORT "hfr: bad Adaptive delay choices \"$ADAPTIVE_IDLE_CHOICES_MS\" (default $ADAPTIVE_IDLE_DEFAULT_MS)"
# https://android.googlesource.com/platform/frameworks/native/+/refs/tags/android-16.0.0_r2/services/surfaceflinger/Scheduler/RefreshRateSelector.h#314
IDLE_TIMER_MS=$((ADAPTIVE_IDLE_MAX_MS + 500))
# https://android.googlesource.com/platform/frameworks/native/+/refs/tags/android-16.0.0_r2/services/surfaceflinger/sysprop/SurfaceFlingerProperties.sysprop#346
TOUCH_TIMER_MS=$((ADAPTIVE_IDLE_MAX_MS + 500))

SET_PROP "vendor" "ro.surface_flinger.use_content_detection_for_refresh_rate" "true"
LOG "- Adding \"ro.surface_flinger.set_idle_timer_ms\" prop with \"$IDLE_TIMER_MS\" in /vendor/default.prop"
EVAL "sed -i \"/use_content_detection/a ro.surface_flinger.set_idle_timer_ms=$IDLE_TIMER_MS\" \"$WORK_DIR/vendor/default.prop\""
LOG "- Adding \"ro.surface_flinger.set_touch_timer_ms\" prop with \"$TOUCH_TIMER_MS\" in /vendor/default.prop"
EVAL "sed -i \"/set_idle_timer_ms/a ro.surface_flinger.set_touch_timer_ms=$TOUCH_TIMER_MS\" \"$WORK_DIR/vendor/default.prop\""
LOG "- Replacing \"ro.surface_flinger.enable_frame_rate_override\" prop with \"true\" in /vendor/default.prop"
EVAL "sed -i \"/enable_frame_rate_override/d\" \"$WORK_DIR/vendor/default.prop\""
EVAL "sed -i \"/persist.sys.usb.config/i ro.surface_flinger.enable_frame_rate_override=true\" \"$WORK_DIR/vendor/default.prop\""

# The source SurfaceFlinger's getKernelIdleTimerController() always answers "Sysprop" for the primary display
# (an LTPO panel whose kernel/panel driver drops the refresh rate on idle by itself), so SurfaceFlinger never runs
# its own idle timer and Adaptive mode sits at the maximum rate whenever no layer votes otherwise. The A52s panel
# has no kernel idle timer: turn that `b.ne` into an unconditional branch so the AOSP path (HIDL composer reports
# no kernel idle timer -> SurfaceFlinger's own set_idle_timer_ms timer) is taken.
# Samsung's addition in SurfaceFlinger::getKernelIdleTimerProperties(PhysicalDisplayId):
#     cmp  x20, x0                      ; displayId == primary display id?
#     b.ne <AOSP path>                  ; <- patched to `b <AOSP path>`
#     adrp/add "SurfaceFlinger", adrp/add "Enabling KernelIdleTimer for main display"; __android_log_print
#     return {KernelIdleTimerController::Sysprop, timeout}
# Located by pattern, not offset (Fold8 F976B: 0x546d08, S25 S931B: 0x5465a0): the only ADRP+ADD reference to the
# log string, then the closest preceding `b.ne` (within 8 instructions, directly after a 64-bit `cmp`) that jumps
# forward past the log call. Anything else aborts.
SF="$WORK_DIR/system/system/bin/surfaceflinger"
[ -f "$SF" ] || ABORT "hfr: ${SF//$WORK_DIR/} not in the work dir (idle timer controller patch)"
if [ -f "$SF" ]; then
    LOG "- Disabling the kernel idle timer controller in /system/bin/surfaceflinger"
    python3 - "$SF" << 'PYEOF' || ABORT "Failed to patch the kernel idle timer controller in surfaceflinger"
import struct, sys
from array import array
p = sys.argv[1]
d = bytearray(open(p, "rb").read())
MSG = b"Enabling KernelIdleTimer for main display"

def segments():
    phoff = struct.unpack_from("<Q", d, 0x20)[0]
    phentsize, phnum = struct.unpack_from("<HH", d, 0x36)
    for i in range(phnum):
        p_type, p_flags, off, va, _, filesz, _, _ = struct.unpack_from("<IIQQQQQQ", d, phoff + i * phentsize)
        if p_type == 1:
            yield p_flags, off, va, filesz

hits, i = [], -1
while True:
    i = d.find(MSG + b"\0", i + 1)
    if i < 0:
        break
    if i == 0 or d[i - 1] == 0:
        hits.append(i)
assert len(hits) == 1, "log string: %d copies" % len(hits)
so = hits[0]
tva = next(so - off + va for _, off, va, fs in segments() if off <= so < off + fs)

refs = []   # (file offset of ADRP, file offset of ADD)
for flags, off, va, fs in segments():
    if not flags & 1:
        continue
    n = fs // 4
    w = array("I", bytes(d[off:off + n * 4]))
    if sys.byteorder != "little":
        w.byteswap()
    for i in range(n):
        x = w[i]
        if x & 0x9F000000 != 0x90000000:
            continue
        rd = x & 31
        imm = ((x >> 29) & 3) | (((x >> 5) & 0x7FFFF) << 2)
        if imm & (1 << 20):
            imm -= 1 << 21
        if ((va + 4 * i) & ~0xFFF) + (imm << 12) != tva & ~0xFFF:
            continue
        for k in range(i + 1, min(n, i + 16)):
            y = w[k]
            if y & 0xFFC00000 == 0x91000000 and (y >> 5) & 31 == rd and (y >> 10) & 0xFFF == tva & 0xFFF:
                refs.append((off + 4 * i, off + 4 * k))
            if y & 0x9F00001F == 0x90000000 | rd:
                break
assert len(refs) == 1, "references to the log string: %d" % len(refs)
adrp = refs[0][0]

W = lambda o: struct.unpack_from("<I", d, o)[0]
site = None
for k in range(1, 9):
    o = adrp - 4 * k
    x = W(o)
    if x & 0xFF00001F == 0x54000001:                                   # b.ne
        rel = ((x >> 5) & 0x7FFFF) << 2
        rel -= (1 << 21) if rel & (1 << 20) else 0
        site, kind = (o, rel), "bne"
        break
    if x & 0xFC000000 == 0x14000000:                                   # b (already patched)
        rel = (x & 0x3FFFFFF) << 2
        rel -= (1 << 28) if rel & (1 << 27) else 0
        site, kind = (o, rel), "b"
        break
assert site, "no b.ne before the log string reference at 0x%x" % adrp
o, rel = site
assert rel > (adrp - o) + 4, "branch at 0x%x does not skip the log/return block" % o
assert W(o - 4) & 0xFF20001F == 0xEB00001F, "no `cmp Xn, Xm` before the branch at 0x%x" % o   # subs xzr, Xn, Xm
if kind == "b":
    print("already patched at 0x%x" % o)
else:
    struct.pack_into("<I", d, o, 0x14000000 | ((rel >> 2) & 0x3FFFFFF))
    open(p, "wb").write(d)
    print("b.ne -> b at 0x%x (target +0x%x)" % (o, rel))
PYEOF
fi

# Motion smoothness modes (Settings.Secure refresh_rate_mode), enforced in system_server by
# RefreshRateController.updateRefreshRateModeLocked() as a PRIORITY_REFRESH_RATE_MODE vote (above app requests):
#   0 Standard -> normal-speed rates [60, 60]: single rate, SurfaceFlinger cannot switch (locked 60 Hz)
#   1 Adaptive -> high-speed rates [60, 120]: SurfaceFlinger picks within it (touch/idle timers above)
#   2 High (REFRESH_RATE_MODE_ALWAYS) -> on seamless panels the source votes [60, 120] exactly like Adaptive;
#     Samsung only offers it on switchable (HFR mode 1) panels, where it means a fixed maximum. Vote
#     [max, max] for it instead, so High is a single-rate 120 Hz policy (Vote.forPolicyRate(120, 120) also
#     disables refresh-rate switching) on the A52s too. That vote is physical only; the 120 fps render floor that
#     makes High "120 always" is placed by SecAdaptiveTouchVote (below) in two other slots, on purpose not in this one.
SERVICES="system/framework/services.jar"
DECODE_APK "system" "$SERVICES" || ABORT "Failed to decode $SERVICES"
LOG "- Making refresh_rate_mode 2 (High) a fixed maximum refresh rate vote in RefreshRateController"
python3 - "$APKTOOL_DIR/system/${SERVICES//system\//}" << 'PYEOF' || ABORT "Failed to patch RefreshRateController"
import glob, re, sys
hits = glob.glob(sys.argv[1] + "/smali*/com/android/server/display/mode/RefreshRateController.smali")
assert len(hits) == 1, "RefreshRateController: %d" % len(hits)
f = hits[0]
s = open(f).read()
if ":cond_sec_ext_rr_always" in s:
    print("  - already patched"); sys.exit(0)
m = re.search(r"^\.method public final updateRefreshRateModeLocked\(Z\)V\n.*?^\.end method\n", s, re.M | re.S)
assert m, "updateRefreshRateModeLocked(Z)V"
body = m.group(0)
# if (mode == 0) normal-speed vote; else if (mode == 1 || mode == 2) high-speed min..max vote; else null
branch = "    const/4 v3, 0x2\n\n    if-eq v0, v3, :cond_3\n"
assert body.count(branch) == 1, "mode 2 branch"
cfg = "Lcom/android/server/display/mode/RefreshRateController;->mConfig:Lcom/samsung/android/hardware/display/RefreshRateConfig;"
hs = re.search(
    r"\n    :cond_3\n    iget-object v0, p0, " + re.escape(cfg) + r"\n\n"
    r"    invoke-virtual \{v0\}, (Lcom/samsung/android/hardware/display/RefreshRateConfig;->getHighSpeedRefreshRates\(\)L[^;]+;)\n\n"
    r"    move-result-object v0\n\n"
    r"    invoke-virtual \{v0\}, (L[^;]+;)->min\(\)I\n"
    r".*?"
    r"    invoke-static \{v0, v3\}, (Lcom/android/server/display/mode/Vote;->forPolicyRate\(FF\)Lcom/android/server/display/mode/Vote;)\n\n"
    r"    move-result-object v0\n\n"
    r"    goto :goto_3\n", body, re.S)
assert hs and body.count("\n    :cond_3\n") == 1, "high-speed vote block"
always = """
    :cond_sec_ext_rr_always
    iget-object v0, p0, %s

    invoke-virtual {v0}, %s

    move-result-object v0

    invoke-virtual {v0}, %s->max()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0, v0}, %s

    move-result-object v0

    goto :goto_3
""" % (cfg, hs.group(1), hs.group(2), hs.group(3))
new = body[:hs.end()] + always + body[hs.end():]
new = new.replace(branch, "    const/4 v3, 0x2\n\n    if-eq v0, v3, :cond_sec_ext_rr_always\n")
open(f, "w").write(s[:m.start()] + new + s[m.end():])
print("  - refresh_rate_mode 2 -> forPolicyRate(max, max)")
PYEOF

# Adaptive = 120 Hz while touched, 60 Hz from the chosen delay (1-3 s, default 2 s) after the last touch, decided
# in system_server.
# SurfaceFlinger alone cannot do this: every client transaction resets its idle timer, and a frame whose layers
# carry no usable vote lands in RefreshRateSelector's "No layers with votes" branch, which ranks the primary
# range descending, i.e. picks 120 Hz. On this non-VRR panel the View toolkit's frame-rate categories are
# dropped (frame_rate_category_mrr is off), so ordinary UI frames - here a single status bar frame every few
# seconds while idle on the home screen, "VRI-StatusBar ... voted NoVote" -> "No layers with votes - choose 120.00 Hz"
# right after each "Idle - choose 60.00 Hz" - push the panel back to 120 Hz, a visible 60 <-> 120 Hz flicker.
# Fix it in DisplayModeDirector instead: SecAdaptiveTouchVote votes the minimum high-speed rate [60, 60] at
# PRIORITY_FIXED_REFRESH_RATE (8) that delay after the last user-activity power boost, and removes the vote on the next
# boost. The boost is the one PowerManagerService.userActivityNoUpdateLocked() already sends for touches
# (nativeSetPowerBoost(INTERACTION) -> SurfaceFlinger::notifyPowerBoost -> the touch timer above), so both
# sides see the same touches. While the vote stands the primary range is single-rate 60 Hz, so the same
# "No layers with votes" ranking now yields 60 Hz, and since priority 8 is below the app-request cutoff (9) the
# app-request range stays [60, 120], so a focused layer with an explicit setFrameRate() vote (a game asking for
# 120 Hz) still gets it. On touch the vote goes away, SurfaceFlinger re-ranks with its touch signal and switches
# to 120 Hz; it holds there until the delay after the last touch has passed. The delay is read from
# ADAPTIVE_IDLE_PROP on every boost (a lock-free property lookup; no Settings provider call under the
# PowerManagerService lock), clamped to the shortest/longest choice, so a new value applies from the next touch
# without a reboot; unset or unparsable means the default. High/Standard (and any higher vote: tokens, UDFPS,
# thermal, power saving) override or clear it. RefreshRateController.updateRefreshRateModeLocked() arms the vote
# for refresh_rate_mode 1 only. In refresh_rate_mode 2 the slot holds a render rate floor instead, and the same
# floor is also placed where it binds the app-request range (see the class comment): the High mode vote fixes the
# panel at 120 Hz but leaves the render range [0, 120], which let SurfaceFlinger compose the whole screen at a
# playing video's 30 fps in High while Adaptive stayed at 60. Standard (refresh_rate_mode 0) gets the same floor at
# the normal-speed maximum (60 fps): its mode vote fixes the panel at 60 Hz with render range [0, 60], and YouTube's
# video SurfaceView (setFrameRate 30, ExactOrMultiple) made SurfaceFlinger render the whole screen - player UI and
# a scrolled comment list included - at 30 fps for as long as a video played (tester dump, 9.3.119: renderRate 30,
# 2 h of 30 Hz in one day). The panel already runs at 60 Hz in Standard, so the floor only stops the render rate
# from going below it.
LOG "- Holding Adaptive at 60 Hz from $ADAPTIVE_IDLE_MIN_MS-$ADAPTIVE_IDLE_MAX_MS ms (default $ADAPTIVE_IDLE_DEFAULT_MS, $ADAPTIVE_IDLE_PROP) after the last touch (SecAdaptiveTouchVote)"
python3 - "$APKTOOL_DIR/system/${SERVICES//system\//}" "$ADAPTIVE_IDLE_PROP" "$ADAPTIVE_IDLE_MIN_MS" "$ADAPTIVE_IDLE_DEFAULT_MS" \
    "$ADAPTIVE_IDLE_MAX_MS" << 'PYEOF' || ABORT "Failed to add the Adaptive touch vote"
import glob, os, re, sys
root = sys.argv[1]
IDLE_PROP = sys.argv[2]
IDLE_MIN, IDLE_DEFAULT, IDLE_MAX = (int(a) for a in sys.argv[3:6])
assert re.fullmatch(r"persist\.sys\.[a-z0-9_.]+", IDLE_PROP) and len(IDLE_PROP) < 92, IDLE_PROP
assert 0 < IDLE_MIN <= IDLE_DEFAULT <= IDLE_MAX <= 0x7fff, (IDLE_MIN, IDLE_DEFAULT, IDLE_MAX)

def one(rel):
    hits = glob.glob(root + "/smali*/" + rel)
    assert len(hits) == 1, "%s: %d" % (rel, len(hits))
    return hits[0]

rrc = one("com/android/server/display/mode/RefreshRateController.smali")
pms = one("com/android/server/power/PowerManagerService.smali")
if glob.glob(root + "/smali*/com/android/server/display/mode/SecAdaptiveTouchVote.smali"):
    print("  - already patched"); sys.exit(0)

RRC = "Lcom/android/server/display/mode/RefreshRateController;"
CFG = "Lcom/samsung/android/hardware/display/RefreshRateConfig;"
K4 = "Lcom/android/server/display/mode/SecAdaptiveTouchVote;"
s = open(rrc).read()
for need in (".field public static mHandler:Lcom/android/server/display/DisplayManagerService$DisplayManagerHandler;",
             ".field public static mVotesStorage:Lcom/android/server/display/mode/VotesStorage;",
             ".field public final mConfig:" + CFG,
             ".field public final mIsExtraBuiltinScreen:Z"):
    assert need in s, need
hs = re.search(r"invoke-virtual \{v\d+\}, (" + re.escape(CFG) + r"->getHighSpeedRefreshRates\(\)L[^;]+;)\n\n"
               r"    move-result-object v\d+\n\n"
               r"    invoke-virtual \{v\d+\}, (L[^;]+;)->min\(\)I", s)
assert hs, "getHighSpeedRefreshRates().min()"
# Standard's render floor: the normal-speed maximum, read the same way RefreshRateController.getNormalSpeedVote() does
ns = hs.group(1).replace("->getHighSpeedRefreshRates()", "->getNormalSpeedRefreshRates()")
assert s.count("invoke-virtual {v0}, " + ns + "\n") >= 1, "getNormalSpeedRefreshRates()"

# The vote slots SecAdaptiveTouchVote writes, by number: they must still be these priorities, 9 must still be the
# app-request cutoff DisplayModeDirector uses, a display's own vote must still replace a global one of the same
# priority (VotesStorage.getVotes), and Samsung must still write a global priority-9 vote on discrete-VRR panels only
mode = os.path.dirname(rrc)
v = open(mode + "/Vote.smali").read()
names = dict(re.findall(r":(pswitch_\w+)\n\s+const-string(?:/jumbo)? p0, \"(PRIORITY_\w+)\"", v))
sw = re.search(r"^\.method public static priorityToString\(I\)Ljava/lang/String;\n.*?\.packed-switch (0x[0-9a-f]+)\n(.*?)\.end packed-switch", v, re.M | re.S)
assert sw, "Vote.priorityToString"
prio = {names.get(l): int(sw.group(1), 16) + i for i, l in enumerate(re.findall(r":(pswitch_\w+)", sw.group(2)))}
assert (prio.get("PRIORITY_FIXED_REFRESH_RATE"), prio.get("PRIORITY_APP_REQUEST_RENDER_FRAME_RATE_RANGE"),
        prio.get("PRIORITY_REFRESH_RATE_MODE")) == (8, 9, 14), prio
assert "Lcom/samsung/android/rune/CoreRune;->FW_VRR_DISCRETE:Z" in v, "CoreRune.FW_VRR_DISCRETE"
dmd = open(mode + "/DisplayModeDirector.smali").read()
specs = re.search(r"^\.method public final getDesiredDisplayModeSpecs\(I\)L[^\n]*\n.*?^\.end method\n", dmd, re.M | re.S)
assert specs and re.search(r"    const/16 (v\d+), 0x9\n.*?"
                           r"    invoke-virtual \{v\d+, \1, v\d+, v\d+\}, Lcom/android/server/display/mode/VoteSummary;->applyVotes\(IILandroid/util/SparseArray;\)V\n\n"
                           r"    invoke-virtual \{v\d+, v\d+\}, Lcom/android/server/display/mode/VoteSummary;->limitRefreshRanges\(",
                           specs.group(0), re.S), "app-request summary no longer starts at priority 9"
gv = re.search(r"^\.method public final getVotes\(I\)Landroid/util/SparseArray;\n.*?^\.end method\n", open(mode + "/VotesStorage.smali").read(), re.M | re.S)
assert gv and re.search(r"->contains\(I\)Z\n\n    move-result (v\d+)\n\n    if-nez \1, ", gv.group(0)), "VotesStorage.getVotes merge"
users9 = sorted(os.path.basename(f) for f in glob.glob(mode + "/*.smali") if re.search(r"^    const/16 [vp]\d+, 0x9$", open(f).read(), re.M))
assert users9 == ["DisplayModeDirector$AppRequestObserver.smali", "DisplayModeDirector.smali",
                  "RefreshRateController$RefreshRateMinLimitToken.smali"], users9
assert re.search(r"sget-boolean (v\d+), Lcom/samsung/android/rune/CoreRune;->FW_VRR_DISCRETE:Z\n\n    if-eqz \1, :cond_\w+\n\n"
                 r"    sget-object v\d+, [^\n]*->mVotesStorage:[^\n]*\n\n    const/16 v\d+, 0x9\n",
                 open(mode + "/RefreshRateController$RefreshRateMinLimitToken.smali").read()), "RefreshRateMinLimitToken priority 9"
assert re.search(r"    const/16 p5, 0x9\n\n    invoke-virtual \{p3, p1, p5, v2\}, Lcom/android/server/display/mode/VotesStorage;->updateVote\(",
                 open(mode + "/DisplayModeDirector$AppRequestObserver.smali").read()), "AppRequestObserver render range vote"

# 1. RefreshRateController.updateRefreshRateModeLocked(Z): hand every refresh_rate_mode change (v0 = new mode) to
#    SecAdaptiveTouchVote right before the PRIORITY_REFRESH_RATE_MODE vote is built
m = re.search(r"^\.method public final updateRefreshRateModeLocked\(Z\)V\n.*?^\.end method\n", s, re.M | re.S)
assert m, "updateRefreshRateModeLocked(Z)V"
body = m.group(0)
anchor = re.findall(r"\n    invoke-virtual \{p1, v0\}, Ljava/util/concurrent/atomic/AtomicInteger;->set\(I\)V\n"
                    r".*?\n(    sget-object p1, " + re.escape(RRC + "->mVotesStorage:Lcom/android/server/display/mode/VotesStorage;") +
                    r"\n\n    if-eqz v0, :cond_\w+\n)", body, re.S)
assert len(anchor) == 1, "mode vote anchor: %d" % len(anchor)
body = body.replace(anchor[0], "    invoke-static {p0, v0}, %s->onRefreshRateMode(%sI)V\n\n" % (K4, RRC) + anchor[0], 1)
s = s[:m.start()] + body + s[m.end():]
# The Adaptive mode vote (slot 14) has one writer: SecAdaptiveTouchVote.writeModeVote(), fed with the vote Samsung
# just built, so the low-brightness hold replaces it in the same place Samsung puts it.
m = re.search(r"^\.method public final updateRefreshRateModeLocked\(Z\)V\n.*?^\.end method\n", s, re.M | re.S)
write14 = ("    const/16 v3, 0xe\n\n    invoke-virtual {p1, v2, v3, v0}, Lcom/android/server/display/mode/VotesStorage;"
           "->updateVote(IILcom/android/server/display/mode/Vote;)V\n")
assert m.group().count(write14) == 1 and m.group().count("->updateVote(") == 1, "mode vote write"
assert "    const/4 v2, -0x1\n" in m.group() and "    sget-object p1, " + RRC + "->mVotesStorage:" in m.group()
s = s[:m.start()] + m.group().replace(write14, "    invoke-static {p0, v0}, %s->writeModeVote(%sLcom/android/server/display/mode/Vote;)V\n" % (K4, RRC)) + s[m.end():]
# Brightness zone changes reach updatePassiveLocked() (RefreshRateModeManager.onChanged -> updateFlickerRefreshRateVotes);
# re-evaluate the hold there, before any of Samsung's passive early exits (switching type, always-respect-app-request).
m = re.search(r"^\.method public updatePassiveLocked\(\)V\n    \.locals \d+\n", s, re.M)
assert m and len(re.findall(r"^\.method public updatePassiveLocked\(\)V$", s, re.M)) == 1, "updatePassiveLocked"
s = s[:m.end()] + "\n    invoke-static {p0}, %s->onBrightness(%s)V\n" % (K4, RRC) + s[m.end():]
for need in (".field public static final mBrightness:Ljava/util/concurrent/atomic/AtomicInteger;",
             ".method public final getBrightnessZone(I)I", ".field public final mRefreshRateMode:Ljava/util/concurrent/atomic/AtomicInteger;"):
    assert need in s, need
assert re.search(r"iget (v\d+), p0, Lcom/samsung/android/hardware/display/RefreshRateConfig\$BrightnessThreshold;->mLowBrightnessThreshold:I\n\n"
                 r"    if-le \1, p1, :cond_\w+\n\n    const/4 p0, 0x1\n", s), "getBrightnessZone: zone 1 = below the low threshold"
# The hold yields to the caps inside the arbitration: hand it the votes snapshot, the panel's modes and the director's
# own (still unused) VoteSummary right after that summary is built.
dmdf = os.path.join(os.path.dirname(rrc), "DisplayModeDirector.smali")
d = open(dmdf).read()
g = re.search(r"^\.method public final getDesiredDisplayModeSpecs\(I\)L.*?^\.end method\n", d, re.M | re.S)
assert g, "getDesiredDisplayModeSpecs(I)"
g = g.group()
votes = re.findall(r"VotesStorage;->getVotes\(I\)Landroid/util/SparseArray;\n\n    move-result-object (v\d+)\n", g)
modes = re.findall(r"check-cast (v\d+), \[Landroid/view/Display\$Mode;\n", g)
ctor = list(re.finditer(r"    invoke-direct \{(v\d+)(?:, v\d+){4}\}, Lcom/android/server/display/mode/VoteSummary;-><init>\(ZZZZ\)V\n", g))
assert len(votes) == 1 and len(modes) == 1 and ctor, ("capHold anchors", votes, modes, len(ctor))
default = re.findall(r"check-cast (v\d+), Landroid/view/Display\$Mode;\n", g)
assert default, "default mode register"
regs = [votes[0], default[0], modes[0], ctor[0].group(1)]
assert all(int(r[1:]) < 16 for r in regs), regs
call = ("\n    invoke-static {%s}, %s->capHold(Landroid/util/SparseArray;Landroid/view/Display$Mode;[Landroid/view/Display$Mode;"
        "Lcom/android/server/display/mode/VoteSummary;)V\n" % (", ".join(regs), K4))
new = g[:ctor[0].end()] + call + g[ctor[0].end():]
assert d.count(g) == 1
open(dmdf, "w").write(d.replace(g, new))
open(rrc, "w").write(s)

# 2. PowerManagerService.userActivityNoUpdateLocked(PowerGroup, ...): every time it sends the INTERACTION power boost
#    (the same call that reaches SurfaceFlinger::notifyPowerBoost -> its touch timer), tell SecAdaptiveTouchVote too
p = open(pms).read()
m = re.search(r"^\.method public final userActivityNoUpdateLocked\(Lcom/android/server/power/PowerGroup;JIII\)Z\n.*?^\.end method\n",
              p, re.M | re.S)
assert m, "userActivityNoUpdateLocked(PowerGroup...)"
body = m.group(0)
boost = re.findall(r"\n    invoke-static \{v\d+, v\d+\}, Lcom/android/server/power/PowerManagerService;->-\$\$Nest\$smnativeSetPowerBoost\(II\)V\n", body)
assert len(boost) == 1, "INTERACTION boost: %d" % len(boost)
body = body.replace(boost[0], boost[0] + "\n    invoke-static {}, %s->onUserActivity()V\n" % K4, 1)
p = p[:m.start()] + body + p[m.end():]
open(pms, "w").write(p)

# 3. The helper (classes2.dex has more method-id headroom than classes.dex)
os.makedirs(root + "/smali_classes2/com/android/server/display/mode", exist_ok=True)
open(root + "/smali_classes2/com/android/server/display/mode/SecAdaptiveTouchVote.smali", "w").write("""\
.class public final %(K4)s
.super Ljava/lang/Object;
.source "SecAdaptiveTouchVote.java"

# interfaces
.implements Ljava/lang/Runnable;


# Adaptive motion smoothness = 120 Hz while touched, 60 Hz from idleDelayMs() after the last touch.
# A PRIORITY_FIXED_REFRESH_RATE (8) vote for the minimum high-speed rate [60, 60] is placed that long after the last
# user-activity power boost and removed on the next one. Priority 8 is below the app-request cutoff (9), so it
# only narrows the primary range: SurfaceFlinger cannot pick 120 Hz for frames that carry no vote (its
# "No layers with votes -> max" rule), while focused layers with an explicit setFrameRate() vote (games) still
# get the app-request range, and every higher vote (High/Standard mode, tokens, UDFPS, thermal, power saving)
# overrides it. The slot belongs to Samsung's seamless opt-out passive mode, which is off on this device
# (CoreRune.FW_VRR_SEAMLESS_OPTOUT_PASSIVE); if it ever gets enabled the vote is left to Samsung.
#
# High = 120 Hz panel AND 120 fps rendering, always (Standard: 60 Hz panel and 60 fps rendering, the same way with
# the normal-speed maximum, see onRefreshRateMode). The mode vote only fixes the physical rate; with frame rate
# override on, SurfaceFlinger still picks a lower display render rate on its own:
#  - by content detection once its touch timer runs out (60 fps, or 40 fps for a slow animation - what "Show
#    refresh rate" displays). It only does that inside the primary range, so in High the FIXED_REFRESH_RATE slot
#    (8) carries a RenderVote [max, max], touched and idle alike;
#  - for a focused layer with an explicit setFrameRate() vote (a video player: 30 fps for a 30 fps clip), which may
#    leave the primary range as long as it stays inside the app-request range - the whole screen (player UI,
#    subtitles, a second app) was then composed at the video's rate, worse than Adaptive's 60. So the same
#    RenderVote also goes into the global PRIORITY_APP_REQUEST_RENDER_FRAME_RATE_RANGE slot (9), the lowest priority
#    that DisplayModeDirector feeds into the app-request summary (applyVotes(9..29)): the app-request render range
#    becomes [max, max] as well and SurfaceFlinger has no lower display rate to choose from. Its per-uid frame rate
#    overrides are bounded by that range too, so in High a video app's own UI is no longer throttled to the video
#    rate and the SurfaceFlinger-internal game overrides (ro.surface_flinger.game_default_frame_rate_override,
#    GameManager interventions) no longer reduce the frame rate.
# What still lowers the frame rate in High, by design:
#  - a window-level request (preferredMin/MaxDisplayRefreshRate, and the per-package ranges Samsung's game manager
#    sets through WindowManager: Game Booster frame rate limits). It arrives as the DISPLAY's vote at the same
#    priority 9, and a display's vote replaces the global one (VotesStorage.getVotes), so it takes the place of
#    the app-request floor; a cap below max then conflicts only with slot 8, which the summary drops first
#    (lowest priority first) -> render [0, cap] on the 120 Hz panel, as before;
#  - any higher-priority cap (a peak_refresh_rate setting of 60, thermal, low power, UDFPS, layout limits): the
#    summary loop drops priorities 8 and 9 before it gets to the mode vote (14), so the panel stays at 120 Hz and
#    renders at the cap; the app-request summary (no loop) is then re-widened to the primary result
#    (limitRefreshRanges). Had the floor been put into the mode vote itself, the same conflict would have dropped
#    the physical 120 Hz lock with it and the game manager's ranges (priority 9) would have lost to it.
# Slot 9 is Samsung's on discrete-VRR (LTPO) panels (RefreshRateMinLimitToken, CoreRune.FW_VRR_DISCRETE); there it
# is left alone. It is re-asserted on every touch/idle transition, a no-op while it is unchanged.

# static fields
.field public static final IDLE:%(K4)s

.field public static final TOUCH:%(K4)s

.field public static volatile sIdleVote:Lcom/android/server/display/mode/Vote;

.field public static volatile sHeldVote:Lcom/android/server/display/mode/Vote;

.field public static volatile sHold:Z

.field public static volatile sModeKnown:Z

.field public static volatile sModeVote:Lcom/android/server/display/mode/Vote;

.field public static volatile sTouchVote:Lcom/android/server/display/mode/Vote;


# instance fields
.field public final mIdle:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, %(K4)s

    const/4 v1, 0x1

    invoke-direct {v0, v1}, %(K4)s-><init>(Z)V

    sput-object v0, %(K4)s->IDLE:%(K4)s

    new-instance v0, %(K4)s

    const/4 v1, 0x0

    invoke-direct {v0, v1}, %(K4)s-><init>(Z)V

    sput-object v0, %(K4)s->TOUCH:%(K4)s

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, %(K4)s->mIdle:Z

    return-void
.end method

# PowerManagerService, with its lock held: only post to the display thread
.method public static onUserActivity()V
    .locals 4

    sget-object v0, %(RRC)s->mHandler:Lcom/android/server/display/DisplayManagerService$DisplayManagerHandler;

    if-eqz v0, :cond_0

    sget-object v1, %(K4)s->IDLE:%(K4)s

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v2, %(K4)s->TOUCH:%(K4)s

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    # High and Standard publish the same non-null vote for both states.
    # Always cancel the previous timer and post TOUCH before testing the
    # volatile pair. Adaptive and mixed snapshots retain the idle timer.
    sget-object v2, %(K4)s->sTouchVote:Lcom/android/server/display/mode/Vote;

    if-eqz v2, :schedule_idle

    sget-object v3, %(K4)s->sIdleVote:Lcom/android/server/display/mode/Vote;

    if-eq v2, v3, :cond_0

    :schedule_idle
    invoke-static {}, %(K4)s->idleDelayMs()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

# The delay between the last touch and the 60 Hz vote: %(IDLE_PROP)s
# (Settings > Display > "Adaptive smoothness delay"), %(IDLE_MIN_DEC)s..%(IDLE_MAX_DEC)s ms, %(IDLE_DEFAULT_DEC)s ms when unset, not a number or
# not positive. SystemProperties.getInt() is a lock-free read of the property area, cheap enough for every boost.
.method public static idleDelayMs()J
    .locals 2

    const-string v0, "%(IDLE_PROP)s"

    const/16 v1, %(IDLE_DEFAULT)s

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-gtz v0, :cond_0

    move v0, v1

    :cond_0
    const/16 v1, %(IDLE_MIN)s

    if-ge v0, v1, :cond_1

    move v0, v1

    :cond_1
    const/16 v1, %(IDLE_MAX)s

    if-le v0, v1, :cond_2

    move v0, v1

    :cond_2
    int-to-long v0, v0

    return-wide v0
.end method

# RefreshRateController.updateRefreshRateModeLocked(): Adaptive (1) on the main display arms the idle vote,
# High (2) holds the render rate floor [high-speed max] and Standard (0) the floor [normal-speed max] both touched
# and idle (sTouchVote is non-null in High and Standard only; setIdle() puts it into slot 8 and slot 9), any other
# mode clears both; then start a fresh idle window
.method public static onRefreshRateMode(%(RRC)sI)V
    .locals 4

    iget-boolean v0, p0, %(RRC)s->mIsExtraBuiltinScreen:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_2

    iget-object v0, p0, %(RRC)s->mConfig:%(CFG)s

    invoke-virtual {v0}, %(HS)s

    move-result-object v0

    invoke-virtual {v0}, %(SR)s->min()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0, v0}, Lcom/android/server/display/mode/Vote;->forPhysicalRefreshRates(FF)Lcom/android/server/display/mode/CombinedVote;

    move-result-object v0

    goto :cond_1

    :cond_2
    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    iget-object v0, p0, %(RRC)s->mConfig:%(CFG)s

    invoke-virtual {v0}, %(HS)s

    move-result-object v0

    :goto_0
    invoke-virtual {v0}, %(SR)s->max()I

    move-result v0

    int-to-float v0, v0

    new-instance v2, Lcom/android/server/display/mode/RefreshRateVote$RenderVote;

    invoke-direct {v2, v0, v0}, Lcom/android/server/display/mode/RefreshRateVote;-><init>(FF)V

    move-object v0, v2

    goto :cond_1

    :cond_3
    if-nez p1, :cond_1

    iget-object v0, p0, %(RRC)s->mConfig:%(CFG)s

    invoke-virtual {v0}, %(NS)s

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, %(K4)s->holdFor(%(RRC)sI)Z

    move-result v3

    sput-boolean v3, %(K4)s->sHold:Z

    sput-object v0, %(K4)s->sIdleVote:Lcom/android/server/display/mode/Vote;

    sput-object v2, %(K4)s->sTouchVote:Lcom/android/server/display/mode/Vote;

    invoke-static {}, %(K4)s->onUserActivity()V

    :cond_0
    return-void
.end method

# Low-brightness hold, true only for Adaptive (1) on the main display while the brightness the framework drives the
# panel with is known (>= 0) and in Samsung's low-brightness zone (getBrightnessZone() == 1: below the device's
# BrightnessThreshold low value). An unknown brightness or a missing threshold (-1) never holds.
.method public static holdFor(%(RRC)sI)Z
    .locals 2

    iget-boolean v0, p0, %(RRC)s->mIsExtraBuiltinScreen:Z

    if-nez v0, :no_hold

    const/4 v1, 0x1

    if-ne p1, v1, :no_hold

    sget-object v0, %(RRC)s->mBrightness:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-ltz v0, :no_hold

    invoke-virtual {p0, v0}, %(RRC)s->getBrightnessZone(I)I

    move-result v0

    if-ne v0, v1, :no_hold

    return v1

    :no_hold
    const/4 v0, 0x0

    return v0
.end method

# RefreshRateController.updatePassiveLocked() entry (brightness zone change, mode change): flip the hold and rewrite
# the mode vote and slot 8 only when it changed
.method public static onBrightness(%(RRC)s)V
    .locals 2

    iget-boolean v0, p0, %(RRC)s->mIsExtraBuiltinScreen:Z

    if-nez v0, :done

    sget-boolean v0, %(K4)s->sModeKnown:Z

    if-eqz v0, :done

    iget-object v0, p0, %(RRC)s->mRefreshRateMode:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-static {p0, v0}, %(K4)s->holdFor(%(RRC)sI)Z

    move-result v0

    sget-boolean v1, %(K4)s->sHold:Z

    if-eq v0, v1, :done

    sput-boolean v0, %(K4)s->sHold:Z

    sget-object v1, %(K4)s->sModeVote:Lcom/android/server/display/mode/Vote;

    invoke-static {p0, v1}, %(K4)s->writeModeVote(%(RRC)sLcom/android/server/display/mode/Vote;)V

    invoke-static {}, %(K4)s->onUserActivity()V

    :done
    return-void
.end method

# The only writer of the global PRIORITY_REFRESH_RATE_MODE (14) slot: Samsung's vote (p1), or while the hold stands
# the physical single rate [high-speed max] (render range untouched), so no app request (9-11) can move the panel to 60
.method public static writeModeVote(%(RRC)sLcom/android/server/display/mode/Vote;)V
    .locals 3

    iget-boolean v0, p0, %(RRC)s->mIsExtraBuiltinScreen:Z

    if-nez v0, :write

    sput-object p1, %(K4)s->sModeVote:Lcom/android/server/display/mode/Vote;

    const/4 v0, 0x1

    sput-boolean v0, %(K4)s->sModeKnown:Z

    sget-boolean v0, %(K4)s->sHold:Z

    if-eqz v0, :write

    # one instance for the whole boot: capHold() recognises the hold in a votes snapshot by identity
    sget-object p1, %(K4)s->sHeldVote:Lcom/android/server/display/mode/Vote;

    if-nez p1, :write

    iget-object v0, p0, %(RRC)s->mConfig:%(CFG)s

    invoke-virtual {v0}, %(HS)s

    move-result-object v0

    invoke-virtual {v0}, %(SR)s->max()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0, v0}, Lcom/android/server/display/mode/Vote;->forPhysicalRefreshRates(FF)Lcom/android/server/display/mode/CombinedVote;

    move-result-object p1

    sput-object p1, %(K4)s->sHeldVote:Lcom/android/server/display/mode/Vote;

    :write
    sget-object v0, %(RRC)s->mVotesStorage:Lcom/android/server/display/mode/VotesStorage;

    if-eqz v0, :done

    const/4 v1, -0x1

    const/16 v2, 0xe

    invoke-virtual {v0, v1, v2, p1}, Lcom/android/server/display/mode/VotesStorage;->updateVote(IILcom/android/server/display/mode/Vote;)V

    :done
    return-void
.end method

# DisplayModeDirector.getDesiredDisplayModeSpecs(), on its private snapshot of the votes, before any arbitration:
# the hold is ONE rate, the highest panel rate every active cap allows. Nothing is stored or tracked; a cap vote
# that comes or goes already makes the director arbitrate again. Caps are asked one by one through VoteSummary
# itself, so a cap on the render rate only (skin thermal) leaves 120 allowed and the panel does not move.
.method public static capHold(Landroid/util/SparseArray;Landroid/view/Display$Mode;[Landroid/view/Display$Mode;Lcom/android/server/display/mode/VoteSummary;)V
    .locals 4

    sget-object v0, %(K4)s->sHeldVote:Lcom/android/server/display/mode/Vote;

    if-eqz v0, :done

    const/16 v1, 0xe

    invoke-virtual {p0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :done

    const/high16 v0, 0x7f800000    # Float.POSITIVE_INFINITY

    # Samsung max-rate token
    const/4 v1, 0x1

    invoke-static {p0, p1, p2, p3, v1}, %(K4)s->capRate(Landroid/util/SparseArray;Landroid/view/Display$Mode;[Landroid/view/Display$Mode;Lcom/android/server/display/mode/VoteSummary;I)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    # the user's peak_refresh_rate
    const/16 v1, 0xd

    invoke-static {p0, p1, p2, p3, v1}, %(K4)s->capRate(Landroid/util/SparseArray;Landroid/view/Display$Mode;[Landroid/view/Display$Mode;Lcom/android/server/display/mode/VoteSummary;I)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    # low refresh rate token, power saving's allowed modes
    const/16 v1, 0x18

    invoke-static {p0, p1, p2, p3, v1}, %(K4)s->capRate(Landroid/util/SparseArray;Landroid/view/Display$Mode;[Landroid/view/Display$Mode;Lcom/android/server/display/mode/VoteSummary;I)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    # power saving with the motion limit
    const/16 v1, 0x19

    invoke-static {p0, p1, p2, p3, v1}, %(K4)s->capRate(Landroid/util/SparseArray;Landroid/view/Display$Mode;[Landroid/view/Display$Mode;Lcom/android/server/display/mode/VoteSummary;I)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    # skin thermal
    const/16 v1, 0x1b

    invoke-static {p0, p1, p2, p3, v1}, %(K4)s->capRate(Landroid/util/SparseArray;Landroid/view/Display$Mode;[Landroid/view/Display$Mode;Lcom/android/server/display/mode/VoteSummary;I)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x7f800000    # Float.POSITIVE_INFINITY

    cmpl-float v1, v0, v1

    if-eqz v1, :done

    invoke-static {v0, v0}, Lcom/android/server/display/mode/Vote;->forPhysicalRefreshRates(FF)Lcom/android/server/display/mode/CombinedVote;

    move-result-object v0

    const/16 v1, 0xe

    invoke-virtual {p0, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :done
    return-void
.end method

# min(best, the fastest panel mode that the vote at this priority allows on its own); best unchanged without a vote
# there, or when it allows no panel mode at all (a cap below 60: unknown here, left as it is)
.method public static capRate(Landroid/util/SparseArray;Landroid/view/Display$Mode;[Landroid/view/Display$Mode;Lcom/android/server/display/mode/VoteSummary;I)F
    .locals 3

    invoke-virtual {p0, p4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :none

    invoke-virtual {p3, p4, p4, p0}, Lcom/android/server/display/mode/VoteSummary;->applyVotes(IILandroid/util/SparseArray;)V

    invoke-virtual {p3, p1, p2}, Lcom/android/server/display/mode/VoteSummary;->adjustSize(Landroid/view/Display$Mode;[Landroid/view/Display$Mode;)V

    invoke-virtual {p3, p2}, Lcom/android/server/display/mode/VoteSummary;->filterModes([Landroid/view/Display$Mode;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :next
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :end

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/Display$Mode;

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :next

    :end
    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-eqz v2, :none

    return v1

    :none
    const/high16 v0, 0x7f800000    # Float.POSITIVE_INFINITY

    return v0
.end method

# Display thread. Slot 8 (PRIORITY_FIXED_REFRESH_RATE): the idle vote while idle, sTouchVote while touched (null
# in Adaptive = vote removed; the render floor in High/Standard). Slot 9 (global app-request render range):
# sTouchVote in both states, i.e. the High/Standard render floor or nothing. VotesStorage.updateVote() ignores an unchanged vote.
.method public static setIdle(Z)V
    .locals 4

    sget-object v0, %(RRC)s->mVotesStorage:Lcom/android/server/display/mode/VotesStorage;

    if-eqz v0, :cond_2

    const/4 v2, -0x1

    sget-object v3, %(K4)s->sTouchVote:Lcom/android/server/display/mode/Vote;

    sget-boolean v1, Lcom/samsung/android/rune/CoreRune;->FW_VRR_SEAMLESS_OPTOUT_PASSIVE:Z

    if-nez v1, :cond_1

    move-object v1, v3

    if-eqz p0, :cond_0

    sget-boolean p0, %(K4)s->sHold:Z

    if-nez p0, :cond_0

    sget-object v1, %(K4)s->sIdleVote:Lcom/android/server/display/mode/Vote;

    :cond_0
    const/16 p0, 0x8

    invoke-virtual {v0, v2, p0, v1}, Lcom/android/server/display/mode/VotesStorage;->updateVote(IILcom/android/server/display/mode/Vote;)V

    :cond_1
    sget-boolean p0, Lcom/samsung/android/rune/CoreRune;->FW_VRR_DISCRETE:Z

    if-nez p0, :cond_2

    const/16 p0, 0x9

    invoke-virtual {v0, v2, p0, v3}, Lcom/android/server/display/mode/VotesStorage;->updateVote(IILcom/android/server/display/mode/Vote;)V

    :cond_2
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    iget-boolean p0, p0, %(K4)s->mIdle:Z

    invoke-static {p0}, %(K4)s->setIdle(Z)V

    return-void
.end method
""" % dict(K4=K4, RRC=RRC, CFG=CFG, HS=hs.group(1), NS=ns, SR=hs.group(2), IDLE_PROP=IDLE_PROP,
           IDLE_MIN="0x%x" % IDLE_MIN, IDLE_DEFAULT="0x%x" % IDLE_DEFAULT, IDLE_MAX="0x%x" % IDLE_MAX,
           IDLE_MIN_DEC=IDLE_MIN, IDLE_DEFAULT_DEC=IDLE_DEFAULT, IDLE_MAX_DEC=IDLE_MAX))
print("  - idle vote on PRIORITY_FIXED_REFRESH_RATE, armed from PowerManagerService user activity, delay from %s" % IDLE_PROP)
print("  - High/Standard: render floor in the FIXED_REFRESH_RATE slot and the global app-request render range slot (%d, %d)"
      % (prio["PRIORITY_FIXED_REFRESH_RATE"], prio["PRIORITY_APP_REQUEST_RENDER_FRAME_RATE_RANGE"]))
PYEOF

# Settings.System peak_refresh_rate / min_refresh_rate are AOSP's "Smooth display" / "Force peak refresh rate" keys.
# Motion smoothness never writes them and both are unset on a clean install, but
# DisplayModeDirector$SettingsObserver.updateRefreshRateSettingLocked(int) still turns them into votes that outrank
# the Motion smoothness vote: peak becomes the render rate cap (PRIORITY_USER_SETTING_PEAK_RENDER_FRAME_RATE), min
# the render rate floor. A value left behind by something else - Samsung's factory DisplayModeSetting test writes
# both keys to one rate, root "battery" tweaks do the same - then decides the frame rate in every mode: a tester had
# both at 48 (a real S26 Ultra LTPO rate, meaningless on this 60/120 Hz panel), so the render rate was capped at 48
# and SurfaceFlinger picked 40 fps on the 120 Hz mode (30 fps on 60 Hz) in High, Adaptive and Standard alike.
# Ignore such a value right where the two settings are read: a finite, positive rate more than 1 Hz below the
# lowest refresh rate the display has is treated as unset (peak -> the default peak the observer already uses,
# min -> 0), with one WARN line (tag SecRefreshRate) per ignored value. The floor is the lowest rate among the
# display's modes, but never above the panel minimum from TARGET_LCD_CONFIG_HFR_SUPPORTED_REFRESH_RATE, so a mode
# list narrowed at runtime cannot turn a deliberate 60 into "stale". Everything that means something keeps working:
# 0 (off), infinity (Force peak refresh rate), 60 as a real cap, 120 (the retired UN1CA Force peak toggle wrote
# min_refresh_rate=120). The settings themselves are left alone - system_server only stops acting on them. This is
# the only reader in services.jar (DisplayModeDirector$Injector just holds the two Uris).
MIN_PANEL_RATE="$(tr "," "\n" <<< "$TARGET_LCD_CONFIG_HFR_SUPPORTED_REFRESH_RATE" | sort -n | head -n 1)"
[[ "$MIN_PANEL_RATE" =~ ^[1-9][0-9]*$ ]] || \
    ABORT "hfr: no panel minimum in TARGET_LCD_CONFIG_HFR_SUPPORTED_REFRESH_RATE=\"$TARGET_LCD_CONFIG_HFR_SUPPORTED_REFRESH_RATE\""
LOG "- Ignoring peak_refresh_rate/min_refresh_rate settings below the panel's lowest refresh rate ($MIN_PANEL_RATE Hz)"
python3 - "$APKTOOL_DIR/system/${SERVICES//system\//}" "$MIN_PANEL_RATE" << 'PYEOF' || ABORT "Failed to patch DisplayModeDirector\$SettingsObserver"
import glob, os, re, struct, sys
root, floor = sys.argv[1], float(sys.argv[2])
assert 1 <= floor <= 240, "panel minimum %r" % floor

def one(rel):
    hits = glob.glob(root + "/smali*/" + rel)
    assert len(hits) == 1, "%s: %d" % (rel, len(hits))
    return hits[0]

K4 = "Lcom/android/server/display/mode/SecRefreshRateSettings;"
OBS = "Lcom/android/server/display/mode/DisplayModeDirector$SettingsObserver;"
DMD = "Lcom/android/server/display/mode/DisplayModeDirector;"
MODES = "Landroid/util/SparseArray;"
obs = one("com/android/server/display/mode/DisplayModeDirector$SettingsObserver.smali")
helper = glob.glob(root + "/smali*/com/android/server/display/mode/SecRefreshRateSettings.smali")
s = open(obs).read()
if K4 in s:
    assert len(helper) == 1, "hooked, but %d helper classes" % len(helper)
    print("  - already patched"); sys.exit(0)
assert not helper, "stale SecRefreshRateSettings.smali"

# no other class of the display code may read the two keys (the Injector only builds their Uris)
readers = sorted(os.path.basename(f) for f in glob.glob(root + "/smali*/com/android/server/display/**/*.smali", recursive=True)
                 if re.search(r'"(?:peak|min)_refresh_rate"', open(f).read()))
assert readers == ["DisplayModeDirector$Injector.smali", "DisplayModeDirector$SettingsObserver.smali"], readers

m = re.search(r"^\.method public final updateRefreshRateSettingLocked\(I\)V\n.*?^\.end method\n", s, re.M | re.S)
assert m, "updateRefreshRateSettingLocked(I)V"
body = m.group(0)
loc = re.search(r"^    \.locals (\d+)$", body, re.M)
assert loc and int(loc.group(1)) >= 6, "locals"
assert len(re.findall(r'"(?:peak|min)_refresh_rate"', s)) == 4 and len(re.findall(r'"(?:peak|min)_refresh_rate"', body)) == 2, \
    "the two keys are read outside updateRefreshRateSettingLocked(I)V"
# the method reaches the per-display mode table exactly like the hooks below do (same fields, same access)
for need in ("    iget-object v1, p0, %s->this$0:%s\n" % (OBS, DMD),
             "    iget-object v1, v1, %s->mSupportedModesByDisplay:%s\n" % (DMD, MODES),
             "    invoke-virtual {v1, p1}, %s->contains(I)Z\n" % MODES):
    assert body.count(need) >= 1, need
GET = r"Landroid/provider/Settings\$System;->getFloatForUser\(Landroid/content/ContentResolver;Ljava/lang/String;FI\)F"
INF = r"    invoke-static \{%s\}, Ljava/lang/Float;->isInfinite\(F\)Z\n\n    move-result v3\n"

def modes(reg):
    return ("    iget-object %(r)s, p0, %(OBS)s->this$0:%(DMD)s\n\n"
            "    iget-object %(r)s, %(r)s, %(DMD)s->mSupportedModesByDisplay:%(MODES)s\n\n" % dict(r=reg, OBS=OBS, DMD=DMD, MODES=MODES))

# min: v2 = getFloatForUser(v0 resolver, "min_refresh_rate", v3 = 0f, v4 = USER_CURRENT). v3 (the 0f default) is dead
# after the call and is rewritten by the isInfinite() result right below, so it can carry the mode table; v0, v1
# (max rate), v4 and p1 (display id) stay untouched. v2 is a float before and after.
rd = re.search(r'(    const-string(?:/jumbo)? v2, "min_refresh_rate"\n\n'
               r"    const/4 v3, 0x0\n\n"
               r"    const/4 v4, -0x2\n\n"
               r"    invoke-static \{v0, v2, v3, v4\}, " + GET + r"\n\n"
               r"    move-result v2\n\n)" + INF % "v2", body)
assert rd, "min_refresh_rate read"
body = body[:rd.end(1)] + modes("v3") + \
    "    invoke-static {v3, p1, v2}, %s->min(%sIF)F\n\n    move-result v2\n\n" % (K4, MODES) + body[rd.end(1):]

# peak: v0 = getFloatForUser(v0 resolver, v3 = "peak_refresh_rate", v5 = mDefaultPeakRefreshRate, v4). v3 (the key
# string) is dead after the call and rewritten by isInfinite() below; v5 still holds the default peak (a float) and
# is the fallback; v1 (max rate) and v2 (min) stay untouched. v0 is a float before and after.
rd = re.search(r'(    const-string(?:/jumbo)? v3, "peak_refresh_rate"\n\n'
               r"    iget v5, p0, " + re.escape(OBS) + r"->mDefaultPeakRefreshRate:F\n\n"
               r"    invoke-static \{v0, v3, v5, v4\}, " + GET + r"\n\n"
               r"    move-result v0\n\n)" + INF % "v0", body)
assert rd, "peak_refresh_rate read"
body = body[:rd.end(1)] + modes("v3") + \
    "    invoke-static {v3, p1, v0, v5}, %s->peak(%sIFF)F\n\n    move-result v0\n\n" % (K4, MODES) + body[rd.end(1):]
assert body.count(K4) == 2
open(obs, "w").write(s[:m.start()] + body + s[m.end():])

# The helper (classes2.dex, next to SecAdaptiveTouchVote)
os.makedirs(root + "/smali_classes2/com/android/server/display/mode", exist_ok=True)
open(root + "/smali_classes2/com/android/server/display/mode/SecRefreshRateSettings.smali", "w").write("""\
.class public final %(K4)s
.super Ljava/lang/Object;
.source "SecRefreshRateSettings.java"


# Settings.System peak_refresh_rate / min_refresh_rate, as DisplayModeDirector$SettingsObserver reads them:
# a finite, positive rate more than 1 Hz below the lowest refresh rate of the display is not a setting anyone
# can mean on this panel (a 48 left behind caps rendering at 40 fps), so it is treated as unset.

# static fields
.field private static sIgnoredMin:F

.field private static sIgnoredPeak:F


# direct methods

# Lowest refresh rate among the display's modes, 0 if unknown
.method private static lowestRefreshRate(%(MODES)sI)F
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_done

    invoke-virtual {p0, p1}, %(MODES)s->get(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, [Landroid/view/Display$Mode;

    if-eqz v2, :cond_done

    check-cast v1, [Landroid/view/Display$Mode;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_loop
    if-ge v3, v2, :cond_done

    aget-object v4, v1, v3

    if-eqz v4, :cond_next

    invoke-virtual {v4}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v5

    const/4 v4, 0x0

    cmpl-float v4, v5, v4

    if-lez v4, :cond_next

    const/4 v4, 0x0

    cmpl-float v4, v0, v4

    if-eqz v4, :cond_take

    cmpg-float v4, v5, v0

    if-gez v4, :cond_next

    :cond_take
    move v0, v5

    :cond_next
    add-int/lit8 v3, v3, 0x1

    goto :goto_loop

    :cond_done
    return v0
.end method

.method private static isStale(%(MODES)sIF)Z
    .locals 4

    const/4 v0, 0x0

    # 0, negative, NaN and infinity all keep their AOSP meaning
    cmpl-float v1, p2, v0

    if-lez v1, :cond_no

    invoke-static {p2}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v1

    if-nez v1, :cond_no

    invoke-static {p0, p1}, %(K4)s->lowestRefreshRate(%(MODES)sI)F

    move-result v2

    # the panel minimum from TARGET_LCD_CONFIG_HFR_SUPPORTED_REFRESH_RATE
    const v3, %(FLOOR)s

    cmpl-float v1, v2, v0

    if-lez v1, :cond_panel

    cmpg-float v1, v2, v3

    if-lez v1, :cond_floor

    :cond_panel
    move v2, v3

    # 1 Hz of slack: a stored 60.0 against a 60.000004 Hz mode is not stale
    :cond_floor
    const/high16 v3, 0x3f800000    # 1.0f

    add-float/2addr v3, p2

    cmpg-float v1, v3, v2

    if-gez v1, :cond_no

    const/4 v0, 0x1

    return v0

    :cond_no
    const/4 v0, 0x0

    return v0
.end method

.method private static warn(Ljava/lang/String;F)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ignoring Settings.System "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ": below every refresh rate of this display, treated as unset"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecRefreshRate"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

# min_refresh_rate as read for display p1: 0 instead of a stale value
.method public static min(%(MODES)sIF)F
    .locals 1

    invoke-static {p0, p1, p2}, %(K4)s->isStale(%(MODES)sIF)Z

    move-result v0

    if-nez v0, :cond_stale

    const/4 v0, 0x0

    sput v0, %(K4)s->sIgnoredMin:F

    return p2

    :cond_stale
    sget v0, %(K4)s->sIgnoredMin:F

    cmpl-float v0, v0, p2

    if-eqz v0, :cond_logged

    sput p2, %(K4)s->sIgnoredMin:F

    const-string v0, "min_refresh_rate"

    invoke-static {v0, p2}, %(K4)s->warn(Ljava/lang/String;F)V

    :cond_logged
    const/4 v0, 0x0

    return v0
.end method

# peak_refresh_rate as read for display p1: the default peak (p3) instead of a stale value
.method public static peak(%(MODES)sIFF)F
    .locals 1

    invoke-static {p0, p1, p2}, %(K4)s->isStale(%(MODES)sIF)Z

    move-result v0

    if-nez v0, :cond_stale

    const/4 v0, 0x0

    sput v0, %(K4)s->sIgnoredPeak:F

    return p2

    :cond_stale
    sget v0, %(K4)s->sIgnoredPeak:F

    cmpl-float v0, v0, p2

    if-eqz v0, :cond_logged

    sput p2, %(K4)s->sIgnoredPeak:F

    const-string v0, "peak_refresh_rate"

    invoke-static {v0, p2}, %(K4)s->warn(Ljava/lang/String;F)V

    :cond_logged
    return p3
.end method
""" % dict(K4=K4, MODES=MODES, FLOOR="0x%08x    # %sf" % (struct.unpack("<I", struct.pack("<f", floor))[0], floor)))
print("  - updateRefreshRateSettingLocked(I)V: min/peak read through SecRefreshRateSettings (panel minimum %g Hz)" % floor)
PYEOF
unset MIN_PANEL_RATE

# The touch IC gets the raw refresh_rate_mode value ("refresh_rate_mode,<n>" sec_cmd). The A52s stock never sends 2
# (seamless panels only offer 0/1); hand it 1, the high-rate scan mode it already uses for Adaptive.
INPUTDEV="system/framework/secinputdev-service.jar"
if [ -f "$WORK_DIR/system/$INPUTDEV" ]; then
    DECODE_APK "system" "$INPUTDEV" || ABORT "Failed to decode $INPUTDEV"
    LOG "- Sending refresh_rate_mode 2 to the touch IC as 1 in SemInputDeviceManagerService"
    python3 - "$APKTOOL_DIR/system/${INPUTDEV//system\//}" << 'PYEOF' || ABORT "Failed to patch SemInputDeviceManagerService\$SettingHandler"
import glob, re, sys
hits = glob.glob(sys.argv[1] + "/smali*/com/samsung/android/hardware/secinputdev/SemInputDeviceManagerService$SettingHandler.smali")
assert len(hits) == 1, "SettingHandler: %d" % len(hits)
f = hits[0]
s = open(f).read()
if ":cond_sec_ext_rr_touch" in s:
    print("  - already patched"); sys.exit(0)
head = ".method private updateRefreshRateMode(I)I\n    .locals 4\n"
assert s.count(head) == 1, "updateRefreshRateMode(I)I"
m = re.search(re.escape(head) + r".*?^\.end method\n", s, re.M | re.S)
assert "Command;->REFRESH_RATE:" in m.group(0), "REFRESH_RATE command"
s = s.replace(head, head + """
    const/4 v0, 0x2

    if-ne p1, v0, :cond_sec_ext_rr_touch

    const/4 p1, 0x1

    :cond_sec_ext_rr_touch
""")
open(f, "w").write(s)
print("  - refresh_rate_mode 2 -> 1 for the touch IC")
PYEOF
fi

# Settings > Display > Motion smoothness: HighRefreshRateFragment shows one "high" radio button next to Standard -
# "High" (sec_high_refresh_rate_powerful_on, mode 2) on switchable panels, "Adaptive"
# (sec_high_refresh_rate_adaptive_on, mode 1) on seamless ones. Show the hidden High button on seamless panels too,
# so the page offers High (locked 120 Hz) / Adaptive / Standard (locked 60 Hz). The Display page summary
# (HighRefreshRatePreferenceController) already names mode 2 "High", and the Apply button writes
# refresh_rate_mode through SecDisplayUtils.putIntRefreshRate as before.
SECSETTINGS="system/priv-app/SecSettings/SecSettings.apk"
DECODE_APK "system" "$SECSETTINGS" || ABORT "Failed to decode $SECSETTINGS"
LOG "- Adding the High (locked max refresh rate) option to Motion smoothness"
python3 - "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" << 'PYEOF' || ABORT "Failed to patch HighRefreshRateFragment"
import glob, re, sys
root = sys.argv[1]
hits = glob.glob(root + "/smali*/com/samsung/android/settings/display/HighRefreshRateFragment.smali")
assert len(hits) == 1, "HighRefreshRateFragment: %d" % len(hits)
f = hits[0]
s = orig = open(f).read()
if "syncHighRefreshMode" in s:
    print("  - already patched"); sys.exit(0)
pub = open(root + "/res/values/public.xml").read()
rid = re.search(r'<public type="string" name="sec_high_refresh_rate_best_display_pd_summary" id="(0x[0-9a-f]+)" />', pub)
assert rid, "string/sec_high_refresh_rate_best_display_pd_summary"
rid = rid.group(1)

C = "Lcom/samsung/android/settings/display/HighRefreshRateFragment;"
R = "Lcom/samsung/android/settings/widget/SecRadioButtonPreference;"
L = "Lcom/samsung/android/settings/widget/SecRadioButtonPreference$OnClickListener;"
for fld in ("mPowerfulMode:" + R, "mSeamless:I", "mMode:I", "mFlags:I", "mContext:Landroid/content/Context;"):
    assert re.search(r"^\.field public " + re.escape(fld) + "$", s, re.M), fld
assert "%s->mListener:%s" % (R, L) in s, "SecRadioButtonPreference.mListener"
find = re.search(r"invoke-virtual \{p0, v\d+\}, (L[^;]+;->findPreference\(Ljava/lang/CharSequence;\)Landroidx/preference/Preference;)", s).group(1)
refresh = re.findall(r"^\.method public final (refreshUI\S*)\(\)V$", s, re.M)
assert len(refresh) == 1, "refreshUI: %s" % refresh
refresh = refresh[0]
maxrr = set(re.findall(r"Lcom/samsung/android/settings/display/SecDisplayUtils;->getHighRefreshRateMaxValue\(((?:Landroid/content/Context;)?)\)I", s))
assert len(maxrr) == 1, "getHighRefreshRateMaxValue: %s" % maxrr
maxrr = maxrr.pop()
if maxrr:
    maxcall = "iget-object v3, p0, %s->mContext:Landroid/content/Context;\n\n    invoke-static {v3}, Lcom/samsung/android/settings/display/SecDisplayUtils;->getHighRefreshRateMaxValue(Landroid/content/Context;)I" % C
else:
    maxcall = "invoke-static {}, Lcom/samsung/android/settings/display/SecDisplayUtils;->getHighRefreshRateMaxValue()I"

# 1. field
anchor = ".field public mPowerfulMode:%s\n" % R
s = s.replace(anchor, anchor + "\n.field public mHighRefreshModeRadio:%s\n" % R)

# 2. initUI: register the High button right after mPowerfulMode got its listener
init = re.search(r"(    iput-object p0, v\d+, " + re.escape(R + "->mListener:" + L) + r"\n\n)(    const-string v\d+, \"sec_high_refresh_rate_standard_off\"\n)", s)
assert init and s.count('"sec_high_refresh_rate_standard_off"') == 1, "initUI anchor"
s = s[:init.end(1)] + "    invoke-virtual {p0}, %s->initHighRefreshMode()V\n\n" % C + s[init.end(1):]

# 3. onRadioButtonClicked: the High button selects mode 2
click = re.search(r"^\.method public final onRadioButtonClicked\(" + re.escape(R) + r"\)V\n    \.locals ([1-9]\d*)\n", s, re.M)
assert click, "onRadioButtonClicked"
s = s[:click.end()] + """
    invoke-virtual {p0, p1}, %s->onHighRefreshClicked(%s)Z

    move-result v0

    if-eqz v0, :cond_sec_ext_hrr_click

    return-void

    :cond_sec_ext_hrr_click
""" % (C, R) + s[click.end():]

# 4. refreshUI: after the checked state is set, sync the High button (checked / enabled / summary)
m = re.search(r"^\.method public final " + re.escape(refresh) + r"\(\)V\n.*?^\.end method\n", s, re.M | re.S)
body = m.group(0)
hs60 = re.search(r"\n(    invoke-static \{v\d+\}, Lcom/samsung/android/settings/display/SecDisplayUtils;->isSupportMaxHS60RefreshRate\()", body)
assert hs60 and body.count("isSupportMaxHS60RefreshRate(") == 1, "refreshUI anchor"
body = body[:hs60.start(1)] + "    invoke-virtual {p0}, %s->syncHighRefreshMode()V\n\n" % C + body[hs60.start(1):]
s = s[:m.start()] + body + s[m.end():]

s = s.rstrip("\n") + "\n" + """
# k4_un1ca: High (refresh_rate_mode 2, locked max refresh rate) on seamless panels too
.method public final initHighRefreshMode()V
    .locals 2

    iget v0, p0, %(C)s->mSeamless:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const-string v0, "sec_high_refresh_rate_powerful_on"

    invoke-virtual {p0, v0}, %(find)s

    move-result-object v0

    check-cast v0, %(R)s

    if-eqz v0, :cond_0

    iput-object v0, p0, %(C)s->mHighRefreshModeRadio:%(R)s

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setVisible(Z)V

    iput-object p0, v0, %(R)s->mListener:%(L)s

    :cond_0
    return-void
.end method

.method public final onHighRefreshClicked(%(R)s)Z
    .locals 1

    iget-object v0, p0, %(C)s->mHighRefreshModeRadio:%(R)s

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    iput v0, p0, %(C)s->mMode:I

    invoke-virtual {p0}, %(C)s->%(refresh)s()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final syncHighRefreshMode()V
    .locals 4

    iget-object v0, p0, %(C)s->mHighRefreshModeRadio:%(R)s

    if-eqz v0, :cond_0

    invoke-virtual {p0}, %(C)s->getRefreshRateMode()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    iget-object v1, p0, %(C)s->mPowerfulMode:%(R)s

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    :cond_1
    iget v1, p0, %(C)s->mFlags:I

    const v2, 0xffff

    and-int/2addr v1, v2

    if-nez v1, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setEnabled(Z)V

    iget-object v1, p0, %(C)s->mContext:Landroid/content/Context;

    const v2, %(rid)s

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    %(maxcall)s

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
""" % dict(C=C, R=R, L=L, find=find, refresh=refresh, rid=rid, maxcall=maxcall)
# Everything the new methods call is already used by the stock fragment (the shrunk androidx keeps it)
assert re.search(r"^\.method public final getRefreshRateMode\(\)I$", orig, re.M), "getRefreshRateMode()I"
for need in ("Landroidx/preference/TwoStatePreference;->setChecked(Z)V", "Landroidx/preference/Preference;->setEnabled(Z)V",
             "Landroidx/preference/Preference;->setVisible(Z)V", "Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V"):
    assert need in orig, need
open(f, "w").write(s)
print("  - High/Adaptive/Standard (pd_summary=%s, %s)" % (rid, refresh))
PYEOF

# Settings > Display > "Adaptive smoothness delay", the row right under Motion smoothness: how long after the last
# touch Adaptive drops to 60 Hz. A plain SecPreference that opens a single-choice dialog (the same pair of widgets
# unica/mods/settings uses for Screen resolution; SecDropDownPreference fails to resolve its item text attribute
# under this theme), enabled only while Motion smoothness is Adaptive, with the current choice - or why it is
# greyed out - as its summary. Its controller (AdaptiveDelayPreferenceController.smali next to this script,
# generated from the .java beside it) writes ADAPTIVE_IDLE_PROP, which SecAdaptiveTouchVote reads on the next touch;
# choices, labels and default are resources generated here from ADAPTIVE_IDLE_CHOICES_MS / ADAPTIVE_IDLE_DEFAULT_MS,
# so the class carries no numbers. This R8-processed SecSettings leaves several BasePreferenceController / Sliceable
# methods abstract and gives every controller its own copies; the class has them, and the script refuses to install
# it if the base ever grows another one (it would be an AbstractMethodError at runtime otherwise).
# Other editors of sec_display_settings.xml anchor on other rows (hdr_brightness_toggle: outdoor_mode_caption, runs
# before this patch; unica/mods/settings: sec_screen_size, runs after target patches), so every order works.
LOG "- Adding the \"Adaptive smoothness delay\" choice (${ADAPTIVE_IDLE_CHOICES_MS// /, } ms) to Display settings"
# shellcheck disable=SC2086
python3 - "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" "$MODPATH/AdaptiveDelayPreferenceController.smali" \
    "$ADAPTIVE_IDLE_PROP" "$ADAPTIVE_IDLE_DEFAULT_MS" $ADAPTIVE_IDLE_CHOICES_MS << 'PYEOF' || ABORT "Failed to add the Adaptive delay setting"
import glob, os, re, sys
root, helper_src, prop, default = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
choices = sorted(int(a) for a in sys.argv[5:])
assert len(choices) >= 2 and len(set(choices)) == len(choices) and choices[0] > 0 and default in choices, (choices, default)

OURS = "Lcom/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController;"
KEY = "sec_ext_adaptive_delay"
LITERAL = "persist.sys.adaptive_idle_ms"     # the property name compiled into the generated class


def label(ms):
    if ms % 1000:
        return "%g seconds" % (ms / 1000.0)
    return "1 second" if ms == 1000 else "%d seconds" % (ms // 1000)


STRINGS = (
    ("sec_ext_adaptive_delay_title", "Adaptive smoothness delay"),
    ("sec_ext_adaptive_delay_summary", "Switch to 60 Hz %1$s after the last touch; dim light stays at 120 Hz"),
    ("sec_ext_adaptive_delay_summary_off", "Only used when Motion smoothness is set to Adaptive"),
)
ARRAYS = (
    ("string-array", "sec_ext_adaptive_delay_entries", [label(c) for c in choices]),
    ("integer-array", "sec_ext_adaptive_delay_values", [str(c) for c in choices]),
)
INTEGERS = (("sec_ext_adaptive_delay_default", str(default)),)

_cache = {}
def load(desc):
    """smali text of a class of this apk, None for framework/boot classes"""
    if desc not in _cache:
        hits = glob.glob(root + "/smali*/" + desc[1:-1] + ".smali")
        assert len(hits) <= 1, "%s: %d copies" % (desc, len(hits))
        _cache[desc] = open(hits[0]).read() if hits else None
    return _cache[desc]

def supers(desc):
    """desc with its superclasses and interfaces inside the apk; True if the superclass chain continues in the
    framework (android.app.Dialog under AlertDialog), i.e. a member may be inherited from there"""
    seen, todo, left = [], [(desc, True)], False
    while todo:
        d, is_super = todo.pop(0)
        if d in seen:
            continue
        s = load(d)
        if s is None:
            left = left or (is_super and d != "Ljava/lang/Object;")
            continue
        seen.append(d)
        todo += [(c, is_super) for c in re.findall(r"^\.super (L[^;]+;)$", s, re.M)]
        todo += [(c, False) for c in re.findall(r"^\.implements (L[^;]+;)$", s, re.M)]
    return seen, left

def declares(desc, kind, member, text=None):
    return re.search(r"^\.%s (?:[^\n]* )?%s$" % (kind, re.escape(member)), text or load(desc), re.M)

h = open(helper_src).read()
assert h.count(LITERAL) >= 3 and ("\n.class public %s\n" % OURS) in h, "unexpected helper source"
parent = re.search(r"^\.super (L[^;]+;)$", h, re.M).group(1)
assert parent == "Lcom/android/settings/core/BasePreferenceController;" and load(parent), parent

# 1. Everything the generated class touches in this apk must exist with exactly that signature (it was compiled
#    against stubs), looked up through the superclass chain like the runtime does
checked = 0
# added later by unica/mods (checked at the end of post_mods.sh); exactly this member and its class are skipped
LATER = "Lcom/samsung/android/settings/extended/OwnerOnly;"
for owner, member in sorted(set(re.findall(r"(L(?:androidx|com/android/settings|com/android/settingslib|com/samsung|com/k4)/[^;]+;)->([^\s]+)", h))):
    if (owner, member) == (LATER, "isOwner(Landroid/content/Context;)Z"):
        continue
    kind = "field" if ":" in member else "method"
    if owner == OURS and declares(None, kind, member, h):
        continue                                    # the class's own fields and methods
    start = parent if owner == OURS else owner      # inherited through `this`
    assert load(start), "%s is not in this SecSettings" % start
    chain, left = supers(start)
    found = any(declares(d, kind, member) for d in chain)
    assert found or (left and kind == "method"), "%s->%s not found in this SecSettings" % (owner, member)
    checked += 1
assert checked >= 15, checked
for cls in sorted(set(re.findall(r"L(?:androidx|com/android/settings|com/android/settingslib|com/samsung)/[^;]+;", h)) - {OURS, LATER}):
    assert load(cls), "%s is not in this SecSettings" % cls
assert declares("Lcom/samsung/android/settings/cube/Controllable$ControllableType;", "field",
                "NO_INTERACTION:Lcom/samsung/android/settings/cube/Controllable$ControllableType;"), "ControllableType.NO_INTERACTION"

# 2. Overrides must not hit a final method, and no inherited method may stay abstract
mine = set(re.findall(r"^\.method (?!.*\b(?:static|private|constructor)\b)[^\n]*? ([\w$]+\([^)]*\)\S+)$", h, re.M))
chain, _ = supers(parent)
abstract, concrete = set(), set()
for d in chain:
    for flags, sig in re.findall(r"^\.method ([^\n]*? )?([\w$<>-]+\([^)]*\)\S+)$", load(d), re.M):
        flags = " " + (flags or "")
        assert not (sig in mine and " final " in flags), "%s->%s is final" % (d, sig)
        (abstract if " abstract " in flags else concrete).add(sig)
missing = sorted(abstract - concrete - mine)
assert not missing, "the controller base now has more abstract methods: %s" % missing
for sig in ("getAvailabilityStatus()I", "getSummary()Ljava/lang/CharSequence;", "updateState(Landroidx/preference/Preference;)V",
            "displayPreference(Landroidx/preference/PreferenceScreen;)V", "handlePreferenceTreeClick(Landroidx/preference/Preference;)Z"):
    assert sig in mine and sig in abstract | concrete, sig
# the row is refreshed (summary, enabled state) through AbstractPreferenceController.updateState -> refreshSummary
assert "->refreshSummary(Landroidx/preference/Preference;)V" in \
    re.search(r"^\.method public updateState\(Landroidx/preference/Preference;\)V\n.*?^\.end method\n",
              load("Lcom/android/settingslib/core/AbstractPreferenceController;"), re.M | re.S).group(0), "updateState no longer refreshes the summary"

# 3. Install the class: the highest-numbered dex has the most method-id headroom (classes.dex is all but full)
dirs = sorted((d for d in glob.glob(root + "/smali_classes*") if re.fullmatch(r"smali_classes\d+", os.path.basename(d))),
              key=lambda d: int(os.path.basename(d)[len("smali_classes"):]))
assert dirs, "no smali_classesN"
dst = dirs[-1] + "/com/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController.smali"
stale = [f for f in glob.glob(root + "/smali*/com/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController.smali") if f != dst]
assert not stale, "stale controller copies: %s" % stale
os.makedirs(os.path.dirname(dst), exist_ok=True)
text = h.replace(LITERAL, prop)
if not (os.path.exists(dst) and open(dst).read() == text):
    open(dst, "w").write(text)
    print("  - controller %s in %s (%d references checked, property %s)" % (OURS[1:-1].replace("/", "."), os.path.basename(dirs[-1]), checked, prop))

# 4. Resources (English only; other locales fall back to it)
def add(path, items, render, existing):
    s = open(path).read()
    added = []
    for item in items:
        name = item[-2] if len(item) == 3 else item[0]
        want = render(item)
        m = re.search(existing % re.escape(name), s, re.S)
        if m:
            assert re.sub(r"\s+", "", m.group(0)) == re.sub(r"\s+", "", want), "%s already exists with other content" % name
            continue
        assert s.count("</resources>") == 1, path + ": </resources>"
        s = s.replace("</resources>", want + "</resources>")
        added.append(name)
    if added:
        open(path, "w").write(s)
        print("  - %s: %s" % (os.path.basename(path), ", ".join(added)))

add(root + "/res/values/strings.xml", STRINGS, lambda i: '    <string name="%s">%s</string>\n' % i,
    r'<string name="%s">.*?</string>')
add(root + "/res/values/arrays.xml", ARRAYS,
    lambda i: '    <%s name="%s">\n%s    </%s>\n' % (i[0], i[1], "".join("        <item>%s</item>\n" % v for v in i[2]), i[0]),
    r'<(?:string|integer)-array name="%s">.*?</(?:string|integer)-array>')
add(root + "/res/values/integers.xml", INTEGERS, lambda i: '    <integer name="%s">%s</integer>\n' % i,
    r'<integer name="%s">.*?</integer>')
assert re.search(r'<string name="summary_placeholder">', open(root + "/res/values/strings.xml").read()), "string/summary_placeholder"

# 5. The row, directly under Motion smoothness
xf = root + "/res/xml/sec_display_settings.xml"
x = open(xf).read()
if 'android:key="%s"' % KEY in x:
    print("  - Display settings row already present")
else:
    assert any("<SecPreference " in open(f).read() for f in glob.glob(root + "/res/xml/*.xml")), "SecPreference is not used by this SecSettings"
    assert load("Landroidx/preference/SecPreference;"), "androidx.preference.SecPreference"
    assert 'xmlns:settings="http://schemas.android.com/apk/res-auto"' in x, "settings namespace"
    lines = x.split("\n")
    hits = [i for i, l in enumerate(lines) if 'android:key="sec_high_refresh_rate"' in l]
    assert len(hits) == 1, "sec_high_refresh_rate anchor: %d" % len(hits)
    i = hits[0]
    assert lines[i].lstrip().startswith("<") and lines[i].rstrip().endswith("/>") and \
        'android:fragment="com.samsung.android.settings.display.HighRefreshRateFragment"' in lines[i], "anchor is not the single-line Motion smoothness row"
    indent = lines[i][:len(lines[i]) - len(lines[i].lstrip())]
    lines.insert(i + 1, indent + '<SecPreference android:title="@string/sec_ext_adaptive_delay_title" android:key="%s" '
                 'android:summary="@string/summary_placeholder" settings:controller="%s" />' % (KEY, OURS[1:-1].replace("/", ".")))
    open(xf, "w").write("\n".join(lines))
    print("  - row after sec_high_refresh_rate in sec_display_settings.xml")
PYEOF

unset IDLE_TIMER_MS TOUCH_TIMER_MS SF SERVICES INPUTDEV SECSETTINGS
unset ADAPTIVE_IDLE_PROP ADAPTIVE_IDLE_CHOICES_MS ADAPTIVE_IDLE_DEFAULT_MS ADAPTIVE_IDLE_MIN_MS ADAPTIVE_IDLE_MAX_MS
