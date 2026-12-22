.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;
.super Ljava/lang/Object;
.source "ShoalSplit.java"


# static fields
.field private static final CHECK:Ljava/lang/Runnable;

.field private static final OWNER:I = 0x0

.field static final PREV:Ljava/lang/String; = "k4_shoal_prev_split"

.field private static final SETTLE_MS:J = 0x12cL

.field static final SPLIT:Ljava/lang/String; = "split_quick_panel"

.field private static final USER_ALL:I = -0x1

.field private static handler:Landroid/os/Handler;

.field private static observer:Landroid/database/ContentObserver;

.field private static resolver:Landroid/content/ContentResolver;

.field private static rules:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;

.field private static rulesUser:I


# direct methods
.method public static synthetic $r8$lambda$mrzD6yGGcXgGMokGgNzzcy90WwI()V
    .registers 0

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->check()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrestoreCurrent(Landroid/content/ContentResolver;)V
    .registers 1

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->restoreCurrent(Landroid/content/ContentResolver;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smschedule(J)V
    .registers 2

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->schedule(J)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 54
    const/4 v0, -0x1

    sput v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->rulesUser:I

    .line 55
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->CHECK:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static check()V
    .registers 8

    .line 124
    const-string v0, "k4_shoal_prev_split"

    const-string v1, "split_quick_panel"

    const-string v2, "ShoalQs"

    :try_start_6
    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->resolver:Landroid/content/ContentResolver;

    if-eqz v3, :cond_bc

    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    if-nez v3, :cond_10

    goto/16 :goto_bc

    .line 126
    :cond_10
    const-string v3, "shoal"

    const-string v4, "persist.sys.qs_panel_style"

    const-string v5, ""

    invoke-static {v4, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_bb

    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->resolver:Landroid/content/ContentResolver;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->forcedOff(Landroid/content/ContentResolver;)Z

    move-result v3

    if-eqz v3, :cond_2a

    goto/16 :goto_bb

    .line 127
    :cond_2a
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->currentUser()I

    move-result v3

    .line 128
    sget v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->rulesUser:I

    if-eq v3, v4, :cond_3b

    .line 129
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;

    invoke-direct {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;-><init>()V

    sput-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->rules:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;

    .line 130
    sput v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->rulesUser:I

    .line 132
    :cond_3b
    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->resolver:Landroid/content/ContentResolver;

    invoke-static {v4, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->get(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 133
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->isSplit(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_48

    return-void

    .line 134
    :cond_48
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 135
    sget-object v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->rules:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;

    invoke-virtual {v7, v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->mayCorrect(J)Z

    move-result v5

    if-nez v5, :cond_77

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "split_quick_panel keeps being changed to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": leaving it for 60 s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    const-wide/32 v0, 0xeb8c

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->schedule(J)V

    .line 139
    return-void

    .line 142
    :cond_77
    if-nez v4, :cond_7c

    const-string v5, "default"

    goto :goto_7d

    :cond_7c
    move-object v5, v4

    .line 143
    :goto_7d
    sget-object v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->resolver:Landroid/content/ContentResolver;

    invoke-static {v6, v0, v5, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->put(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v6

    if-eqz v6, :cond_ba

    sget-object v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->resolver:Landroid/content/ContentResolver;

    invoke-static {v6, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->get(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_92

    goto :goto_ba

    .line 144
    :cond_92
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->resolver:Landroid/content/ContentResolver;

    const-string v5, "0"

    invoke-static {v0, v1, v5, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->put(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_9d

    return-void

    .line 145
    :cond_9d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "split_quick_panel was "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " with the IchthysOS quick panel on: put back to 0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b9
    .catchall {:try_start_6 .. :try_end_b9} :catchall_bd

    .line 148
    goto :goto_c3

    .line 143
    :cond_ba
    :goto_ba
    return-void

    .line 126
    :cond_bb
    :goto_bb
    return-void

    .line 124
    :cond_bc
    :goto_bc
    return-void

    .line 146
    :catchall_bd
    move-exception v0

    .line 147
    const-string v1, "shade mode keeper"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 149
    :goto_c3
    return-void
.end method

.method private static currentUser()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 188
    const-class v0, Landroid/app/ActivityManager;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getCurrentUser"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 189
    if-ltz v0, :cond_1b

    .line 190
    return v0

    .line 189
    :cond_1b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "unknown current user"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static get(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;
    .registers 5

    .line 196
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 197
    const-string v1, "_user"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 198
    sget-object p2, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;

    const-string v1, "GET_secure"

    invoke-virtual {p0, p2, v1, p1, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    .line 199
    if-eqz p0, :cond_43

    const-string p2, "value"

    invoke-virtual {p0, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 202
    invoke-virtual {p0, p2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 203
    if-eqz p0, :cond_40

    instance-of p2, p0, Ljava/lang/String;

    if-eqz p2, :cond_27

    goto :goto_40

    .line 204
    :cond_27
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid shade setting: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 206
    :cond_40
    :goto_40
    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 200
    :cond_43
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Shade setting unavailable: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static put(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 210
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-class v1, Landroid/provider/Settings$Secure;

    const-class v2, Landroid/content/ContentResolver;

    const-class v3, Ljava/lang/String;

    const-class v4, Ljava/lang/String;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "putStringForUser"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 211
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v1, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 210
    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static restore(Landroid/content/ContentResolver;)V
    .registers 2

    .line 153
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->restoreCurrent(Landroid/content/ContentResolver;)V

    .line 154
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->restoreUser(Landroid/content/ContentResolver;I)V

    .line 155
    return-void
.end method

.method private static restoreCurrent(Landroid/content/ContentResolver;)V
    .registers 3

    .line 159
    :try_start_0
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->currentUser()I

    move-result v0

    .line 160
    if-eqz v0, :cond_9

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->restoreUser(Landroid/content/ContentResolver;I)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 163
    :cond_9
    goto :goto_12

    .line 161
    :catchall_a
    move-exception p0

    .line 162
    const-string v0, "ShoalQs"

    const-string v1, "could not resolve shade user"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 164
    :goto_12
    return-void
.end method

.method private static restoreUser(Landroid/content/ContentResolver;I)V
    .registers 8

    .line 168
    const-string v0, "split_quick_panel"

    const-string v1, "k4_shoal_prev_split"

    :try_start_4
    invoke-static {p0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->get(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 169
    if-nez v2, :cond_b

    return-void

    .line 170
    :cond_b
    invoke-static {p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->get(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 172
    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->isSplit(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_17

    move-object v4, v3

    goto :goto_1b

    :cond_17
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->restored(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 173
    :goto_1b
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_28

    invoke-static {p0, v0, v4, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->put(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v3

    if-nez v3, :cond_28

    return-void

    .line 176
    :cond_28
    const/4 v3, 0x0

    :goto_29
    const/4 v5, 0x2

    if-ge v3, v5, :cond_49

    .line 177
    invoke-static {p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->get(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_48

    invoke-static {p0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->get(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_41

    goto :goto_48

    .line 178
    :cond_41
    const/4 v5, 0x0

    invoke-static {p0, v1, v5, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->put(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z
    :try_end_45
    .catchall {:try_start_4 .. :try_end_45} :catchall_4a

    .line 176
    add-int/lit8 v3, v3, 0x1

    goto :goto_29

    .line 177
    :cond_48
    :goto_48
    return-void

    .line 182
    :cond_49
    goto :goto_52

    .line 180
    :catchall_4a
    move-exception p0

    .line 181
    const-string p1, "ShoalQs"

    const-string v0, "could not restore shade mode"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 183
    :goto_52
    return-void
.end method

.method private static schedule(J)V
    .registers 4

    .line 117
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->handler:Landroid/os/Handler;

    if-nez v0, :cond_5

    return-void

    .line 118
    :cond_5
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->handler:Landroid/os/Handler;

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->CHECK:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 119
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->handler:Landroid/os/Handler;

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->CHECK:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 120
    return-void
.end method

.method static start(Landroid/content/Context;)V
    .registers 9

    .line 78
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->stop()V

    .line 80
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->resolver:Landroid/content/ContentResolver;

    .line 81
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->handler:Landroid/os/Handler;

    .line 82
    const/4 p0, -0x1

    sput p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->rulesUser:I

    .line 83
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit$2;

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->handler:Landroid/os/Handler;

    invoke-direct {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit$2;-><init>(Landroid/os/Handler;)V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->observer:Landroid/database/ContentObserver;

    .line 89
    const-string v0, "split_quick_panel"

    invoke-static {v0}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_61

    .line 91
    const/4 v1, 0x0

    :try_start_2b
    const-class v2, Landroid/content/ContentResolver;

    const-string v3, "registerContentObserver"

    const-class v4, Landroid/net/Uri;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v6, Landroid/database/ContentObserver;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5, v6, v7}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->resolver:Landroid/content/ContentResolver;

    .line 92
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    sget-object v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->observer:Landroid/database/ContentObserver;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v4, v5, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v3, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_52
    .catchall {:try_start_2b .. :try_end_52} :catchall_53

    .line 95
    goto :goto_5b

    .line 93
    :catchall_53
    move-exception p0

    .line 94
    :try_start_54
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->resolver:Landroid/content/ContentResolver;

    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->observer:Landroid/database/ContentObserver;

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 96
    :goto_5b
    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->schedule(J)V
    :try_end_60
    .catchall {:try_start_54 .. :try_end_60} :catchall_61

    .line 99
    goto :goto_69

    .line 97
    :catchall_61
    move-exception p0

    .line 98
    const-string v0, "ShoalQs"

    const-string v1, "shade mode keeper not running"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 100
    :goto_69
    return-void
.end method

.method static stop()V
    .registers 3

    .line 105
    :try_start_0
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_b

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->handler:Landroid/os/Handler;

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->CHECK:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 106
    :cond_b
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->resolver:Landroid/content/ContentResolver;

    if-eqz v0, :cond_1a

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->observer:Landroid/database/ContentObserver;

    if-eqz v0, :cond_1a

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->resolver:Landroid/content/ContentResolver;

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1b

    .line 109
    :cond_1a
    goto :goto_23

    .line 107
    :catchall_1b
    move-exception v0

    .line 108
    const-string v1, "ShoalQs"

    const-string v2, "shade mode keeper stop"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 110
    :goto_23
    const/4 v0, 0x0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->observer:Landroid/database/ContentObserver;

    .line 111
    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->resolver:Landroid/content/ContentResolver;

    .line 112
    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->handler:Landroid/os/Handler;

    .line 113
    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->rules:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;

    .line 114
    return-void
.end method

.method static watchUsers(Landroid/content/Context;Z)V
    .registers 5

    .line 60
    :try_start_0
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit$1;

    invoke-direct {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit$1;-><init>(Z)V

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.USER_SWITCHED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    .line 72
    goto :goto_19

    .line 70
    :catchall_11
    move-exception v0

    .line 71
    const-string v1, "ShoalQs"

    const-string v2, "could not watch shade user"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 73
    :goto_19
    if-nez p1, :cond_22

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->restore(Landroid/content/ContentResolver;)V

    .line 74
    :cond_22
    return-void
.end method
