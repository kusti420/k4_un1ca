.class final Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;
.super Ljava/lang/Object;
.source "KernelModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/kernel/KernelModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Status"
.end annotation


# instance fields
.field final id:Ljava/lang/String;

.field final kind:I

.field final rom:Ljava/lang/String;

.field final why:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .registers 4

    .line 236
    const-string v0, ""

    invoke-direct {p0, p1, p2, v0, v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 239
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 240
    iput p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;->kind:I

    .line 241
    iput-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;->id:Ljava/lang/String;

    .line 242
    iput-object p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;->why:Ljava/lang/String;

    .line 243
    iput-object p4, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;->rom:Ljava/lang/String;

    return-void
.end method
