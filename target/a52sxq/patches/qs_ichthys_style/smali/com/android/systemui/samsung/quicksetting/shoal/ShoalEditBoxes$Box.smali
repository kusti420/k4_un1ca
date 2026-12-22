.class abstract Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;
.super Landroid/view/ViewGroup;
.source "ShoalEditBoxes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "Box"
.end annotation


# instance fields
.field final density:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 34
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 35
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;->density:F

    .line 36
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;->setClipChildren(Z)V

    .line 37
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;->setClipToPadding(Z)V

    .line 38
    return-void
.end method


# virtual methods
.method protected generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 3

    .line 71
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method px(F)I
    .registers 3

    .line 41
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method setChildren(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 47
    const/4 v1, 0x0

    move v2, v1

    :goto_7
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_17

    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 48
    :cond_17
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 49
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;->requestLayout()V

    .line 50
    return-void

    .line 52
    :cond_21
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 53
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;->detachAllViewsFromParent()V

    .line 54
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2d
    :goto_2d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_43

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v2, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2d

    invoke-virtual {p0, v4, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;->removeDetachedView(Landroid/view/View;Z)V

    goto :goto_2d

    .line 55
    :cond_43
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 56
    nop

    :goto_49
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_75

    .line 57
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 58
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    if-eqz v3, :cond_60

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    goto :goto_64

    :cond_60
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 59
    :goto_64
    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6e

    .line 60
    invoke-virtual {p0, v0, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_72

    .line 62
    :cond_6e
    const/4 v4, 0x1

    invoke-virtual {p0, v0, v1, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z

    .line 56
    :goto_72
    add-int/lit8 v1, v1, 0x1

    goto :goto_49

    .line 65
    :cond_75
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;->requestLayout()V

    .line 66
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Box;->invalidate()V

    .line 67
    return-void
.end method

.method public shouldDelayChildPressedState()Z
    .registers 2

    .line 76
    const/4 v0, 0x0

    return v0
.end method
