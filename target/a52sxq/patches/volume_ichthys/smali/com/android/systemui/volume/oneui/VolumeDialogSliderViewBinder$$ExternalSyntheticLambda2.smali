.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/Springs$DynSpring;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/Springs$DynSpring;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda2;->f$0:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda2;->f$0:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->cancel()V

    return-void
.end method
