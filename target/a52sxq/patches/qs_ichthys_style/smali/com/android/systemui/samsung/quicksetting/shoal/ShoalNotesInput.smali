.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesInput;
.super Ljava/lang/Object;
.source "ShoalNotesInput.java"


# static fields
.field private static active:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static active()Z
    .registers 1

    .line 31
    sget-boolean v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesInput;->active:Z

    return v0
.end method

.method static setActive(Z)V
    .registers 5

    .line 18
    sget-boolean v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesInput;->active:Z

    if-ne p0, v0, :cond_5

    return-void

    .line 19
    :cond_5
    sput-boolean p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesInput;->active:Z

    .line 21
    :try_start_7
    const-string v0, "notificationShadeWindowControllerImplProvider"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->provided(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 22
    if-nez v0, :cond_10

    return-void

    .line 23
    :cond_10
    const-string v1, "com.android.systemui.shade.NotificationShadeWindowControllerImpl"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "onRemoteInputActive"

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    .line 24
    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2d
    .catchall {:try_start_7 .. :try_end_2d} :catchall_2e

    .line 27
    goto :goto_36

    .line 25
    :catchall_2e
    move-exception p0

    .line 26
    const-string v0, "ShoalQs"

    const-string v1, "notes: window key focus"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 28
    :goto_36
    return-void
.end method
