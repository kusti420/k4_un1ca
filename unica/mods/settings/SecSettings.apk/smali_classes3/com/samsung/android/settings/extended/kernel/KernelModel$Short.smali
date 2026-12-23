.class final Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;
.super Ljava/lang/Object;
.source "KernelModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/kernel/KernelModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Short"
.end annotation


# instance fields
.field final free:J

.field final need:J

.field final where:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;JJ)V
    .registers 6

    .line 266
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 267
    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;->where:Ljava/lang/String;

    .line 268
    iput-wide p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;->free:J

    .line 269
    iput-wide p4, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;->need:J

    return-void
.end method


# virtual methods
.method freeMb()J
    .registers 3

    .line 273
    iget-wide v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;->free:J

    const/16 p0, 0x14

    shr-long/2addr v0, p0

    return-wide v0
.end method

.method needMb()J
    .registers 5

    .line 277
    iget-wide v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;->need:J

    const-wide/32 v2, 0xfffff

    add-long/2addr v0, v2

    const/16 p0, 0x14

    shr-long/2addr v0, p0

    return-wide v0
.end method
