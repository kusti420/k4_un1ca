.class Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$1;
.super Ljava/lang/Object;
.source "VolumeDialogSliderViewBinder.java"

# interfaces
.implements Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Sink;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder;->bindSlider(Lcom/android/systemui/volume/oneui/DialogScope;Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;Landroid/view/View;Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Landroid/view/View;[Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

.field final synthetic val$viewsToAnimate:[Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/systemui/volume/oneui/Springs$DynSpring;[Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 40
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$1;->val$animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$1;->val$viewsToAnimate:[Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public animate(F)V
    .registers 3

    .line 50
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$1;->val$animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    invoke-virtual {v0, p1}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->animateToFinalPosition(F)V

    .line 51
    return-void
.end method

.method public move(F)V
    .registers 3

    .line 43
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$1;->val$animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->cancel()V

    .line 44
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$1;->val$viewsToAnimate:[Landroid/view/View;

    invoke-static {v0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder;->-$$Nest$smsetTranslation([Landroid/view/View;F)V

    .line 45
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$1;->val$animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    invoke-virtual {v0, p1}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->setHolderValue(F)V

    .line 46
    return-void
.end method
