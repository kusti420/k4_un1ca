.class public final Lcom/android/systemui/recents/slim/SlimRecents;
.super Ljava/lang/Object;
.source "SlimRecents.java"


# static fields
.field private static final CLOSE:I = 0x3

.field static final KEYGUARD:Ljava/lang/String; = "Unlock your device to view recents"

.field private static final OPEN:I = 0x1

.field private static final OPEN_RESTRICTED:I = 0x4

.field static final PINNED:Ljava/lang/String; = "Unpin the screen to view recents"

.field private static final PREVIOUS:I = 0x2

.field static final REASON_RECENTS:Ljava/lang/String; = "recentapps"

.field private static final TAG:Ljava/lang/String; = "SlimRecents"

.field private static volatile sBroken:Z

.field private static final sMain:Landroid/os/Handler;

.field private static volatile sMessage:Ljava/lang/String;

.field private static volatile sOpen:Z

.field private static sPanel:Lcom/android/systemui/recents/slim/SlimPanel;

.field private static volatile sRecents:Ljava/lang/Object;

.field private static volatile sRestricted:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetsBroken()Z
    .registers 1

    sget-boolean v0, Lcom/android/systemui/recents/slim/SlimRecents;->sBroken:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetsMessage()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/android/systemui/recents/slim/SlimRecents;->sMessage:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPanel()Lcom/android/systemui/recents/slim/SlimPanel;
    .registers 1

    sget-object v0, Lcom/android/systemui/recents/slim/SlimRecents;->sPanel:Lcom/android/systemui/recents/slim/SlimPanel;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsRecents()Ljava/lang/Object;
    .registers 1

    sget-object v0, Lcom/android/systemui/recents/slim/SlimRecents;->sRecents:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsPanel(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 1

    sput-object p0, Lcom/android/systemui/recents/slim/SlimRecents;->sPanel:Lcom/android/systemui/recents/slim/SlimPanel;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsRecents(Ljava/lang/Object;)V
    .registers 1

    sput-object p0, Lcom/android/systemui/recents/slim/SlimRecents;->sRecents:Ljava/lang/Object;

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 29
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/android/systemui/recents/slim/SlimRecents;->sMain:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static broken(Ljava/lang/Throwable;)V
    .registers 3

    .line 197
    const/4 v0, 0x1

    sput-boolean v0, Lcom/android/systemui/recents/slim/SlimRecents;->sBroken:Z

    .line 198
    const-string v0, "SlimRecents"

    const-string v1, "Slim recents disabled until SystemUI restarts"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 199
    return-void
.end method

.method private static no(Ljava/lang/String;)Z
    .registers 3

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "toggle: One UI recents ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SlimRecents"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    const/4 p0, 0x0

    return p0
.end method

.method private static post(Landroid/content/Context;I)V
    .registers 3

    .line 164
    new-instance v0, Lcom/android/systemui/recents/slim/SlimRecents$3;

    invoke-direct {v0, p1, p0}, Lcom/android/systemui/recents/slim/SlimRecents$3;-><init>(ILandroid/content/Context;)V

    .line 186
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    if-ne p0, p1, :cond_13

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_18

    .line 187
    :cond_13
    sget-object p0, Lcom/android/systemui/recents/slim/SlimRecents;->sMain:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 188
    :goto_18
    return-void
.end method

.method public static preload(Lcom/android/systemui/recents/Recents;)V
    .registers 3

    .line 114
    :try_start_0
    sget-boolean v0, Lcom/android/systemui/recents/slim/SlimRecents;->sBroken:Z

    if-nez v0, :cond_2d

    sget-boolean v0, Lcom/android/systemui/recents/slim/SlimRecents;->sOpen:Z

    if-nez v0, :cond_2d

    if-eqz p0, :cond_2d

    iget-object v0, p0, Lcom/android/systemui/recents/Recents;->mContext:Landroid/content/Context;

    if-nez v0, :cond_f

    goto :goto_2d

    .line 115
    :cond_f
    const-string v0, "persist.sys.recents_style"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimLogic;->enabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1e

    return-void

    .line 116
    :cond_1e
    iget-object v0, p0, Lcom/android/systemui/recents/Recents;->mContext:Landroid/content/Context;

    .line 117
    sput-object p0, Lcom/android/systemui/recents/slim/SlimRecents;->sRecents:Ljava/lang/Object;

    .line 118
    sget-object p0, Lcom/android/systemui/recents/slim/SlimRecents;->sMain:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/recents/slim/SlimRecents$1;

    invoke-direct {v1, v0}, Lcom/android/systemui/recents/slim/SlimRecents$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2c
    .catchall {:try_start_0 .. :try_end_2c} :catchall_2e

    .line 132
    goto :goto_32

    .line 114
    :cond_2d
    :goto_2d
    return-void

    .line 130
    :catchall_2e
    move-exception p0

    .line 131
    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimRecents;->broken(Ljava/lang/Throwable;)V

    .line 133
    :goto_32
    return-void
.end method

.method static showing(Z)V
    .registers 1

    .line 192
    sput-boolean p0, Lcom/android/systemui/recents/slim/SlimRecents;->sOpen:Z

    .line 193
    return-void
.end method

.method public static started(Lcom/android/systemui/recents/Recents;)V
    .registers 6

    .line 142
    if-eqz p0, :cond_1f

    :try_start_2
    iget-object v0, p0, Lcom/android/systemui/recents/Recents;->mContext:Landroid/content/Context;

    if-nez v0, :cond_7

    goto :goto_1f

    .line 143
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/recents/Recents;->mContext:Landroid/content/Context;

    .line 144
    sget-object v1, Lcom/android/systemui/recents/slim/SlimRecents;->sMain:Landroid/os/Handler;

    new-instance v2, Lcom/android/systemui/recents/slim/SlimRecents$2;

    invoke-direct {v2, p0, v0}, Lcom/android/systemui/recents/slim/SlimRecents$2;-><init>(Lcom/android/systemui/recents/Recents;Landroid/content/Context;)V

    const-wide/16 v3, 0x4e20

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_15
    .catchall {:try_start_2 .. :try_end_15} :catchall_16

    .line 159
    goto :goto_1e

    .line 157
    :catchall_16
    move-exception p0

    .line 158
    const-string v0, "SlimRecents"

    const-string v1, "warm-up"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 160
    :goto_1e
    return-void

    .line 142
    :cond_1f
    :goto_1f
    return-void
.end method

.method public static toggle(Lcom/android/systemui/recents/Recents;)Z
    .registers 11

    .line 61
    const-string v0, ""

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_5
    sget-boolean v4, Lcom/android/systemui/recents/slim/SlimRecents;->sBroken:Z

    if-eqz v4, :cond_10

    const-string p0, "the panel failed earlier in this SystemUI process"

    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimRecents;->no(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 62
    :cond_10
    const-string v4, "persist.sys.recents_style"

    invoke-static {v4, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 63
    invoke-static {v4}, Lcom/android/systemui/recents/slim/SlimLogic;->enabled(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_41

    .line 64
    sget-boolean p0, Lcom/android/systemui/recents/slim/SlimRecents;->sOpen:Z

    if-eqz p0, :cond_23

    invoke-static {v2, v1}, Lcom/android/systemui/recents/slim/SlimRecents;->post(Landroid/content/Context;I)V

    .line 65
    :cond_23
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "persist.sys.recents_style=\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimRecents;->no(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 67
    :cond_41
    if-eqz p0, :cond_146

    iget-object v4, p0, Lcom/android/systemui/recents/Recents;->mContext:Landroid/content/Context;

    if-nez v4, :cond_49

    goto/16 :goto_146

    .line 68
    :cond_49
    iget-object v4, p0, Lcom/android/systemui/recents/Recents;->mContext:Landroid/content/Context;

    .line 69
    sput-object p0, Lcom/android/systemui/recents/slim/SlimRecents;->sRecents:Ljava/lang/Object;

    .line 70
    sget-boolean p0, Lcom/android/systemui/recents/slim/SlimRecents;->sOpen:Z
    :try_end_4f
    .catchall {:try_start_5 .. :try_end_4f} :catchall_14d

    const-string v5, "SlimRecents"

    const/4 v6, 0x1

    if-eqz p0, :cond_7c

    :try_start_54
    sget-boolean p0, Lcom/android/systemui/recents/slim/SlimRecents;->sRestricted:Z

    if-eqz p0, :cond_7c

    .line 72
    sput-boolean v3, Lcom/android/systemui/recents/slim/SlimRecents;->sOpen:Z

    .line 73
    sget-object p0, Lcom/android/systemui/recents/slim/SlimRecents;->sMessage:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "toggle: the \""

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\" panel closes"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    invoke-static {v4, v1}, Lcom/android/systemui/recents/slim/SlimRecents;->post(Landroid/content/Context;I)V

    .line 75
    return v6

    .line 77
    :cond_7c
    sget-boolean p0, Lcom/android/systemui/recents/slim/SlimRecents;->sOpen:Z

    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimLogic;->press(Z)I

    move-result p0
    :try_end_82
    .catchall {:try_start_54 .. :try_end_82} :catchall_14d

    const/4 v7, 0x2

    const-string v8, ")"

    if-ne p0, v7, :cond_af

    .line 79
    :try_start_87
    sput-boolean v3, Lcom/android/systemui/recents/slim/SlimRecents;->sOpen:Z

    .line 80
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "toggle: previous app, panel closes (thread "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    invoke-static {v4, v7}, Lcom/android/systemui/recents/slim/SlimRecents;->post(Landroid/content/Context;I)V

    .line 82
    return v6

    .line 88
    :cond_af
    const-class p0, Landroid/app/KeyguardManager;

    invoke-virtual {v4, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    .line 89
    const-class v7, Landroid/app/ActivityManager;

    invoke-virtual {v4, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/ActivityManager;

    .line 90
    if-eqz p0, :cond_13f

    if-nez v7, :cond_c5

    goto/16 :goto_13f

    .line 91
    :cond_c5
    invoke-virtual {v7}, Landroid/app/ActivityManager;->getLockTaskModeState()I

    move-result v7

    .line 92
    if-eqz v7, :cond_ce

    const-string p0, "Unpin the screen to view recents"

    goto :goto_d8

    :cond_ce
    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result p0

    if-eqz p0, :cond_d7

    const-string p0, "Unlock your device to view recents"

    goto :goto_d8

    :cond_d7
    move-object p0, v2

    .line 93
    :goto_d8
    if-eqz p0, :cond_dc

    move v9, v6

    goto :goto_dd

    :cond_dc
    move v9, v3

    :goto_dd
    sput-boolean v9, Lcom/android/systemui/recents/slim/SlimRecents;->sRestricted:Z

    .line 94
    sput-object p0, Lcom/android/systemui/recents/slim/SlimRecents;->sMessage:Ljava/lang/String;

    .line 95
    sput-boolean v6, Lcom/android/systemui/recents/slim/SlimRecents;->sOpen:Z

    .line 96
    if-eqz p0, :cond_107

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, " with \""

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\" (lock task state "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_108

    :cond_107
    nop

    :goto_108
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "toggle: panel opens"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " (thread "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 96
    invoke-static {v5, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    sget-boolean p0, Lcom/android/systemui/recents/slim/SlimRecents;->sRestricted:Z

    if-eqz p0, :cond_13a

    const/4 p0, 0x4

    goto :goto_13b

    :cond_13a
    move p0, v6

    :goto_13b
    invoke-static {v4, p0}, Lcom/android/systemui/recents/slim/SlimRecents;->post(Landroid/content/Context;I)V

    .line 99
    return v6

    .line 90
    :cond_13f
    :goto_13f
    const-string p0, "no KeyguardManager / ActivityManager"

    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimRecents;->no(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 67
    :cond_146
    :goto_146
    const-string p0, "no context"

    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimRecents;->no(Ljava/lang/String;)Z

    move-result p0
    :try_end_14c
    .catchall {:try_start_87 .. :try_end_14c} :catchall_14d

    return p0

    .line 100
    :catchall_14d
    move-exception p0

    .line 101
    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimRecents;->broken(Ljava/lang/Throwable;)V

    .line 102
    invoke-static {v2, v1}, Lcom/android/systemui/recents/slim/SlimRecents;->post(Landroid/content/Context;I)V

    .line 103
    return v3
.end method
