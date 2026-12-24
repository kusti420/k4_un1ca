# See module.prop.
#
# Evidence (PHONE_A_SERIAL, 9.3.72, 2026-10-23, /mnt/B1/OneUi9/scratch/agents/search/):
#   am force-stop com.android.settings; open Settings search ->
#     Settings pid starts "for content provider SettingsSearchIndexablesProvider", 120 ms later
#     E DatabaseUtils: java.lang.UnsupportedOperationException: Spa environment is not set
#       at SpaSearchRepository.getSearchIndexablePageList <- SearchFeatureProviderImpl lambda (lazy)
#       <- SettingsSearchIndexablesProvider.queryNonIndexableKeys / queryDynamicRawData
#     D SpaEnvironment: reset  (SettingsApplication$$ExternalSyntheticLambda1 case 1, ThreadUtils background) +20 ms
#     SettingsIntelligence: "Cannot add index data for Uri: content://com.android.settings/settings/non_indexables_key"
#     -> updateDataInDatabase "[D - E] com.android.settings_pd_extra_dim" and 703 more rows; prefs_index enabled
#        1846 -> 2550 of 2827; "Maximum privacy protection" (Privacy display, no such panel here) shows up in search.
# Verify after flashing (phone unlocked): am force-stop com.android.settings, open search, type "maximum privacy"
# -> no result; logcat -d | grep -E "Spa environment is not set|SpaEnvWait|D - E\] com.android.settings_pd"
# -> only "SpaEnvWait: search provider waited for the Spa environment", no D - E lines.
SECSETTINGS="system/priv-app/SecSettings/SecSettings.apk"
SSI="system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk"
DECODE_APK "system" "$SECSETTINGS" || ABORT "Failed to decode $SECSETTINGS"
DECODE_APK "system" "$SSI" || ABORT "Failed to decode $SSI"
LOG "- Settings search: keep unavailable settings hidden when Settings was not running"
python3 - "$APKTOOL_DIR/system/${SECSETTINGS//system\//}" "$APKTOOL_DIR/system/${SSI//system\//}" << 'PYEOF' || ABORT "Failed to patch the Settings search cold start"
import glob, os, re, subprocess, sys
SS, SSI = sys.argv[1], sys.argv[2]

def one(root, rel):
    hits = glob.glob(root + "/smali*/" + rel)
    assert len(hits) == 1, "%s: %d" % (rel, len(hits))
    return hits[0]

def method(s, sig):
    m = re.search(r"^\.method [^\n]*" + re.escape(sig) + r"\n.*?^\.end method\n", s, re.M | re.S)
    assert m, "method " + sig
    return m

def sub_once(body, old, new, what):
    assert body.count(old) == 1, "%s: %d matches" % (what, body.count(old))
    return body.replace(old, new)

# ---- 1. SecSettings: SpaSearchRepository.getSearchIndexablePageList waits for the Spa environment ----
WAIT = "Lcom/samsung/android/settings/search/SpaEnvWait;"
ENV = "Lcom/android/settingslib/spa/framework/common/SpaEnvironmentFactory;->spaEnvironment:Lcom/android/settings/spa/SettingsSpaEnvironment;"
f = one(SS, "com/android/settingslib/spa/search/SpaSearchRepository.smali")
s = open(f).read()
m = method(s, " getSearchIndexablePageList()Ljava/util/List;")
body = m.group(0)
if WAIT in body:
    print("  - SpaSearchRepository already patched")
else:
    assert body.count(ENV) == 1, "getSearchIndexablePageList: %d spaEnvironment reads" % body.count(ENV)
    assert "Spa environment is not set" in s or "Gson$$ExternalSyntheticBUOutline0" in body, "unexpected not-set handling"
    old = "    sget-object v0, " + ENV + "\n"
    body = sub_once(body, old, "    invoke-static {}, " + WAIT + "->await()V\n\n" + old, "spaEnvironment read")
    s = s[:m.start()] + body + s[m.end():]
    open(f, "w").write(s)
# the field the helper checks must exist with this exact type
fe = open(one(SS, "com/android/settingslib/spa/framework/common/SpaEnvironmentFactory.smali")).read()
assert ".field public static spaEnvironment:Lcom/android/settings/spa/SettingsSpaEnvironment;" in fe, "SpaEnvironmentFactory.spaEnvironment"

