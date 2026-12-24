.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;
.super Landroid/widget/LinearLayout;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SectionLabel"
.end annotation


# instance fields
.field final count:Landroid/widget/TextView;

.field final hint:Landroid/widget/TextView;

.field final label:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1749
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1750
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1751
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->setOrientation(I)V

    .line 1752
    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->setGravity(I)V

    .line 1753
    const/16 v1, 0x190

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v2

    iget-object v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    const/high16 v4, 0x41300000    # 11.0f

    const/4 v5, 0x1

    invoke-static {p2, v2, v4, v3, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->label:Landroid/widget/TextView;

    .line 1754
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->label:Landroid/widget/TextView;

    const v3, 0x3da3d70a    # 0.08f

    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->tracking(Landroid/widget/TextView;F)V

    .line 1755
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->label:Landroid/widget/TextView;

    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->addView(Landroid/view/View;)V

    .line 1756
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v2

    iget-object v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentText:I

    invoke-static {p2, v2, v4, v3, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->count:Landroid/widget/TextView;

    .line 1757
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1758
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1759
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->count:Landroid/widget/TextView;

    invoke-virtual {p0, v5, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1761
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v1

    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    const/4 v5, 0x4

    invoke-static {p2, v1, v4, v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->hint:Landroid/widget/TextView;

    .line 1762
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->hint:Landroid/widget/TextView;

    const v1, 0x800005

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1763
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p2, v0, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1764
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1765
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->hint:Landroid/widget/TextView;

    invoke-virtual {p0, v1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1766
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->setBaselineAligned(Z)V

    .line 1767
    const/high16 p2, 0x41d00000    # 26.0f

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->setMinimumHeight(I)V

    .line 1768
    return-void
.end method


# virtual methods
.method bind(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 7

    .line 1771
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->label:Landroid/widget/TextView;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1772
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->label:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1773
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->count:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1774
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->count:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1775
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->hint:Landroid/widget/TextView;

    if-eqz p4, :cond_28

    move-object p2, p4

    goto :goto_2a

    :cond_28
    const-string p2, ""

    :goto_2a
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1776
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->hint:Landroid/widget/TextView;

    if-eqz p4, :cond_33

    const/4 p2, 0x0

    goto :goto_35

    :cond_33
    const/16 p2, 0x8

    :goto_35
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1777
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->hint:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1778
    return-void
.end method
