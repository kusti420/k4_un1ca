.class public final Lcom/android/systemui/statusbar/phone/ClockAwareEndRow;
.super Lcom/android/keyguard/AlphaOptimizedLinearLayout;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    invoke-direct {p0, p1, p2}, Lcom/android/keyguard/AlphaOptimizedLinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

# LinearLayout passes the width already consumed by the user and Knox chips in p3.
# Reserve the trailing clock only for the icon frame. Keep normal child order for RTL.
.method protected measureChildWithMargins(Landroid/view/View;IIII)V
    .locals 3
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -0x2
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    if-ne v0, p1, :normal

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    add-int/lit8 v1, v1, -0x1
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I
    move-result v2
    const/16 p1, 0x8
    if-eq v2, p1, :restore

    move-object p1, v1
    invoke-super/range {p0 .. p5}, Lcom/android/keyguard/AlphaOptimizedLinearLayout;->measureChildWithMargins(Landroid/view/View;IIII)V
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    add-int/2addr p3, v2
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;
    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    add-int/2addr p3, v2
    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    add-int/2addr p3, v2

    :restore
    move-object p1, v0
    :normal
    invoke-super/range {p0 .. p5}, Lcom/android/keyguard/AlphaOptimizedLinearLayout;->measureChildWithMargins(Landroid/view/View;IIII)V
    return-void
.end method
