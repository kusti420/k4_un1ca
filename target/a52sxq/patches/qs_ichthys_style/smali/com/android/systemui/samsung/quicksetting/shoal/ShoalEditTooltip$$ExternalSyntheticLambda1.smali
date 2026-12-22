.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/PopupWindow;

.field public final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/PopupWindow;Landroid/content/Context;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda1;->f$0:Landroid/widget/PopupWindow;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onDismiss()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda1;->f$0:Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->lambda$show$0(Landroid/widget/PopupWindow;Landroid/content/Context;)V

    return-void
.end method