dst = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(f))))))
stale = [p for p in glob.glob(SS + "/smali*/com/samsung/android/settings/search/SpaEnvWait.smali")
         if not p.startswith(dst + "/")]
assert not stale, "SpaEnvWait in another dex dir: " + ", ".join(stale)
os.makedirs(dst + "/com/samsung/android/settings/search", exist_ok=True)
open(dst + "/com/samsung/android/settings/search/SpaEnvWait.smali", "w").write("""\
.class public final Lcom/samsung/android/settings/search/SpaEnvWait;
.super Ljava/lang/Object;
.source "SpaEnvWait.java"


# SettingsApplication sets SpaEnvironmentFactory.spaEnvironment on a background thread at the end of onCreate; the
# search provider can be called (binder thread) before that when the search starts the Settings process. The thread
# that sets the field opens the latch right after it, and binder threads wait on the latch. Should that thread die
# before, the call fails after 3 s as in stock. The main thread never waits (stock behaviour there).
.field private static final sSet:Ljava/util/concurrent/CountDownLatch;


.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    sput-object v0, Lcom/samsung/android/settings/search/SpaEnvWait;->sSet:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method

.method public static ready()V
    .locals 1

    sget-object v0, Lcom/samsung/android/settings/search/SpaEnvWait;->sSet:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public static await()V
    .locals 4

    sget-object v0, """ + ENV + """

    if-nez v0, :done

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :done

    sget-object v0, Lcom/samsung/android/settings/search/SpaEnvWait;->sSet:Ljava/util/concurrent/CountDownLatch;

    const-wide/16 v1, 0x3

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    :try_start_0
    invoke-virtual {v0, v1, v2, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :timeout

    goto :ready

    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    return-void

    :ready
    const-string v0, "SpaEnvWait"

    const-string v1, "search provider waited for the Spa environment"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :timeout
    const-string v0, "SpaEnvWait"

    const-string v1, "Spa environment still not set after 3 s"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :done
    return-void
.end method
""")

# ---- 1b. SecSettings: the thread that sets the field opens the latch. It must be the only place that sets it ----
setters = subprocess.run(["grep", "-rlF", "--include=*.smali", "sput-object v1, " + ENV] + sorted(glob.glob(SS + "/smali*")),
                         stdout=subprocess.PIPE, text=True).stdout.split("\n")[:-1]
others = subprocess.run(["grep", "-rhE", "--include=*.smali", "^ *sput-object .*SpaEnvironmentFactory;->spaEnvironment:"]
                        + sorted(glob.glob(SS + "/smali*")), stdout=subprocess.PIPE, text=True).stdout.split("\n")[:-1]
assert len(setters) == 1 and len(others) == 1, "SpaEnvironmentFactory.spaEnvironment is set in %s (%d places)" % (setters, len(others))
s = open(setters[0]).read()
put = "    sput-object v1, " + ENV + "\n"
opened = put + "\n    invoke-static {}, " + WAIT + "->ready()V\n"
if opened not in s:
    assert WAIT not in s, "unexpected SpaEnvWait call in " + setters[0]
    s = sub_once(s, put, opened, "spaEnvironment write")
    open(setters[0], "w").write(s)

# ---- 2. SecSettingsIntelligence: a failed non-indexable query is "unknown", not "everything available" ----
f = one(SSI, "com/android/settings/intelligence/search/indexing/PreIndexDataCollector.smali")
s = open(f).read()
m = method(s, " getNonIndexablesKeys(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;)Ljava/util/List;")
body = m.group(0)
MARK = "    # k4: no cursor -> null (keep the previous availability)\n"
if MARK in body:
    print("  - getNonIndexablesKeys already patched")
else:
    old = ('    const-string p1, "Cannot add index data for Uri: "\n\n'
           '    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V\n\n'
           '    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;\n\n'
           '    move-result-object p1\n\n'
           '    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;\n\n'
           '    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n'
           '    move-result-object p0\n\n'
           '    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I\n\n'
           '    return-object v3\n')
    new = old[:-len('    return-object v3\n')] + MARK + '    const/4 v3, 0x0\n\n    return-object v3\n'
    body = sub_once(body, old, new, "getNonIndexablesKeys null-cursor branch")
    assert body.count("return-object v3\n") == 2, "getNonIndexablesKeys: return paths changed"
    s = s[:m.start()] + body + s[m.end():]

