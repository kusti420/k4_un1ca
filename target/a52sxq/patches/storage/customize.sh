# NandswapManager (RAM Plus zram writeback): StorageManagerService's H_SYSTEM_READY sets the boot quota and then
# schedules two JobScheduler jobs, which hung that handler on this port (see module.prop). schedNextUpdateAverage (the
# bigdata average job) stays a no-op. schedNextLimitReset's job (id 0x32d, every 24 h) was the only thing that tops up
# /sys/block/zram0/writeback_limit (setDailyQuota(false): min(3 x quota, remaining + quota)), so without it writeback
# stops for good once the boot limit is used up. SecNandswapQuota does the same top-up without JobScheduler: a check
# on BackgroundThread every hour, a top-up once 24 h of elapsed realtime (sleep included) have passed since the last.
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/NandswapManager.smali" "null" "schedNextUpdateAverage()V"
DECODE_APK "system" "system/framework/services.jar" || ABORT "Failed to decode services.jar"
python3 - "$APKTOOL_DIR/system/framework/services.jar" << 'PYEOF' || ABORT "Failed to patch NandswapManager.schedNextLimitReset"
import glob, os, re, sys
root = sys.argv[1]
hits = glob.glob(root + "/smali*/com/android/server/NandswapManager.smali")
assert len(hits) == 1, "NandswapManager: %d" % len(hits)
f = hits[0]
s = open(f).read()
NM = "Lcom/android/server/NandswapManager;"
K4 = "Lcom/android/server/SecNandswapQuota;"
assert re.search(r"^\.method public static setDailyQuota\(Z\)Z$", s, re.M), "NandswapManager.setDailyQuota(Z)Z"
m = re.search(r"^\.method public static schedNextLimitReset\(\)V\n.*?^\.end method\n", s, re.M | re.S)
assert m, "NandswapManager.schedNextLimitReset()V"
body = m.group(0)
new = (".method public static schedNextLimitReset()V\n"
       "    .locals 0\n\n"
       "    invoke-static {}, %s->start()V\n\n"
       "    return-void\n"
       ".end method\n" % K4)
if body == new:
    print("  - schedNextLimitReset already patched")
else:
    # the stock body: the 24 h one-shot job 0x32d through JobScheduler
    for need in ("const/16 v2, 0x32d", "const-wide/32 v2, 0x5265c00", "Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I"):
        assert need in body, "schedNextLimitReset is not the stock job scheduler: " + need
    s = s[:m.start()] + new + s[m.end():]
    print("  - schedNextLimitReset -> SecNandswapQuota.start()")

# Only daily refills pass through this read/add path. Boot restores the saved
# balance via :goto_7 and must still start the scheduler on a restore error.
old = """    :catch_3
    const-string v0, "Failed to read quota from /sys/block/zram0/writeback_limit"

    invoke-static {v5, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6
    add-int/2addr v3, v4

    invoke-static {p0, v3}, Ljava/lang/Math;->min(II)I

    move-result p0

    :goto_7"""
error, add = old.split("    :goto_6")
fixed = error + """    const/4 v0, 0x0

    return v0

    :goto_6""" + add.split("    :goto_7")[0] + """    invoke-static {v1, p0}, Lcom/android/server/SecNandswapQuota;->writeQuota(Ljava/lang/String;I)Z

    move-result v0

    return v0

    :goto_7"""
assert s.count(old) + s.count(fixed) == 1, "unexpected daily quota refill"
if s.count(old) == 1:
    s = s.replace(old, fixed)
open(f, "w").write(s)
dst = os.path.join(os.path.dirname(f), "SecNandswapQuota.smali")
stale = [p for p in glob.glob(root + "/smali*/com/android/server/SecNandswapQuota.smali") if p != dst]
assert not stale, "stale helper copies: %s" % stale
open(dst, "w").write("""\
.class public final %(K4)s
.super Ljava/lang/Object;
.source "SecNandswapQuota.java"

# interfaces
.implements Ljava/lang/Runnable;


# a52sxq storage patch: the daily zram writeback quota top-up of NandswapManager's job 0x32d without JobScheduler.
# start() (from schedNextLimitReset, i.e. after the boot quota was set) posts one check per hour on BackgroundThread;
# once 24 h of elapsed realtime have passed since the last top-up (or start), setDailyQuota(false) runs again.

# static fields
.field private static sLast:J

.field private static sStarted:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static start()V
    .locals 5

    const-class v0, %(K4)s

    monitor-enter v0

    :try_start_0
    sget-boolean v1, %(K4)s->sStarted:Z

    if-nez v1, :cond_done

    const/4 v1, 0x1

    sput-boolean v1, %(K4)s->sStarted:Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sput-wide v2, %(K4)s->sLast:J

    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, %(K4)s

    invoke-direct {v2}, %(K4)s-><init>()V

    const-wide/32 v3, 0x36ee80

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_done
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# zram writeback_limit_store commits the entire decimal value or fails.
# Use one syscall so a later close error cannot turn a credit into a retry.
.method public static writeQuota(Ljava/lang/String;I)Z
    .locals 4

    const/4 v0, 0x0

    :try_start
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    array-length v3, v1

    sget v2, Landroid/system/OsConstants;->O_WRONLY:I

    sget p1, Landroid/system/OsConstants;->O_CLOEXEC:I

    or-int/2addr v2, p1

    const/4 p1, 0x0

    invoke-static {p0, v2, p1}, Landroid/system/Os;->open(Ljava/lang/String;II)Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-static {v0, v1, p1, v3}, Landroid/system/Os;->write(Ljava/io/FileDescriptor;[BII)I

    move-result v2
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :error

    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    if-ne v2, v3, :failed

    const/4 v0, 0x1

    return v0

    :error
    move-exception v1

    if-eqz v0, :log

    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    :log
    const-string v2, "NandswapManager"

    invoke-static {v2, p0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :failed
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public run()V
    .locals 6

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, %(K4)s->sLast:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x5265c00

    cmp-long v2, v2, v4

    if-ltz v2, :cond_wait

    const/4 v2, 0x0

    invoke-static {v2}, %(NM)s->setDailyQuota(Z)Z

    move-result v2

    if-eqz v2, :cond_wait

    sput-wide v0, %(K4)s->sLast:J
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :cond_wait

    :catch_0
    move-exception v0

    const-string v1, "NandswapManager"

    const-string v2, "daily quota top-up failed"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_wait
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const-wide/32 v1, 0x36ee80

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
""" % dict(K4=K4, NM=NM))
print("  - helper %s" % os.path.relpath(dst, root))
PYEOF

# Samsung LockSettingsService passes the Gatekeeper auth token (HAT) to vold's unlockCeStorage when
# ro.product.first_api_level <= 30 (legacy auth-bound CE keys). The A52s launched on R, but the One UI 9 vold (found on the Fold8 base) rejects
# tokens ("Vold doesn't use auth tokens, but non-empty token passed") -> EINVAL -> user 0 never unlocks after a
# reboot with a PIN ("Phone is starting..."). Take the token-less path regardless of first API level.
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali_classes2/com/android/server/locksettings/LockSettingsService.smali" "replace" \
    'unlockCeStorage(ILcom/android/server/locksettings/SyntheticPasswordManager$SyntheticPassword;)V' \
    'const/16 v4, 0x1e' \
    'const/4 v4, 0x0'
