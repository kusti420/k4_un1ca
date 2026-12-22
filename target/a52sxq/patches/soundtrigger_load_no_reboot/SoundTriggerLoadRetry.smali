.class public final Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;
.super Ljava/lang/Object;
.source "SoundTriggerLoadRetry.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;,
        Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;
    }
.end annotation


# static fields
.field private static final ARM_BACKOFF:Ljava/lang/Runnable;

.field private static final AUDIO_IDLE_DELAY_MS:J = 0x1388L

.field private static final AUDIO_ONLY_MAX_MS:J = 0x1b7740L

.field private static final AUDIO_STARTED:Ljava/lang/Runnable;

.field private static final AUDIO_STOPPED:Ljava/lang/Runnable;

.field private static final BACKOFF_FIRE:Ljava/lang/Runnable;

.field private static final BACKOFF_MS:[J

.field private static final BACKOFF_RESET_MS:J = 0xdbba0L

.field private static final CALL_END_DELAY_MS:J = 0x7530L

.field private static final CALL_STATE_UNKNOWN:I = -0x1

.field private static final CHECK_HUNG:Ljava/lang/Runnable;

.field private static final CHECK_HUNG_MAX:Ljava/lang/Runnable;

.field private static final ENFORCER_TAG:Ljava/lang/String; = "SoundTriggerHalEnforcer"

.field private static final EXECUTOR:Ljava/util/concurrent/Executor;

.field private static final FIRE:Ljava/lang/Runnable;

.field private static final HUNG_IN_CALL_MAX_MS:J = 0xafc8L

.field private static final INTERNAL_ERROR:I = 0x5

.field private static final MODE_UNKNOWN:I = -0x64

.field private static final NORMAL_GRACE_MS:J = 0xbb8L

.field private static final OWED_CHECK:Ljava/lang/Runnable;

.field private static final OWED_CHECK_MS:J = 0xea60L

.field private static final POLL_MS:J = 0x1388L

.field private static final REGISTER_FAST_TRIES:I = 0x3c

.field private static final REGISTER_RETRY_FAST_MS:J = 0x3e8L

.field private static final REGISTER_RETRY_MS:J = 0x3a98L

.field private static final REGISTER_STATE:Ljava/lang/Runnable;

.field private static final RESOURCE_CONTENTION:I = 0x1

.field private static final RESYNC:Ljava/lang/Runnable;

.field private static final SCREEN_OFF:Ljava/lang/Runnable;

.field private static final SCREEN_OFF_DELAY_MS:J = 0x7d0L

.field private static final SIGNALS:Ljava/lang/Runnable;

.field private static final STATE_EXECUTOR:Ljava/util/concurrent/Executor;

.field private static final TAG:Ljava/lang/String; = "SoundTriggerLoadRetry"

.field private static final UNKNOWN_FALLBACK_MS:J = 0xdbba0L

.field private static final WATCHDOG_MS:J = 0xbb8L

.field private static final WATCHDOG_TAG:Ljava/lang/String; = "SoundTriggerHalWatchdog"

.field private static volatile sAm:Landroid/media/AudioManager;

.field private static volatile sAudioActive:Z

.field private static sAudioOnlySince:J

.field private static sAudioSignalsFailed:Z

.field private static sBackoffStep:I

.field private static final sCallbacks:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Ljava/lang/Object;",
            "Lcom/android/server/soundtrigger_middleware/ISoundTriggerHal$GlobalCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static sCbHandler:Landroid/os/Handler;

.field private static sCheckedEpisode:J

.field private static final sClosed:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final sEpisode:Ljava/util/concurrent/atomic/AtomicLong;

.field private static sHandler:Landroid/os/Handler;

.field private static final sHung:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Ljava/lang/Object;",
            "Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;",
            ">;"
        }
    .end annotation
.end field

.field private static sLastRefusal:J

.field private static final sLock:Ljava/lang/Object;

.field private static volatile sMode:I

.field private static volatile sModeWatched:Z

.field private static final sOwed:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static sOwedSeenFree:Z

.field private static final sPending:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static sPlaybackReady:Z

.field private static sPlaybackWatched:Z

.field private static sReason:Ljava/lang/String;

.field private static sRecordingReady:Z

.field private static sRecordingWatched:Z

.field private static sScreenWatched:Z

.field private static volatile sSignalsUnknown:Z

.field private static volatile sSignalsUnknownSince:J

.field private static sStateHandler:Landroid/os/Handler;

.field private static sStateRegisterTries:I

.field private static final sSubCalls:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;",
            ">;"
        }
    .end annotation
.end field

.field private static sSubs:Landroid/telephony/SubscriptionManager;

.field private static sTel:Landroid/telephony/TelephonyManager;

.field private static volatile sTelBusy:Z

.field private static sTelFailed:Z

.field private static sTelWatched:Z

.field private static sUnknownSince:J

.field private static volatile sVoicePlayback:Z

.field private static volatile sVoiceRecording:Z

.field private static sWakeLock:Landroid/os/PowerManager$WakeLock;

.field private static sWakeUntil:J


