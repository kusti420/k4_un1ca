.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;
.super Landroid/widget/ScrollView;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CappedScroll"
.end annotation


# instance fields
.field private expanded:Z

.field private final max:I


# direct methods
.method static bridge synthetic -$$Nest$fgetexpanded(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->expanded:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmax(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->max:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputexpanded(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->expanded:Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;I)V
    .registers 3

    .line 1580
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1581
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->max:I

    .line 1582
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->setVerticalScrollBarEnabled(Z)V

    .line 1583
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->setOverScrollMode(I)V

    .line 1584
    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .registers 4

    .line 1588
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->expanded:Z

    if-eqz p2, :cond_a

    const/4 p2, 0x0

    invoke-static {p2, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    goto :goto_12

    .line 1589
    :cond_a
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->max:I

    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 1588
    :goto_12
    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    .line 1590
    return-void
.end method
