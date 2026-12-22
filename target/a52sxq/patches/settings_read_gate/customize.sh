# See module.prop. Settings read gate in SettingsProvider.apk (IchthysOS isIchthysAllowlist, ported to smali).
#
# Hooks (all in com/android/providers/settings/SettingsProvider.smali; the stock method is renamed NAME$k4 and a
# wrapper of the same name and signature is put in front of it, so call() GET_*/LIST_*, query() and the settings
# shell command all pass through):
#   single read   getGlobalSetting / getSystemSetting / getSecureSetting: k4Hides(name) -> k4Absent() (the Global
#                 table's null Setting, what a key that does not exist answers; never a null Setting, the generation
#                 tracking path dereferences it), otherwise the stock method.
#   list          getAllGlobalSettings / getAllSystemSettings / getAllSecureSettings: the caller is decided BEFORE
#                 the stock method takes mLock (the package manager is never asked under it) and kept in a
#                 ThreadLocal (K4ReadGate.begin/end); getSettingsNamesLocked(III) then drops the gated names, so the
#                 rows are simply never visited.
#   caller        k4Untrusted(): uid below 10000 (root, system, shell = the `settings` command) is trusted; else
#                 getCallingApplicationInfoOrThrow() (the stock lookup isCallerSystemOrPlatform uses in IchthysOS)
#                 isSystemApp() || isSignedWithPlatformKey() is trusted; anything else, or a failed lookup, is an app.
# settings_change_history (stock Samsung Settings.System key, readable by every app; the Settings app logs every
# preference toggle as "<millis>|<preference key>|<package>" entries joined with ';'): the ROM's own preference keys
# (sec_ext_*, k4_*, ichthys_*, ... K4ReadGate.isRomPreferenceKey) must leave no trace there:
#   record   getSettingsChangeHistory(prefKey, user) returns null for a ROM key (insert/updateSystemSetting then write
#            nothing and answer true), and the value it does write is scrubbed of ROM entries left by older builds;
#   single   getSystemSetting: k4History() hands an app a copy of the Setting with the ROM entries removed (a Setting
#            is built on the Global state, only read by packageValueForCallResult/packageSettingForQuery);
#   rows     appendSettingToCursor: the value of a settings_change_history row of an untrusted list caller is scrubbed.
# Samsung readers (SecSettingsIntelligence, Settings: system / platform-signed) are trusted callers and see all.
# The decision logic is K4ReadGate (src/, built to smali/ by src/build.sh, host test src/test/run.sh). Every anchor
# ABORTs the build on a mismatch.
DECODE_APK "system" "system/priv-app/SettingsProvider/SettingsProvider.apk" || ABORT "settings_read_gate: failed to decode SettingsProvider.apk"
python3 - "$APKTOOL_DIR/system/priv-app/SettingsProvider/SettingsProvider.apk" "$SRC_DIR/target/a52sxq/patches/settings_read_gate" << 'PYEOF' || ABORT "settings_read_gate: smali patch failed"
import glob, os, re, shutil, sys
root, patch = sys.argv[1], sys.argv[2]
MARK = "# k4 settings_read_gate"
PKG = "com/android/providers/settings/"
SP = "L" + PKG + "SettingsProvider;"
GATE = "L" + PKG + "K4ReadGate;"
SETTING = "L" + PKG + "SettingsState$Setting;"
STATE = "L" + PKG + "SettingsState;"
REG = "L" + PKG + "SettingsProvider$SettingsRegistry;"

dirs = glob.glob(root + "/smali*/" + PKG)
assert len(dirs) == 1, ("SettingsProvider smali dir", dirs)
sp_path = dirs[0] + "SettingsProvider.smali"
s = open(sp_path).read()

if MARK in s:
    print("  - SettingsProvider already gated")
    sys.exit(0)

# --- what the hooks link against -------------------------------------------------------------------------------------
for need in (".method private getCallingApplicationInfoOrThrow()Landroid/content/pm/ApplicationInfo;",
             "Landroid/content/pm/ApplicationInfo;->isSystemApp()Z",
             "Landroid/content/pm/ApplicationInfo;->isSignedWithPlatformKey()Z",
             "iget-object p0, p0, " + SP + "->mSettingsRegistry:" + REG):
    assert need in s, need
