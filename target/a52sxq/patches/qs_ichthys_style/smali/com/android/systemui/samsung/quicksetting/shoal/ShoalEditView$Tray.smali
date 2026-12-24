.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;
.super Landroid/widget/FrameLayout;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Tray"
.end annotation


# instance fields
.field final body:Landroid/widget/ScrollView;

.field private final edge:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private shownHeight:I

.field private sizeAnim:Landroid/animation/ValueAnimator;

.field private final surface:Landroid/graphics/Paint;

.field private targetHeight:I

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1334
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1335
    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1328
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->surface:Landroid/graphics/Paint;

    .line 1329
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->edge:Landroid/graphics/Paint;

    .line 1330
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->path:Landroid/graphics/Path;

    .line 1331
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->shownHeight:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->targetHeight:I

    .line 1336
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->setWillNotDraw(Z)V

    .line 1337
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->setClipChildren(Z)V

    .line 1338
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->setClickable(Z)V

    .line 1339
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->body:Landroid/widget/ScrollView;

    .line 1340
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->body:Landroid/widget/ScrollView;

    const/4 v2, 0x2

    invoke-virtual {p2, v2}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 1341
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->body:Landroid/widget/ScrollView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v0, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1342
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->edge:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1343
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->edge:Landroid/graphics/Paint;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1344
    return-void
.end method


