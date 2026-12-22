.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit$2;
.super Landroid/database/ContentObserver;
.source "ShoalSplit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->start(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .registers 2

    .line 83
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 4

    .line 86
    const-wide/16 v0, 0x12c

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->-$$Nest$smschedule(J)V

    .line 87
    return-void
.end method
