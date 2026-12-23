.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Lcom/android/systemui/plugins/qs/QSTile;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda0;->f$1:Landroid/view/View;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda0;->f$2:Lcom/android/systemui/plugins/qs/QSTile;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda0;->f$1:Landroid/view/View;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda0;->f$2:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalDetailDialog(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V

    return-void
.end method
