.class final Lcom/android/systemui/k4/K4Watch$Session;
.super Landroid/content/BroadcastReceiver;
.source "K4Watch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Watch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Session"
.end annotation


# instance fields
.field final cleanup:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field final confirmDisplay:Ljava/lang/Runnable;

.field failed:Z

.field interactive:Z

.field final last:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final main:Landroid/os/Handler;

.field offElapsed:J

.field offUptime:J

.field final state:Lcom/android/systemui/k4/K4Watch$State;

.field switched:Z

.field final synthetic this$0:Lcom/android/systemui/k4/K4Watch;


# direct methods
.method private constructor <init>(Lcom/android/systemui/k4/K4Watch;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 117
    new-instance p1, Lcom/android/systemui/k4/K4Watch$State;

    invoke-direct {p1}, Lcom/android/systemui/k4/K4Watch$State;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    .line 118
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->last:Ljava/util/HashMap;

    .line 119
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->cleanup:Ljava/util/ArrayList;

    .line 155
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->offElapsed:J

    .line 156
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->main:Landroid/os/Handler;

    .line 157
    new-instance p1, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->confirmDisplay:Ljava/lang/Runnable;

    .line 116
    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/k4/K4Watch;Lcom/android/systemui/k4/K4Watch-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/systemui/k4/K4Watch$Session;-><init>(Lcom/android/systemui/k4/K4Watch;)V

    return-void
.end method

.method static synthetic lambda$modes$0()Ljava/lang/String;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 242
    const-string v0, "persist.abyss.enabled"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$watchCamera$1(Landroid/app/AppOpsManager;Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V
    .registers 2

    .line 308
    invoke-virtual {p0, p1}, Landroid/app/AppOpsManager;->stopWatchingActive(Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V

    return-void
.end method


# virtual methods
.method apps()V
    .registers 9

    .line 255
    new-instance v0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    const-string v1, "default_home"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 263
    new-instance v0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    const-string v1, "default_dialer"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 265
    new-instance v0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    const-string v1, "doze"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 267
    new-instance v0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    const-string v1, "permission"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 269
    nop

    .line 270
    const-string v0, "good"

    const/4 v1, 0x0

    move-object v3, v0

    move v2, v1

    :goto_2e
    invoke-static {}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$sfgetPACKAGES()[Ljava/lang/String;

    move-result-object v4

    array-length v4, v4

    if-ge v2, v4, :cond_6c

    .line 273
    :try_start_35
    iget-object v4, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v4}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-static {}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$sfgetPACKAGES()[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, v2

    invoke-virtual {v4, v5, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    .line 274
    iget-object v5, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-virtual {v4}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v6

    invoke-static {v2, v5, v6, v7}, Lcom/android/systemui/k4/K4Watch$State;->pinned(ILjava/lang/String;J)Ljava/lang/String;

    move-result-object v4
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_55} :catch_56
    .catch Ljava/lang/LinkageError; {:try_start_35 .. :try_end_55} :catch_56

    .line 275
    goto :goto_59

    :catch_56
    move-exception v4

    const-string v4, "unknown"

    .line 276
    :goto_59
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_60

    move-object v3, v4

    .line 277
    :cond_60
    const-string v4, "bad"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_69

    goto :goto_6c

    .line 270
    :cond_69
    add-int/lit8 v2, v2, 0x1

    goto :goto_2e

    .line 279
    :cond_6c
    :goto_6c
    const-string v0, "package_version"

    invoke-virtual {p0, v0, v3}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    return-void
.end method

.method attempt(Ljava/lang/Runnable;)V
    .registers 3

    .line 208
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_3} :catch_4

    .line 212
    goto :goto_13

    .line 209
    :catch_4
    move-exception p1

    .line 210
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->failed:Z

    .line 211
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-eqz p1, :cond_13

    const-string p1, "watch"

    const-string v0, "unknown"

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    :cond_13
    :goto_13
    return-void
.end method

.method close()V
    .registers 4

    .line 419
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch$State;->-$$Nest$fgetcameras(Lcom/android/systemui/k4/K4Watch$State;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 420
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->confirmDisplay:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 421
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->cleanup:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 422
    :try_start_22
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_25} :catch_26
    .catch Ljava/lang/LinkageError; {:try_start_22 .. :try_end_25} :catch_26

    .line 425
    goto :goto_2e

    .line 423
    :catch_26
    move-exception v1

    .line 424
    const-string v1, "K4Watch"

    const-string v2, "Unregister failed"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    :goto_2e
    goto :goto_16

    .line 427
    :cond_2f
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->cleanup:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 428
    return-void
.end method

.method display(Z)V
    .registers 7

    .line 167
    const-string v0, "unknown"

    const-string v1, "display"

    :try_start_4
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v2

    const-class v3, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/display/DisplayManager;

    .line 168
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v2

    .line 169
    if-nez v2, :cond_1a

    goto :goto_1e

    :cond_1a
    invoke-virtual {v2}, Landroid/view/Display;->getState()I

    move-result v3

    .line 170
    :goto_1e
    const/4 v2, 0x2

    if-ne v3, v2, :cond_27

    const-string p1, "on"

    invoke-virtual {p0, v1, p1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_49

    .line 171
    :cond_27
    const/4 v2, 0x1

    if-ne v3, v2, :cond_46

    .line 172
    if-eqz p1, :cond_2f

    const-string v2, "bad"

    goto :goto_31

    :cond_2f
    const-string v2, "off"

    :goto_31
    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    if-nez p1, :cond_49

    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->confirmDisplay:Ljava/lang/Runnable;

    const-wide/16 v3, 0x7d0

    invoke-virtual {p1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p1

    if-nez p1, :cond_49

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_49

    .line 174
    :cond_46
    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_49
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_49} :catch_4a
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_49} :catch_4a

    .line 175
    :cond_49
    :goto_49
    goto :goto_4e

    :catch_4a
    move-exception p1

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    :goto_4e
    return-void
.end method

.method emit(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 204
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->last:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    :cond_f
    return-void
.end method

.method foreground()V
    .registers 3

    .line 126
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->switched:Z

    if-eqz v0, :cond_e

    .line 127
    const-string v0, "user_switch"

    const-string v1, "changed"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->switched:Z

    .line 130
    :cond_e
    nop

    .line 133
    :try_start_f
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/os/UserManager;

    .line 132
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 133
    invoke-virtual {v0}, Landroid/os/UserManager;->isUserForeground()Z

    move-result v0

    if-eqz v0, :cond_26

    const-string v0, "on"

    goto :goto_28

    :cond_26
    const-string v0, "off"
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_28} :catch_29
    .catch Ljava/lang/LinkageError; {:try_start_f .. :try_end_28} :catch_29

    .line 136
    :goto_28
    goto :goto_2c

    .line 134
    :catch_29
    move-exception v0

    const-string v0, "unknown"

    .line 137
    :goto_2c
    const-string v1, "owner_foreground"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    return-void
.end method

.method interval(JJ)V
    .registers 9

    .line 181
    iget-wide v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->offElapsed:J

    sub-long/2addr p1, v0

    .line 182
    iget-wide v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->offUptime:J

    sub-long/2addr p3, v0

    .line 183
    iget-wide v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->offElapsed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_25

    cmp-long v0, p1, v2

    if-ltz v0, :cond_25

    const-wide v0, 0x2540be3ffL

    cmp-long v0, p1, v0

    if-gtz v0, :cond_25

    cmp-long v0, p3, v2

    if-ltz v0, :cond_25

    cmp-long v0, p3, p1

    if-gtz v0, :cond_25

    const/4 v0, 0x1

    goto :goto_26

    :cond_25
    const/4 v0, 0x0

    .line 185
    :goto_26
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->offElapsed:J

    .line 186
    const-string v1, "standby"

    if-nez v0, :cond_39

    .line 187
    const-string p1, "unknown"

    invoke-virtual {p0, v1, p1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    const-string p2, "watch"

    invoke-virtual {p0, p2, p1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    return-void

    .line 191
    :cond_39
    const-string v0, "off_elapsed_ms"

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    const-string v0, "off_uptime_ms"

    invoke-static {p3, p4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    sub-long v2, p1, p3

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const-string v2, "off_suspend_ms"

    invoke-virtual {p0, v2, v0}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    const-wide/32 v2, 0xea60

    cmp-long v0, p1, v2

    if-ltz v0, :cond_64

    cmp-long p1, p1, p3

    if-nez p1, :cond_64

    const-string p1, "bad"

    goto :goto_66

    :cond_64
    const-string p1, "ok"

    :goto_66
    invoke-virtual {p0, v1, p1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    return-void
.end method

.method synthetic lambda$apps$0$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 256
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.HOME"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 257
    iget-object v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/high16 v2, 0x10000

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v0

    .line 259
    if-eqz v0, :cond_35

    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v1, :cond_35

    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 260
    const-string v2, "android"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    goto :goto_35

    .line 261
    :cond_30
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    return-object v0

    .line 260
    :cond_35
    :goto_35
    const/4 v0, 0x0

    return-object v0
.end method

.method synthetic lambda$apps$1$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 264
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/telecom/TelecomManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    invoke-virtual {v0}, Landroid/telecom/TelecomManager;->getDefaultDialerPackage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$apps$2$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 265
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/os/PowerManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v1

    .line 266
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v0

    .line 265
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$apps$3$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 267
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_PHONE_STATE"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$new$0$com-android-systemui-k4-K4Watch$Session()V
    .registers 3

    .line 158
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Watch$Session;

    move-result-object v0

    if-ne v0, p0, :cond_2f

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-nez v0, :cond_d

    goto :goto_2f

    .line 160
    :cond_d
    :try_start_d
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/os/PowerManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-eqz v0, :cond_25

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/systemui/k4/K4Watch$Session;->display(Z)V
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_25} :catch_26
    .catch Ljava/lang/LinkageError; {:try_start_d .. :try_end_25} :catch_26

    .line 161
    :cond_25
    goto :goto_2e

    :catch_26
    move-exception v0

    const-string v0, "display"

    const-string v1, "unknown"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    :goto_2e
    return-void

    .line 158
    :cond_2f
    :goto_2f
    return-void
.end method

.method synthetic lambda$open$0$com-android-systemui-k4-K4Watch$Session()V
    .registers 2

    .line 320
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method synthetic lambda$open$1$com-android-systemui-k4-K4Watch$Session(Landroid/content/IntentFilter;)V
    .registers 4

    .line 334
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, p0, p1, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 335
    return-void
.end method

.method synthetic lambda$open$2$com-android-systemui-k4-K4Watch$Session(Ljava/lang/String;Landroid/database/ContentObserver;)V
    .registers 5

    .line 342
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 343
    invoke-static {p1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 342
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method synthetic lambda$open$3$com-android-systemui-k4-K4Watch$Session(Landroid/database/ContentObserver;)V
    .registers 3

    .line 345
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method synthetic lambda$settings$0$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 230
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "font_scale"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$settings$1$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 231
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "accelerometer_rotation"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$settings$2$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 232
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "peak_refresh_rate"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$watchCamera$0$com-android-systemui-k4-K4Watch$Session(Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 8

    .line 297
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->ready()Z

    move-result p1

    if-nez p1, :cond_7

    return-void

    .line 298
    :cond_7
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    invoke-virtual {p1, p2, p3, p4}, Lcom/android/systemui/k4/K4Watch$State;->camera(ILjava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 299
    const-string v0, "camera"

    const-string v1, "camera_other"

    if-ltz p2, :cond_1b

    if-eqz p3, :cond_1b

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_25

    .line 300
    :cond_1b
    iget-object p3, p0, Lcom/android/systemui/k4/K4Watch$Session;->last:Ljava/util/HashMap;

    invoke-virtual {p3, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    iget-object p3, p0, Lcom/android/systemui/k4/K4Watch$Session;->last:Ljava/util/HashMap;

    invoke-virtual {p3, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    :cond_25
    const-string p3, "unknown"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    goto :goto_32

    :cond_2e
    invoke-virtual {p0, p2, p4}, Lcom/android/systemui/k4/K4Watch$Session;->otherCamera(IZ)Ljava/lang/String;

    move-result-object p3

    :goto_32
    invoke-virtual {p0, v1, p3}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    return-void
.end method

.method modes()V
    .registers 8

    .line 242
    const-string v0, "dex"

    const-string v1, "abyss"

    const-string v2, "unknown"

    new-instance v3, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda7;

    invoke-direct {v3}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda7;-><init>()V

    const-string v4, "property"

    invoke-virtual {p0, v4, v3}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 243
    :try_start_10
    const-string v3, "sys.abyss.state"

    invoke-static {v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/systemui/k4/K4Watch$State;->abyss(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_1d} :catch_1e
    .catch Ljava/lang/LinkageError; {:try_start_10 .. :try_end_1d} :catch_1e

    .line 244
    goto :goto_22

    :catch_1e
    move-exception v3

    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    :goto_22
    :try_start_22
    iget-object v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    .line 247
    const-class v3, Landroid/content/res/Configuration;

    const-string v4, "semDesktopModeEnabled"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    .line 248
    const-class v3, Landroid/content/res/Configuration;

    const-string v4, "SEM_DESKTOP_MODE_ENABLED"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    .line 249
    const-class v5, Landroid/content/res/Configuration;

    const-string v6, "SEM_DESKTOP_MODE_DISABLED"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    .line 250
    if-ne v1, v3, :cond_5a

    const-string v1, "active"

    goto :goto_60

    :cond_5a
    if-ne v1, v4, :cond_5f

    const-string v1, "idle"

    goto :goto_60

    :cond_5f
    move-object v1, v2

    :goto_60
    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_63} :catch_64
    .catch Ljava/lang/LinkageError; {:try_start_22 .. :try_end_63} :catch_64

    .line 251
    goto :goto_68

    :catch_64
    move-exception v1

    invoke-virtual {p0, v0, v2}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    :goto_68
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 10

    .line 357
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Watch$Session;

    move-result-object p1

    if-eq p1, p0, :cond_9

    return-void

    .line 358
    :cond_9
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 359
    const-string v0, "android.intent.action.USER_SWITCHED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_20

    .line 360
    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->switched:Z

    .line 361
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-eqz p1, :cond_1f

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->foreground()V

    .line 362
    :cond_1f
    return-void

    .line 364
    :cond_20
    const-string v0, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "screen"

    const/4 v3, 0x0

    if-eqz v0, :cond_54

    .line 365
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-nez p1, :cond_30

    return-void

    .line 366
    :cond_30
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->offElapsed:J

    .line 367
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->offUptime:J

    .line 368
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/android/systemui/k4/K4Watch$Session;->confirmDisplay:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 369
    const-string p1, "off"

    invoke-virtual {p0, v2, p1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Watch$State;->-$$Nest$fgetcameras(Lcom/android/systemui/k4/K4Watch$State;)Ljava/util/HashMap;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 371
    iput-boolean v3, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    .line 372
    return-void

    .line 374
    :cond_54
    const-string v0, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v4, "hotspot"

    if-eqz v0, :cond_b8

    .line 375
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-eqz p1, :cond_63

    return-void

    .line 376
    :cond_63
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    .line 377
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 378
    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    .line 380
    const-string v0, "on"

    invoke-virtual {p0, v2, v0}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->foreground()V

    .line 382
    invoke-virtual {p0, p1, p2, v5, v6}, Lcom/android/systemui/k4/K4Watch$Session;->interval(JJ)V

    .line 383
    invoke-virtual {p0, v3}, Lcom/android/systemui/k4/K4Watch$Session;->display(Z)V

    .line 384
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    iget p1, p1, Lcom/android/systemui/k4/K4Watch$State;->off:I

    if-eqz p1, :cond_92

    .line 385
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    iget p1, p1, Lcom/android/systemui/k4/K4Watch$State;->off:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "off_watch"

    invoke-virtual {p0, p2, p1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 386
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    iput v3, p1, Lcom/android/systemui/k4/K4Watch$State;->off:I

    .line 388
    :cond_92
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Watch$State;->-$$Nest$fgetcameras(Lcom/android/systemui/k4/K4Watch$State;)Ljava/util/HashMap;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 389
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->last:Ljava/util/HashMap;

    const-string p2, "camera_other"

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 390
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->last:Ljava/util/HashMap;

    const-string v0, "camera"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 391
    const-string p1, "unknown"

    invoke-virtual {p0, p2, p1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 392
    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 393
    invoke-virtual {p0, v4, p1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->sample()V

    .line 395
    return-void

    .line 397
    :cond_b8
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->ready()Z

    move-result v0

    if-nez v0, :cond_bf

    return-void

    .line 398
    :cond_bf
    const-string v0, "android.net.wifi.WIFI_AP_STATE_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d9

    .line 399
    const-string p1, "wifi_state"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/k4/K4Watch$State;->hotspot(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v4, p1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->modes()V

    .line 401
    return-void

    .line 403
    :cond_d9
    const-string v0, "android.intent.action.CONFIGURATION_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e8

    .line 404
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->modes()V

    .line 405
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->settings()V

    .line 406
    return-void

    .line 408
    :cond_e8
    const-string v0, "android.intent.extra.REPLACING"

    invoke-virtual {p2, v0, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    .line 409
    const-string v0, "update"

    if-eqz p2, :cond_100

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_100

    .line 410
    const-string p1, "begin"

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    return-void

    .line 413
    :cond_100
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->apps()V

    .line 414
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->modes()V

    .line 415
    if-eqz p2, :cond_115

    const-string p2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_115

    const-string p1, "end"

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    :cond_115
    return-void
.end method

.method open()V
    .registers 11

    .line 312
    const-string v1, "unknown"

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 313
    const-string v8, "android.telecom.action.DEFAULT_DIALER_CHANGED"

    const-string v9, "android.net.wifi.WIFI_AP_STATE_CHANGED"

    const-string v2, "android.intent.action.SCREEN_ON"

    const-string v3, "android.intent.action.SCREEN_OFF"

    const-string v4, "android.intent.action.USER_SWITCHED"

    const-string v5, "android.intent.action.CONFIGURATION_CHANGED"

    const-string v6, "android.intent.action.ACTION_PREFERRED_ACTIVITY_CHANGED"

    const-string v7, "android.os.action.POWER_SAVE_WHITELIST_CHANGED"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_1d
    const/16 v5, 0x8

    if-ge v4, v5, :cond_29

    aget-object v5, v2, v4

    .line 317
    invoke-virtual {v0, v5}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 313
    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    .line 319
    :cond_29
    :try_start_29
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v2

    const/4 v4, 0x4

    invoke-virtual {v2, p0, v0, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 320
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v2, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 321
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/os/PowerManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z
    :try_end_51
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_51} :catch_b9
    .catch Ljava/lang/LinkageError; {:try_start_29 .. :try_end_51} :catch_b9

    .line 329
    nop

    .line 330
    new-instance v0, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    invoke-direct {v0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 331
    const-string v2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 332
    const-string v2, "package"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 333
    new-instance v2, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/k4/K4Watch$Session;Landroid/content/IntentFilter;)V

    invoke-virtual {p0, v2}, Lcom/android/systemui/k4/K4Watch$Session;->attempt(Ljava/lang/Runnable;)V

    .line 336
    new-instance v0, Lcom/android/systemui/k4/K4Watch$Session$1;

    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->main:Landroid/os/Handler;

    invoke-direct {v0, p0, v2}, Lcom/android/systemui/k4/K4Watch$Session$1;-><init>(Lcom/android/systemui/k4/K4Watch$Session;Landroid/os/Handler;)V

    .line 341
    const-string v2, "peak_refresh_rate"

    const-string v5, "auto_adjust_touch"

    const-string v6, "font_scale"

    const-string v7, "accelerometer_rotation"

    filled-new-array {v6, v7, v2, v5}, [Ljava/lang/String;

    move-result-object v2

    :goto_7e
    if-ge v3, v4, :cond_8d

    aget-object v5, v2, v3

    .line 342
    new-instance v6, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda10;

    invoke-direct {v6, p0, v5, v0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/k4/K4Watch$Session;Ljava/lang/String;Landroid/database/ContentObserver;)V

    invoke-virtual {p0, v6}, Lcom/android/systemui/k4/K4Watch$Session;->attempt(Ljava/lang/Runnable;)V

    .line 341
    add-int/lit8 v3, v3, 0x1

    goto :goto_7e

    .line 345
    :cond_8d
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda11;

    invoke-direct {v3, p0, v0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/k4/K4Watch$Session;Landroid/database/ContentObserver;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 346
    new-instance v0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/k4/K4Watch$Session;->attempt(Ljava/lang/Runnable;)V

    .line 347
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-eqz v0, :cond_b8

    .line 348
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->foreground()V

    .line 349
    const-string v0, "camera_other"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    const-string v0, "hotspot"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    const-string v0, "camera"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 352
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->sample()V

    .line 354
    :cond_b8
    return-void

    .line 322
    :catch_b9
    move-exception v0

    .line 324
    const-string v0, "Screen observer unavailable"

    const-string v2, "K4Watch"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    :try_start_c1
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetsink(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Network$Sink;

    move-result-object v0

    const-string v3, "watch"

    invoke-interface {v0, v3, v1}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_cc
    .catch Ljava/lang/RuntimeException; {:try_start_c1 .. :try_end_cc} :catch_cd

    .line 326
    goto :goto_d3

    :catch_cd
    move-exception v0

    const-string v0, "Delivery failed"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    :goto_d3
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->close()V

    .line 328
    return-void
.end method

.method otherCamera(IZ)Ljava/lang/String;
    .registers 8

    .line 142
    const-string v0, "unknown"

    :try_start_2
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    .line 143
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Watch$State;->-$$Nest$fgetcameras(Lcom/android/systemui/k4/K4Watch$State;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_18} :catch_53
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_18} :catch_53

    const-string v4, "active"

    if-eqz v3, :cond_35

    :try_start_1c
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 144
    if-gez v3, :cond_29

    return-object v0

    .line 145
    :cond_29
    invoke-static {v3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_34

    return-object v4

    .line 146
    :cond_34
    goto :goto_14

    .line 147
    :cond_35
    if-nez p2, :cond_52

    iget-object p2, p0, Lcom/android/systemui/k4/K4Watch$Session;->last:Ljava/util/HashMap;

    const-string v2, "camera_other"

    invoke-virtual {p2, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_52

    .line 148
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_52

    .line 149
    const-string p1, "observed_end"
    :try_end_51
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_51} :catch_53
    .catch Ljava/lang/LinkageError; {:try_start_1c .. :try_end_51} :catch_53

    return-object p1

    .line 150
    :cond_52
    return-object v0

    .line 151
    :catch_53
    move-exception p1

    .line 152
    return-object v0
.end method

.method read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V
    .registers 4

    .line 224
    :try_start_0
    invoke-interface {p2}, Lcom/android/systemui/k4/K4Watch$Read;->get()Ljava/lang/String;

    move-result-object p2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_4} :catch_5

    .line 225
    goto :goto_7

    :catch_5
    move-exception p2

    const/4 p2, 0x0

    .line 226
    :goto_7
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    invoke-virtual {v0, p1, p2}, Lcom/android/systemui/k4/K4Watch$State;->relative(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    return-void
.end method

.method ready()Z
    .registers 3

    .line 216
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Watch$Session;

    move-result-object v0

    const/4 v1, 0x0

    if-eq v0, p0, :cond_a

    return v1

    .line 217
    :cond_a
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    .line 218
    :cond_10
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Watch$State;->count()V

    .line 219
    return v1
.end method

.method sample()V
    .registers 3

    .line 283
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->failed:Z

    if-eqz v0, :cond_b

    const-string v0, "watch"

    const-string v1, "unknown"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    :cond_b
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->settings()V

    .line 285
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->modes()V

    .line 286
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->apps()V

    .line 287
    return-void
.end method

.method send(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 198
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Watch$Session;

    move-result-object v0

    if-ne v0, p0, :cond_20

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-nez v0, :cond_d

    goto :goto_20

    .line 199
    :cond_d
    :try_start_d
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetsink(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Network$Sink;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_16} :catch_17

    .line 200
    goto :goto_1f

    :catch_17
    move-exception p1

    const-string p1, "K4Watch"

    const-string p2, "Delivery failed"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    :goto_1f
    return-void

    .line 198
    :cond_20
    :goto_20
    return-void
.end method

.method settings()V
    .registers 5

    .line 230
    const-string v0, "unknown"

    const-string v1, "touch_sensitivity"

    new-instance v2, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda13;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    const-string v3, "font_scale"

    invoke-virtual {p0, v3, v2}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 231
    new-instance v2, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda14;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    const-string v3, "rotation"

    invoke-virtual {p0, v3, v2}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 232
    new-instance v2, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda15;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    const-string v3, "tuning"

    invoke-virtual {p0, v3, v2}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 235
    :try_start_22
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "auto_adjust_touch"

    invoke-static {v2, v3}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 236
    const-string v3, "1"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3d

    const-string v2, "on"

    goto :goto_4c

    .line 237
    :cond_3d
    if-eqz v2, :cond_4a

    const-string v3, "0"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_48

    goto :goto_4a

    :cond_48
    move-object v2, v0

    goto :goto_4c

    :cond_4a
    :goto_4a
    const-string v2, "off"

    .line 236
    :goto_4c
    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4f
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_4f} :catch_50
    .catch Ljava/lang/LinkageError; {:try_start_22 .. :try_end_4f} :catch_50

    .line 238
    goto :goto_54

    :catch_50
    move-exception v2

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    :goto_54
    return-void
.end method

.method watchCamera()V
    .registers 5

    .line 290
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WATCH_APPOPS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_12

    .line 292
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->failed:Z

    .line 293
    return-void

    .line 295
    :cond_12
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/app/AppOpsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    .line 296
    new-instance v1, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    .line 306
    const-string v2, "android:camera"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v3}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v3

    .line 307
    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    .line 306
    invoke-virtual {v0, v2, v3, v1}, Landroid/app/AppOpsManager;->startWatchingActive([Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V

    .line 308
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda6;

    invoke-direct {v3, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda6;-><init>(Landroid/app/AppOpsManager;Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 309
    return-void
.end method