assert re.search(r"^\.field [^\n]*mLock:Ljava/lang/Object;", s, re.M), "mLock"
assert re.search(r"^\.field [^\n]*mSettingsRegistry:" + re.escape(REG), s, re.M), "mSettingsRegistry"
reg = open(dirs[0] + "SettingsProvider$SettingsRegistry.smali").read()
assert ".method public getSettingsLocked(III)" + STATE in reg, "SettingsRegistry.getSettingsLocked(III)"
assert ".method public getNullSetting()" + SETTING in open(dirs[0] + "SettingsState.smali").read(), "getNullSetting"
for need in (".method private getSettingsChangeHistory(Ljava/lang/String;I)Ljava/lang/String;\n    .locals 12\n",
             ".method private static appendSettingToCursor(Landroid/database/MatrixCursor;Ljava/lang/String;"
             "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V\n    .locals 7\n"):
    assert s.count(need) == 1, need
st = open(dirs[0] + "SettingsState$Setting.smali").read()
for need in (".method constructor <init>(" + STATE + "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;"
             "Ljava/lang/String;Ljava/lang/String;ZJZ)V",
             ".method public getDefaultValue()Ljava/lang/String;", ".method public getId()J",
             ".method public getName()Ljava/lang/String;", ".method public getPackageName()Ljava/lang/String;",
             ".method public getTag()Ljava/lang/String;", ".method public getValue()Ljava/lang/String;",
             ".method public isNull()Z", ".method public isDefaultFromSystem()Z",
             ".method public isValuePreservedInRestore()Z"):
    assert need in st, need
assert "$k4" not in s and "K4ReadGate" not in s, "SettingsProvider already mentions the gate"
assert os.path.exists(patch + "/smali/" + PKG + "K4ReadGate.smali"), "smali/K4ReadGate.smali missing: run src/build.sh"
gs = open(patch + "/smali/" + PKG + "K4ReadGate.smali").read()
for sig in ("isHistoryKey(Ljava/lang/String;)Z", "isRomPreferenceKey(Ljava/lang/String;)Z",
            "scrubHistory(Ljava/lang/String;)Ljava/lang/String;",
            "cursorValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
            "isGated(Ljava/lang/String;)Z", "isPrivilegedUid(I)Z", "isUntrusted(IZZ)Z", "begin(Z)V", "end()V",
            "filterNames(Ljava/util/List;)Ljava/util/List;", "note(Ljava/lang/String;I)V"):
    assert ".method public static " + sig in gs, sig

# --- wrap the three single reads and the three lists -----------------------------------------------------------------
STR = "Ljava/lang/String;"
def wrap(s, name, params, ret, body):
    head = ".method private %s(%s)%s\n" % (name, params, ret)
    assert s.count(head) == 1, "anchor: " + head.strip()
    s = s.replace(head, ".method private %s$k4(%s)%s\n" % (name, params, ret), 1)
    new = ".method private %s(%s)%s\n%s.end method\n\n" % (name, params, ret, body)
    i = s.index(".method private %s$k4(" % name)
    return s[:i] + new + s[i:]

def single(name, params, regs):
    # regs: the invoke register list after p0
    args = "{p0, " + ", ".join(regs) + "}"
    return wrap(s_holder[0], name, params, SETTING, (
        "    .locals 1\n\n"
        "    %s\n\n"
        "    invoke-direct {p0, p1}, %s->k4Hides(%s)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :k4_pass\n\n"
        "    invoke-direct {p0}, %s->k4Absent()%s\n\n"
        "    move-result-object p0\n\n"
        "    return-object p0\n\n"
        "    :k4_pass\n"
        "    invoke-direct %s, %s->%s$k4(%s)%s\n\n"
        "    move-result-object p0\n\n"
        "    return-object p0\n") % (MARK, SP, STR, SP, SETTING, args, SP, name, params, SETTING))

