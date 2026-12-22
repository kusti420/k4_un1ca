.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

.field public final synthetic f$1:Lcom/android/systemui/plugins/qs/DetailAdapter;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;Lcom/android/systemui/plugins/qs/DetailAdapter;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda1;->f$1:Lcom/android/systemui/plugins/qs/DetailAdapter;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda1;->f$1:Lcom/android/systemui/plugins/qs/DetailAdapter;

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalDetailDialog(Lcom/android/systemui/plugins/qs/DetailAdapter;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
