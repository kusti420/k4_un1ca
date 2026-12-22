.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$1;
.super Landroid/database/ContentObserver;
.source "ShoalColorDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->follow(Lcom/android/systemui/statusbar/phone/SystemUIDialog;Landroid/content/ContentResolver;Ljava/lang/Runnable;Ljava/lang/Runnable;[Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$sync:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 3

    .line 446
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$1;->val$sync:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 4

    .line 450
    :try_start_0
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$1;->val$sync:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 453
    goto :goto_e

    .line 451
    :catchall_6
    move-exception p1

    .line 452
    const-string v0, "ShoalQs"

    const-string v1, "dialog sync"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 454
    :goto_e
    return-void
.end method
