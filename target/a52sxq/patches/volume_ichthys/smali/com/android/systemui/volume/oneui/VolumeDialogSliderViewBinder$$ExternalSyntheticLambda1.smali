.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Curve;


# instance fields
.field public final synthetic f$0:Landroid/view/animation/PathInterpolator;


# direct methods
.method public synthetic constructor <init>(Landroid/view/animation/PathInterpolator;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda1;->f$0:Landroid/view/animation/PathInterpolator;

    return-void
.end method


# virtual methods
.method public final getInterpolation(F)F
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda1;->f$0:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, p1}, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F

    move-result p1

    return p1
.end method
