.class public final Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;
.super Ljava/lang/Object;
.source "VolumeDialogVisibilityInteractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Model"
.end annotation


# static fields
.field public static final DISMISSED:I = 0x2

.field public static final INVISIBLE:I = 0x0

.field public static final VISIBLE:I = 0x1


# instance fields
.field public final kind:I

.field public final reason:I


# direct methods
.method constructor <init>(II)V
    .registers 3

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;->kind:I

    .line 34
    iput p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;->reason:I

    .line 35
    return-void
.end method
