.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

.field public final synthetic f$2:Landroid/view/View;

.field public final synthetic f$3:Lcom/android/systemui/plugins/qs/QSTile;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/statusbar/phone/SystemUIDialog;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda16;->f$0:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda16;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda16;->f$2:Landroid/view/View;

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda16;->f$3:Lcom/android/systemui/plugins/qs/QSTile;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda16;->f$0:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda16;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda16;->f$2:Landroid/view/View;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda16;->f$3:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {v0, v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->lambda$showNightLight$0(Lcom/android/systemui/statusbar/phone/SystemUIDialog;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V

    return-void
.end method
