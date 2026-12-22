.class final Lcom/android/systemui/k4/K4Trace$Measurement;
.super Ljava/lang/ref/WeakReference;
.source "K4Trace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Trace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Measurement"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ref/WeakReference<",
        "Landroid/view/ViewParent;",
        ">;"
    }
.end annotation


# instance fields
.field final detached:Z

.field final pair:J


# direct methods
.method constructor <init>(Landroid/view/ViewParent;J)V
    .registers 4

    .line 39
    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 40
    iput-wide p2, p0, Lcom/android/systemui/k4/K4Trace$Measurement;->pair:J

    .line 41
    if-nez p1, :cond_9

    const/4 p1, 0x1

    goto :goto_a

    :cond_9
    const/4 p1, 0x0

    :goto_a
    iput-boolean p1, p0, Lcom/android/systemui/k4/K4Trace$Measurement;->detached:Z

    .line 42
    return-void
.end method