for name, getter in (("addNonIndexablesKeysFromRemoteProvider", "getNonIndexablesKeysFromRemoteProvider"),
                     ("addSecNonIndexablesKeysFromRemoteProvider", "getSecNonIndexablesKeysFromRemoteProvider")):
    m = method(s, " %s(Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/intelligence/search/indexing/PreIndexData;)V" % name)
    body = m.group(0)
    if ":sec_ext_have_keys" in body:
        print("  - %s already patched" % name)
        continue
    old = ("    invoke-virtual {p0, p1, p2}, Lcom/android/settings/intelligence/search/indexing/PreIndexDataCollector;->%s(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;\n\n"
           "    move-result-object p0\n\n" % getter)
    new = old + "    if-nez p0, :sec_ext_have_keys\n\n    return-void\n\n    :sec_ext_have_keys\n"
    body = sub_once(body, old, new, name)
    assert body.count("addNonIndexableKeysForAuthority(") == 1, name + ": authority put changed"
    s = s[:m.start()] + body + s[m.end():]

# the two getters must still hand the list through unchanged (null reaches the add* methods)
for getter in ("getNonIndexablesKeysFromRemoteProvider", "getSecNonIndexablesKeysFromRemoteProvider"):
    b = method(s, " %s(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;" % getter).group(0)
    i = b.index("->getNonIndexablesKeys(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;)Ljava/util/List;")
    tail = b[i:i + 400]
    assert re.search(r"\n\n    move-result-object (\w+)\n(    :try_end_\d+\n    \.catch [^\n]+\n)?\n    return-object \1\n", tail), \
        getter + ": result not returned directly"
open(f, "w").write(s)

# ---- 3. Full indexing: join static rows to completed exclusion queries ----
# Both the regular collector and the enhanced Samsung path have finished here.
# The converter treats a missing answer like an explicit empty one. Keep only
# authorities with an answer, and reuse the donor's provider-version invalidation
# so the next search retries an incomplete build. Incremental refresh stays async.
path = "com/android/settings/intelligence/search/indexing/"
prefix = "L" + path + "PreIndexData;"
data = open(one(SSI, path + "PreIndexData.smali")).read()
for field in (".field public mSecSettingsIndexingFailed:Z",
              ".method public getDataToUpdate()Ljava/util/Map;",
              ".method public getNonIndexableKeys()Ljava/util/Map;"):
    if field not in data:
        raise ValueError(field)

f = one(SSI, path + "DatabaseIndexingManager.smali")
s = open(f).read()
m = method(s, " performIndexing(L" + path + "IndexingCallback;L" + path + "DatabaseIndexingManager$IndexingTask;I)V")
body = m.group(0)
anchor = ("    invoke-virtual/range {v0 .. v5}, L" + path + "DatabaseIndexingManager;->getIndexDataFromProviders("
          "L" + path + "IndexingCallback;Ljava/util/List;Ljava/util/List;ZI)" + prefix + "\n\n"
          "    move-result-object v1\n")
# v4 is fullIndex. v3 and v5 are scratch after collection.
guard = f"""
    if-eqz v4, :k4_exclusions_checked
    invoke-virtual {{v1}}, {prefix}->getDataToUpdate()Ljava/util/Map;
    move-result-object v3
    invoke-interface {{v3}}, Ljava/util/Map;->keySet()Ljava/util/Set;
    move-result-object v3
    invoke-virtual {{v1}}, {prefix}->getNonIndexableKeys()Ljava/util/Map;
    move-result-object v5
    invoke-interface {{v5}}, Ljava/util/Map;->keySet()Ljava/util/Set;
    move-result-object v5
    invoke-interface {{v3, v5}}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z
    move-result v3
    if-eqz v3, :k4_exclusions_checked
    const/4 v3, 0x1
    iput-boolean v3, v1, {prefix}->mSecSettingsIndexingFailed:Z
    :k4_exclusions_checked
"""
if body.count(anchor) != 1 or "->isSecSettingsIndexingFailed()Z" not in body:
    raise ValueError("performIndexing collection or failure handling changed")
if anchor + guard not in body:
    if ":k4_exclusions_checked" in body:
        raise ValueError("unexpected exclusion guard")
    body = body.replace(anchor, anchor + guard)
    open(f, "w").write(s[:m.start()] + body + s[m.end():])
PYEOF
unset SECSETTINGS SSI
