.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;
.super Landroid/view/View;
.source "ShoalNotesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Bar"
.end annotation


# instance fields
.field private final fraction:F

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;F)V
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

    .line 1947
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    .line 1948
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1945
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;->p:Landroid/graphics/Paint;

    .line 1949
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;->fraction:F

    .line 1950
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;->setImportantForAccessibility(I)V

    .line 1951
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .line 1955
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v1

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->hairline:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1956
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;->fraction:F

    mul-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;->getHeight()I

    move-result v1

    int-to-float v6, v1

    .line 1957
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;->getLayoutDirection()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_22

    goto :goto_23

    :cond_22
    const/4 v2, 0x0

    .line 1958
    :goto_23
    if-eqz v2, :cond_2c

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v0

    goto :goto_2d

    :cond_2c
    const/4 v1, 0x0

    :goto_2d
    move v3, v1

    .line 1959
    add-float v5, v3, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float v7, v6, v0

    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    move v8, v7

    move-object v2, p1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 1960
    return-void
.end method
