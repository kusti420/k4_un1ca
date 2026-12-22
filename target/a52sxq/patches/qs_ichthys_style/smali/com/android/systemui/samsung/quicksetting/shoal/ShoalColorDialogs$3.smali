.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;
.super Ljava/lang/Object;
.source "ShoalColorDialogs.java"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->extraDim(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private initial:I

.field final synthetic val$cr:Landroid/content/ContentResolver;

.field final synthetic val$from:Landroid/view/View;

.field final synthetic val$slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

.field final synthetic val$tile:Lcom/android/systemui/plugins/qs/QSTile;

.field final synthetic val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 703
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$cr:Landroid/content/ContentResolver;

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$from:Landroid/view/View;

    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$finished$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;I)V
    .registers 5

    .line 729
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p1

    if-eqz p1, :cond_1d

    .line 730
    const-string p1, "reduce_bright_colors_level"

    invoke-static {p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSteps;->dimLevel(I)I

    move-result p3

    invoke-static {p2, p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsec(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSteps;->dimPercent(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->setValue(I)V

    .line 732
    :cond_1d
    return-void
.end method


# virtual methods
.method public changed(I)V
    .registers 5

    .line 714
    const-string v0, "ShoalQs"

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v1

    if-nez v1, :cond_b

    return-void

    .line 716
    :cond_b
    :try_start_b
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$cr:Landroid/content/ContentResolver;

    const-string v2, "reduce_bright_colors_level"

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSteps;->dimLevel(I)I

    move-result p1

    invoke-static {v1, v2, p1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1e

    .line 717
    const-string p1, "extra dim level rejected"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e
    .catchall {:try_start_b .. :try_end_1e} :catchall_1f

    .line 721
    :cond_1e
    goto :goto_25

    .line 719
    :catchall_1f
    move-exception p1

    .line 720
    const-string v1, "extra dim level"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 722
    :goto_25
    return-void
.end method

.method public finished(I)V
    .registers 7

    .line 727
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->initial:I

    .line 728
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$cr:Landroid/content/ContentResolver;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1, v2, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;I)V

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->post(Ljava/lang/Runnable;)Z

    .line 733
    return-void
.end method

.method public started()V
    .registers 4

    .line 708
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->value()I

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->initial:I

    .line 709
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$cr:Landroid/content/ContentResolver;

    const-string v1, "reduce_bright_colors_activated"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsec(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_22

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$from:Landroid/view/View;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;->val$tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->click(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V

    .line 710
    :cond_22
    return-void
.end method
