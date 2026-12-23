.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;
.super Landroid/view/View;
.source "ShoalMediaPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Seek"
.end annotation


# instance fields
.field dragging:Z

.field duration:J

.field fraction:F

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field seekable:Z

.field final synthetic this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;Landroid/content/Context;)V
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

    .line 619
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    .line 620
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 613
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->p:Landroid/graphics/Paint;

    .line 614
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->r:Landroid/graphics/RectF;

    .line 615
    const/high16 p2, 0x7fc00000    # Float.NaN

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->fraction:F

    .line 621
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->setFocusable(Z)V

    .line 622
    const-string p2, "controls_media_seekbar_description"

    const-string v0, "Seek"

    invoke-static {p1, p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->-$$Nest$mstr(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 623
    return-void
.end method

.method private edge()F
    .registers 3

    .line 632
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method private redraw()V
    .registers 3

    .line 627
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->-$$Nest$fputdue(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;Z)V

    .line 628
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mwake(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V

    .line 629
    return-void
.end method


# virtual methods
.method synthetic lambda$onTouchEvent$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer$Page$Seek(F)V
    .registers 5

    .line 672
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->-$$Nest$fgetcontroller(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)Landroid/media/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->duration:J

    long-to-float v1, v1

    mul-float/2addr p1, v1

    float-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Landroid/media/session/MediaController$TransportControls;->seekTo(J)V

    return-void
.end method

.method synthetic lambda$performAccessibilityAction$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer$Page$Seek(J)V
    .registers 4

    .line 704
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->-$$Nest$fgetcontroller(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)Landroid/media/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/media/session/MediaController$TransportControls;->seekTo(J)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .line 637
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object v0

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 638
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->edge()F

    move-result v5

    .line 639
    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->fraction:F

    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->fraction:F

    cmpl-float v6, v6, v7

    if-nez v6, :cond_31

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->fraction:F

    goto :goto_32

    :cond_31
    const/4 v6, 0x0

    .line 640
    :goto_32
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->p:Landroid/graphics/Paint;

    iget v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockHairline:I

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 641
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->r:Landroid/graphics/RectF;

    div-float/2addr v4, v3

    sub-float v8, v2, v4

    sub-float v9, v1, v5

    add-float v10, v2, v4

    invoke-virtual {v7, v5, v8, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 642
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->r:Landroid/graphics/RectF;

    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v4, v4, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 643
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->p:Landroid/graphics/Paint;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockAccentMark:I

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 644
    mul-float/2addr v3, v5

    sub-float/2addr v1, v3

    mul-float/2addr v6, v1

    add-float/2addr v6, v5

    .line 645
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->r:Landroid/graphics/RectF;

    invoke-virtual {v0, v5, v8, v6, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 646
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 647
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->seekable:Z

    if-eqz v0, :cond_7e

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->dragging:Z

    if-eqz v1, :cond_72

    const/high16 v1, 0x41000000    # 8.0f

    goto :goto_74

    :cond_72
    const/high16 v1, 0x40c00000    # 6.0f

    :goto_74
    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v2, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 648
    :cond_7e
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 7

    .line 687
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 688
    const-string v0, "android.widget.SeekBar"

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 689
    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->duration:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_5e

    .line 690
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->fraction:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->fraction:F

    cmpl-float v0, v0, v1

    const/4 v1, 0x0

    if-nez v0, :cond_1c

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->fraction:F

    goto :goto_1d

    :cond_1c
    move v0, v1

    .line 691
    :goto_1d
    iget-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->duration:J

    long-to-float v2, v2

    iget-wide v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->duration:J

    long-to-float v3, v3

    mul-float/2addr v3, v0

    const/4 v4, 0x1

    invoke-static {v4, v1, v2, v3}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->obtain(IFFF)Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V

    .line 693
    iget-wide v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->duration:J

    long-to-float v1, v1

    mul-float/2addr v0, v1

    float-to-long v0, v0

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->clock(J)Ljava/lang/String;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->duration:J

    .line 694
    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->clock(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " / "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 693
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 695
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->seekable:Z

    if-eqz v0, :cond_5e

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SET_PROGRESS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 697
    :cond_5e
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 652
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->seekable:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_7b

    iget-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->duration:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_7b

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1d

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->-$$Nest$mowner(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)Landroid/os/UserHandle;

    move-result-object v0

    if-nez v0, :cond_1d

    goto :goto_7b

    .line 657
    :cond_1d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->edge()F

    move-result v3

    invoke-static {v0, v2, v3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTrack;->fracAt(FFFZ)F

    move-result v0

    .line 658
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, 0x1

    packed-switch p1, :pswitch_data_86

    .line 681
    return v2

    .line 677
    :pswitch_37
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->dragging:Z

    .line 678
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->tickProgress()V

    .line 679
    return v2

    .line 670
    :pswitch_3f
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->dragging:Z

    if-nez p1, :cond_44

    return v1

    .line 671
    :cond_44
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->dragging:Z

    .line 672
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;F)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 673
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->redraw()V

    .line 674
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->invalidate()V

    .line 675
    return v2

    .line 660
    :pswitch_55
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->dragging:Z

    .line 661
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 664
    :pswitch_5e
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->dragging:Z

    if-nez p1, :cond_63

    return v1

    .line 665
    :cond_63
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->fraction:F

    .line 666
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->-$$Nest$fgetelapsed(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)Landroid/widget/TextView;

    move-result-object p1

    iget-wide v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->duration:J

    long-to-float v1, v3

    mul-float/2addr v0, v1

    float-to-long v0, v0

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->clock(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 667
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->invalidate()V

    .line 668
    return v2

    .line 653
    :cond_7b
    :goto_7b
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->dragging:Z

    if-eqz p1, :cond_82

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->redraw()V

    .line 654
    :cond_82
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->dragging:Z

    .line 655
    return v1

    nop

    :pswitch_data_86
    .packed-switch 0x0
        :pswitch_55
        :pswitch_3f
        :pswitch_5e
        :pswitch_37
    .end packed-switch
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 4

    .line 701
    const v0, 0x102003d

    if-ne p1, v0, :cond_27

    if-eqz p2, :cond_27

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->seekable:Z

    if-eqz v0, :cond_27

    .line 702
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->-$$Nest$mowner(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)Landroid/os/UserHandle;

    move-result-object p1

    if-nez p1, :cond_15

    const/4 p1, 0x0

    return p1

    .line 703
    :cond_15
    const-string p1, "android.view.accessibility.action.ARGUMENT_PROGRESS_VALUE"

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result p1

    float-to-long p1, p1

    .line 704
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;J)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 705
    const/4 p1, 0x1

    return p1

    .line 707
    :cond_27
    invoke-super {p0, p1, p2}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method
