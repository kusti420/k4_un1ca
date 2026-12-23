.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;
.super Landroid/view/View;
.source "ShoalNotesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "GlyphView"
.end annotation


# instance fields
.field private final color:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;

.field private final glyph:I

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final sizeDp:F

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;IFLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;)V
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

    .line 1812
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    .line 1813
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1809
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->p:Landroid/graphics/Paint;

    .line 1810
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->path:Landroid/graphics/Path;

    .line 1814
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->glyph:I

    .line 1815
    iput p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->sizeDp:F

    .line 1816
    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->color:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;

    .line 1817
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->setImportantForAccessibility(I)V

    .line 1818
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .line 1822
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v5, v0

    .line 1823
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->glyph:I

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v5

    const/high16 v1, 0x40000000    # 2.0f

    div-float v3, v0, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v5

    div-float v4, v0, v1

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->color:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;

    invoke-interface {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;->get()I

    move-result v6

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->p:Landroid/graphics/Paint;

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->path:Landroid/graphics/Path;

    move-object v1, p1

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesGlyphs;->draw(Landroid/graphics/Canvas;IFFFILandroid/graphics/Paint;Landroid/graphics/Path;)V

    .line 1824
    return-void
.end method
