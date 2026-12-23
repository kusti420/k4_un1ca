.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

.field public final synthetic f$1:Lcom/android/systemui/plugins/qs/QSTile;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;Lcom/android/systemui/plugins/qs/QSTile;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda6;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda6;->f$1:Lcom/android/systemui/plugins/qs/QSTile;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda6;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda6;->f$1:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-virtual {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->lambda$new$6$com-android-systemui-samsung-quicksetting-shoal-ShoalDetailDialog(Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/DialogInterface;)V

    return-void
.end method
