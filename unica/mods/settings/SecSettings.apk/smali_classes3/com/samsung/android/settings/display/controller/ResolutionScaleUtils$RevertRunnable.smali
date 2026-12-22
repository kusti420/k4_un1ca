.class final Lcom/samsung/android/settings/display/controller/ResolutionScaleUtils$RevertRunnable;
.super Ljava/lang/Object;
.source "ResolutionScaleUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/display/controller/ResolutionScaleUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "RevertRunnable"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    invoke-static {}, Lcom/samsung/android/settings/display/controller/ResolutionScaleUtils;->revert()V

    return-void
.end method
