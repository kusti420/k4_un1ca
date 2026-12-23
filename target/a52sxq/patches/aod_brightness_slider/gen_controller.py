#!/usr/bin/env python3
# Derives AodBrightnessPreferenceController.smali from the proven
# target/a52sxq/patches/hfr/AdaptiveDelayPreferenceController.smali (same "row opens a single-choice dialog and
# writes a system property" controller) by renaming the class / property / resources and making isAdaptive()
# (the "only while Motion smoothness is Adaptive" gate) always true.
#
#   python3 gen_controller.py <hfr AdaptiveDelayPreferenceController.smali> <output .smali>
import re
import sys

src, dst = sys.argv[1], sys.argv[2]
s = open(src).read()

OLD_CLASS = "com/samsung/android/settings/display/controller/AdaptiveDelayPreferenceController"
NEW_CLASS = "com/samsung/android/settings/lockscreen/controller/AodBrightnessPreferenceController"
for old, new, least in (
    (OLD_CLASS, NEW_CLASS, 10),
    ("AdaptiveDelayPreferenceController.java", "AodBrightnessPreferenceController.java", 1),
    ("persist.sys.adaptive_idle_ms", "persist.sys.aod_brightness", 3),
    ('"AdaptiveDelay"', '"AODBrightnessSlider"', 2),
    ("sec_ext_adaptive_delay_", "sec_ext_aod_brightness_", 6),
):
    assert s.count(old) >= least, (old, s.count(old))
    s = s.replace(old, new)

# isAdaptive(): the row is always usable
m = re.search(r"^\.method private isAdaptive\(\)Z\n.*?^\.end method\n", s, re.M | re.S)
assert m and "getIntRefreshRate" in m.group(0), "isAdaptive() not found"
s = s.replace(m.group(0), ".method private isAdaptive()Z\n    .locals 0\n\n    const/4 p0, 0x1\n\n    return p0\n.end method\n")
assert "SecDisplayUtils" not in s, "SecDisplayUtils is still referenced"

# Brightness values are discrete modes. Saved mode 4 is supported by SystemUI but has no selectable row.
def replace_method(signature, body):
    global s
    pattern = r"^\.method " + re.escape(signature) + r"\n.*?^\.end method\n"
    s, count = re.subn(pattern, lambda _: body.replace("CONTROLLER", "L" + NEW_CLASS + ";").strip() + "\n",
                       s, flags=re.M | re.S)
    assert count == 1, signature


replace_method("private currentIndex([I)I", """
.method private static currentMode()I
    .locals 2

    const-string v0, "persist.sys.aod_brightness"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I
    move-result v0

    if-ltz v0, :automatic
    const/4 v1, 0x5
    if-gt v0, v1, :automatic
    return v0

    :automatic
    const/4 v0, 0x0
    return v0
.end method

.method private currentIndex([I)I
    .locals 1

    invoke-static {}, CONTROLLER->currentMode()I
    move-result v0
    invoke-static {p1, v0}, CONTROLLER->indexOf([II)I
    move-result v0
    return v0
.end method
""")

replace_method("static nearest([II)I", """
.method private static indexOf([II)I
    .locals 3

    const/4 v0, 0x0
    array-length v1, p0
    :next
    if-ge v0, v1, :missing
    aget v2, p0, v0
    if-eq v2, p1, :found
    add-int/lit8 v0, v0, 0x1
    goto :next

    :missing
    const/4 v0, -0x1
    :found
    return v0
.end method
""")

replace_method("public getSummary()Ljava/lang/CharSequence;", """
.method public getSummary()Ljava/lang/CharSequence;
    .locals 2

    invoke-static {}, CONTROLLER->currentMode()I
    move-result v0
    const/4 v1, 0x4
    if-ne v0, v1, :selectable
    const-string v1, "settings_aod_brightness_legacy_highest"
    invoke-direct {p0, v1}, CONTROLLER->string(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    return-object v1

    :selectable
    invoke-direct {p0}, CONTROLLER->values()[I
    move-result-object v1
    invoke-static {v1, v0}, CONTROLLER->indexOf([II)I
    move-result v0
    if-ltz v0, :missing
    invoke-direct {p0, v1, v0}, CONTROLLER->label([II)Ljava/lang/String;
    move-result-object v1
    return-object v1

    :missing
    const-string v1, ""
    return-object v1
.end method
""")

# The row follows the Always On Display switch above it. LockScreenSettings removes that switch after
# displayPreference when there is no AOD service, and a static android:dependency on a removed key crashes the page:
# so the row is hidden then, and the dependency is set from here only while the switch stays.
AOD = "Lcom/samsung/android/settings/lockscreen/LockUtils;->isSupportAodService()Z"
m = re.search(r"^\.method public getAvailabilityStatus\(\)I\n.*?^\.end method\n", s, re.M | re.S)
last = "    const/4 p0, 0x0\n\n    return p0\n.end method\n"
assert m and "OwnerOnly;->isOwner" in m.group(0) and m.group(0).count(last) == 1, "getAvailabilityStatus"
# Asked after the owner check: another user's row answers "disabled for user" on every phone.
s = s.replace(m.group(0), m.group(0).replace(last, """    invoke-static {}, %s

    move-result p0

    if-nez p0, :has_aod

    const/4 p0, 0x3

    return p0

    :has_aod
""" % AOD + last))
m = re.search(r"^\.method public displayPreference\(.*?^\.end method\n", s, re.M | re.S)
end = "\n    return-void\n"
assert m and m.group(0).count(end) == 1 and "    .locals 1\n" in m.group(0), "displayPreference"
s = s.replace(m.group(0), m.group(0).replace(end, """
    invoke-static {}, %s

    move-result v0

    if-eqz v0, :no_dependency

    if-eqz p1, :no_dependency

    const-string v0, "always_on_screen"

    invoke-virtual {p1, v0}, Landroidx/preference/Preference;->setDependency(Ljava/lang/String;)V

    :no_dependency
    return-void
""" % AOD))

s = re.sub(r"^# Generated from.*?\n",
           "# Generated by gen_controller.py next to this file from AdaptiveDelayPreferenceController.smali of patches/hfr.\n",
           s, count=1)
open(dst, "w").write(s)
print("wrote", dst)
