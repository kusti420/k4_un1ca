# See module.prop.
JAR="system/framework/services.jar"
DECODE_APK "system" "$JAR" || ABORT "notif_policy_unchanged: failed to decode $JAR"
LOG "- Writing the notification settings file only when it changed"
python3 - "$APKTOOL_DIR/system/${JAR//system\//}" << 'PYEOF' || ABORT "notif_policy_unchanged: smali patch failed"
import glob, hashlib, re, sys
PKG = "com/android/server/notification/NotificationManagerService"
NMS = "L" + PKG + ";"

def load(name):
    hits = glob.glob(sys.argv[1] + "/smali*/" + name + ".smali")
    assert len(hits) == 1, "%s: %d" % (name, len(hits))
    return hits[0], open(hits[0]).read()

def method(text, head):
    m = list(re.finditer(r"^" + re.escape(head) + r"\n.*?^\.end method$", text, re.M | re.S))
    assert len(m) == 1, "%s: %d" % (head, len(m))
    return m[0]

# 1. The writer of notification_policy.xml.
path, s = load(PKG + "$SaveFileRunnable")
m = method(s, ".method public final run()V")
plain = "\n".join(l.strip() for l in m[0].split("\n") if l.strip() and not l.strip().startswith(".line"))
R = "L" + PKG + "$SaveFileRunnable;"
AF = "Landroid/util/AtomicFile;"
SER = "Lcom/android/modules/utils/TypedXmlSerializer;"
ALL = "    .catchall {:try_start_%d .. :try_end_%d} :catchall_0\n"
IOE = "    .catch Ljava/io/IOException; {:try_start_%d .. :try_end_%d} :catch_%d\n"
new = f""".method public final run()V
    .locals 7

    iget-object v0, p0, {R}->mAtomicFile:{AF}

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {{v1}}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-static {{v1}}, Landroid/util/Xml;->resolveSerializer(Ljava/io/OutputStream;){SER}

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v4, 0x0

    invoke-interface {{v2, v4, v3}}, {SER}->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    iget-object v3, p0, {R}->this$0:{NMS}

    const/4 v5, 0x0

    const/4 v6, -0x1

    invoke-virtual {{v3, v2, v5, v6, v4}}, {NMS}->writePolicyXml({SER}ZILandroid/app/backup/BackupRestoreEventLogger;)V

    invoke-interface {{v2}}, {SER}->endDocument()V

    invoke-virtual {{v1}}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_0
{IOE % (0, 0, 1)}{ALL % (0, 0)}
    :try_start_1
    invoke-virtual {{v0}}, {AF}->readFully()[B

    move-result-object v2

    invoke-static {{v1, v2}}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2
    :try_end_1
{IOE % (1, 1, 2)}{ALL % (1, 1)}
    if-eqz v2, :cond_0

    :try_start_2
    monitor-exit v0
    :try_end_2
{ALL % (2, 2)}
    return-void

    :catch_2
    move-exception v2

    :cond_0
    :try_start_3
    invoke-virtual {{v0}}, {AF}->startWrite()Ljava/io/FileOutputStream;

    move-result-object v2
    :try_end_3
{IOE % (3, 3, 1)}{ALL % (3, 3)}
    :try_start_4
    invoke-virtual {{v2, v1}}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {{v0, v2}}, {AF}->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_4
{IOE % (4, 4, 0)}{ALL % (4, 4)}
    goto :goto_0

    :catch_0
    move-exception v3

    :try_start_5
    const-string/jumbo v4, "NotificationService"

    const-string v5, "Failed to save file, restoring backup"

    invoke-static {{v4, v5, v3}}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {{v0, v2}}, {AF}->failWrite(Ljava/io/FileOutputStream;)V

    :goto_0
    monitor-exit v0
    :try_end_5
{ALL % (5, 5)}
    iget-object p0, p0, {R}->this$0:{NMS}

    invoke-virtual {{p0}}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {{p0}}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {{p0}}, Landroid/app/backup/BackupManager;->dataChanged(Ljava/lang/String;)V

    return-void

    :catch_1
    move-exception p0

    :try_start_6
    const-string/jumbo v1, "NotificationService"

    const-string v2, "Failed to save file"

    invoke-static {{v1, v2, p0}}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    monitor-exit v0
    :try_end_6
{ALL % (6, 6)}
    return-void

    :catchall_0
    move-exception p0

    :try_start_7
    monitor-exit v0
    :try_end_7
{ALL % (7, 7)}
    throw p0
.end method"""
if m[0] == new:
    print("  - writer already compares")
else:
    got = hashlib.sha256(plain.encode()).hexdigest()
    assert got == "6ba25dc4527733f28c050b9d5141e69eea65a9e0c2036a300453aed76d17446f", "SaveFileRunnable.run changed: " + got
    open(path, "w").write(s[:m.start()] + new + s[m.end():])
    print("  - notification_policy.xml: compared before it is written")

# 2. Save for every channel that changed, not only for the last one of the list. handleSavePolicyFile only
#    queues one delayed write, so more calls do not mean more writes.
path, s = load(PKG + "$Stub")
m = method(s, ".method public final createNotificationChannelsImpl(Ljava/lang/String;ILandroid/content/pm/ParceledListSlice;I)V")
b = m[0]
get = "    iget-object %s, v0, L" + PKG + "$Stub;->this$0:" + NMS + "\n\n"
save = "    invoke-virtual {%s}, " + NMS + "->handleSavePolicyFile()V\n\n"
seen = r"(PreferencesHelper;->createNotificationChannel\([^\n]*\)Z\n\n    move-result v1\n\n    if-eqz v1, :cond_\w+\n\n(?:    \.line \d+\n)?)"
hit = list(re.finditer(seen, b))
assert len(hit) == 1, "createNotificationChannel calls: %d" % len(hit)
rest = b[hit[0].end():]
add = get % "v5" + save % "v5"
if rest.startswith(add):
    print("  - channel lists already saved")
else:
    assert b.count("->handleSavePolicyFile()V") == 1, "savers"
    # v5 is free here: the next instruction loads it.
    assert re.sub(r"^(    \.line \d+\n)", "", rest).startswith(get % "v5"), "v5 is in use: " + rest[:200]
    b = b[:hit[0].end()] + add + rest
    open(path, "w").write(s[:m.start()] + b + s[m.end():])
    print("  - createNotificationChannels: every changed channel is saved")
PYEOF
