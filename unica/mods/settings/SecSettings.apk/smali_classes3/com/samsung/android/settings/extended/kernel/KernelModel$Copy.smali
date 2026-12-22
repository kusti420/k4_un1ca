.class final Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;
.super Ljava/lang/Object;
.source "KernelModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/kernel/KernelModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Copy"
.end annotation


# instance fields
.field final dst:Ljava/io/File;

.field final sha256:Ljava/lang/String;

.field final size:J

.field final src:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;Ljava/io/File;JLjava/lang/String;)V
    .registers 6

    .line 219
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 220
    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->src:Ljava/io/File;

    .line 221
    iput-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->dst:Ljava/io/File;

    .line 222
    iput-wide p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->size:J

    .line 223
    iput-object p5, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->sha256:Ljava/lang/String;

    return-void
.end method
