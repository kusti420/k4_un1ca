.class final Lcom/android/systemui/recents/slim/SlimTasks$Running;
.super Ljava/lang/Object;
.source "SlimTasks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimTasks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Running"
.end annotation


# instance fields
.field id:I

.field known:Z

.field pkg:Ljava/lang/String;

.field type:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 188
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->id:I

    .line 190
    iput v0, p0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->type:I

    return-void
.end method
