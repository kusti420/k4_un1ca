.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$1;
.super Landroid/widget/LinearLayout;
.source "ShoalDetailDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;-><init>(Landroid/content/Context;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/plugins/qs/DetailAdapter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

.field final synthetic val$row:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 74
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$1;->val$row:Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .registers 7

    .line 77
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$1;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 78
    const/high16 v1, 0x41c00000    # 24.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 79
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$1;->setPadding(IIII)V

    .line 80
    const/high16 v1, 0x42600000    # 56.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 81
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$1;->val$row:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getMinimumHeight()I

    move-result v1

    if-eq v1, v0, :cond_30

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$1;->val$row:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 82
    :cond_30
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 83
    return-void
.end method
