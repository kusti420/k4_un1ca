.class Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch$1;
.super Ljava/lang/Object;
.source "KeyguardWatch.java"

# interfaces
.implements Landroid/app/KeyguardManager$KeyguardLockedStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->ensure(Landroid/content/Context;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$manager:Landroid/app/KeyguardManager;


# direct methods
.method constructor <init>(Landroid/app/KeyguardManager;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 37
    iput-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch$1;->val$manager:Landroid/app/KeyguardManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKeyguardLockedStateChanged(Z)V
    .registers 7

    .line 40
    const-class v0, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;

    monitor-enter v0

    .line 42
    :try_start_3
    invoke-static {}, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->-$$Nest$sfgetactive()Landroid/app/KeyguardManager$KeyguardLockedStateListener;

    move-result-object v1

    if-eq p0, v1, :cond_b

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_43

    return-void

    .line 46
    :cond_b
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_1c

    :try_start_f
    iget-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch$1;->val$manager:Landroid/app/KeyguardManager;

    invoke-virtual {p1}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result p1

    if-eqz p1, :cond_18

    goto :goto_1c

    :cond_18
    move p1, v1

    goto :goto_1d

    .line 47
    :catchall_1a
    move-exception p1

    goto :goto_20

    .line 46
    :cond_1c
    :goto_1c
    move p1, v2

    :goto_1d
    sput-boolean p1, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->locked:Z
    :try_end_1f
    .catchall {:try_start_f .. :try_end_1f} :catchall_1a

    .line 50
    goto :goto_29

    .line 48
    :goto_20
    :try_start_20
    sput-boolean v2, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->locked:Z

    .line 49
    const-string v3, "SecHomeClock"

    const-string v4, "keyguard watch: cannot confirm unlock"

    invoke-static {v3, v4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 51
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_20 .. :try_end_2a} :catchall_43

    .line 52
    invoke-static {}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->states()[Lcom/samsung/android/wallpaper/live/homeclock/EngineState;

    move-result-object p1

    array-length v0, p1

    :goto_2f
    if-ge v1, v0, :cond_42

    aget-object v3, p1, v1

    .line 53
    sget-boolean v4, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->locked:Z

    if-eqz v4, :cond_3a

    const-string v4, "keyguard shown"

    goto :goto_3c

    :cond_3a
    const-string v4, "keyguard gone"

    :goto_3c
    invoke-virtual {v3, v4, v2}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->redrawIfStale(Ljava/lang/String;Z)V

    .line 52
    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    .line 55
    :cond_42
    return-void

    .line 51
    :catchall_43
    move-exception p1

    :try_start_44
    monitor-exit v0
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_43

    throw p1
.end method
