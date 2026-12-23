.class public final Lcom/samsung/android/settings/extended/ui/K4State;
.super Ljava/lang/Object;
.source "K4State.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/ui/K4State$Stats;
    }
.end annotation


# static fields
.field private static final DURATION:Ljava/lang/String; = "((?:[0-9]{1,5}d )?(?:[0-9]{1,2}h )?(?:[0-9]{1,2}m )?(?:[0-9]{1,2}s )?[0-9]{1,3}ms) "

.field private static final GOOD_LOCK:[[Ljava/lang/String;

.field private static final NA:Ljava/lang/String; = "unavailable"

.field private static final NAMED:Ljava/util/regex/Pattern;

.field private static final PACKAGE_LIKE:Ljava/util/regex/Pattern;

.field private static final PART:Ljava/util/regex/Pattern;

.field private static final RELEASE:Ljava/lang/String; = "[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,5}(-degoogled)?"

.field private static final SETTINGS:Ljava/lang/String; = "com.android.settings"

.field private static final STATS_BOX_MS:J = 0xbb8L

.field private static final STATS_CAP:I = 0x800000

.field private static final TOTALS:Ljava/util/regex/Pattern;

.field private static final UI:Ljava/lang/String; = "com.android.systemui"


# direct methods
.method static bridge synthetic -$$Nest$sfgetNAMED()Ljava/util/regex/Pattern;
    .registers 1

    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4State;->NAMED:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetTOTALS()Ljava/util/regex/Pattern;
    .registers 1

    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4State;->TOTALS:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smput(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smtop(Ljava/util/List;II)Ljava/lang/String;
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/samsung/android/settings/extended/ui/K4State;->top(Ljava/util/List;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 27

    .line 36
    const-string v0, "goodlock"

    const-string v1, "android.goodlock"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "quickstar"

    const-string v1, "android.qstuner"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "lockstar"

    const-string v1, "systemui.lockstar"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "navstar"

    const-string v1, "systemui.navillera"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "registar"

    const-string v1, "android.app.galaxyregistry"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "homeup"

    const-string v1, "android.app.homestar"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "themepark"

    const-string v1, "android.themedesigner"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "notistar"

    const-string v1, "systemui.notilus"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "multistar"

    const-string v1, "android.multistar"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "clockface"

    const-string v1, "android.app.clockface"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "routineplus"

    const-string v1, "android.app.routineplus"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "pentastic"

    const-string v1, "android.pentastic"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "keyscafe"

    const-string v1, "android.keyscafe"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v14

    const-string v0, "goodcatch"

    const-string v1, "android.app.goodcatch"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v15

    const-string v0, "edgelightingplus"

    const-string v1, "android.edgelightingplus"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v16

    const-string v0, "displayassistant"

    const-string v1, "android.displayassistant"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v17

    const-string v0, "onehand"

    const-string v1, "android.sidegesturepad"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v18

    const-string v0, "cameraassistant"

    const-string v1, "android.app.cameraassistant"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v19

    const-string v0, "wonderland"

    const-string v1, "android.wonderland.wallpaper"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v20

    const-string v0, "edgetouch"

    const-string v1, "android.app.edgetouch"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v21

    const-string v0, "soundassistant"

    const-string v1, "android.soundassistant"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v22

    const-string v0, "gts"

    const-string v1, "android.gts"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v23

    const-string v0, "dropship"

    const-string v1, "dropship_client"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v24

    const-string v0, "recents"

    const-string v1, "android.pluginrecents"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v25

    const-string v0, "capture"

    const-string v1, "android.app.captureplugin"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v26

    filled-new-array/range {v2 .. v26}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4State;->GOOD_LOCK:[[Ljava/lang/String;

    .line 162
    const-string v0, "(?i)(?<![a-z0-9])(com|org|net|io|me|de|kr|ru|in|app|tv|co|uk|cn|jp|br|fr|it|pl|es|nl|be|ch|at|se|no|fi|ee|dk|cz|dev|xyz|eu|android)\\.[a-z_]|[a-z][a-z0-9_]*\\.[a-z][a-z0-9_]*\\.[a-z]|([0-9a-f]{2}[:_-]){5}[0-9a-f]{2}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4State;->PACKAGE_LIKE:Ljava/util/regex/Pattern;

    .line 225
    const-string v0, "  Time on battery screen off: ((?:[0-9]{1,5}d )?(?:[0-9]{1,2}h )?(?:[0-9]{1,2}m )?(?:[0-9]{1,2}s )?[0-9]{1,3}ms) \\([^)]*\\) realtime, ((?:[0-9]{1,5}d )?(?:[0-9]{1,2}h )?(?:[0-9]{1,2}m )?(?:[0-9]{1,2}s )?[0-9]{1,3}ms) \\([^)]*\\) uptime"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4State;->TOTALS:Ljava/util/regex/Pattern;

    .line 227
    const-string v0, "  (Kernel Wake lock|Wakeup reason) (.*): ((?:[0-9]{1,5}d )?(?:[0-9]{1,2}h )?(?:[0-9]{1,2}m )?(?:[0-9]{1,2}s )?[0-9]{1,3}ms) \\(([0-9]{1,9}) times\\).* realtime"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4State;->NAMED:Ljava/util/regex/Pattern;

    .line 229
    const-string v0, "([0-9]+)(ms|d|h|m|s)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4State;->PART:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static battery(Ljava/lang/StringBuilder;Ljava/io/File;)V
    .registers 12

    .line 183
    const-string v0, "batterystats"

    new-instance v1, Lcom/samsung/android/settings/extended/ui/K4State$Stats;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4State$Stats;-><init>(Lcom/samsung/android/settings/extended/ui/K4State-IA;)V

    .line 184
    const/4 v3, 0x1

    new-array v4, v3, [Z

    const/4 v5, 0x0

    aput-boolean v5, v4, v5

    .line 185
    nop

    .line 187
    :try_start_f
    new-instance v6, Ljava/lang/ProcessBuilder;

    new-instance v7, Ljava/io/File;

    const-string v8, "system/bin/dumpsys"

    invoke-direct {v7, p1, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const-string v7, "-t"

    const-string v8, "3"

    const-string v9, "--charged"

    filled-new-array {p1, v7, v8, v0, v9}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {v6, p1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 188
    invoke-virtual {v6, v3}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v2

    .line 189
    nop

    .line 190
    new-instance p1, Ljava/lang/Thread;

    new-instance v6, Lcom/samsung/android/settings/extended/ui/K4State$$ExternalSyntheticLambda0;

    invoke-direct {v6, v2, v1, v4}, Lcom/samsung/android/settings/extended/ui/K4State$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Process;Lcom/samsung/android/settings/extended/ui/K4State$Stats;[Z)V

    const-string v7, "k4-batterystats"

    invoke-direct {p1, v6, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 212
    invoke-virtual {p1, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 213
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 214
    const-wide/16 v6, 0xbb8

    invoke-virtual {p1, v6, v7}, Ljava/lang/Thread;->join(J)V

    .line 216
    invoke-virtual {p1}, Ljava/lang/Thread;->isAlive()Z

    move-result p1

    if-nez p1, :cond_5c

    aget-boolean p1, v4, v5

    if-eqz p1, :cond_5c

    invoke-virtual {v1, p0}, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->write(Ljava/lang/StringBuilder;)V
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_56} :catch_72
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_56} :catch_72
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_56} :catch_61
    .catchall {:try_start_f .. :try_end_56} :catchall_5f

    .line 219
    if-eqz v2, :cond_5b

    invoke-virtual {v2}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 216
    :cond_5b
    return-void

    .line 219
    :cond_5c
    if-eqz v2, :cond_78

    goto :goto_75

    :catchall_5f
    move-exception p0

    goto :goto_6c

    .line 218
    :catch_61
    move-exception p1

    :try_start_62
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V
    :try_end_69
    .catchall {:try_start_62 .. :try_end_69} :catchall_5f

    .line 219
    if-eqz v2, :cond_78

    goto :goto_75

    :goto_6c
    if-eqz v2, :cond_71

    invoke-virtual {v2}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    :cond_71
    throw p0

    .line 217
    :catch_72
    move-exception p1

    .line 219
    if-eqz v2, :cond_78

    :goto_75
    invoke-virtual {v2}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 220
    :cond_78
    const-string p1, "unavailable"

    invoke-static {p0, v0, p1}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    return-void
.end method

.method private static bounded(III)Ljava/lang/String;
    .registers 3

    .line 125
    if-lt p0, p1, :cond_a

    if-le p0, p2, :cond_5

    goto :goto_a

    :cond_5
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_c

    :cond_a
    :goto_a
    const-string p0, "unavailable"

    :goto_c
    return-object p0
.end method

.method private static exits(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .registers 16

    .line 355
    const-string v0, "unavailable"

    .line 357
    :try_start_2
    const-class v1, Landroid/app/ActivityManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 358
    const/4 v1, 0x0

    invoke-virtual {p0, p2, v1, v1}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object p0

    .line 359
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 360
    nop

    .line 361
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v1

    :goto_1f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_85

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/ApplicationExitInfo;

    .line 363
    invoke-virtual {v6}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v7

    packed-switch v7, :pswitch_data_ee

    .line 368
    goto :goto_1f

    .line 366
    :pswitch_33
    const-string v7, "anr"

    goto :goto_3e

    .line 365
    :pswitch_36
    const-string v7, "native"

    goto :goto_3e

    .line 364
    :pswitch_39
    const-string v7, "crash"

    goto :goto_3e

    .line 367
    :pswitch_3c
    const-string v7, "low_memory"

    .line 370
    :goto_3e
    invoke-static {v6, p2}, Lcom/samsung/android/settings/extended/ui/K4Exits;->helper(Landroid/app/ApplicationExitInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 371
    if-nez v8, :cond_4b

    add-int/lit8 v9, v5, 0x1

    move v11, v9

    move v9, v1

    move v1, v5

    move v5, v11

    goto :goto_4d

    :cond_4b
    add-int/lit8 v9, v1, 0x1

    :goto_4d
    const/16 v10, 0x20

    if-lt v1, v10, :cond_52

    goto :goto_83

    .line 372
    :cond_52
    if-nez v8, :cond_56

    move-object v1, v2

    goto :goto_57

    :cond_56
    move-object v1, v3

    .line 373
    :goto_57
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-lez v10, :cond_62

    const/16 v10, 0x2c

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 374
    :cond_62
    if-eqz v8, :cond_6d

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v10, 0x3a

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 375
    :cond_6d
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v7, 0x40

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v6}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/samsung/android/settings/extended/ui/K4State;->time(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 376
    nop

    .line 361
    :goto_83
    move v1, v9

    goto :goto_1f

    .line 377
    :cond_85
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result p2
    :try_end_89
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_89} :catch_c4

    const-string v1, "none_returned"

    if-nez p2, :cond_8f

    move-object p2, v1

    goto :goto_93

    :cond_8f
    :try_start_8f
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_93
    .catch Ljava/lang/RuntimeException; {:try_start_8f .. :try_end_93} :catch_c4

    .line 378
    :goto_93
    :try_start_93
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-nez v2, :cond_9a

    goto :goto_9e

    :cond_9a
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_9e
    .catch Ljava/lang/RuntimeException; {:try_start_93 .. :try_end_9e} :catch_c1

    .line 380
    :goto_9e
    :try_start_9e
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v2

    .line 381
    const-string v3, "config_app_exit_info_history_list_size"

    const-string v4, "integer"

    const-string v5, "android"

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 382
    if-eqz v3, :cond_c7

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    if-lt p0, v2, :cond_bb

    const-string p0, "at_limit"

    goto :goto_bd

    :cond_bb
    const-string p0, "below_limit"
    :try_end_bd
    .catch Ljava/lang/RuntimeException; {:try_start_9e .. :try_end_bd} :catch_bf

    :goto_bd
    move-object v0, p0

    goto :goto_c7

    .line 383
    :catch_bf
    move-exception p0

    goto :goto_c7

    :catch_c1
    move-exception p0

    move-object v1, v0

    goto :goto_c7

    :catch_c4
    move-exception p0

    move-object p2, v0

    move-object v1, p2

    :cond_c7
    :goto_c7
    nop

    .line 384
    invoke-static {p1, p3, p2}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    const-string p0, "_exits"

    const-string p2, "_helper_exits"

    invoke-virtual {p3, p0, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 386
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "_window"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 387
    return-void

    nop

    :pswitch_data_ee
    .packed-switch 0x3
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
    .end packed-switch
.end method

.method static field(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 83
    nop

    .line 84
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const-string v1, "unavailable"

    const/4 v2, 0x0

    move-object v3, v1

    :goto_c
    if-ge v2, v0, :cond_45

    aget-object v4, p0, v2

    .line 85
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_42

    .line 86
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_30

    return-object v1

    .line 87
    :cond_30
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v4, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 88
    invoke-virtual {v3, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_41

    return-object v1

    .line 89
    :cond_41
    nop

    .line 84
    :cond_42
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 92
    :cond_45
    return-object v3
.end method

.method private static install(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/io/File;)V
    .registers 10

    .line 96
    const-string v0, "[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,5}(-degoogled)?"

    const-string v1, "unavailable"

    .line 97
    :try_start_4
    new-instance v2, Ljava/io/File;

    const-string v3, "proc/sys/kernel/osrelease"

    invoke-direct {v2, p2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v3, 0x100

    invoke-static {v2, v3}, Lcom/samsung/android/settings/extended/ui/K4State;->read(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/android/settings/extended/ui/K4State;->kernel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_15} :catch_16
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_15} :catch_16

    .line 98
    goto :goto_18

    :catch_16
    move-exception v2

    move-object v2, v1

    .line 100
    :goto_18
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 101
    :try_start_1e
    invoke-static {}, Landroid/system/Os;->uname()Landroid/system/StructUtsname;

    move-result-object v3

    iget-object v3, v3, Landroid/system/StructUtsname;->release:Ljava/lang/String;

    invoke-static {v3}, Lcom/samsung/android/settings/extended/ui/K4State;->kernel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_28} :catch_29
    .catch Ljava/lang/LinkageError; {:try_start_1e .. :try_end_28} :catch_29

    .line 102
    :goto_28
    goto :goto_2b

    :catch_29
    move-exception v3

    goto :goto_28

    .line 105
    :cond_2b
    :goto_2b
    :try_start_2b
    const-string v3, "ro.build.version.rom_release"

    invoke-static {v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 106
    invoke-virtual {v3, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4
    :try_end_35
    .catch Ljava/lang/RuntimeException; {:try_start_2b .. :try_end_35} :catch_3a
    .catch Ljava/lang/LinkageError; {:try_start_2b .. :try_end_35} :catch_3a

    if-eqz v4, :cond_38

    goto :goto_39

    :cond_38
    move-object v3, v1

    .line 107
    :goto_39
    goto :goto_3c

    :catch_3a
    move-exception v3

    move-object v3, v1

    .line 109
    :goto_3c
    :try_start_3c
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v4, "com.android.settings"

    const/4 v5, 0x0

    invoke-virtual {p0, v4, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 110
    iget-wide v4, p0, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    invoke-static {v4, v5}, Lcom/samsung/android/settings/extended/ui/K4State;->time(J)Ljava/lang/String;

    move-result-object v4
    :try_end_4d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3c .. :try_end_4d} :catch_56
    .catch Ljava/lang/RuntimeException; {:try_start_3c .. :try_end_4d} :catch_56

    .line 111
    :try_start_4d
    iget-wide v5, p0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    invoke-static {v5, v6}, Lcom/samsung/android/settings/extended/ui/K4State;->time(J)Ljava/lang/String;

    move-result-object v1
    :try_end_53
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4d .. :try_end_53} :catch_54
    .catch Ljava/lang/RuntimeException; {:try_start_4d .. :try_end_53} :catch_54

    goto :goto_58

    .line 112
    :catch_54
    move-exception p0

    goto :goto_58

    :catch_56
    move-exception p0

    move-object v4, v1

    :goto_58
    nop

    .line 113
    :try_start_59
    new-instance p0, Ljava/io/File;

    const-string v5, "data/ota_package/kernel-switch.state"

    invoke-direct {p0, p2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 p2, 0x1000

    invoke-static {p0, p2}, Lcom/samsung/android/settings/extended/ui/K4State;->read(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0
    :try_end_66
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_66} :catch_67
    .catch Ljava/lang/RuntimeException; {:try_start_59 .. :try_end_66} :catch_67

    .line 114
    goto :goto_6a

    :catch_67
    move-exception p0

    const-string p0, ""

    .line 115
    :goto_6a
    const-string p2, "kernel_release"

    invoke-static {p1, p2, v2}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    const-string p2, "rom_release"

    invoke-static {p1, p2, v3}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    const-string p2, "settings_first_install_utc"

    invoke-static {p1, p2, v4}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    const-string p2, "settings_update_utc"

    invoke-static {p1, p2, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    const-string p2, "selected"

    const-string v1, "5\\.4|6\\.12(-susfs)?"

    invoke-static {p0, p2, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->field(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "kernel_selected"

    invoke-static {p1, v1, p2}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    const-string p2, "keepRom"

    invoke-static {p0, p2, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->field(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "kernel_keep_rom"

    invoke-static {p1, v0, p2}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    const-string p2, "keepResult"

    const-string v0, "kept|running|failed"

    invoke-static {p0, p2, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->field(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p2, "kernel_keep"

    invoke-static {p1, p2, p0}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    return-void
.end method

.method static kernel(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 77
    const-string v0, "unavailable"

    if-nez p0, :cond_5

    return-object v0

    .line 78
    :cond_5
    const-string v1, "^([0-9]{1,2}\\.[0-9]{1,3}\\.[0-9]{1,4})(?:[-+.]|$)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 79
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1a

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    :cond_1a
    return-object v0
.end method

.method static kernelName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 170
    const-string v0, "[A-Za-z0-9\\[][A-Za-z0-9 _.:,%()\\[\\]+-]{0,95}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4State;->PACKAGE_LIKE:Ljava/util/regex/Pattern;

    .line 171
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_1e

    .line 172
    :cond_15
    const-string p1, "(?<![0-9A-Fa-f])[0-9]{7,}(?![0-9A-Fa-f.])"

    const-string v0, "N"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 171
    :cond_1e
    :goto_1e
    return-object p1
.end method

.method static synthetic lambda$battery$0(Ljava/lang/Process;Lcom/samsung/android/settings/extended/ui/K4State$Stats;[Z)V
    .registers 13

    .line 191
    :try_start_0
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_b} :catch_77
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_b} :catch_77
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_b} :catch_77

    .line 192
    :try_start_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 193
    const/16 v2, 0x2000

    new-array v2, v2, [C

    .line 194
    const/4 v3, 0x0

    move v4, v3

    .line 195
    :cond_16
    invoke-virtual {v0, v2}, Ljava/io/Reader;->read([C)I

    move-result v5
    :try_end_1a
    .catchall {:try_start_b .. :try_end_1a} :catchall_6d

    const/4 v6, 0x1

    if-ltz v5, :cond_5f

    .line 196
    add-int/2addr v4, v5

    const/high16 v7, 0x800000

    if-le v4, v7, :cond_26

    .line 210
    :try_start_22
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_25} :catch_77
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_25} :catch_77
    .catch Ljava/lang/InterruptedException; {:try_start_22 .. :try_end_25} :catch_77

    .line 196
    return-void

    .line 197
    :cond_26
    move v7, v3

    :goto_27
    if-ge v7, v5, :cond_16

    .line 198
    :try_start_29
    aget-char v8, v2, v7

    const/16 v9, 0xa

    if-eq v8, v9, :cond_3d

    .line 199
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    const/16 v9, 0x400

    if-gt v8, v9, :cond_5c

    aget-char v8, v2, v7

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5c

    .line 202
    :cond_3d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 203
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 204
    const-string v9, "DUMP TIMEOUT"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9
    :try_end_4a
    .catchall {:try_start_29 .. :try_end_4a} :catchall_6d

    if-eqz v9, :cond_50

    .line 210
    :try_start_4c
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_4f
    .catch Ljava/io/IOException; {:try_start_4c .. :try_end_4f} :catch_77
    .catch Ljava/lang/RuntimeException; {:try_start_4c .. :try_end_4f} :catch_77
    .catch Ljava/lang/InterruptedException; {:try_start_4c .. :try_end_4f} :catch_77

    .line 204
    return-void

    .line 206
    :cond_50
    :try_start_50
    invoke-virtual {p1, v8}, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->row(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5c

    aput-boolean v6, p2, v3
    :try_end_58
    .catchall {:try_start_50 .. :try_end_58} :catchall_6d

    .line 210
    :try_start_58
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_5b
    .catch Ljava/io/IOException; {:try_start_58 .. :try_end_5b} :catch_77
    .catch Ljava/lang/RuntimeException; {:try_start_58 .. :try_end_5b} :catch_77
    .catch Ljava/lang/InterruptedException; {:try_start_58 .. :try_end_5b} :catch_77

    .line 206
    return-void

    .line 197
    :cond_5c
    :goto_5c
    add-int/lit8 v7, v7, 0x1

    goto :goto_27

    .line 209
    :cond_5f
    :try_start_5f
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    move-result p0

    if-nez p0, :cond_66

    goto :goto_67

    :cond_66
    move v6, v3

    :goto_67
    aput-boolean v6, p2, v3
    :try_end_69
    .catchall {:try_start_5f .. :try_end_69} :catchall_6d

    .line 210
    :try_start_69
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_69 .. :try_end_6c} :catch_77
    .catch Ljava/lang/RuntimeException; {:try_start_69 .. :try_end_6c} :catch_77
    .catch Ljava/lang/InterruptedException; {:try_start_69 .. :try_end_6c} :catch_77

    goto :goto_78

    .line 191
    :catchall_6d
    move-exception p0

    :try_start_6e
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_71
    .catchall {:try_start_6e .. :try_end_71} :catchall_72

    goto :goto_76

    :catchall_72
    move-exception p1

    :try_start_73
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_76
    throw p0
    :try_end_77
    .catch Ljava/io/IOException; {:try_start_73 .. :try_end_77} :catch_77
    .catch Ljava/lang/RuntimeException; {:try_start_73 .. :try_end_77} :catch_77
    .catch Ljava/lang/InterruptedException; {:try_start_73 .. :try_end_77} :catch_77

    .line 210
    :catch_77
    move-exception p0

    .line 211
    :goto_78
    return-void
.end method

.method static synthetic lambda$top$0(I[Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5

    .line 295
    aget-object p2, p2, p0

    invoke-static {p2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    aget-object p0, p1, p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method private static lastFailed(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 153
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sys/power/suspend_stats/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1d} :catch_59
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1d} :catch_59

    .line 154
    const/16 p0, 0x60

    :try_start_1f
    new-array p1, p0, [B

    .line 155
    invoke-virtual {v0, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 156
    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v3, p1, v2, v1, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1
    :try_end_35
    .catchall {:try_start_1f .. :try_end_35} :catchall_4f

    .line 157
    const-string v2, "unknown"

    if-ge v1, p0, :cond_4a

    :try_start_39
    invoke-virtual {p1, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4a

    invoke-static {p1, v2}, Lcom/samsung/android/settings/extended/ui/K4State;->kernelName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_47
    .catchall {:try_start_39 .. :try_end_47} :catchall_4f

    if-eqz p0, :cond_4a

    .line 158
    goto :goto_4b

    :cond_4a
    move-object p1, v2

    .line 159
    :goto_4b
    :try_start_4b
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_4e
    .catch Ljava/io/IOException; {:try_start_4b .. :try_end_4e} :catch_59
    .catch Ljava/lang/RuntimeException; {:try_start_4b .. :try_end_4e} :catch_59

    .line 157
    return-object p1

    .line 153
    :catchall_4f
    move-exception p0

    :try_start_50
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_54

    goto :goto_58

    :catchall_54
    move-exception p1

    :try_start_55
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_58
    throw p0
    :try_end_59
    .catch Ljava/io/IOException; {:try_start_55 .. :try_end_59} :catch_59
    .catch Ljava/lang/RuntimeException; {:try_start_55 .. :try_end_59} :catch_59

    .line 159
    :catch_59
    move-exception p0

    const-string p0, "unavailable"

    return-object p0
.end method

.method static millis(Ljava/lang/String;)J
    .registers 8

    .line 232
    nop

    .line 233
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4State;->PART:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-wide/16 v0, 0x0

    .line 234
    :goto_9
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_51

    .line 235
    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    .line 236
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    const-string v5, "d"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_29

    const-wide/32 v5, 0x5265c00

    goto :goto_4e

    .line 237
    :cond_29
    const-string v5, "h"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_35

    const-wide/32 v5, 0x36ee80

    goto :goto_4e

    :cond_35
    const-string v5, "m"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_41

    const-wide/32 v5, 0xea60

    goto :goto_4e

    .line 238
    :cond_41
    const-string v5, "s"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4c

    const-wide/16 v5, 0x3e8

    goto :goto_4e

    :cond_4c
    const-wide/16 v5, 0x1

    :goto_4e
    mul-long/2addr v3, v5

    add-long/2addr v0, v3

    .line 239
    goto :goto_9

    .line 240
    :cond_51
    return-wide v0
.end method

.method private static modules(Landroid/content/Context;Ljava/lang/StringBuilder;)V
    .registers 12

    .line 326
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 327
    const-string v1, "unavailable"

    .line 329
    const/4 v2, 0x0

    :try_start_8
    const-class v3, Landroid/app/ActivityManager;

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager;

    .line 330
    const/16 v4, 0x100

    invoke-virtual {v3, v4}, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;

    move-result-object v3

    .line 331
    move v5, v2

    :goto_17
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-ge v5, v6, :cond_50

    .line 332
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/ActivityManager$RunningServiceInfo;

    .line 333
    if-eqz v6, :cond_4d

    iget-object v7, v6, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    if-eqz v7, :cond_4d

    iget v7, v6, Landroid/app/ActivityManager$RunningServiceInfo;->pid:I

    if-lez v7, :cond_4d

    iget v7, v6, Landroid/app/ActivityManager$RunningServiceInfo;->uid:I

    if-ltz v7, :cond_4d

    iget v7, v6, Landroid/app/ActivityManager$RunningServiceInfo;->uid:I

    const v8, 0x186a0

    if-ge v7, v8, :cond_4d

    iget-boolean v7, v6, Landroid/app/ActivityManager$RunningServiceInfo;->started:Z

    if-nez v7, :cond_44

    iget v7, v6, Landroid/app/ActivityManager$RunningServiceInfo;->clientCount:I

    if-lez v7, :cond_4d

    .line 335
    :cond_44
    iget-object v6, v6, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 331
    :cond_4d
    add-int/lit8 v5, v5, 0x1

    goto :goto_17

    .line 337
    :cond_50
    const-string v3, "partial"
    :try_end_52
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_52} :catch_53

    .line 338
    goto :goto_55

    :catch_53
    move-exception v3

    move-object v3, v1

    .line 339
    :goto_55
    const-string v4, "goodlock_service_visibility"

    invoke-static {p1, v4, v3}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 341
    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4State;->GOOD_LOCK:[[Ljava/lang/String;

    array-length v4, v3

    move v5, v2

    :goto_5e
    if-ge v5, v4, :cond_b3

    aget-object v6, v3, v5

    .line 342
    const/4 v7, 0x1

    aget-object v7, v6, v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "com.samsung."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 343
    nop

    .line 344
    invoke-interface {v0, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_82

    const-string v7, "active_service"

    goto :goto_98

    .line 346
    :cond_82
    :try_start_82
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    invoke-virtual {v8, v7, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v7

    if-eqz v7, :cond_8f

    const-string v7, "installed_activity_unknown"
    :try_end_8e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_82 .. :try_end_8e} :catch_94
    .catch Ljava/lang/RuntimeException; {:try_start_82 .. :try_end_8e} :catch_91

    goto :goto_90

    :cond_8f
    move-object v7, v1

    .line 349
    :goto_90
    goto :goto_98

    :catch_91
    move-exception v7

    move-object v7, v1

    goto :goto_98

    .line 347
    :catch_94
    move-exception v7

    .line 348
    nop

    .line 349
    const-string v7, "not_visible"

    .line 350
    :goto_98
    aget-object v6, v6, v2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "goodlock_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p1, v6, v7}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 341
    add-int/lit8 v5, v5, 0x1

    goto :goto_5e

    .line 352
    :cond_b3
    return-void
.end method

.method private static power(Landroid/content/Context;Ljava/lang/StringBuilder;)V
    .registers 11

    .line 129
    const-string v0, "unavailable"

    .line 131
    const/4 v1, 0x0

    :try_start_3
    const-class v2, Landroid/os/PowerManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    invoke-virtual {v2}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result v2

    const/4 v3, 0x6

    invoke-static {v2, v1, v3}, Lcom/samsung/android/settings/extended/ui/K4State;->bounded(III)Ljava/lang/String;

    move-result-object v2
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_14} :catch_15

    .line 132
    goto :goto_17

    :catch_15
    move-exception v2

    move-object v2, v0

    .line 134
    :goto_17
    :try_start_17
    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    .line 135
    if-eqz p0, :cond_77

    .line 136
    const-string v3, "level"

    const/4 v4, -0x1

    invoke-virtual {p0, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    const-string v5, "scale"

    invoke-virtual {p0, v5, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 137
    if-lez v5, :cond_44

    const/16 v6, 0x2710

    if-gt v5, v6, :cond_44

    if-ltz v3, :cond_44

    if-gt v3, v5, :cond_44

    .line 138
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_43
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_43} :catch_7b

    goto :goto_45

    .line 139
    :cond_44
    move-object v3, v0

    :goto_45
    :try_start_45
    const-string v5, "temperature"

    const/16 v6, -0x3e7

    invoke-virtual {p0, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    const/16 v6, -0x1f4

    const/16 v7, 0x4b0

    invoke-static {v5, v6, v7}, Lcom/samsung/android/settings/extended/ui/K4State;->bounded(III)Ljava/lang/String;

    move-result-object v5
    :try_end_55
    .catch Ljava/lang/RuntimeException; {:try_start_45 .. :try_end_55} :catch_74

    .line 140
    :try_start_55
    const-string v6, "status"

    invoke-virtual {p0, v6, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x5

    invoke-static {v6, v7, v8}, Lcom/samsung/android/settings/extended/ui/K4State;->bounded(III)Ljava/lang/String;

    move-result-object v6
    :try_end_61
    .catch Ljava/lang/RuntimeException; {:try_start_55 .. :try_end_61} :catch_71

    .line 141
    :try_start_61
    const-string v7, "plugged"

    invoke-virtual {p0, v7, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    const/16 v4, 0xf

    invoke-static {p0, v1, v4}, Lcom/samsung/android/settings/extended/ui/K4State;->bounded(III)Ljava/lang/String;

    move-result-object p0
    :try_end_6d
    .catch Ljava/lang/RuntimeException; {:try_start_61 .. :try_end_6d} :catch_6f

    move-object v0, v3

    goto :goto_7a

    .line 143
    :catch_6f
    move-exception p0

    goto :goto_7f

    :catch_71
    move-exception p0

    move-object v6, v0

    goto :goto_7f

    :catch_74
    move-exception p0

    move-object v5, v0

    goto :goto_7e

    .line 135
    :cond_77
    move-object p0, v0

    move-object v5, p0

    move-object v6, v5

    .line 143
    :goto_7a
    goto :goto_81

    :catch_7b
    move-exception p0

    move-object v3, v0

    move-object v5, v3

    :goto_7e
    move-object v6, v5

    :goto_7f
    move-object p0, v0

    move-object v0, v3

    .line 144
    :goto_81
    const-string v1, "thermal_status"

    invoke-static {p1, v1, v2}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    const-string v1, "battery_percent"

    invoke-static {p1, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    const-string v0, "battery_deci_c"

    invoke-static {p1, v0, v5}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    const-string v0, "battery_status"

    invoke-static {p1, v0, v6}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    const-string v0, "battery_plugged_mask"

    invoke-static {p1, v0, p0}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    return-void
.end method

.method private static put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 53
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0x3d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 54
    return-void
.end method

.method private static read(Ljava/io/File;I)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 64
    add-int/lit8 p0, p1, 0x1

    :try_start_7
    new-array v1, p0, [B

    .line 65
    const/4 v2, 0x0

    move v3, v2

    .line 66
    :goto_b
    if-gt v3, p1, :cond_28

    .line 67
    sub-int v4, p0, v3

    invoke-virtual {v0, v1, v3, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v4

    .line 68
    if-gez v4, :cond_24

    new-instance p0, Ljava/lang/String;

    sget-object p1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {p0, v1, v2, v3, p1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_7 .. :try_end_20} :catchall_2e

    .line 73
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 68
    return-object p0

    .line 69
    :cond_24
    if-eqz v4, :cond_28

    .line 70
    add-int/2addr v3, v4

    .line 71
    goto :goto_b

    .line 72
    :cond_28
    :try_start_28
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0
    :try_end_2e
    .catchall {:try_start_28 .. :try_end_2e} :catchall_2e

    .line 63
    :catchall_2e
    move-exception p0

    :try_start_2f
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    goto :goto_37

    :catchall_33
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_37
    throw p0
.end method

.method private static sleep(Ljava/lang/StringBuilder;Ljava/io/File;)V
    .registers 9

    .line 305
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 306
    const-wide/16 v2, 0x3e8

    div-long v4, v0, v2

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    const-string v5, "elapsed_seconds"

    invoke-static {p0, v5, v4}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "asleep_seconds"

    invoke-static {p0, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    const-string v0, "success"

    const-string v1, "fail"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_2f
    const/4 v2, 0x2

    if-ge v1, v2, :cond_6d

    aget-object v2, v0, v1

    .line 309
    const-string v3, "unavailable"

    .line 311
    :try_start_36
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/io/File;

    const-string v6, "sys/power/suspend_stats"

    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v4, v5, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v5, 0x20

    invoke-static {v4, v5}, Lcom/samsung/android/settings/extended/ui/K4State;->read(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    .line 312
    const-string v5, "0|[1-9][0-9]{0,6}"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5
    :try_end_4e
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_4e} :catch_52
    .catch Ljava/lang/RuntimeException; {:try_start_36 .. :try_end_4e} :catch_52

    if-eqz v5, :cond_53

    move-object v3, v4

    goto :goto_53

    .line 313
    :catch_52
    move-exception v4

    :cond_53
    :goto_53
    nop

    .line 314
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "suspend_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v3}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    .line 316
    :cond_6d
    const-string v0, "last_failed_dev"

    const-string v1, "[A-Za-z0-9][A-Za-z0-9_.:,+-]{0,63}"

    invoke-static {p1, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->lastFailed(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "suspend_last_failed_dev"

    invoke-static {p0, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 318
    const-string v0, "last_failed_step"

    const-string v1, "freeze|prepare|suspend|suspend_late|suspend_noirq|resume_noirq|resume_early|resume"

    invoke-static {p1, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->lastFailed(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "suspend_last_failed_step"

    invoke-static {p0, v0, p1}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    return-void
.end method

.method public static summary(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 390
    new-instance v0, Ljava/io/File;

    const-string v1, "/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->summary(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static summary(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .registers 4

    .line 394
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 395
    invoke-static {p0, v0, p1}, Lcom/samsung/android/settings/extended/ui/K4State;->install(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/io/File;)V

    .line 396
    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->power(Landroid/content/Context;Ljava/lang/StringBuilder;)V

    .line 397
    invoke-static {v0, p1}, Lcom/samsung/android/settings/extended/ui/K4State;->sleep(Ljava/lang/StringBuilder;Ljava/io/File;)V

    .line 398
    invoke-static {v0, p1}, Lcom/samsung/android/settings/extended/ui/K4State;->battery(Ljava/lang/StringBuilder;Ljava/io/File;)V

    .line 399
    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->modules(Landroid/content/Context;Ljava/lang/StringBuilder;)V

    .line 400
    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Wifi;->summary(Landroid/content/Context;Ljava/lang/StringBuilder;)V

    .line 401
    const-string p1, "com.android.settings"

    const-string v1, "settings_exits"

    invoke-static {p0, v0, p1, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->exits(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    const-string p1, "com.android.systemui"

    const-string v1, "systemui_exits"

    invoke-static {p0, v0, p1, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->exits(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    const-string p1, "com.sec.android.app.launcher"

    const-string v1, "launcher_exits"

    invoke-static {p0, v0, p1, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->exits(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    const-string p1, "com.sec.android.app.camera"

    const-string v1, "camera_exits"

    invoke-static {p0, v0, p1, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->exits(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 405
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    const/16 p1, 0x3000

    if-gt p0, p1, :cond_40

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_42

    :cond_40
    const-string p0, "state=oversize\n"

    :goto_42
    return-object p0
.end method

.method private static time(J)Ljava/lang/String;
    .registers 4

    .line 57
    const-wide v0, 0xdc6acfac00L

    cmp-long v0, p0, v0

    if-ltz v0, :cond_22

    const-wide v0, 0x3bb2cc3d800L

    cmp-long v0, p0, v0

    if-ltz v0, :cond_13

    goto :goto_22

    .line 58
    :cond_13
    invoke-static {p0, p1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object p0

    sget-object p1, Ljava/time/temporal/ChronoUnit;->MINUTES:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {p0, p1}, Ljava/time/Instant;->truncatedTo(Ljava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/Instant;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 57
    :cond_22
    :goto_22
    const-string p0, "unavailable"

    return-object p0
.end method

.method private static top(Ljava/util/List;II)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;II)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 295
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4State$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/samsung/android/settings/extended/ui/K4State$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-interface {p0, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 296
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 297
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v0, 0x0

    invoke-interface {p0, v0, p2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_53

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    .line 298
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_35

    const/16 v1, 0x2b

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 299
    :cond_35
    aget-object v1, p2, v0

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x3a

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v3, 0x1

    aget-object v3, p2, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x2

    aget-object p2, p2, v2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 300
    goto :goto_1e

    .line 301
    :cond_53
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_5c

    const-string p0, "none"

    goto :goto_60

    :cond_5c
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_60
    return-object p0
.end method