def listing(name, params, regs):
    args = "{p0, " + ", ".join(regs) + "}"
    ret = "Landroid/database/Cursor;"
    return wrap(s_holder[0], name, params, ret, (
        "    .locals 2\n\n"
        "    %s\n\n"
        "    invoke-direct {p0}, %s->k4Untrusted()Z\n\n"
        "    move-result v0\n\n"
        "    invoke-static {v0}, %s->begin(Z)V\n\n"
        "    :try_start_k4\n"
        "    invoke-direct %s, %s->%s$k4(%s)%s\n\n"
        "    move-result-object v1\n"
        "    :try_end_k4\n"
        "    .catchall {:try_start_k4 .. :try_end_k4} :catch_k4\n\n"
        "    invoke-static {}, %s->end()V\n\n"
        "    return-object v1\n\n"
        "    :catch_k4\n"
        "    move-exception v1\n\n"
        "    invoke-static {}, %s->end()V\n\n"
        "    throw v1\n") % (MARK, SP, GATE, args, SP, name, params, ret, GATE, GATE))

def system_single():
    head = ".method private getSystemSetting(" + STR + "II)" + SETTING + "\n"
    assert s_holder[0].count(head) == 1, "anchor: " + head.strip()
    s2 = s_holder[0].replace(head, ".method private getSystemSetting$k4(" + STR + "II)" + SETTING + "\n", 1)
    new = head + (
        "    .locals 1\n\n"
        "    %(MARK)s\n\n"
        "    invoke-direct {p0, p1}, %(SP)s->k4Hides(%(STR)s)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :k4_pass\n\n"
        "    invoke-direct {p0}, %(SP)s->k4Absent()%(SETTING)s\n\n"
        "    move-result-object p0\n\n"
        "    return-object p0\n\n"
        "    :k4_pass\n"
        "    invoke-direct {p0, p1, p2, p3}, %(SP)s->getSystemSetting$k4(%(STR)sII)%(SETTING)s\n\n"
        "    move-result-object p1\n\n"
        "    invoke-direct {p0, p1}, %(SP)s->k4History(%(SETTING)s)%(SETTING)s\n\n"
        "    move-result-object p1\n\n"
        "    return-object p1\n.end method\n\n") % dict(MARK=MARK, SP=SP, STR=STR, SETTING=SETTING)
    i = s2.index(".method private getSystemSetting$k4(")
    return s2[:i] + new + s2[i:]

s_holder = [s]
for name, params, regs, fn in (
        ("getGlobalSetting", STR, ("p1",), single),
        ("getSystemSetting", STR + "II", ("p1", "p2", "p3"), None),
        ("getSecureSetting", STR + "II", ("p1", "p2", "p3"), single),
        ("getAllGlobalSettings", "[" + STR, ("p1",), listing),
        ("getAllSystemSettings", "II[" + STR, ("p1", "p2", "p3"), listing),
        ("getAllSecureSettings", "II[" + STR, ("p1", "p2", "p3"), listing)):
    s_holder[0] = system_single() if fn is None else fn(name, params, regs)
s = s_holder[0]

# --- the names list the three list methods walk -----------------------------------------------------------------------
old = (".method private getSettingsNamesLocked(III)Ljava/util/List;\n    .locals 0\n\n"
       "    iget-object p0, p0, " + SP + "->mSettingsRegistry:" + REG + "\n\n"
       "    invoke-virtual {p0, p1, p2, p3}, " + REG + "->getSettingsNamesLocked(III)Ljava/util/List;\n\n"
       "    move-result-object p0\n\n"
       "    return-object p0\n.end method\n")
assert s.count(old) == 1, "anchor: getSettingsNamesLocked(III)"
new = old.replace("    return-object p0\n",
                  "    %s\n\n    invoke-static {p0}, %s->filterNames(Ljava/util/List;)Ljava/util/List;\n\n"
                  "    move-result-object p0\n\n    return-object p0\n" % (MARK, GATE))
s = s.replace(old, new, 1)

