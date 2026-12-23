.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;
.super Landroid/view/ViewGroup;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ControlPair"
.end annotation


# instance fields
.field private final first:Landroid/view/View;

.field private final gap:I

.field private final last:Landroid/view/View;

.field private stacked:Z

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;Landroid/view/View;Landroid/view/View;I)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 2160
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 2161
    invoke-direct {p0, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 2162
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->first:Landroid/view/View;

    .line 2163
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->last:Landroid/view/View;

    .line 2164
    iput p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->gap:I

    .line 2165
    const/4 p1, -0x2

    invoke-virtual {p0, p3, p1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->addView(Landroid/view/View;II)V

    .line 2166
    invoke-virtual {p0, p4, p1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->addView(Landroid/view/View;II)V

    .line 2167
    return-void
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .registers 12

    .line 2182
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->getLayoutDirection()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_9

    goto :goto_a

    :cond_9
    move v1, v0

    .line 2183
    :goto_a
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->first:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->first:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    .line 2184
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->last:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->last:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    .line 2185
    if-eqz v1, :cond_28

    sub-int v5, p4, p2

    sub-int/2addr v5, p1

    goto :goto_29

    :cond_28
    move v5, v0

    :goto_29
    if-eqz v1, :cond_2d

    move p4, v0

    goto :goto_2f

    :cond_2d
    sub-int/2addr p4, p2

    sub-int/2addr p4, v3

    .line 2186
    :goto_2f
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->stacked:Z

    if-eqz p2, :cond_34

    goto :goto_39

    :cond_34
    sub-int p2, p5, p3

    sub-int/2addr p2, v2

    div-int/lit8 v0, p2, 0x2

    .line 2187
    :goto_39
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->stacked:Z

    if-eqz p2, :cond_47

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    const/high16 p3, 0x41000000    # 8.0f

    invoke-static {p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p2

    add-int/2addr p2, v2

    goto :goto_4b

    :cond_47
    sub-int/2addr p5, p3

    sub-int/2addr p5, v4

    div-int/lit8 p2, p5, 0x2

    .line 2188
    :goto_4b
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->first:Landroid/view/View;

    add-int/2addr p1, v5

    add-int/2addr v2, v0

    invoke-virtual {p3, v5, v0, p1, v2}, Landroid/view/View;->layout(IIII)V

    .line 2189
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->last:Landroid/view/View;

    add-int/2addr v3, p4

    add-int/2addr v4, p2

    invoke-virtual {p1, p4, p2, v3, v4}, Landroid/view/View;->layout(IIII)V

    .line 2190
    return-void
.end method

.method protected onMeasure(II)V
    .registers 7

    .line 2171
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->first:Landroid/view/View;

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->measureChild(Landroid/view/View;II)V

    .line 2172
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->last:Landroid/view/View;

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->measureChild(Landroid/view/View;II)V

    .line 2173
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->first:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->gap:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->last:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    add-int/2addr v0, v1

    .line 2174
    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->resolveSize(II)I

    move-result p1

    .line 2175
    if-le v0, p1, :cond_22

    const/4 v0, 0x1

    goto :goto_23

    :cond_22
    const/4 v0, 0x0

    :goto_23
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->stacked:Z

    .line 2176
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->first:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->last:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    .line 2177
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->stacked:Z

    if-eqz v2, :cond_40

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v2

    add-int/2addr v0, v2

    add-int/2addr v0, v1

    goto :goto_44

    :cond_40
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_44
    invoke-static {v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;->setMeasuredDimension(II)V

    .line 2178
    return-void
.end method
