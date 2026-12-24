# See module.prop. Applies to SettingsProvider.apk, which the ROM already rebuilds (settings_read_gate).
DECODE_APK "system" "system/priv-app/SettingsProvider/SettingsProvider.apk" || ABORT "device_config_unchanged: failed to decode SettingsProvider.apk"
LOG "- Counting only real changes in Google flag syncs"
python3 - "$APKTOOL_DIR/system/priv-app/SettingsProvider/SettingsProvider.apk" << 'PYEOF' || ABORT "device_config_unchanged: smali patch failed"
import glob, re, sys
hits = glob.glob(sys.argv[1] + "/smali*/com/android/providers/settings/SettingsState.smali")
assert len(hits) == 1, "SettingsState.smali: %d" % len(hits)
s = open(hits[0]).read()
m = re.findall(r"^\.method public setSettingsLocked\(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;\)"
               r"Ljava/util/List;\n.*?^\.end method$", s, re.M | re.S)
assert len(m) == 1, "setSettingsLocked: %d" % len(m)
body = m[0]
call = ("    invoke-virtual/range {v15 .. v21}, Lcom/android/providers/settings/SettingsState$Setting;->"
        "update(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;ZZ)Z\n\n")
# v8 = list of changed keys, v12 = key. Both exits below are the loop head (:cond_5).
add = "    invoke-interface {v8, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z\n"
new = "    move-result v2\n\n    if-eqz v2, :cond_5\n\n"
if body.count(call + new + add) == 1:
    print("  - already uses the result of update()")
    sys.exit(0)
assert body.count("    if-eq v0, v13, :cond_5\n") == 1, "identity check changed"
assert body.count("    :cond_5\n    :goto_2\n    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z\n") == 1, "loop head changed"
assert body.count(call + add) == 1, "update() call changed"
assert body.count("SettingsState$Setting;->update(") == 1, "update() callers"
# v2 must be dead at the call: the next thing the common tail does with it is to overwrite it.
tail = body[body.index(call + add) + len(call + add):]
first = re.search(r"^.*\bv2\b.*$", tail, re.M)
assert first and first[0].strip().startswith("iget-wide v2, v1,"), "v2 is in use: %s" % (first and first[0])
s = s.replace(body, body.replace(call + add, call + new + add))
open(hits[0], "w").write(s)
print("  - setSettingsLocked uses the result of update()")
PYEOF
