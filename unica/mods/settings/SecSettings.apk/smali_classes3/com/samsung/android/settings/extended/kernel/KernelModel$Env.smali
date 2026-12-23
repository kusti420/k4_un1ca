.class interface abstract Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;
.super Ljava/lang/Object;
.source "KernelModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/kernel/KernelModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Env"
.end annotation


# virtual methods
.method public abstract installPowerOk()Z
.end method

.method public abstract moduleCheck(Ljava/io/File;)I
.end method

.method public abstract prop(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract tetheringVersion()J
.end method

.method public abstract usableSpace(Ljava/io/File;)J
.end method