# --- settings_change_history: not recorded for ROM keys, ROM entries purged on write, rows scrubbed -----------------------
a = s.index(".method private getSettingsChangeHistory(Ljava/lang/String;I)Ljava/lang/String;\n    .locals 12\n")
b = s.index(".end method", a)
m = s[a:b]
m = m.replace("    .locals 12\n\n", ("    .locals 12\n\n    %s: a ROM preference is not recorded (null = the caller writes nothing)\n"
                                "    invoke-static {p1}, %s->isRomPreferenceKey(Ljava/lang/String;)Z\n\n    move-result v0\n\n"
                                "    if-eqz v0, :k4_record\n\n    const/4 v0, 0x0\n\n    return-object v0\n\n    :k4_record\n") % (MARK, GATE), 1)
join = ("    :cond_4\n    const-string p0, \";\"\n\n    invoke-static {p0, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;"
        "Ljava/lang/Iterable;)Ljava/lang/String;\n\n    move-result-object p0\n")
assert m.count(join) == 1, "anchor: getSettingsChangeHistory join"
m = m.replace(join, join + "\n    %s: purge ROM entries older builds stored\n    invoke-static {p0}, %s->scrubHistory(Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object p0\n" % (MARK, GATE), 1)
s = s[:a] + m + s[b:]

old = (".method private static appendSettingToCursor(Landroid/database/MatrixCursor;Ljava/lang/String;Ljava/lang/String;"
       "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V\n    .locals 7\n")
s = s.replace(old, old + "\n    %s: row value (p3) of settings_change_history for an untrusted list caller\n"
              "    invoke-static {p2, p3}, %s->cursorValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;\n\n"
              "    move-result-object p3\n" % (MARK, GATE), 1)

# --- the three new methods --------------------------------------------------------------------------------------------
methods = """
.method private k4Absent()%(SETTING)s
    .locals 3

    %(MARK)s: what a key that does not exist answers (the Global table's null Setting)
    iget-object v0, p0, %(SP)s->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, %(SP)s->mSettingsRegistry:%(REG)s

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v2}, %(REG)s->getSettingsLocked(III)%(STATE)s

    move-result-object v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :cond_0

    :cond_1

    invoke-virtual {v1}, %(STATE)s->getNullSetting()%(SETTING)s

    move-result-object v1

    :cond_0
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private k4History(%(SETTING)s)%(SETTING)s
    .locals 16

    %(MARK)s: settings_change_history as an app sees it (a copy without the ROM entries; the stored Setting is untouched)
    move-object/from16 v4, p1

    move-object/from16 v15, p0

    if-eqz v4, :cond_ret

    invoke-virtual {v4}, %(SETTING)s->isNull()Z

    move-result v0

    if-nez v0, :cond_ret

    invoke-virtual {v4}, %(SETTING)s->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, %(GATE)s->isHistoryKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ret

    invoke-virtual {v4}, %(SETTING)s->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, %(GATE)s->scrubHistory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eq v2, v3, :cond_ret

    invoke-direct {v15}, %(SP)s->k4Untrusted()Z

    move-result v0

    if-eqz v0, :cond_ret

    iget-object v1, v15, %(SP)s->mLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, v15, %(SP)s->mSettingsRegistry:%(REG)s

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v5, v5}, %(REG)s->getSettingsLocked(III)%(STATE)s

    move-result-object v6

    if-nez v6, :cond_state

    move-object v0, v4

    goto :cond_done

    :cond_state
    new-instance v5, %(SETTING)s

    invoke-virtual {v4}, %(SETTING)s->getName()Ljava/lang/String;

    move-result-object v7

    move-object v8, v3

    invoke-virtual {v4}, %(SETTING)s->getDefaultValue()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4}, %(SETTING)s->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4}, %(SETTING)s->getTag()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4}, %(SETTING)s->isDefaultFromSystem()Z

    move-result v12

    invoke-virtual {v4}, %(SETTING)s->getId()J

    move-result-wide v13

    invoke-virtual {v4}, %(SETTING)s->isValuePreservedInRestore()Z

    move-result v15

    invoke-direct/range {v5 .. v15}, %(SETTING)s-><init>(%(STATE)sLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZJZ)V

    move-object v0, v5

    :cond_done
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_ret
    return-object v4
.end method

.method private k4Hides(Ljava/lang/String;)Z
    .locals 2

    %(MARK)s: gated name and an app as caller (the caller is only looked up for a gated name)
    invoke-static {p1}, %(GATE)s->isGated(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-direct {p0}, %(SP)s->k4Untrusted()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-static {p1, v1}, %(GATE)s->note(Ljava/lang/String;I)V

    :cond_1
    return v0
.end method

.method private k4Untrusted()Z
    .locals 4

    %(MARK)s: the caller is an ordinary app (not uid < 10000, not a system app, not platform-signed)
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, %(GATE)s->isPrivilegedUid(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    invoke-direct {p0}, %(SP)s->getCallingApplicationInfoOrThrow()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroid/content/pm/ApplicationInfo;->isSystemApp()Z

    move-result v1

    invoke-virtual {v3}, Landroid/content/pm/ApplicationInfo;->isSignedWithPlatformKey()Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_0
    invoke-static {v0, v1, v2}, %(GATE)s->isUntrusted(IZZ)Z

    move-result v0

    return v0

    :catch_0
    move-exception v3

    const/4 v1, 0x0

    const/4 v2, 0x0

    goto :goto_0
.end method
""" % dict(SETTING=SETTING, MARK=MARK, SP=SP, REG=REG, STATE=STATE, GATE=GATE)
assert s.endswith(".end method\n"), "SettingsProvider.smali does not end with a method"
s += methods

