.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$GlyphView;
.super Landroid/view/View;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "GlyphView"
.end annotation


# instance fields
.field private final glyph:I

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 1718
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$GlyphView;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1719
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1720
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$GlyphView;->glyph:I

    .line 1721
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 9

    .line 1725
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$GlyphView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$GlyphView;->glyph:I

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$GlyphView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$GlyphView;->getHeight()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v5, v0

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$GlyphView;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->glyph(Landroid/graphics/Canvas;Landroid/content/Context;IFFFI)V

    .line 1726
    return-void
.end method
