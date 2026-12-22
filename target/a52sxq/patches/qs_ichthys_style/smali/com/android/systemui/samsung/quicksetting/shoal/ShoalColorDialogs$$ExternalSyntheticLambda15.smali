.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

.field public final synthetic f$1:Lcom/android/systemui/plugins/qs/QSTile;

.field public final synthetic f$2:Lcom/android/systemui/statusbar/phone/SystemUIDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/statusbar/phone/SystemUIDialog;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda15;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda15;->f$1:Lcom/android/systemui/plugins/qs/QSTile;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda15;->f$2:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda15;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda15;->f$1:Lcom/android/systemui/plugins/qs/QSTile;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda15;->f$2:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    invoke-static {v0, v1, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->lambda$showNightLight$1(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/statusbar/phone/SystemUIDialog;Landroid/view/View;)V

    return-void
.end method
