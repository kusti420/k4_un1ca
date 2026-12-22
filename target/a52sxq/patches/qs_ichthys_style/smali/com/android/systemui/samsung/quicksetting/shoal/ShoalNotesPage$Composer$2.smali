.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;
.super Landroid/view/View;
.source "ShoalNotesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->buildTints()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field final synthetic this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Landroid/content/Context;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 1629
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->val$idx:I

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1630
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->p:Landroid/graphics/Paint;

    .line 1631
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->path:Landroid/graphics/Path;

    .line 1629
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .line 1635
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 1636
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->val$idx:I

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v3

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->tint:I

    if-ne v2, v3, :cond_1a

    const/4 v2, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v2, 0x0

    .line 1637
    :goto_1b
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1638
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->p:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz v2, :cond_2c

    move v5, v1

    goto :goto_2e

    :cond_2c
    const/high16 v5, 0x3f800000    # 1.0f

    :goto_2e
    invoke-static {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1639
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->p:Landroid/graphics/Paint;

    if-eqz v2, :cond_43

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mcText(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I

    move-result v2

    goto :goto_4b

    :cond_43
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mcLine(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I

    move-result v2

    :goto_4b
    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1640
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    div-float/2addr v2, v1

    sub-float v1, v0, v2

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1641
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->val$idx:I

    if-nez v1, :cond_96

    .line 1642
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v5, v0, v1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v6, v0, v1

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v0

    int-to-float v7, v0

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mcMuted(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I

    move-result v8

    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->p:Landroid/graphics/Paint;

    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->path:Landroid/graphics/Path;

    const/16 v4, 0xa

    move-object v3, p1

    invoke-static/range {v3 .. v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesGlyphs;->draw(Landroid/graphics/Canvas;IFFFILandroid/graphics/Paint;Landroid/graphics/Path;)V

    goto :goto_bf

    .line 1645
    :cond_96
    move-object v3, p1

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1646
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->val$idx:I

    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mmark(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1647
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result p1

    int-to-float p1, p1

    sub-float p1, v0, p1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v0, v0, p1, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1649
    :goto_bf
    return-void
.end method
