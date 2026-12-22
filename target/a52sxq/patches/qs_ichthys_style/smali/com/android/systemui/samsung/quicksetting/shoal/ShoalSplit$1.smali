.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit$1;
.super Landroid/content/BroadcastReceiver;
.source "ShoalSplit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->watchUsers(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$enabled:Z


# direct methods
.method constructor <init>(Z)V
    .registers 2

    .line 60
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit$1;->val$enabled:Z

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 63
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit$1;->val$enabled:Z

    if-eqz p2, :cond_a

    .line 64
    const-wide/16 p1, 0x0

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->-$$Nest$smschedule(J)V

    goto :goto_11

    .line 66
    :cond_a
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->-$$Nest$smrestoreCurrent(Landroid/content/ContentResolver;)V

    .line 68
    :goto_11
    return-void
.end method
