.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;
.super Landroid/view/View;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "IconRing"
.end annotation


# instance fields
.field private icon:Landroid/graphics/drawable/Drawable;

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V
    .registers 4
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

    .line 1686
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1687
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1683
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->p:Landroid/graphics/Paint;

    .line 1688
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->p:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1689
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->p:Landroid/graphics/Paint;

    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)F

    move-result p1

    mul-float/2addr p1, v0

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1690
    return-void
.end method


# virtual methods
.method bind(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;)V
    .registers 3

    .line 1693
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->icon:Landroid/graphics/drawable/Drawable;

    .line 1694
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_20

    .line 1695
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    .line 1696
    if-eqz v0, :cond_18

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_1a

    :cond_18
    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->icon:Landroid/graphics/drawable/Drawable;

    :goto_1a
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->icon:Landroid/graphics/drawable/Drawable;

    .line 1698
    :cond_20
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->invalidate()V

    .line 1699
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .line 1703
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentGraphic:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1704
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 1705
    const/high16 v2, 0x40000000    # 2.0f

    div-float v5, v0, v2

    div-float v6, v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    div-float/2addr v0, v2

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->p:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1706
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_4c

    .line 1708
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->icon:Landroid/graphics/drawable/Drawable;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v0

    int-to-float v7, v0

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)F

    move-result v8

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentGraphic:I

    move-object v3, p1

    invoke-static/range {v3 .. v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->paint(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFFFI)V

    .line 1711
    :cond_4c
    return-void
.end method
