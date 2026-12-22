.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

.field public final synthetic f$1:Ljava/util/function/IntConsumer;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;Ljava/util/function/IntConsumer;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper$$ExternalSyntheticLambda1;->f$1:Ljava/util/function/IntConsumer;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper$$ExternalSyntheticLambda1;->f$1:Ljava/util/function/IntConsumer;

    invoke-virtual {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$Stepper(Ljava/util/function/IntConsumer;Landroid/view/View;)V

    return-void
.end method