# virtual methods
.method synthetic lambda$onMeasure$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$Tray(IILandroid/animation/ValueAnimator;)V
    .registers 5

    .line 1387
    int-to-float v0, p1

    sub-int/2addr p2, p1

    int-to-float p1, p2

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    mul-float/2addr p1, p2

    add-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->shownHeight:I

    .line 1388
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->requestLayout()V

    .line 1389
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .line 1406
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 1407
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v2

    int-to-float v2, v2

    .line 1408
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->surface:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->track:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1409
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 1410
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->path:Landroid/graphics/Path;

    new-instance v4, Landroid/graphics/RectF;

    add-float/2addr v1, v2

    const/4 v5, 0x0

    invoke-direct {v4, v5, v5, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/16 v1, 0x8

    new-array v1, v1, [F

    const/4 v6, 0x0

    aput v2, v1, v6

    const/4 v7, 0x1

    aput v2, v1, v7

    const/4 v7, 0x2

    aput v2, v1, v7

    const/4 v7, 0x3

    aput v2, v1, v7

    const/4 v7, 0x4

    aput v5, v1, v7

    const/4 v7, 0x5

    aput v5, v1, v7

    const/4 v7, 0x6

    aput v5, v1, v7

    const/4 v7, 0x7

    aput v5, v1, v7

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v3, v4, v1, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    .line 1412
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->path:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->surface:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1413
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->edge:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->hairline:I

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1414
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->edge:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    .line 1415
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 1416
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->path:Landroid/graphics/Path;

    invoke-virtual {v4, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1417
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->path:Landroid/graphics/Path;

    new-instance v5, Landroid/graphics/RectF;

    mul-float/2addr v3, v2

    invoke-direct {v5, v1, v1, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v7, 0x43340000    # 180.0f

    const/high16 v8, 0x42b40000    # 90.0f

    invoke-virtual {v4, v5, v7, v8, v6}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 1418
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->path:Landroid/graphics/Path;

    sub-float v2, v0, v2

    invoke-virtual {v4, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1419
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->path:Landroid/graphics/Path;

    new-instance v4, Landroid/graphics/RectF;

    sub-float v5, v0, v3

    sub-float/2addr v0, v1

    invoke-direct {v4, v5, v1, v0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v0, 0x43870000    # 270.0f

    invoke-virtual {v2, v4, v0, v8, v6}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 1420
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->edge:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1421
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 10

    .line 1398
    const/4 p1, 0x0

    move p3, p1

    :goto_2
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->getChildCount()I

    move-result p5

    if-ge p3, p5, :cond_21

    .line 1399
    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    .line 1400
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->getPaddingTop()I

    move-result v0

    sub-int v1, p4, p2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->getPaddingTop()I

    move-result v2

    invoke-virtual {p5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {p5, p1, v0, v1, v2}, Landroid/view/View;->layout(IIII)V

    .line 1398
    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    .line 1402
    :cond_21
    return-void
.end method

.method protected onMeasure(II)V
    .registers 12

    .line 1350
    nop

    .line 1351
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eqz v0, :cond_34

    .line 1352
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 1353
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->getPaddingTop()I

    move-result v0

    sub-int v0, p2, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1354
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    const/high16 v4, 0x42e00000    # 112.0f

    invoke-static {v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v3

    div-int/2addr v0, v1

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    sub-int/2addr p2, v0

    .line 1355
    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    move v8, v0

    move v0, p2

    move p2, v8

    goto :goto_37

    .line 1351
    :cond_34
    const v0, 0x7fffffff

    .line 1357
    :goto_37
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 1361
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->body:Landroid/widget/ScrollView;

    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 1362
    instance-of v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    if-eqz v4, :cond_83

    .line 1363
    move-object v4, v3

    check-cast v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->-$$Nest$fgetgridScroll(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;

    move-result-object v4

    .line 1364
    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->getVisibility()I

    move-result v5

    if-nez v5, :cond_83

    .line 1365
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->getMeasuredHeight()I

    move-result v6

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->-$$Nest$fgetmax(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;)I

    move-result v7

    sub-int/2addr v6, v7

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    sub-int/2addr v5, v6

    .line 1366
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->body:Landroid/widget/ScrollView;

    invoke-virtual {v6}, Landroid/widget/ScrollView;->getMeasuredHeight()I

    move-result v6

    if-le v5, v6, :cond_6c

    const/4 v2, 0x1

    .line 1367
    :cond_6c
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->-$$Nest$fgetexpanded(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;)Z

    move-result v5

    if-eq v2, v5, :cond_83

    .line 1368
    invoke-static {v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->-$$Nest$fputexpanded(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;Z)V

    .line 1369
    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->forceLayout()V

    .line 1370
    invoke-virtual {v3}, Landroid/view/View;->forceLayout()V

    .line 1371
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->body:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->forceLayout()V

    .line 1372
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 1376
    :cond_83
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->getMeasuredHeight()I

    move-result p1

    .line 1377
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->targetHeight:I

    if-ltz p2, :cond_cc

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->isLaidOut()Z

    move-result p2

    if-nez p2, :cond_92

    goto :goto_cc

    .line 1379
    :cond_92
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->targetHeight:I

    if-eq p1, p2, :cond_d0

    .line 1380
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->targetHeight:I

    .line 1381
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->shownHeight:I

    .line 1382
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->sizeAnim:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_a3

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->sizeAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1383
    :cond_a3
    new-array v1, v1, [F

    fill-array-data v1, :array_de

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->sizeAnim:Landroid/animation/ValueAnimator;

    .line 1384
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->sizeAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x1ce

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1385
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->sizeAnim:Landroid/animation/ValueAnimator;

    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->SPRING:Landroid/animation/TimeInterpolator;

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1386
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->sizeAnim:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;II)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1390
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->sizeAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_d0

    .line 1378
    :cond_cc
    :goto_cc
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->shownHeight:I

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->targetHeight:I

    .line 1392
    :cond_d0
    :goto_d0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->getMeasuredWidth()I

    move-result p1

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->shownHeight:I

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->setMeasuredDimension(II)V

    .line 1393
    return-void

    :array_de
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method show(Landroid/view/View;)V
    .registers 6

    .line 1424
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->body:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_13

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->body:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-ne v0, p1, :cond_13

    return-void

    .line 1425
    :cond_13
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->body:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2, v2}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 1426
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->body:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 1427
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->body:Landroid/widget/ScrollView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1428
    return-void
.end method
