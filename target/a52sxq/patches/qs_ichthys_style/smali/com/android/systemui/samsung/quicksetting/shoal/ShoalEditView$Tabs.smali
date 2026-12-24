.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;
.super Landroid/view/View;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Tabs"
.end annotation


# instance fields
.field private final border:Landroid/graphics/Paint;

.field private final fillPaint:Landroid/graphics/Paint;

.field private hovered:I

.field onPage:Ljava/util/function/IntConsumer;

.field page:I

.field private final provider:Landroid/view/accessibility/AccessibilityNodeProvider;

.field private final r:Landroid/graphics/RectF;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method static bridge synthetic -$$Nest$fgethovered(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->hovered:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputhovered(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;I)V
    .registers 2

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->hovered:I

    return-void
.end method

.method static bridge synthetic -$$Nest$msendTabEvent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->sendTabEvent(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtabRect(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;I)Landroid/graphics/Rect;
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->tabRect(I)Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V
    .registers 6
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

    .line 805
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 806
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 800
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->border:Landroid/graphics/Paint;

    .line 801
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->fillPaint:Landroid/graphics/Paint;

    .line 802
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->tp:Landroid/text/TextPaint;

    .line 803
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->r:Landroid/graphics/RectF;

    .line 840
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->hovered:I

    .line 842
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->provider:Landroid/view/accessibility/AccessibilityNodeProvider;

    .line 807
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->border:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 808
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->border:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 809
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->tp:Landroid/text/TextPaint;

    .line 810
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    .line 809
    const/4 v0, 0x2

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v0, v2, p2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 811
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->setClickable(Z)V

    .line 812
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->setFocusable(Z)V

    .line 813
    return-void
.end method

.method private indexAt(F)I
    .registers 7

    .line 826
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_a

    move v0, v2

    goto :goto_b

    :cond_a
    move v0, v1

    .line 827
    :goto_b
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    cmpg-float p1, p1, v3

    if-gez p1, :cond_18

    goto :goto_19

    :cond_18
    move v1, v2

    .line 828
    :goto_19
    if-eqz v0, :cond_1d

    rsub-int/lit8 v1, v1, 0x1

    :cond_1d
    return v1
.end method

.method private sendTabEvent(II)V
    .registers 6

    .line 948
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 949
    if-nez v0, :cond_7

    return-void

    .line 950
    :cond_7
    invoke-static {p2}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object p2

    .line 951
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/view/accessibility/AccessibilityEvent;->setPackageName(Ljava/lang/CharSequence;)V

    .line 952
    const-string v1, "android.widget.Button"

    invoke-virtual {p2, v1}, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V

    .line 953
    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object v1

    if-nez p1, :cond_2a

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v2

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->expanded:Ljava/lang/String;

    goto :goto_32

    :cond_2a
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v2

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->collapsed:Ljava/lang/String;

    :goto_32
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 954
    invoke-virtual {p2, p0, p1}, Landroid/view/accessibility/AccessibilityEvent;->setSource(Landroid/view/View;I)V

    .line 955
    invoke-interface {v0, p0, p2}, Landroid/view/ViewParent;->requestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    :try_end_3b
    .catchall {:try_start_0 .. :try_end_3b} :catchall_3c

    .line 958
    goto :goto_44

    .line 956
    :catchall_3c
    move-exception p1

    .line 957
    const-string p2, "ShoalQs"

    const-string v0, "editor tabs: event"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 959
    :goto_44
    return-void
.end method

.method private tabRect(I)Landroid/graphics/Rect;
    .registers 6

    .line 963
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_9

    goto :goto_a

    :cond_9
    move v2, v1

    .line 964
    :goto_a
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 965
    if-eqz v2, :cond_14

    rsub-int/lit8 p1, p1, 0x1

    .line 966
    :cond_14
    new-instance v2, Landroid/graphics/Rect;

    mul-int v3, p1, v0

    if-nez p1, :cond_1b

    goto :goto_1f

    :cond_1b
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->getWidth()I

    move-result v0

    :goto_1f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->getHeight()I

    move-result p1

    invoke-direct {v2, v3, v1, v0, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v2
.end method


# virtual methods
.method public dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 921
    nop

    .line 922
    :try_start_1
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    .line 923
    if-eqz v0, :cond_52

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_52

    .line 924
    :cond_16
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 925
    const/16 v1, 0x9

    const/16 v2, 0x100

    const/4 v3, 0x1

    if-eq v0, v1, :cond_37

    const/4 v1, 0x7

    if-ne v0, v1, :cond_25

    goto :goto_37

    .line 935
    :cond_25
    const/16 v1, 0xa

    if-ne v0, v1, :cond_36

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->hovered:I

    if-ltz v0, :cond_36

    .line 936
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->hovered:I

    invoke-direct {p0, v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->sendTabEvent(II)V

    .line 937
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->hovered:I

    .line 938
    return v3

    .line 942
    :cond_36
    goto :goto_5f

    .line 926
    :cond_37
    :goto_37
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->indexAt(F)I

    move-result v0

    .line 927
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->hovered:I

    if-eq v0, v1, :cond_51

    .line 928
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->hovered:I

    .line 929
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->hovered:I

    .line 930
    if-ltz v1, :cond_4c

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->sendTabEvent(II)V

    .line 931
    :cond_4c
    const/16 v1, 0x80

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->sendTabEvent(II)V

    .line 933
    :cond_51
    return v3

    .line 923
    :cond_52
    :goto_52
    invoke-super {p0, p1}, Landroid/view/View;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_56
    .catchall {:try_start_1 .. :try_end_56} :catchall_57

    return p1

    .line 940
    :catchall_57
    move-exception v0

    .line 941
    const-string v1, "ShoalQs"

    const-string v2, "editor tabs: hover"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 943
    :goto_5f
    invoke-super {p0, p1}, Landroid/view/View;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public getAccessibilityNodeProvider()Landroid/view/accessibility/AccessibilityNodeProvider;
    .registers 2

    .line 914
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->provider:Landroid/view/accessibility/AccessibilityNodeProvider;

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 19

    .line 971
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->getHeight()I

    move-result v3

    int-to-float v8, v3

    .line 972
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->border:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v3

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v3, v9

    .line 973
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->border:Landroid/graphics/Paint;

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->hairline:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 974
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->r:Landroid/graphics/RectF;

    sub-float v5, v2, v3

    sub-float v6, v8, v3

    invoke-virtual {v4, v3, v3, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 976
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->r:Landroid/graphics/RectF;

    div-float v4, v8, v9

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->border:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 977
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v3

    int-to-float v10, v3

    .line 978
    mul-float v3, v10, v9

    sub-float/2addr v2, v3

    div-float v11, v2, v9

    .line 979
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->getLayoutDirection()I

    move-result v2

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-ne v2, v13, :cond_4c

    move v14, v13

    goto :goto_4d

    :cond_4c
    move v14, v12

    .line 980
    :goto_4d
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v2

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->expanded:Ljava/lang/String;

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v3

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->collapsed:Ljava/lang/String;

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v15

    .line 981
    move v2, v12

    :goto_62
    const/4 v3, 0x2

    if-ge v2, v3, :cond_108

    .line 982
    if-eqz v14, :cond_6a

    rsub-int/lit8 v3, v2, 0x1

    goto :goto_6b

    :cond_6a
    move v3, v2

    .line 983
    :goto_6b
    int-to-float v3, v3

    mul-float/2addr v3, v11

    add-float/2addr v3, v10

    .line 984
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->r:Landroid/graphics/RectF;

    add-float v5, v3, v11

    sub-float v6, v8, v10

    invoke-virtual {v4, v3, v10, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 985
    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->page:I

    if-ne v2, v3, :cond_7d

    move v3, v13

    goto :goto_7e

    :cond_7d
    move v3, v12

    .line 986
    :goto_7e
    if-eqz v3, :cond_a0

    .line 987
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->fillPaint:Landroid/graphics/Paint;

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accent:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 988
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->r:Landroid/graphics/RectF;

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->r:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v5, v9

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->r:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v6, v9

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 990
    :cond_a0
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->tp:Landroid/text/TextPaint;

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    if-eqz v3, :cond_ab

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onAccent:I

    goto :goto_ad

    :cond_ab
    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->label:I

    :goto_ad
    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 991
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->tp:Landroid/text/TextPaint;

    if-eqz v3, :cond_b7

    const/16 v3, 0x258

    goto :goto_b9

    :cond_b7
    const/16 v3, 0x1f4

    :goto_b9
    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 992
    aget-object v3, v15, v2

    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->tp:Landroid/text/TextPaint;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v4, v11, v5}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 993
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->tp:Landroid/text/TextPaint;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v5

    invoke-virtual {v4, v3, v12, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v4

    .line 994
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v5

    .line 995
    move v6, v4

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->r:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    div-float/2addr v6, v9

    sub-float/2addr v7, v6

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->r:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    move/from16 v16, v9

    iget v9, v5, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v5, v5, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v9, v5

    div-float v9, v9, v16

    sub-float/2addr v6, v9

    move v5, v7

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->tp:Landroid/text/TextPaint;

    move v9, v2

    move-object v2, v3

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    .line 981
    add-int/lit8 v2, v9, 0x1

    move-object/from16 v1, p1

    move/from16 v9, v16

    goto/16 :goto_62

    .line 997
    :cond_108
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 3

    .line 1001
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 1002
    const-string v0, "android.widget.TabWidget"

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 1003
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 834
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_18

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->onPage:Ljava/util/function/IntConsumer;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->onPage:Ljava/util/function/IntConsumer;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->indexAt(F)I

    move-result p1

    invoke-interface {v0, p1}, Ljava/util/function/IntConsumer;->accept(I)V

    .line 835
    :cond_18
    return v1
.end method

.method setPage(I)V
    .registers 3

    .line 816
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->page:I

    if-ne v0, p1, :cond_5

    return-void

    .line 817
    :cond_5
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->page:I

    .line 818
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->invalidate()V

    .line 820
    const/4 v0, 0x4

    :try_start_b
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->sendTabEvent(II)V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_f

    .line 822
    goto :goto_10

    .line 821
    :catchall_f
    move-exception p1

    .line 823
    :goto_10
    return-void
.end method
