.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/plugins/qs/QSTile$Callback;


# instance fields
.field public final synthetic f$0:Landroid/os/Handler;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;


# direct methods
.method public synthetic constructor <init>(Landroid/os/Handler;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda1;->f$0:Landroid/os/Handler;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda1;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;

    return-void
.end method


# virtual methods
.method public final onStateChanged(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda1;->f$0:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda1;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;

    invoke-static {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->lambda$queueEye$0(Landroid/os/Handler;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;Lcom/android/systemui/plugins/qs/QSTile$State;)V

    return-void
.end method
