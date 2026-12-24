# See module.prop. Applies to SettingsProvider.apk, which the ROM already rebuilds (settings_read_gate).
DECODE_APK "system" "system/priv-app/SettingsProvider/SettingsProvider.apk" || ABORT "settings_passing_values: failed to decode SettingsProvider.apk"

LOG "- Not storing passing display values in the settings file"
python3 - "$APKTOOL_DIR/system/priv-app/SettingsProvider/SettingsProvider.apk" << 'PYEOF' || ABORT "settings_passing_values: smali patch failed"
import glob, re, sys

S = "Lcom/android/providers/settings/SettingsState;"
def load(name):
    hits = glob.glob(sys.argv[1] + "/smali*/com/android/providers/settings/" + name)
    assert len(hits) == 1, "%s: %d" % (name, len(hits))
    return hits[0], open(hits[0]).read()
def norm(s):   # no blank lines and no .line, so that the anchors only see code
    return "\n".join(l for l in s.split("\n") if l.strip() and not l.strip().startswith(".line"))
def swap(text, old, new):   # blank and .line lines around the anchor stay: later modules search this text too
    rx = r"(?:[ ]*\n|[ ]*\.line \d+\n)*".join(re.escape(l + "\n") for l in old.rstrip("\n").split("\n"))
    assert len(re.findall(rx, text)) == 1, "anchor: " + old
    return re.sub(rx, lambda m: new.rstrip("\n").replace("\n", "\n\n") + "\n", text)

state_path, state = load("SettingsState.smali")
set_path, setting = load("SettingsState$Setting.smali")
if "->isPassingValue(" in state and "->isPassingValue(" in setting:
    print("  - already applied"); sys.exit(0)
assert "isPassingValue" not in state + setting, "half applied"

m = re.findall(r"^\.method public insertSettingLocked\(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ"
               r"Ljava/lang/String;Z\)Z\n.*?^\.end method$", state, re.M | re.S)
assert len(m) == 1, "insertSettingLocked: %d" % len(m)
body = norm(m[0])
# p1 = name, moved to v2 before the last branch; v13 = this; v10 = 1; v0 is free. The other branch (:goto_e from
# above, the value changed its owner package) keeps the write.
old = ("    :cond_11\n    move-object v1, v13\n    :goto_e\n"
       "    invoke-direct {v1}, " + S + "->scheduleWriteIfNeededLocked()V\n    return v10\n")
new = ("    :cond_11\n    move-object v1, v13\n"
       "    invoke-virtual {v1, v2}, " + S + "->isPassingValue(Ljava/lang/String;)Z\n"
       "    move-result v0\n    if-nez v0, :cond_passing\n    :goto_e\n"
       "    invoke-direct {v1}, " + S + "->scheduleWriteIfNeededLocked()V\n    :cond_passing\n    return v10\n")
assert body.count(old) == 1, "end of insertSettingLocked changed"
head = body[:body.index("    if-eqz v12, :cond_11\n")]
last = re.findall(r"^    \S+ v2, .*$", head, re.M)[-1]
assert last == "    move-object/from16 v2, p1", "v2 is not the name: " + last
method = """
.method public isPassingValue(Ljava/lang/String;)Z
    .locals 2
    iget-wide v0, p0, %s->mKey:J
    invoke-static {v0, v1}, %s->getTypeFromKey(J)I
    move-result v0
    const/4 v1, 0x1
    if-ne v0, v1, :cond_stored
    const-string v0, "auto_brightness_transition_time"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :cond_passing
    const-string v0, "wallpaper_finish_drawing"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :cond_passing
    :cond_stored
    const/4 v0, 0x0
    return v0
    :cond_passing
    const/4 v0, 0x1
    return v0
.end method
""" % (S, S)
state = state.replace(m[0], swap(m[0], old, new)).rstrip("\n") + "\n" + method

m = re.findall(r"^\.method public isTransient\(\)Z\n.*?^\.end method$", setting, re.M | re.S)
assert len(m) == 1, "isTransient: %d" % len(m)
body = norm(m[0])
old = "    if-eqz v0, :cond_0\n    const/4 p0, 0x0\n    return p0\n    :cond_0\n"
new = ("    if-eqz v0, :cond_0\n"
       "    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->this$0:" + S + "\n"
       "    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsState$Setting;->getName()Ljava/lang/String;\n"
       "    move-result-object p0\n"
       "    invoke-virtual {v0, p0}, " + S + "->isPassingValue(Ljava/lang/String;)Z\n"
       "    move-result p0\n    return p0\n    :cond_0\n")
assert body.count(old) == 1, "isTransient changed"
setting = setting.replace(m[0], swap(m[0], old, new))
open(state_path, "w").write(state)
open(set_path, "w").write(setting)
print("  - two passing values no longer cause a settings file write")
PYEOF
