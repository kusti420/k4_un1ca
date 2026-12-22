.class final Lcom/samsung/android/media/slowmo/SlowMoCapture$FakeCapture;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/media/slowmo/SlowMoCapture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "FakeCapture"
.end annotation


# instance fields
.field blacklist mEventHandler:Landroid/os/Handler;

.field blacklist mWrapper:Ljava/lang/Object;


# direct methods
.method constructor blacklist <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/samsung/android/media/slowmo/SlowMoCapture$FakeWrapper;

    invoke-direct {v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture$FakeWrapper;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture$FakeCapture;->mWrapper:Ljava/lang/Object;

    return-void
.end method
