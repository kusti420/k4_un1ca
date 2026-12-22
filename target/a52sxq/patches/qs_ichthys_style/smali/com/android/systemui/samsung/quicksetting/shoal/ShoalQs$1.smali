.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs$1;
.super Landroid/database/ContentObserver;
.source "ShoalQs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->watchStyle(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$clockAtStart:Z

.field final synthetic val$cr:Landroid/content/ContentResolver;


# direct methods
.method constructor <init>(Landroid/os/Handler;Landroid/content/ContentResolver;Z)V
    .registers 4

    .line 75
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs$1;->val$cr:Landroid/content/ContentResolver;

    iput-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs$1;->val$clockAtStart:Z

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 9

    .line 79
    const-string p1, "ShoalQs"

    const-string v0, ""

    :try_start_4
    const-string v1, "persist.sys.qs_panel_style"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 80
    const-string v2, "shoal"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_1e

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs$1;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->forcedOff(Landroid/content/ContentResolver;)Z

    move-result v2

    if-nez v2, :cond_1e

    move v2, v3

    goto :goto_1f

    :cond_1e
    move v2, v4

    .line 81
    :goto_1f
    if-eqz v2, :cond_2a

    iget-boolean v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs$1;->val$clockAtStart:Z

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->enabled()Z

    move-result v6

    if-eq v5, v6, :cond_2a

    goto :goto_2b

    :cond_2a
    move v3, v4

    .line 82
    :goto_2b
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->-$$Nest$sfgetshoalAtStart()Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-ne v4, v2, :cond_37

    if-eqz v3, :cond_6b

    .line 83
    :cond_37
    if-eqz v3, :cond_3b

    const-string v0, " (clock)"

    :cond_3b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "style changed to \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": restarting SystemUI"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->deliberate()V

    .line 86
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_6b
    .catchall {:try_start_4 .. :try_end_6b} :catchall_6c

    .line 90
    :cond_6b
    goto :goto_72

    .line 88
    :catchall_6c
    move-exception v0

    .line 89
    const-string v1, "style watch"

    invoke-static {p1, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 91
    :goto_72
    return-void
.end method
