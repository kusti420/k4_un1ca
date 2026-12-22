# See module.prop. DetailHqBgResourcesKt.toResources(), performance type SYSTEM:
#   grade 0 -> DeviceType.LOW, grade 2 -> DeviceType.LOWEST (still pictures), anything else -> DeviceType.HIGH
# The A52s grades as 2 (average max CPU frequency 2102 MHz < 2200), so grade 2 is mapped to LOW here. The explicit
# LOWEST of the developer override (performance type LOWEST) is a different branch and stays.
WEATHER="system/app/SamsungWeather/SamsungWeather.apk"
DECODE_APK "system" "$WEATHER" || ABORT "weather_animated_bg: failed to decode $WEATHER"
python3 - "$APKTOOL_DIR/system/${WEATHER//system\//}" << 'PYEOF' || ABORT "weather_animated_bg: smali patch failed"
import glob, re, sys
hits = glob.glob(sys.argv[1] + "/smali*/com/sec/android/daemonapp/feature/detail/view/hqbg/DetailHqBgResourcesKt.smali")
assert len(hits) == 1, hits
s = open(hits[0]).read()
DT = "Lcom/iux/agsl_shader/view/DeviceType;"
pat = re.compile(
    r"(->getDevicePerformance\(\)I\n\n    move-result (v\d+)\n\n"
    r"    if-eqz \2, (:cond_\w+)\n\n"
    r"    if-eq \2, v\d+, (:cond_\w+)\n\n"
    r"    sget-object \2, " + re.escape(DT) + r"->HIGH:" + re.escape(DT) + r"\n\n"
    r"(?:    :goto_\w+\n)?    goto (:goto_\w+)\n\n"
    r"    \4\n"
    r"    sget-object \2, " + re.escape(DT) + r"->)LOWEST(:" + re.escape(DT) + r"\n)")
assert len(pat.findall(s)) == 1, "grade -> tier mapping not found"
s = pat.sub(lambda m: m.group(1) + "LOW" + m.group(6) + "    # weather_animated_bg: grade 2 uses the LOW tier\n", s)
open(hits[0], "w").write(s)
PYEOF
