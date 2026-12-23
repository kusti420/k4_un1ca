.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;
.super Landroid/view/View;
.source "ShoalNotesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CheckBox"
.end annotation


# instance fields
.field private final done:Z

.field private final mark:I

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final r:Landroid/graphics/RectF;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;ZI)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 1876
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    .line 1877
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1872
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->p:Landroid/graphics/Paint;

    .line 1873
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->path:Landroid/graphics/Path;

    .line 1874
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->r:Landroid/graphics/RectF;

    .line 1878
    iput-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->done:Z

    .line 1879
    iput p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->mark:I

    .line 1880
    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->setClickable(Z)V

    .line 1881
    return-void
.end method


# virtual methods
.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 2

    .line 1885
    const-string v0, "android.widget.CheckBox"

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .line 1897
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    .line 1898
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->r:Landroid/graphics/RectF;

    div-float/2addr v0, v2

    sub-float v5, v1, v0

    sub-float v6, v3, v0

    add-float v7, v1, v0

    add-float/2addr v0, v3

    invoke-virtual {v4, v5, v6, v7, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1899
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1900
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->p:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)F

    move-result v4

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float/2addr v4, v5

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1901
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->p:Landroid/graphics/Paint;

    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->done:Z

    if-eqz v4, :cond_42

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->mark:I

    goto :goto_4a

    :cond_42
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v4

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    :goto_4a
    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1902
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->r:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v4, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v7, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v6

    int-to-float v6, v6

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1903
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->done:Z

    if-eqz v0, :cond_ba

    .line 1904
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1905
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->r:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)F

    move-result v4

    mul-float/2addr v4, v5

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)F

    move-result v6

    mul-float/2addr v6, v5

    invoke-virtual {v0, v4, v6}, Landroid/graphics/RectF;->inset(FF)V

    .line 1906
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->r:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)F

    move-result v4

    const/high16 v5, 0x40600000    # 3.5f

    mul-float/2addr v4, v5

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)F

    move-result v6

    mul-float/2addr v6, v5

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v6, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1907
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    const/high16 v4, 0x41300000    # 11.0f

    invoke-static {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v0

    int-to-float v8, v0

    .line 1908
    div-float v0, v8, v2

    sub-float v6, v1, v0

    sub-float v7, v3, v0

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v0

    iget v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->onAccentToken:I

    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->p:Landroid/graphics/Paint;

    iget-object v11, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->path:Landroid/graphics/Path;

    const/16 v5, 0x9

    move-object v4, p1

    invoke-static/range {v4 .. v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesGlyphs;->draw(Landroid/graphics/Canvas;IFFFILandroid/graphics/Paint;Landroid/graphics/Path;)V

    .line 1910
    :cond_ba
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 3

    .line 1890
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 1891
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCheckable(Z)V

    .line 1892
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->done:Z

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    .line 1893
    return-void
.end method
