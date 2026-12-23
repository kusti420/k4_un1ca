.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;
.super Landroid/widget/LinearLayout;
.source "ShoalNotesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "UndoStrip"
.end annotation


# instance fields
.field private final line:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;)V
    .registers 8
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

    .line 1067
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    .line 1068
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1065
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->line:Landroid/graphics/Paint;

    .line 1069
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->setWillNotDraw(Z)V

    .line 1070
    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->setGravity(I)V

    .line 1071
    const/high16 v1, 0x42300000    # 44.0f

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->setMinimumHeight(I)V

    .line 1072
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v1

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->hairline:I

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {p1, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$msurface(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1073
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v2

    invoke-virtual {p0, v1, v0, v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->setPaddingRelative(IIII)V

    .line 1074
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetundoFailed(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v1

    if-eqz v1, :cond_49

    const-string v1, "Could not save. Try again."

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5b

    .line 1075
    :cond_49
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetpending(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->summary()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Removed \u201c%1$s\u201d"

    invoke-static {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_5b
    nop

    .line 1074
    const/high16 v2, 0x41580000    # 13.5f

    const/16 v3, 0x190

    invoke-static {p1, p2, v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mtext(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 1076
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v2

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->body:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1077
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1078
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1079
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {v2, v0, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1080
    const-string v1, "Undo"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, p2, v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpill(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p2

    .line 1081
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetpending(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    move-result-object v0

    .line 1082
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1085
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42000000    # 32.0f

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v1

    invoke-direct {v0, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1086
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1087
    invoke-virtual {p0, p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1088
    return-void
.end method

.method static synthetic lambda$new$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V
    .registers 4

    .line 1082
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$new$1(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V
    .registers 3

    .line 1083
    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mrestore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V

    .line 1084
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    .line 1092
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDraw(Landroid/graphics/Canvas;)V

    .line 1093
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetpendingAt(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-float v0, v0

    const v1, 0x459c4000    # 5000.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    sub-float/2addr v1, v0

    .line 1094
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->line:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v2

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->shoalAccentGraphic:I

    const v3, 0x3f4ccccd    # 0.8f

    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->withAlpha(IF)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1095
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->getHeight()I

    move-result v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v2

    sub-int/2addr v0, v2

    int-to-float v4, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float v5, v0, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->getHeight()I

    move-result v0

    int-to-float v6, v0

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->line:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1096
    const/4 p1, 0x0

    cmpl-float p1, v1, p1

    if-lez p1, :cond_57

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;->postInvalidateOnAnimation()V

    .line 1097
    :cond_57
    return-void
.end method