open(sp_path, "w").write(s)
dst = dirs[0] + "K4ReadGate.smali"
assert not os.path.exists(dst), dst
shutil.copy(patch + "/smali/" + PKG + "K4ReadGate.smali", dst)
print("  - SettingsProvider: 3 single reads, 3 lists, names filter gated; K4ReadGate added")
PYEOF

# Repair persisted ECS ownerless rows before the first read by any consumer.
python3 - "$APKTOOL_DIR/system/priv-app/SettingsProvider/SettingsProvider.apk" "$SRC_DIR/target/a52sxq/patches/settings_read_gate" << 'PYEOF' || ABORT "SettingsProvider: ECS load hook mismatch"
from pathlib import Path
import sys
pkg = "com/android/providers/settings"
[d] = Path(sys.argv[1]).glob("smali*/" + pkg)
state = "L" + pkg + "/SettingsState;"
for name, methods in {
    "SettingsState": ["static isSystemSettingsKey(J)Z", "static getDeviceIdFromKey(J)I",
                      "getSettingLocked(Ljava/lang/String;)L" + pkg + "/SettingsState$Setting;",
                      "insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Z)Z"],
    "SettingsState$Setting": ["getValue()Ljava/lang/String;"]
}.items():
    text = (d / (name + ".smali")).read_text()
    for method in methods:
        assert text.count(".method public " + method + "\n") == 1, method

registry = d / "SettingsProvider$SettingsRegistry.smali"
text = registry.read_text()
start = ".method private ensureSettingsStateLocked(J)V\n"
assert text.count(start) == 1, start
before, body = text.split(start)
body, after = body.split(".end method", 1)
anchor = ("    invoke-direct/range {v1 .. v8}, " + state + "-><init>(Landroid/content/Context;"
          "Ljava/lang/Object;Ljava/io/File;JILandroid/os/Looper;)V\n")
publish = "invoke-virtual {p0, v5, v6, v1}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V"
assert body.count(anchor) == body.count(publish) == 1 and body.index(anchor) < body.index(publish)
assert "move-wide v5, p1" in body[:body.index(anchor)] and "K4EyeComfort" not in text
helper = "K4EyeComfort.smali"
call = "restoreOwnerLocked(" + state + "J)V"
src = Path(sys.argv[2]) / "smali" / pkg / helper
assert src.read_text().count(".method static " + call + "\n") == 1, call
assert not list(Path(sys.argv[1]).glob("smali*/" + pkg + "/" + helper))
(d / helper).write_bytes(src.read_bytes())
hook = "\n    invoke-static {v1, v5, v6}, L" + pkg + "/K4EyeComfort;->" + call + "\n"
registry.write_text(before + start + body.replace(anchor, anchor + hook) + ".end method" + after)
PYEOF
