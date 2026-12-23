.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$2;
.super Landroid/widget/ScrollView;
.source "ShoalDetailDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;-><init>(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/plugins/qs/DetailAdapter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 130
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    invoke-direct {p0, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .registers 7

    .line 133
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$2;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->detailHeight(I)I

    move-result v0

    .line 135
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    if-eqz v1, :cond_52

    .line 136
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 139
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->-$$Nest$fgetdialog(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;)Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    move-result-object v1

    const/4 v2, -0x3

    invoke-virtual {v1, v2}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    .line 140
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->-$$Nest$fgetdialog(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;)Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    move-result-object v2

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    .line 141
    if-eqz v1, :cond_4e

    if-eqz v2, :cond_4e

    .line 142
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    add-int/2addr v3, v2

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    if-le v3, v2, :cond_4e

    .line 143
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    sub-int/2addr p2, v2

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-static {p2, v1}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 144
    :cond_4e
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 146
    :cond_52
    const/high16 p2, -0x80000000

    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    .line 147
    return-void
.end method
