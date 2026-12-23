.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;
.super Landroid/widget/LinearLayout;
.source "ShoalDialogKit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Segmented"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$OnSelect;
    }
.end annotation


# instance fields
.field private final cells:[Landroid/widget/TextView;

.field onSelect:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$OnSelect;

.field private selected:I

.field private final t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

.field private widest:I


# direct methods
.method static bridge synthetic -$$Nest$fgetselected(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->selected:I

    return p0
.end method

.method varargs constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;[Ljava/lang/CharSequence;)V
    .registers 15

    .line 83
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 79
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->selected:I

    .line 84
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 85
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->setOrientation(I)V

    .line 86
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 87
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 88
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget v6, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->hairline:I

    invoke-virtual {v2, v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 89
    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 90
    invoke-virtual {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->setClipToOutline(Z)V

    .line 91
    array-length v2, p3

    new-array v2, v2, [Landroid/widget/TextView;

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->cells:[Landroid/widget/TextView;

    .line 92
    move v2, v1

    :goto_3a
    array-length v4, p3

    if-ge v2, v4, :cond_be

    .line 93
    aget-object v4, p3, v2

    const/high16 v6, 0x41500000    # 13.0f

    iget v7, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text:I

    invoke-static {p1, v4, v6, v7, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 94
    const/16 v6, 0x11

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 95
    const/high16 v6, 0x42400000    # 48.0f

    invoke-static {p1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 96
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {p1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 97
    invoke-virtual {v4, v6, v1, v6, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 99
    new-instance v7, Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 100
    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-static {v8, v7}, Landroid/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F

    move-result v8

    .line 101
    const/16 v9, 0x258

    invoke-static {v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 102
    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-static {v9, v7}, Landroid/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F

    move-result v7

    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 103
    iget v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->widest:I

    float-to-double v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-int v7, v9

    mul-int/lit8 v6, v6, 0x2

    add-int/2addr v7, v6

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    iput v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->widest:I

    .line 104
    nop

    .line 105
    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;I)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$1;

    invoke-direct {v6, p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;I)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 118
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->cells:[Landroid/widget/TextView;

    aput-object v4, v6, v2

    .line 119
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v1, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v4, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_3a

    .line 121
    :cond_be
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalDialogKit$Segmented(ILandroid/view/View;)V
    .registers 3

    .line 106
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->selected:I

    if-ne p1, p2, :cond_5

    return-void

    .line 107
    :cond_5
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->onSelect:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$OnSelect;

    if-eqz p2, :cond_e

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->onSelect:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$OnSelect;

    invoke-interface {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$OnSelect;->select(I)V

    .line 108
    :cond_e
    return-void
.end method

.method protected onMeasure(II)V
    .registers 11

    .line 125
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 126
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1f

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->cells:[Landroid/widget/TextView;

    array-length v1, v1

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->widest:I

    mul-int/2addr v1, v3

    if-ge v0, v1, :cond_1f

    const/4 v0, 0x1

    goto :goto_20

    :cond_1f
    move v0, v2

    .line 128
    :goto_20
    nop

    .line 129
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->getOrientation()I

    move-result v1

    if-eq v1, v0, :cond_50

    .line 130
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->setOrientation(I)V

    .line 131
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->cells:[Landroid/widget/TextView;

    array-length v3, v1

    move v4, v2

    :goto_2e
    if-ge v4, v3, :cond_50

    aget-object v5, v1, v4

    .line 132
    invoke-virtual {v5}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 133
    const/4 v6, -0x1

    if-eqz v0, :cond_3d

    move v7, v6

    goto :goto_3e

    :cond_3d
    move v7, v2

    :goto_3e
    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 134
    if-eqz v0, :cond_43

    const/4 v6, -0x2

    :cond_43
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 135
    if-eqz v0, :cond_49

    const/4 v6, 0x0

    goto :goto_4b

    :cond_49
    const/high16 v6, 0x3f800000    # 1.0f

    :goto_4b
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 131
    add-int/lit8 v4, v4, 0x1

    goto :goto_2e

    .line 138
    :cond_50
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 139
    return-void
.end method

.method setSelected(I)V
    .registers 7

    .line 142
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->selected:I

    .line 143
    const/4 v0, 0x0

    move v1, v0

    :goto_4
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->cells:[Landroid/widget/TextView;

    array-length v2, v2

    if-ge v1, v2, :cond_42

    .line 144
    if-ne v1, p1, :cond_d

    const/4 v2, 0x1

    goto :goto_e

    :cond_d
    move v2, v0

    .line 145
    :goto_e
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->cells:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    if-eqz v2, :cond_19

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->accent:I

    goto :goto_1a

    :cond_19
    move v4, v0

    :goto_1a
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 146
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->cells:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    if-eqz v2, :cond_28

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->onAccentToken:I

    goto :goto_2a

    :cond_28
    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text:I

    :goto_2a
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 147
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->cells:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    if-eqz v2, :cond_36

    const/16 v2, 0x258

    goto :goto_38

    :cond_36
    const/16 v2, 0x1f4

    :goto_38
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 143
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 149
    :cond_42
    return-void
.end method