# direct methods
.method static bridge synthetic -$$Nest$sfgetBACKOFF_FIRE()Ljava/lang/Runnable;
    .registers 1

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->BACKOFF_FIRE:Ljava/lang/Runnable;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetBACKOFF_MS()[J
    .registers 1

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->BACKOFF_MS:[J

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetFIRE()Ljava/lang/Runnable;
    .registers 1

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->FIRE:Ljava/lang/Runnable;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetSCREEN_OFF()Ljava/lang/Runnable;
    .registers 1

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->SCREEN_OFF:Ljava/lang/Runnable;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsBackoffStep()I
    .registers 1

    sget v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sBackoffStep:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetsHandler()Landroid/os/Handler;
    .registers 1

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsLastRefusal()J
    .registers 2

    sget-wide v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLastRefusal:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$sfgetsReason()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sReason:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsStateHandler()Landroid/os/Handler;
    .registers 1

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sStateHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsBackoffStep(I)V
    .registers 1

    sput p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sBackoffStep:I

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLastRefusal(J)V
    .registers 2

    sput-wide p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLastRefusal:J

    return-void
.end method

.method static bridge synthetic -$$Nest$smacquire(J)V
    .registers 2

    invoke-static {p0, p1}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->acquire(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcheckHung()V
    .registers 0

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->checkHung()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcheckHungMax()V
    .registers 0

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->checkHungMax()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smfire(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->fire(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smonCallSignals()V
    .registers 0

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->onCallSignals()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smonMode(I)V
    .registers 1

    invoke-static {p0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->onMode(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smonPlayback(Ljava/util/List;)V
    .registers 1

    invoke-static {p0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->onPlayback(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smonRecording(Ljava/util/List;)V
    .registers 1

    invoke-static {p0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->onRecording(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smowedCheck()V
    .registers 0

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->owedCheck()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smregisterState()V
    .registers 0

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->registerState()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smresync()V
    .registers 0

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->resync()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smschedule(JLjava/lang/String;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->schedule(JLjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsyncSubscriptions()V
    .registers 0

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->syncSubscriptions()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smupdateTelephony()V
    .registers 0

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->updateTelephony()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 133
    const/4 v0, 0x6

    new-array v0, v0, [J

    fill-array-data v0, :array_ac

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->BACKOFF_MS:[J

    .line 193
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    .line 195
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sCallbacks:Ljava/util/IdentityHashMap;

    .line 197
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sPending:Ljava/util/IdentityHashMap;

    .line 199
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwed:Ljava/util/IdentityHashMap;

    .line 201
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    .line 207
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sClosed:Ljava/util/WeakHashMap;

    .line 235
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSubCalls:Ljava/util/HashMap;

    .line 237
    const/16 v0, -0x64

    sput v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sMode:I

    .line 245
    const-wide/high16 v0, -0x4000000000000000L    # -2.0

    sput-wide v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLastRefusal:J

    .line 268
    new-instance v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$1;

    invoke-direct {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$1;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->FIRE:Ljava/lang/Runnable;

    .line 275
    new-instance v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$2;

    invoke-direct {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$2;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->ARM_BACKOFF:Ljava/lang/Runnable;

    .line 288
    new-instance v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$3;

    invoke-direct {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$3;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->BACKOFF_FIRE:Ljava/lang/Runnable;

    .line 294
    new-instance v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$4;

    invoke-direct {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$4;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->REGISTER_STATE:Ljava/lang/Runnable;

    .line 300
    new-instance v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$5;

    invoke-direct {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$5;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->SIGNALS:Ljava/lang/Runnable;

    .line 306
    new-instance v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$6;

    invoke-direct {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$6;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    .line 312
    new-instance v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$7;

    invoke-direct {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$7;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->OWED_CHECK:Ljava/lang/Runnable;

    .line 322
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sEpisode:Ljava/util/concurrent/atomic/AtomicLong;

    .line 326
    new-instance v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$8;

    invoke-direct {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$8;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->CHECK_HUNG:Ljava/lang/Runnable;

    .line 332
    new-instance v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$9;

    invoke-direct {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$9;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->EXECUTOR:Ljava/util/concurrent/Executor;

    .line 338
    new-instance v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$10;

    invoke-direct {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$10;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->STATE_EXECUTOR:Ljava/util/concurrent/Executor;

    .line 576
    new-instance v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$11;

    invoke-direct {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$11;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->CHECK_HUNG_MAX:Ljava/lang/Runnable;

    .line 1053
    new-instance v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$19;

    invoke-direct {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$19;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->AUDIO_STARTED:Ljava/lang/Runnable;

    .line 1059
    new-instance v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$20;

    invoke-direct {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$20;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->AUDIO_STOPPED:Ljava/lang/Runnable;

    .line 1065
    new-instance v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$21;

    invoke-direct {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$21;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->SCREEN_OFF:Ljava/lang/Runnable;

    return-void

    nop

    :array_ac
    .array-data 8
        0x2710
        0x7530
        0xea60
        0x1d4c0
        0x493e0
        0x927c0
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 345
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static acquire(J)V
    .registers 7

    .line 1100
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sub-long v0, p0, v0

    .line 1101
    sget-wide v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sWakeUntil:J

    cmp-long v2, p0, v2

    if-lez v2, :cond_3e

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_13

    goto :goto_3e

    .line 1103
    :cond_13
    :try_start_13
    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sWakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v2, :cond_34

    .line 1104
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/ActivityThread;->getSystemContext()Landroid/app/ContextImpl;

    move-result-object v2

    const-class v3, Landroid/os/PowerManager;

    .line 1105
    invoke-virtual {v2, v3}, Landroid/app/ContextImpl;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    .line 1106
    const-string v3, "SoundTriggerLoadRetry"

    const/4 v4, 0x1

    invoke-virtual {v2, v4, v3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    .line 1107
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 1108
    sput-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 1110
    :cond_34
    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v2, v0, v1}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 1111
    sput-wide p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sWakeUntil:J
    :try_end_3b
    .catchall {:try_start_13 .. :try_end_3b} :catchall_3c

    .line 1114
    goto :goto_3d

    .line 1112
    :catchall_3c
    move-exception p0

    .line 1115
    :goto_3d
    return-void

    .line 1101
    :cond_3e
    :goto_3e
    return-void
.end method

.method private static callBySignals()Z
    .registers 6

    .line 516
    sget-boolean v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelBusy:Z

    const/4 v1, 0x1

    if-nez v0, :cond_23

    sget-boolean v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sVoicePlayback:Z

    if-nez v0, :cond_23

    sget-boolean v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sVoiceRecording:Z

    if-eqz v0, :cond_e

    goto :goto_23

    .line 517
    :cond_e
    sget-boolean v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSignalsUnknown:Z

    if-eqz v0, :cond_21

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sget-wide v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSignalsUnknownSince:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xdbba0

    cmp-long v0, v2, v4

    if-gez v0, :cond_21

    goto :goto_22

    :cond_21
    const/4 v1, 0x0

    :goto_22
    return v1

    .line 516
    :cond_23
    :goto_23
    return v1
.end method

.method private static callState(I)Ljava/lang/String;
    .registers 7

    .line 531
    sget-boolean v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelBusy:Z

    const-string v1, ""

    if-eqz v0, :cond_9

    const-string v0, ", telephony call"

    goto :goto_a

    :cond_9
    move-object v0, v1

    :goto_a
    sget-boolean v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sVoicePlayback:Z

    if-eqz v2, :cond_11

    const-string v2, ", voice/ring playback"

    goto :goto_12

    :cond_11
    move-object v2, v1

    .line 532
    :goto_12
    sget-boolean v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sVoiceRecording:Z

    if-eqz v3, :cond_19

    const-string v3, ", voice recording"

    goto :goto_1a

    :cond_19
    move-object v3, v1

    :goto_1a
    sget-boolean v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSignalsUnknown:Z

    if-eqz v4, :cond_20

    const-string v1, ", call signals not known"

    :cond_20
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mode "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 531
    return-object p0
.end method

.method public static callbackError(Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;)V
    .registers 2

    .line 422
    const-string v0, "HAL callback broke the sound trigger contract"

    invoke-static {p0, v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->owe(Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;Ljava/lang/String;)V

    .line 423
    return-void
.end method

.method private static checkHung()V
    .registers 10

    .line 537
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->currentMode()I

    move-result v0

    .line 538
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 539
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 540
    const/4 v3, 0x1

    const/16 v4, -0x64

    if-eq v0, v4, :cond_1c

    invoke-static {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->noCall(I)Z

    move-result v5

    if-eqz v5, :cond_1a

    goto :goto_1c

    :cond_1a
    const/4 v5, 0x0

    goto :goto_1d

    :cond_1c
    :goto_1c
    move v5, v3

    .line 541
    :goto_1d
    sget-object v6, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v6

    .line 542
    if-eqz v5, :cond_31

    .line 543
    :try_start_22
    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 544
    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->clear()V

    goto :goto_62

    .line 546
    :cond_31
    sget-object v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v5}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_62

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;

    .line 547
    iget-boolean v8, v7, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->deferred:Z

    if-nez v8, :cond_61

    .line 548
    iput-boolean v3, v7, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->deferred:Z

    .line 549
    if-eqz v0, :cond_51

    if-ne v0, v4, :cond_57

    :cond_51
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->signalWillReport()Z

    move-result v8

    if-eqz v8, :cond_5a

    .line 550
    :cond_57
    const-string v8, "during a call"

    goto :goto_5c

    :cond_5a
    const-string v8, "while the call state was unknown"

    :goto_5c
    iput-object v8, v7, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->when:Ljava/lang/String;

    .line 551
    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 553
    :cond_61
    goto :goto_3b

    .line 555
    :cond_62
    :goto_62
    monitor-exit v6
    :try_end_63
    .catchall {:try_start_22 .. :try_end_63} :catchall_11a

    .line 556
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_67
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;

    .line 557
    const-string v5, "SoundTriggerLoadRetry"

    iget-object v6, v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->when:Ljava/lang/String;

    .line 558
    invoke-static {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->callState(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "sound trigger HAL call still running after 3000 ms "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " ("

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "): NOT rebooting the audio HAL (shared with call audio); rebooting it 30 s after the call if the call into the HAL is still hung, or at once if it is still hung 48 s after it started (dead HAL)"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v4, v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->where:Ljava/lang/Exception;

    .line 557
    invoke-static {v5, v6, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 561
    goto :goto_67

    .line 562
    :cond_a4
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f1

    .line 563
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->CHECK_HUNG_MAX:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_be

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->CHECK_HUNG_MAX:Ljava/lang/Runnable;

    const-wide/32 v3, 0xafc8

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 564
    :cond_be
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->OWED_CHECK:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_d2

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->OWED_CHECK:Ljava/lang/Runnable;

    const-wide/32 v3, 0xea60

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 566
    :cond_d2
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->listenerSaysCall()Z

    move-result v0

    if-nez v0, :cond_f1

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->signalWillReport()Z

    move-result v0

    if-nez v0, :cond_f1

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_f1

    .line 567
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    const-wide/16 v3, 0x1388

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 570
    :cond_f1
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_119

    .line 571
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_fb
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_111

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;

    const-string v3, "SoundTriggerHalWatchdog"

    const-string v4, "HAL deadline expired. Rebooting."

    iget-object v2, v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->where:Ljava/lang/Exception;

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_fb

    .line 572
    :cond_111
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, v1}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->rebootAll(Ljava/util/List;Ljava/util/List;)V

    .line 574
    :cond_119
    return-void

    .line 555
    :catchall_11a
    move-exception v0

    :try_start_11b
    monitor-exit v6
    :try_end_11c
    .catchall {:try_start_11b .. :try_end_11c} :catchall_11a

    throw v0
.end method

.method private static checkHungMax()V
    .registers 15

    .line 585
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 586
    nop

    .line 587
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 588
    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v3

    .line 589
    :try_start_d
    sget-object v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v4}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const-wide v5, 0x7fffffffffffffffL

    move-wide v7, v5

    :goto_1d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_41

    .line 590
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;

    .line 591
    iget-wide v10, v9, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->since:J

    sub-long v10, v0, v10

    .line 592
    const-wide/32 v12, 0xafc8

    cmp-long v14, v10, v12

    if-ltz v14, :cond_3b

    .line 593
    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 594
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    goto :goto_40

    .line 596
    :cond_3b
    sub-long/2addr v12, v10

    invoke-static {v7, v8, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    .line 598
    :goto_40
    goto :goto_1d

    .line 599
    :cond_41
    monitor-exit v3
    :try_end_42
    .catchall {:try_start_d .. :try_end_42} :catchall_84

    .line 600
    cmp-long v0, v7, v5

    if-eqz v0, :cond_4d

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->CHECK_HUNG_MAX:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 601
    :cond_4d
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_54

    return-void

    .line 602
    :cond_54
    const-string v0, "SoundTriggerLoadRetry"

    .line 603
    const/4 v1, 0x0

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;

    iget-object v1, v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->when:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sound trigger HAL call hung for 48 s "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ": treating the HAL as dead, rebooting it now before blocked system_server threads trip the system_server watchdog (this restarts the audio HAL)"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 602
    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, v2}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->rebootAll(Ljava/util/List;Ljava/util/List;)V

    .line 606
    return-void

    .line 599
    :catchall_84
    move-exception v0

    :try_start_85
    monitor-exit v3
    :try_end_86
    .catchall {:try_start_85 .. :try_end_86} :catchall_84

    throw v0
.end method

.method private static currentMode()I
    .registers 2

    .line 503
    sget v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sMode:I

    .line 504
    if-eqz v0, :cond_9

    const/16 v1, -0x64

    if-eq v0, v1, :cond_9

    return v0

    .line 505
    :cond_9
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAm:Landroid/media/AudioManager;

    .line 506
    if-nez v1, :cond_e

    return v0

    .line 508
    :cond_e
    :try_start_e
    invoke-virtual {v1}, Landroid/media/AudioManager;->getMode()I

    move-result v0
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_13

    return v0

    .line 509
    :catchall_13
    move-exception v1

    .line 510
    return v0
.end method

.method public static detached(Ljava/lang/Object;)V
    .registers 6

    .line 374
    nop

    .line 375
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 376
    :try_start_4
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sCallbacks:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p0}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sPending:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p0}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwed:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p0}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_19

    const/4 v1, 0x1

    goto :goto_1a

    :cond_19
    move v1, v2

    .line 379
    :goto_1a
    instance-of v3, p0, Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;

    if-eqz v3, :cond_42

    .line 380
    check-cast p0, Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;

    iget-object p0, p0, Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;->mUnderlying:Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;

    .line 381
    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2c
    :goto_2c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_42

    .line 382
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;

    iget-object v4, v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->hal:Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;

    if-ne v4, p0, :cond_2c

    .line 383
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    .line 384
    add-int/lit8 v2, v2, 0x1

    goto :goto_2c

    .line 388
    :cond_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_4 .. :try_end_43} :catchall_4f

    .line 389
    if-nez v1, :cond_47

    if-lez v2, :cond_4e

    :cond_47
    const-string p0, "SoundTriggerLoadRetry"

    const-string v0, "HAL died: the deferred sound trigger HAL reboot is no longer needed"

    invoke-static {p0, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    :cond_4e
    return-void

    .line 388
    :catchall_4f
    move-exception p0

    :try_start_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_4f

    throw p0
.end method

.method private static ensureHandlerLocked()V
    .registers 2

    .line 349
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    if-nez v0, :cond_4a

    .line 350
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "SoundTriggerLoadRetry"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 351
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 352
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    .line 353
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "SoundTriggerLoadRetryCb"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 354
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 355
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sCbHandler:Landroid/os/Handler;

    .line 356
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "SoundTriggerLoadRetryState"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 357
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 358
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sStateHandler:Landroid/os/Handler;

    .line 359
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sStateHandler:Landroid/os/Handler;

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->REGISTER_STATE:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 361
    :cond_4a
    return-void
.end method

.method private static fire(Ljava/lang/String;)V
    .registers 6

    .line 1120
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1121
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1122
    :try_start_8
    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sPending:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1123
    sget-object v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sCallbacks:Ljava/util/IdentityHashMap;

    invoke-virtual {v4, v3}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/soundtrigger_middleware/ISoundTriggerHal$GlobalCallback;

    .line 1124
    if-eqz v3, :cond_29

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1125
    :cond_29
    goto :goto_12

    .line 1126
    :cond_2a
    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sPending:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->clear()V

    .line 1127
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_8 .. :try_end_30} :catchall_42

    .line 1128
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_37

    return-void

    .line 1129
    :cond_37
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sCbHandler:Landroid/os/Handler;

    new-instance v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$23;

    invoke-direct {v2, v0, p0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$23;-><init>(Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1142
    return-void

    .line 1127
    :catchall_42
    move-exception p0

    :try_start_43
    monitor-exit v1
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_42

    throw p0
.end method

.method public static halError(Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;Ljava/lang/RuntimeException;)Ljava/lang/RuntimeException;
    .registers 3

    .line 415
    invoke-virtual {p1}, Ljava/lang/RuntimeException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->owe(Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;Ljava/lang/String;)V

    .line 416
    instance-of p0, p1, Lcom/android/server/soundtrigger_middleware/HalException;

    if-eqz p0, :cond_16

    new-instance p0, Lcom/android/server/soundtrigger_middleware/RecoverableException;

    const/4 v0, 0x5

    invoke-virtual {p1}, Ljava/lang/RuntimeException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/android/server/soundtrigger_middleware/RecoverableException;-><init>(ILjava/lang/String;)V

    return-object p0

    .line 417
    :cond_16
    return-object p1
.end method

.method private static hold(J)V
    .registers 4

    .line 1089
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p0

    .line 1090
    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sStateHandler:Landroid/os/Handler;

    new-instance p1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$22;

    invoke-direct {p1, v0, v1}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$22;-><init>(J)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1096
    return-void
.end method

.method private static listenerSaysCall()Z
    .registers 2

    .line 873
    sget v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sMode:I

    .line 874
    if-eqz v0, :cond_a

    const/16 v1, -0x64

    if-eq v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private static noCall(I)Z
    .registers 1

    .line 527
    if-nez p0, :cond_a

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->callBySignals()Z

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private static onCallSignals()V
    .registers 4

    .line 897
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 898
    :try_start_3
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwed:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_16

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_16

    :cond_14
    const/4 v1, 0x0

    goto :goto_17

    :cond_16
    :goto_16
    const/4 v1, 0x1

    .line 899
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_5c

    .line 900
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->listenerSaysCall()Z

    move-result v0

    if-nez v0, :cond_3d

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->callBySignals()Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_3d

    .line 905
    :cond_25
    if-eqz v1, :cond_5b

    .line 906
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 907
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 908
    const-wide/16 v0, 0x7918

    invoke-static {v0, v1}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->hold(J)V

    goto :goto_5b

    .line 901
    :cond_3d
    :goto_3d
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 902
    if-eqz v1, :cond_5b

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->signalWillReport()Z

    move-result v0

    if-nez v0, :cond_5b

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->listenerSaysCall()Z

    move-result v0

    if-nez v0, :cond_5b

    .line 903
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 910
    :cond_5b
    :goto_5b
    return-void

    .line 899
    :catchall_5c
    move-exception v1

    :try_start_5d
    monitor-exit v0
    :try_end_5e
    .catchall {:try_start_5d .. :try_end_5e} :catchall_5c

    throw v1
.end method

.method private static onMode(I)V
    .registers 4

    .line 880
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 881
    :try_start_3
    sget v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sMode:I

    if-eq p0, v1, :cond_c

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sEpisode:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 882
    :cond_c
    sput p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sMode:I

    .line 883
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwed:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_21

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1f

    goto :goto_21

    :cond_1f
    const/4 v1, 0x0

    goto :goto_22

    :cond_21
    :goto_21
    const/4 v1, 0x1

    .line 884
    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_4c

    .line 885
    if-nez p0, :cond_44

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->signalWillReport()Z

    move-result p0

    if-eqz p0, :cond_2c

    goto :goto_44

    .line 887
    :cond_2c
    if-eqz v1, :cond_4b

    .line 888
    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 889
    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7530

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 890
    const-wide/16 v0, 0x7918

    invoke-static {v0, v1}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->hold(J)V

    goto :goto_4b

    .line 886
    :cond_44
    :goto_44
    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 892
    :cond_4b
    :goto_4b
    return-void

    .line 884
    :catchall_4c
    move-exception p0

    :try_start_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4c

    throw p0
.end method

.method private static onPlayback(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/AudioPlaybackConfiguration;",
            ">;)V"
        }
    .end annotation

    .line 800
    nop

    .line 801
    nop

    .line 802
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_3b

    .line 803
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v2, v1

    :cond_b
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_38

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/AudioPlaybackConfiguration;

    .line 804
    if-eqz v3, :cond_b

    invoke-virtual {v3}, Landroid/media/AudioPlaybackConfiguration;->isActive()Z

    move-result v4

    if-nez v4, :cond_20

    goto :goto_b

    .line 805
    :cond_20
    nop

    .line 808
    :try_start_21
    invoke-virtual {v3}, Landroid/media/AudioPlaybackConfiguration;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes;->getUsage()I

    move-result v1
    :try_end_29
    .catchall {:try_start_21 .. :try_end_29} :catchall_2a

    .line 811
    goto :goto_2c

    .line 809
    :catchall_2a
    move-exception v1

    .line 810
    const/4 v1, -0x1

    .line 812
    :goto_2c
    const/4 v3, 0x2

    if-eq v1, v3, :cond_35

    const/4 v3, 0x3

    if-eq v1, v3, :cond_35

    const/4 v3, 0x6

    if-ne v1, v3, :cond_36

    .line 815
    :cond_35
    move v2, v0

    .line 817
    :cond_36
    move v1, v0

    goto :goto_b

    .line 803
    :cond_38
    move p0, v1

    move v1, v2

    goto :goto_3c

    .line 802
    :cond_3b
    move p0, v1

    .line 819
    :goto_3c
    invoke-static {v0, v1}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->setSignal(IZ)V

    .line 820
    sput-boolean v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sPlaybackReady:Z

    .line 821
    sget-boolean v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAudioActive:Z

    if-eq p0, v0, :cond_53

    .line 822
    sput-boolean p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAudioActive:Z

    .line 823
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    if-eqz p0, :cond_4e

    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->AUDIO_STARTED:Ljava/lang/Runnable;

    goto :goto_50

    :cond_4e
    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->AUDIO_STOPPED:Ljava/lang/Runnable;

    :goto_50
    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 825
    :cond_53
    return-void
.end method

.method private static onRecording(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/AudioRecordingConfiguration;",
            ">;)V"
        }
    .end annotation

    .line 829
    nop

    .line 830
    const/4 v0, 0x1

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eqz p0, :cond_30

    .line 831
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_30

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/AudioRecordingConfiguration;

    .line 832
    if-eqz v3, :cond_a

    invoke-virtual {v3}, Landroid/media/AudioRecordingConfiguration;->isClientSilenced()Z

    move-result v4

    if-eqz v4, :cond_1f

    goto :goto_a

    .line 833
    :cond_1f
    invoke-virtual {v3}, Landroid/media/AudioRecordingConfiguration;->getClientAudioSource()I

    move-result v3

    .line 834
    const/4 v4, 0x7

    if-eq v3, v4, :cond_2e

    const/4 v4, 0x4

    if-eq v3, v4, :cond_2e

    if-eq v3, v1, :cond_2e

    const/4 v4, 0x3

    if-ne v3, v4, :cond_2f

    .line 837
    :cond_2e
    move v2, v0

    .line 839
    :cond_2f
    goto :goto_a

    .line 841
    :cond_30
    invoke-static {v1, v2}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->setSignal(IZ)V

    .line 842
    sput-boolean v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sRecordingReady:Z

    .line 843
    return-void
.end method

.method private static owe(Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;Ljava/lang/String;)V
    .registers 8

    .line 428
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->callBySignals()Z

    move-result v0

    .line 429
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 430
    :try_start_7
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->ensureHandlerLocked()V

    .line 431
    sget v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sMode:I

    .line 432
    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwed:Ljava/util/IdentityHashMap;

    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_21

    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_21

    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sEpisode:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 433
    :cond_21
    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwed:Ljava/util/IdentityHashMap;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, p0, v4}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->OWED_CHECK:Ljava/lang/Runnable;

    invoke-virtual {p0, v3}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result p0

    if-nez p0, :cond_3c

    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->OWED_CHECK:Ljava/lang/Runnable;

    const-wide/32 v4, 0xea60

    invoke-virtual {p0, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 435
    :cond_3c
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->listenerSaysCall()Z

    move-result p0

    if-nez p0, :cond_60

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->signalWillReport()Z

    move-result p0

    if-nez p0, :cond_60

    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    invoke-virtual {p0, v3}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result p0

    if-nez p0, :cond_60

    .line 436
    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    const-wide/16 v4, 0xbb8

    invoke-virtual {p0, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 437
    const-wide/16 v3, 0xfa0

    invoke-static {v3, v4}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->hold(J)V

    .line 439
    :cond_60
    monitor-exit v1
    :try_end_61
    .catchall {:try_start_7 .. :try_end_61} :catchall_a5

    .line 440
    if-nez v2, :cond_7e

    if-nez v0, :cond_7e

    .line 441
    const-string p0, "SoundTriggerHalEnforcer"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Exception caught from HAL, rebooting HAL in 3000 ms unless a call starts: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a4

    .line 444
    :cond_7e
    const-string p0, "SoundTriggerLoadRetry"

    invoke-static {v2}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->callState(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HAL error during a call or before the call state is known ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "), not rebooting the HAL (shared with call audio); resync reboot once there is no call: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 447
    :goto_a4
    return-void

    .line 439
    :catchall_a5
    move-exception p0

    :try_start_a6
    monitor-exit v1
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_a5

    throw p0
.end method

.method private static owedCheck()V
    .registers 12

    .line 953
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 954
    :try_start_3
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwed:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_15

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_15

    monitor-exit v0

    return-void

    .line 955
    :cond_15
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sEpisode:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    .line 956
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_12a

    .line 957
    sget-wide v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sCheckedEpisode:J

    cmp-long v0, v1, v3

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    if-eqz v0, :cond_2b

    .line 958
    sput-wide v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sCheckedEpisode:J

    .line 959
    sput-wide v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAudioOnlySince:J

    .line 960
    sput-boolean v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwedSeenFree:Z

    .line 962
    :cond_2b
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v6, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->OWED_CHECK:Ljava/lang/Runnable;

    const-wide/32 v7, 0xea60

    invoke-virtual {v0, v6, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 963
    nop

    .line 964
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAm:Landroid/media/AudioManager;

    .line 965
    const/16 v6, -0x64

    if-eqz v0, :cond_43

    .line 967
    :try_start_3c
    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v6
    :try_end_40
    .catchall {:try_start_3c .. :try_end_40} :catchall_41

    .line 970
    goto :goto_43

    .line 968
    :catchall_41
    move-exception v0

    .line 969
    nop

    .line 973
    :cond_43
    :goto_43
    const/4 v0, 0x1

    if-nez v6, :cond_58

    sget-boolean v7, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelBusy:Z

    if-nez v7, :cond_58

    sget-boolean v7, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSignalsUnknown:Z

    if-nez v7, :cond_58

    sget-boolean v7, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sVoicePlayback:Z

    if-eqz v7, :cond_58

    sget-boolean v7, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sVoiceRecording:Z

    if-nez v7, :cond_58

    move v7, v0

    goto :goto_59

    :cond_58
    move v7, v5

    .line 975
    :goto_59
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 976
    if-nez v7, :cond_62

    .line 977
    sput-wide v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAudioOnlySince:J

    goto :goto_6a

    .line 978
    :cond_62
    sget-wide v10, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAudioOnlySince:J

    cmp-long v10, v10, v3

    if-nez v10, :cond_6a

    .line 979
    sput-wide v8, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAudioOnlySince:J

    .line 981
    :cond_6a
    :goto_6a
    if-eqz v7, :cond_78

    sget-wide v10, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAudioOnlySince:J

    sub-long/2addr v8, v10

    const-wide/32 v10, 0x1b7740

    cmp-long v7, v8, v10

    if-ltz v7, :cond_78

    move v7, v0

    goto :goto_79

    :cond_78
    move v7, v5

    .line 982
    :goto_79
    if-nez v7, :cond_9f

    .line 983
    if-nez v6, :cond_9c

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->callBySignals()Z

    move-result v3

    if-eqz v3, :cond_84

    goto :goto_9c

    .line 987
    :cond_84
    sget-boolean v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwedSeenFree:Z

    if-nez v3, :cond_8b

    .line 988
    sput-boolean v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwedSeenFree:Z

    .line 989
    return-void

    .line 991
    :cond_8b
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->listenerSaysCall()Z

    move-result v0

    if-nez v0, :cond_a8

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_a8

    return-void

    .line 984
    :cond_9c
    :goto_9c
    sput-boolean v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwedSeenFree:Z

    .line 985
    return-void

    .line 993
    :cond_9f
    const-string v0, "SoundTriggerLoadRetry"

    const-string v6, "only a voice playback, no voice recording, for 30 min with AudioService NORMAL and every SIM idle: not a call, running the owed reboots"

    invoke-static {v0, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 995
    sput-wide v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAudioOnlySince:J

    .line 997
    :cond_a8
    sput-boolean v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwedSeenFree:Z

    .line 1000
    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1001
    :try_start_ad
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sEpisode:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    cmp-long v0, v1, v4

    if-eqz v0, :cond_b9

    monitor-exit v3

    return-void

    .line 1002
    :cond_b9
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwed:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1003
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1004
    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwed:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->clear()V

    .line 1005
    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->clear()V

    .line 1006
    monitor-exit v3
    :try_end_da
    .catchall {:try_start_ad .. :try_end_da} :catchall_127

    .line 1007
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_e7

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_e7

    return-void

    .line 1008
    :cond_e7
    const-string v2, "SoundTriggerLoadRetry"

    sget v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sMode:I

    .line 1009
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    .line 1010
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "owed for a while: the audio mode listener says mode "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, ", AudioService has said NORMAL with no call signal for 60 s: rebooting the sound trigger HAL now ("

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " HAL error(s), "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " hung HAL call(s))"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1008
    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1011
    invoke-static {v0, v1}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->rebootAll(Ljava/util/List;Ljava/util/List;)V

    .line 1012
    return-void

    .line 1006
    :catchall_127
    move-exception v0

    :try_start_128
    monitor-exit v3
    :try_end_129
    .catchall {:try_start_128 .. :try_end_129} :catchall_127

    throw v0

    .line 956
    :catchall_12a
    move-exception v1

    :try_start_12b
    monitor-exit v0
    :try_end_12c
    .catchall {:try_start_12b .. :try_end_12c} :catchall_12a

    throw v1
.end method

.method private static rebootAll(Ljava/util/List;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;",
            ">;",
            "Ljava/util/List<",
            "Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;",
            ">;)V"
        }
    .end annotation

    .line 1020
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    .line 1021
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;

    .line 1022
    iget-object v3, v2, Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;->mUnderlying:Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;

    if-eqz v3, :cond_20

    iget-object v2, v2, Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;->mUnderlying:Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2, v3}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1023
    :cond_20
    goto :goto_9

    .line 1024
    :cond_21
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_25
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;

    iget-object v2, v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->hal:Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2, v3}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_25

    .line 1025
    :cond_39
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1026
    :try_start_3c
    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwed:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_46
    :goto_46
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5e

    .line 1027
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;

    iget-object v3, v3, Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;->mUnderlying:Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;

    invoke-virtual {v0, v3}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_46

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_46

    .line 1029
    :cond_5e
    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_68
    :goto_68
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_80

    .line 1030
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;

    iget-object v3, v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->hal:Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;

    invoke-virtual {v0, v3}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_68

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_68

    .line 1032
    :cond_80
    monitor-exit v1
    :try_end_81
    .catchall {:try_start_3c .. :try_end_81} :catchall_db

    .line 1033
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    .line 1034
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8a
    :goto_8a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;

    .line 1035
    iget-object v2, v1, Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;->mUnderlying:Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;

    .line 1036
    if-eqz v2, :cond_8a

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2, v3}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_a3

    goto :goto_8a

    .line 1038
    :cond_a3
    :try_start_a3
    invoke-virtual {v1}, Lcom/android/server/soundtrigger_middleware/SoundTriggerHalEnforcer;->reboot()V
    :try_end_a6
    .catchall {:try_start_a3 .. :try_end_a6} :catchall_a7

    .line 1041
    goto :goto_af

    .line 1039
    :catchall_a7
    move-exception v1

    .line 1040
    const-string v2, "SoundTriggerLoadRetry"

    const-string v3, "deferred HAL reboot failed"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1042
    :goto_af
    goto :goto_8a

    .line 1043
    :cond_b0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_b4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_da

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;

    .line 1044
    iget-object v1, p1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->hal:Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, v2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_cb

    goto :goto_b4

    .line 1046
    :cond_cb
    :try_start_cb
    iget-object p1, p1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->hal:Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;

    invoke-virtual {p1}, Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;->reboot()V
    :try_end_d0
    .catchall {:try_start_cb .. :try_end_d0} :catchall_d1

    .line 1049
    goto :goto_d9

    .line 1047
    :catchall_d1
    move-exception p1

    .line 1048
    const-string v1, "SoundTriggerLoadRetry"

    const-string v2, "HAL reboot failed"

    invoke-static {v1, v2, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1050
    :goto_d9
    goto :goto_b4

    .line 1051
    :cond_da
    return-void

    .line 1032
    :catchall_db
    move-exception p0

    :try_start_dc
    monitor-exit v1
    :try_end_dd
    .catchall {:try_start_dc .. :try_end_dd} :catchall_db

    throw p0
.end method

.method public static refused(Ljava/lang/Object;Lcom/android/server/soundtrigger_middleware/HalException;)Ljava/lang/RuntimeException;
    .registers 5

    .line 394
    invoke-virtual {p1}, Lcom/android/server/soundtrigger_middleware/HalException;->toString()Ljava/lang/String;

    move-result-object v0

    .line 395
    iget p1, p1, Lcom/android/server/soundtrigger_middleware/HalException;->errorCode:I

    .line 396
    const/16 v1, -0x13

    if-eq p1, v1, :cond_35

    const/16 v1, -0x10

    if-eq p1, v1, :cond_35

    const/16 v1, -0xc

    if-eq p1, v1, :cond_35

    const/16 v1, -0xb

    if-eq p1, v1, :cond_35

    .line 397
    const-string p0, "SoundTriggerLoadRetry"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HAL refused the model, not rebooting the HAL: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    new-instance p0, Lcom/android/server/soundtrigger_middleware/RecoverableException;

    const/4 p1, 0x5

    invoke-direct {p0, p1, v0}, Lcom/android/server/soundtrigger_middleware/RecoverableException;-><init>(ILjava/lang/String;)V

    return-object p0

    .line 400
    :cond_35
    const-string p1, "SoundTriggerLoadRetry"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HAL refused the model (busy: the kernel had no LSM session for it), not rebooting the HAL; loading it again on a timer, when audio stops or the screen turns off: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    sget-object p1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter p1

    .line 403
    :try_start_50
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sPending:Ljava/util/IdentityHashMap;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0, v2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 404
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->ensureHandlerLocked()V

    .line 405
    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->ARM_BACKOFF:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 406
    monitor-exit p1
    :try_end_62
    .catchall {:try_start_50 .. :try_end_62} :catchall_69

    .line 407
    new-instance p0, Lcom/android/server/soundtrigger_middleware/RecoverableException;

    const/4 p1, 0x1

    invoke-direct {p0, p1, v0}, Lcom/android/server/soundtrigger_middleware/RecoverableException;-><init>(ILjava/lang/String;)V

    return-object p0

    .line 406
    :catchall_69
    move-exception p0

    :try_start_6a
    monitor-exit p1
    :try_end_6b
    .catchall {:try_start_6a .. :try_end_6b} :catchall_69

    throw p0
.end method

.method private static registerState()V
    .registers 11

    .line 615
    const-string v1, "SoundTriggerLoadRetry"

    .line 616
    nop

    .line 618
    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_5
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityThread;->getSystemContext()Landroid/app/ContextImpl;

    move-result-object v4

    .line 619
    sget-boolean v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sModeWatched:Z

    if-nez v0, :cond_62

    .line 622
    const-string v0, "audio"

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_5a

    .line 623
    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {v4, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 624
    sget-object v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->EXECUTOR:Ljava/util/concurrent/Executor;

    new-instance v6, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$12;

    invoke-direct {v6}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$12;-><init>()V

    invoke-virtual {v0, v5, v6}, Landroid/media/AudioManager;->addOnModeChangedListener(Ljava/util/concurrent/Executor;Landroid/media/AudioManager$OnModeChangedListener;)V

    .line 630
    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v5

    .line 631
    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAm:Landroid/media/AudioManager;

    .line 632
    sput-boolean v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sModeWatched:Z

    .line 633
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "watching the audio mode for deferred sound trigger HAL reboots (mode "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ")"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 634
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    new-instance v6, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$13;

    invoke-direct {v6, v5}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$13;-><init>(I)V

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_62

    .line 622
    :cond_5a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v4, "no audio service"

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 641
    :cond_62
    :goto_62
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAm:Landroid/media/AudioManager;
    :try_end_64
    .catchall {:try_start_5 .. :try_end_64} :catchall_dd

    .line 643
    :try_start_64
    sget-boolean v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sPlaybackWatched:Z

    if-nez v5, :cond_74

    .line 644
    new-instance v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$14;

    invoke-direct {v5}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$14;-><init>()V

    sget-object v6, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sStateHandler:Landroid/os/Handler;

    invoke-virtual {v0, v5, v6}, Landroid/media/AudioManager;->registerAudioPlaybackCallback(Landroid/media/AudioManager$AudioPlaybackCallback;Landroid/os/Handler;)V

    .line 650
    sput-boolean v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sPlaybackWatched:Z

    .line 652
    :cond_74
    sget-boolean v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sPlaybackReady:Z

    if-nez v5, :cond_7f

    invoke-virtual {v0}, Landroid/media/AudioManager;->getActivePlaybackConfigurations()Ljava/util/List;

    move-result-object v5

    invoke-static {v5}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->onPlayback(Ljava/util/List;)V

    .line 653
    :cond_7f
    sget-boolean v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sRecordingWatched:Z

    if-nez v5, :cond_8f

    .line 654
    new-instance v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$15;

    invoke-direct {v5}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$15;-><init>()V

    sget-object v6, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sStateHandler:Landroid/os/Handler;

    invoke-virtual {v0, v5, v6}, Landroid/media/AudioManager;->registerAudioRecordingCallback(Landroid/media/AudioManager$AudioRecordingCallback;Landroid/os/Handler;)V

    .line 660
    sput-boolean v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sRecordingWatched:Z

    .line 662
    :cond_8f
    sget-boolean v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sRecordingReady:Z

    if-nez v5, :cond_9a

    invoke-virtual {v0}, Landroid/media/AudioManager;->getActiveRecordingConfigurations()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->onRecording(Ljava/util/List;)V

    .line 663
    :cond_9a
    sput-boolean v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAudioSignalsFailed:Z
    :try_end_9c
    .catchall {:try_start_64 .. :try_end_9c} :catchall_9f

    .line 668
    const/4 v0, 0x0

    move v10, v3

    goto :goto_a4

    .line 664
    :catchall_9f
    move-exception v0

    .line 665
    :try_start_a0
    sput-boolean v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAudioSignalsFailed:Z

    .line 666
    nop

    .line 667
    move v10, v2

    .line 669
    :goto_a4
    sget-boolean v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sScreenWatched:Z
    :try_end_a6
    .catchall {:try_start_a0 .. :try_end_a6} :catchall_dd

    if-nez v5, :cond_c1

    .line 671
    :try_start_a8
    new-instance v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$16;

    invoke-direct {v5}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$16;-><init>()V

    new-instance v6, Landroid/content/IntentFilter;

    const-string v7, "android.intent.action.SCREEN_OFF"

    invoke-direct {v6, v7}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    sget-object v8, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sStateHandler:Landroid/os/Handler;

    const/4 v9, 0x4

    const/4 v7, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 677
    sput-boolean v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sScreenWatched:Z
    :try_end_bd
    .catchall {:try_start_a8 .. :try_end_bd} :catchall_be

    .line 681
    goto :goto_c1

    .line 678
    :catchall_be
    move-exception v0

    .line 679
    nop

    .line 680
    move v10, v2

    .line 683
    :cond_c1
    :goto_c1
    :try_start_c1
    sget-boolean v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelWatched:Z
    :try_end_c3
    .catchall {:try_start_c1 .. :try_end_c3} :catchall_dd

    if-nez v5, :cond_dc

    .line 685
    :try_start_c5
    invoke-static {v4}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->registerTelephony(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_d6

    .line 686
    nop

    .line 687
    if-nez v0, :cond_d5

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v4, "no telephony service yet"

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    :try_end_d5
    .catchall {:try_start_c5 .. :try_end_d5} :catchall_d7

    :cond_d5
    move v10, v2

    .line 693
    :cond_d6
    goto :goto_dc

    .line 689
    :catchall_d7
    move-exception v0

    .line 690
    :try_start_d8
    sput-boolean v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelFailed:Z
    :try_end_da
    .catchall {:try_start_d8 .. :try_end_da} :catchall_dd

    .line 691
    nop

    .line 692
    move v10, v2

    .line 699
    :cond_dc
    :goto_dc
    goto :goto_e0

    .line 695
    :catchall_dd
    move-exception v0

    .line 697
    nop

    .line 698
    move v10, v2

    .line 700
    :goto_e0
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->updateUnknown()V

    .line 701
    if-nez v10, :cond_10a

    .line 702
    sget v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sStateRegisterTries:I

    if-lez v0, :cond_107

    sget v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sStateRegisterTries:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "call state watched (after "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " retries)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 703
    :cond_107
    sput v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sStateRegisterTries:I

    .line 704
    return-void

    .line 706
    :cond_10a
    sget v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sStateRegisterTries:I

    add-int/2addr v3, v2

    sput v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sStateRegisterTries:I

    .line 707
    const/16 v4, 0x3c

    if-eq v3, v2, :cond_11b

    if-eq v3, v4, :cond_11b

    if-le v3, v4, :cond_151

    rem-int/lit8 v2, v3, 0x14

    if-nez v2, :cond_151

    .line 708
    :cond_11b
    nop

    .line 709
    if-ge v3, v4, :cond_121

    const-string v2, "1 s"

    goto :goto_123

    :cond_121
    const-string v2, "15 s"

    :goto_123
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cannot watch the audio mode / call state yet (attempt "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "), retrying every "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ": "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 708
    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 711
    :cond_151
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sStateHandler:Landroid/os/Handler;

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->REGISTER_STATE:Ljava/lang/Runnable;

    if-ge v3, v4, :cond_15a

    const-wide/16 v2, 0x3e8

    goto :goto_15c

    :cond_15a
    const-wide/16 v2, 0x3a98

    :goto_15c
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 712
    return-void
.end method

.method private static registerTelephony(Landroid/content/Context;)Z
    .registers 4

    .line 721
    const-string v0, "isub"

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_41

    const-string v0, "phone"

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_12

    goto :goto_41

    .line 725
    :cond_12
    const-class v0, Landroid/telephony/SubscriptionManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    .line 726
    const-class v2, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    .line 727
    const/4 v2, 0x1

    if-eqz v0, :cond_3c

    if-nez p0, :cond_28

    goto :goto_3c

    .line 732
    :cond_28
    sput-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSubs:Landroid/telephony/SubscriptionManager;

    .line 733
    sput-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTel:Landroid/telephony/TelephonyManager;

    .line 734
    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->STATE_EXECUTOR:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$17;

    invoke-direct {v1}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$17;-><init>()V

    invoke-virtual {v0, p0, v1}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Ljava/util/concurrent/Executor;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 740
    sput-boolean v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelWatched:Z

    .line 741
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->syncSubscriptions()V

    .line 742
    return v2

    .line 728
    :cond_3c
    :goto_3c
    sput-boolean v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelFailed:Z

    .line 729
    sput-boolean v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelWatched:Z

    .line 730
    return v2

    .line 722
    :cond_41
    :goto_41
    sput-boolean v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelFailed:Z

    .line 723
    return v1
.end method

.method private static resync()V
    .registers 8

    .line 914
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->currentMode()I

    move-result v0

    .line 915
    const/16 v1, -0x64

    const-wide/16 v2, 0x1388

    const-wide/16 v4, 0x0

    if-ne v0, v1, :cond_34

    .line 917
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 918
    sget-wide v6, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sUnknownSince:J

    cmp-long v4, v6, v4

    if-nez v4, :cond_18

    sput-wide v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sUnknownSince:J

    .line 919
    :cond_18
    sget-wide v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sUnknownSince:J

    sub-long/2addr v0, v4

    const-wide/32 v4, 0xdbba0

    cmp-long v0, v0, v4

    if-gez v0, :cond_2a

    .line 920
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 921
    return-void

    .line 923
    :cond_2a
    const-string v0, "SoundTriggerLoadRetry"

    const-string v1, "audio mode still unknown after 15 min: owed sound trigger HAL reboots run now (stock)"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 925
    nop

    .line 926
    const/4 v0, 0x0

    goto :goto_36

    .line 927
    :cond_34
    sput-wide v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sUnknownSince:J

    .line 931
    :goto_36
    invoke-static {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->noCall(I)Z

    move-result v0

    .line 932
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 933
    if-nez v0, :cond_54

    .line 936
    :try_start_3f
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->listenerSaysCall()Z

    move-result v0

    if-nez v0, :cond_52

    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->signalWillReport()Z

    move-result v0

    if-nez v0, :cond_52

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->RESYNC:Ljava/lang/Runnable;

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 937
    :cond_52
    monitor-exit v1

    return-void

    .line 939
    :cond_54
    new-instance v0, Ljava/util/ArrayList;

    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwed:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 940
    new-instance v2, Ljava/util/ArrayList;

    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 941
    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwed:Ljava/util/IdentityHashMap;

    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->clear()V

    .line 942
    sget-object v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->clear()V

    .line 943
    monitor-exit v1
    :try_end_75
    .catchall {:try_start_3f .. :try_end_75} :catchall_b6

    .line 944
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_82

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_82

    return-void

    .line 945
    :cond_82
    const-string v1, "SoundTriggerLoadRetry"

    .line 946
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "no call: rebooting the sound trigger HAL now to resync it with the middleware ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " HAL error(s), "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " hung HAL call(s))"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 945
    invoke-static {v1, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 947
    invoke-static {v0, v2}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->rebootAll(Ljava/util/List;Ljava/util/List;)V

    .line 948
    return-void

    .line 943
    :catchall_b6
    move-exception v0

    :try_start_b7
    monitor-exit v1
    :try_end_b8
    .catchall {:try_start_b7 .. :try_end_b8} :catchall_b6

    throw v0
.end method

.method private static schedule(JLjava/lang/String;)V
    .registers 5

    .line 1074
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1075
    :try_start_3
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sPending:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    monitor-exit v0

    return-void

    .line 1076
    :cond_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_25

    .line 1077
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->FIRE:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1078
    sput-object p2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sReason:Ljava/lang/String;

    .line 1079
    sget-object p2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->FIRE:Ljava/lang/Runnable;

    invoke-virtual {p2, v0, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1080
    const-wide/16 v0, 0x3e8

    add-long/2addr p0, v0

    invoke-static {p0, p1}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->hold(J)V

    .line 1081
    return-void

    .line 1076
    :catchall_25
    move-exception p0

    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    throw p0
.end method

.method public static setCallback(Ljava/lang/Object;Lcom/android/server/soundtrigger_middleware/ISoundTriggerHal$GlobalCallback;)V
    .registers 4

    .line 365
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 366
    :try_start_3
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sCallbacks:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p0, p1}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->ensureHandlerLocked()V

    .line 368
    monitor-exit v0

    .line 369
    return-void

    .line 368
    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method private static setSignal(IZ)V
    .registers 5

    .line 847
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->callBySignals()Z

    move-result v0

    .line 848
    const/4 v1, 0x1

    if-nez p0, :cond_a

    sget-boolean v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelBusy:Z

    goto :goto_11

    :cond_a
    if-ne p0, v1, :cond_f

    sget-boolean v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sVoicePlayback:Z

    goto :goto_11

    :cond_f
    sget-boolean v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sVoiceRecording:Z

    .line 849
    :goto_11
    if-nez p0, :cond_16

    sput-boolean p1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelBusy:Z

    goto :goto_1d

    .line 850
    :cond_16
    if-ne p0, v1, :cond_1b

    sput-boolean p1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sVoicePlayback:Z

    goto :goto_1d

    .line 851
    :cond_1b
    sput-boolean p1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sVoiceRecording:Z

    .line 852
    :goto_1d
    if-eq v2, p1, :cond_24

    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sEpisode:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 853
    :cond_24
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->updateUnknown()V

    .line 854
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->callBySignals()Z

    move-result p0

    if-eq p0, v0, :cond_34

    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object p1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->SIGNALS:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 855
    :cond_34
    return-void
.end method

.method private static signalWillReport()Z
    .registers 1

    .line 522
    sget-boolean v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelBusy:Z

    if-nez v0, :cond_f

    sget-boolean v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sVoicePlayback:Z

    if-nez v0, :cond_f

    sget-boolean v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sVoiceRecording:Z

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method private static syncSubscriptions()V
    .registers 5

    .line 748
    :try_start_0
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSubs:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    .line 749
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 750
    if-eqz v0, :cond_2b

    .line 751
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/SubscriptionInfo;

    .line 752
    if-eqz v2, :cond_2a

    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 753
    :cond_2a
    goto :goto_11

    .line 755
    :cond_2b
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSubCalls:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_35
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_58

    .line 756
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;

    .line 757
    iget v3, v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;->subId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_57

    .line 758
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V
    :try_end_50
    .catchall {:try_start_0 .. :try_end_50} :catchall_93

    .line 760
    :try_start_50
    iget-object v3, v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;->tm:Landroid/telephony/TelephonyManager;

    invoke-virtual {v3, v2}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V
    :try_end_55
    .catchall {:try_start_50 .. :try_end_55} :catchall_56

    .line 763
    goto :goto_57

    .line 761
    :catchall_56
    move-exception v2

    .line 765
    :cond_57
    :goto_57
    goto :goto_35

    .line 766
    :cond_58
    :try_start_58
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 767
    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSubCalls:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_71

    goto :goto_5c

    .line 768
    :cond_71
    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTel:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v2

    .line 769
    new-instance v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-direct {v3, v4, v2}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;-><init>(ILandroid/telephony/TelephonyManager;)V

    .line 772
    sget-object v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->STATE_EXECUTOR:Ljava/util/concurrent/Executor;

    invoke-virtual {v2, v4, v3}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 773
    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSubCalls:Ljava/util/HashMap;

    invoke-virtual {v2, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 774
    goto :goto_5c

    .line 775
    :cond_8f
    const/4 v0, 0x0

    sput-boolean v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelFailed:Z
    :try_end_92
    .catchall {:try_start_58 .. :try_end_92} :catchall_93

    .line 785
    goto :goto_bf

    .line 776
    :catchall_93
    move-exception v0

    .line 777
    const/4 v1, 0x1

    sput-boolean v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelFailed:Z

    .line 778
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cannot follow the telephony call state, counting it as a call until it works: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SoundTriggerLoadRetry"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 779
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sStateHandler:Landroid/os/Handler;

    new-instance v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$18;

    invoke-direct {v1}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$18;-><init>()V

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 786
    :goto_bf
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->updateTelephony()V

    .line 787
    return-void
.end method

.method private static updateTelephony()V
    .registers 5

    .line 791
    nop

    .line 792
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSubCalls:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;

    .line 793
    iget v4, v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;->state:I

    if-eqz v4, :cond_23

    iget v3, v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;->state:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_23

    const/4 v2, 0x1

    .line 794
    :cond_23
    goto :goto_d

    .line 795
    :cond_24
    invoke-static {v1, v2}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->setSignal(IZ)V

    .line 796
    return-void
.end method

.method private static updateUnknown()V
    .registers 7

    .line 859
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->callBySignals()Z

    move-result v0

    .line 860
    sget-boolean v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sTelFailed:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_1d

    sget-boolean v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAudioSignalsFailed:Z

    if-nez v1, :cond_1d

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sAm:Landroid/media/AudioManager;

    if-eqz v1, :cond_1b

    sget-boolean v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sPlaybackWatched:Z

    if-eqz v1, :cond_1d

    sget-boolean v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sRecordingWatched:Z

    if-nez v1, :cond_1b

    goto :goto_1d

    :cond_1b
    move v1, v2

    goto :goto_1e

    :cond_1d
    :goto_1d
    move v1, v3

    .line 861
    :goto_1e
    sget-object v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSubCalls:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_28
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;

    .line 862
    iget v5, v5, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;->state:I

    const/4 v6, -0x1

    if-ne v5, v6, :cond_3a

    move v1, v3

    .line 863
    :cond_3a
    goto :goto_28

    .line 864
    :cond_3b
    if-eqz v1, :cond_47

    sget-boolean v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSignalsUnknown:Z

    if-nez v4, :cond_47

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sput-wide v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSignalsUnknownSince:J

    .line 865
    :cond_47
    sget-boolean v4, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSignalsUnknown:Z

    if-eq v1, v4, :cond_4c

    move v2, v3

    .line 866
    :cond_4c
    sput-boolean v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sSignalsUnknown:Z

    .line 867
    if-eqz v2, :cond_55

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sEpisode:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 868
    :cond_55
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->callBySignals()Z

    move-result v1

    if-eq v1, v0, :cond_62

    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->SIGNALS:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 869
    :cond_62
    return-void
.end method

.method public static watchdogClosed(Ljava/lang/Object;)V
    .registers 5

    .line 485
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 486
    :try_start_3
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p0}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;

    .line 487
    if-nez v1, :cond_14

    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sClosed:Ljava/util/WeakHashMap;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, p0, v3}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 488
    :cond_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_40

    .line 489
    if-eqz v1, :cond_3f

    .line 490
    const-string p0, "SoundTriggerLoadRetry"

    .line 491
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v0, v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->since:J

    sub-long/2addr v2, v0

    const-wide/16 v0, 0xbb8

    add-long/2addr v2, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "the hung sound trigger HAL call returned after "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms: no HAL reboot"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 490
    invoke-static {p0, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    :cond_3f
    return-void

    .line 488
    :catchall_40
    move-exception p0

    :try_start_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_40

    throw p0
.end method

.method public static watchdogExpired(Ljava/lang/Object;Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;Ljava/lang/Exception;)V
    .registers 9

    .line 455
    sget-object v0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 456
    :try_start_3
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->ensureHandlerLocked()V

    .line 459
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sClosed:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_10

    monitor-exit v0

    return-void

    .line 460
    :cond_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_66

    .line 462
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->currentMode()I

    move-result v0

    const/16 v1, -0x64

    if-ne v0, v1, :cond_1b

    const/4 v0, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    .line 463
    :goto_1c
    sget-object v1, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 464
    :try_start_1f
    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sClosed:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_29

    monitor-exit v1

    return-void

    .line 465
    :cond_29
    if-nez v0, :cond_55

    .line 466
    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sOwed:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_40

    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    invoke-virtual {v2}, Ljava/util/IdentityHashMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_40

    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sEpisode:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 467
    :cond_40
    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHung:Ljava/util/IdentityHashMap;

    new-instance v3, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    invoke-direct {v3, p1, p2, v4, v5}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;-><init>(Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;Ljava/lang/Exception;J)V

    invoke-virtual {v2, p0, v3}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 468
    sget-object p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->sHandler:Landroid/os/Handler;

    sget-object v2, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->CHECK_HUNG:Ljava/lang/Runnable;

    invoke-virtual {p0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 470
    :cond_55
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_1f .. :try_end_56} :catchall_63

    .line 471
    if-eqz v0, :cond_62

    .line 474
    const-string p0, "SoundTriggerHalWatchdog"

    const-string v0, "HAL deadline expired. Rebooting."

    invoke-static {p0, v0, p2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 475
    invoke-virtual {p1}, Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;->reboot()V

    .line 477
    :cond_62
    return-void

    .line 470
    :catchall_63
    move-exception p0

    :try_start_64
    monitor-exit v1
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_63

    throw p0

    .line 460
    :catchall_66
    move-exception p0

    :try_start_67
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_66

    throw p0
.end method
