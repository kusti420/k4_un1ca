.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;
.super Ljava/lang/Object;
.source "ShoalUser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Watch"
.end annotation


# instance fields
.field private final base:Landroid/content/Context;

.field private final changed:Ljava/lang/Runnable;

.field private final handler:Landroid/os/Handler;

.field private volatile observer:Landroid/database/ContentObserver;

.field private resolver:Landroid/content/ContentResolver;

.field private final secure:[Ljava/lang/String;

.field private seen:I

.field private final system:[Ljava/lang/String;

.field private volatile user:I


# direct methods
.method static bridge synthetic -$$Nest$fgetchanged(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->changed:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetobserver(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;)Landroid/database/ContentObserver;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->observer:Landroid/database/ContentObserver;

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;[Ljava/lang/String;[Ljava/lang/String;)V
    .registers 7

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->user:I

    .line 75
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->seen:I

    .line 78
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->base:Landroid/content/Context;

    .line 79
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->handler:Landroid/os/Handler;

    .line 80
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->changed:Ljava/lang/Runnable;

    .line 81
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->secure:[Ljava/lang/String;

    .line 82
    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->system:[Ljava/lang/String;

    .line 83
    return-void
.end method


# virtual methods
.method bind()Z
    .registers 11

    .line 96
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->foreground()I

    move-result v0

    .line 97
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->observer:Landroid/database/ContentObserver;

    const/4 v2, 0x0

    if-eqz v1, :cond_e

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->user:I

    if-ne v0, v1, :cond_e

    return v2

    .line 98
    :cond_e
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->seen:I

    const/4 v3, 0x1

    if-eq v0, v1, :cond_15

    move v1, v3

    goto :goto_16

    :cond_15
    move v1, v2

    .line 99
    :goto_16
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->seen:I

    .line 100
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->close()V

    .line 101
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->base:Landroid/content/Context;

    invoke-static {v4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->-$$Nest$smresolver(Landroid/content/Context;I)Landroid/content/ContentResolver;

    move-result-object v4

    .line 102
    if-nez v4, :cond_24

    return v1

    .line 103
    :cond_24
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch$1;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->handler:Landroid/os/Handler;

    invoke-direct {v5, p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;Landroid/os/Handler;)V

    .line 110
    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->resolver:Landroid/content/ContentResolver;

    .line 111
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->user:I

    .line 112
    iput-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->observer:Landroid/database/ContentObserver;

    .line 114
    :try_start_31
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->secure:[Ljava/lang/String;

    array-length v7, v6

    move v8, v2

    :goto_35
    if-ge v8, v7, :cond_43

    aget-object v9, v6, v8

    invoke-static {v9}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    invoke-virtual {v4, v9, v2, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_35

    .line 115
    :cond_43
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->system:[Ljava/lang/String;

    array-length v7, v6

    move v8, v2

    :goto_47
    if-ge v8, v7, :cond_55

    aget-object v9, v6, v8

    invoke-static {v9}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    invoke-virtual {v4, v9, v2, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_52
    .catchall {:try_start_31 .. :try_end_52} :catchall_57

    add-int/lit8 v8, v8, 0x1

    goto :goto_47

    .line 120
    :cond_55
    nop

    .line 121
    return v3

    .line 116
    :catchall_57
    move-exception v2

    .line 117
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "user: cannot observe user "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "ShoalQs"

    invoke-static {v3, v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 118
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->close()V

    .line 119
    return v1
.end method

.method bound()Z
    .registers 2

    .line 86
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->observer:Landroid/database/ContentObserver;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method close()V
    .registers 5

    .line 125
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->observer:Landroid/database/ContentObserver;

    .line 126
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->observer:Landroid/database/ContentObserver;

    .line 127
    const/4 v2, -0x1

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->user:I

    .line 129
    if-eqz v0, :cond_19

    :try_start_a
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->resolver:Landroid/content/ContentResolver;

    invoke-virtual {v2, v0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_10

    goto :goto_19

    .line 130
    :catchall_10
    move-exception v0

    .line 131
    const-string v2, "ShoalQs"

    const-string v3, "user: unregister"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1a

    .line 132
    :cond_19
    :goto_19
    nop

    .line 133
    :goto_1a
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->resolver:Landroid/content/ContentResolver;

    .line 134
    return-void
.end method

.method current()Z
    .registers 3

    .line 91
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->observer:Landroid/database/ContentObserver;

    if-eqz v0, :cond_e

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->foreground()I

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->user:I

    if-ne v0, v1, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method
