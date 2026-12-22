.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;
.super Landroid/widget/LinearLayout;
.source "ShoalDialogKit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "PillSlider"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Format;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;
    }
.end annotation


# instance fields
.field private enabledSlider:Z

.field private final format:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Format;

.field private final label:Ljava/lang/CharSequence;

.field listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

.field private final max:I

.field private final min:I

.field private final step:I

.field private final t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

.field private final track:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;

.field private value:I

.field private final valueText:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetenabledSlider(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->enabledSlider:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetformat(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Format;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->format:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Format;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlabel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)Ljava/lang/CharSequence;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->label:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmax(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->max:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmin(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->min:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetstep(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->step:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetvalue(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->value:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdate(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;ILandroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->update(ILandroid/view/View;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;Ljava/lang/CharSequence;IIILcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Format;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .registers 16

    .line 183
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 178
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->enabledSlider:Z

    .line 184
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 185
    iput p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->min:I

    .line 186
    add-int/lit8 v1, p4, 0x1

    invoke-static {p5, v1}, Ljava/lang/Math;->max(II)I

    move-result p5

    iput p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->max:I

    .line 187
    invoke-static {p6, v0}, Ljava/lang/Math;->max(II)I

    move-result p5

    iput p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->step:I

    .line 188
    iput-object p7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->format:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Format;

    .line 189
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->label:Ljava/lang/CharSequence;

    .line 190
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->setOrientation(I)V

    .line 191
    new-instance p5, Landroid/widget/LinearLayout;

    invoke-direct {p5, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 192
    const/4 p6, 0x0

    invoke-virtual {p5, p6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 193
    const/16 p7, 0x10

    invoke-virtual {p5, p7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 194
    const/high16 p7, 0x40800000    # 4.0f

    invoke-static {p1, p7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result p7

    invoke-static {p7}, Ljava/lang/Math;->round(F)I

    move-result p7

    .line 195
    invoke-virtual {p5, p7, p6, p7, p6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 196
    const/high16 v1, 0x41600000    # 14.0f

    iget v2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text:I

    invoke-static {p1, p3, v1, v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p3

    .line 197
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, p6, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p5, p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    const/high16 p3, 0x41500000    # 13.0f

    iget v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    const-string v3, ""

    invoke-static {p1, v3, p3, v0, p6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p3

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->valueText:Landroid/widget/TextView;

    .line 199
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->valueText:Landroid/widget/TextView;

    const/16 v0, 0x190

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 200
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 201
    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 202
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->valueText:Landroid/widget/TextView;

    invoke-virtual {p5, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    invoke-virtual {p0, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->addView(Landroid/view/View;)V

    .line 204
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;

    invoke-direct {p3, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->track:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;

    .line 205
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p5, 0x42600000    # 56.0f

    invoke-static {p1, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result p5

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p5

    const/4 v0, -0x1

    invoke-direct {p3, v0, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 206
    const/high16 p5, 0x41200000    # 10.0f

    invoke-static {p1, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 207
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->track:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;

    invoke-virtual {p0, v4, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    if-nez p8, :cond_aa

    if-eqz p9, :cond_f9

    .line 209
    :cond_aa
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 210
    invoke-virtual {p3, p6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 211
    invoke-virtual {p3, p7, p6, p7, p6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 212
    if-eqz p8, :cond_b8

    goto :goto_b9

    :cond_b8
    move-object p8, v3

    :goto_b9
    iget v4, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {p1, p8, v5, v4, p6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p8

    .line 213
    invoke-virtual {p8, p6, p6, p7, p6}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    .line 214
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, p6, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p3, p8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    if-eqz p9, :cond_cf

    goto :goto_d0

    :cond_cf
    move-object p9, v3

    :goto_d0
    iget p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    invoke-static {p1, p9, v5, p2, p6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 216
    invoke-virtual {p2, p7, p6, p6, p6}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    .line 217
    const p7, 0x800005

    invoke-virtual {p2, p7}, Landroid/widget/TextView;->setGravity(I)V

    .line 218
    new-instance p7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p7, p6, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p3, p2, p7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 220
    invoke-static {p1, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 221
    invoke-virtual {p0, p3, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    :cond_f9
    invoke-virtual {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->setValue(I)V

    .line 224
    return-void
.end method

.method private show()V
    .registers 4

    .line 243
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->valueText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->format:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Format;

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->value:I

    invoke-interface {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Format;->of(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->track:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->invalidate()V

    .line 245
    return-void
.end method

.method private update(ILandroid/view/View;)V
    .registers 7

    .line 248
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->min:I

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->max:I

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->step:I

    invoke-static {p1, v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSteps;->quantize(IIII)I

    move-result p1

    .line 249
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->value:I

    .line 250
    if-ne p1, v0, :cond_f

    return-void

    .line 251
    :cond_f
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->value:I

    .line 252
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->min:I

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->max:I

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->step:I

    invoke-static {v0, p1, v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSteps;->tick(IIIII)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 254
    const/16 v0, 0x1b

    :try_start_1f
    invoke-virtual {p2, v0}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    .line 256
    goto :goto_24

    .line 255
    :catchall_23
    move-exception p2

    .line 258
    :cond_24
    :goto_24
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->show()V

    .line 259
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    if-eqz p2, :cond_30

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    invoke-interface {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;->changed(I)V

    .line 260
    :cond_30
    return-void
.end method


# virtual methods
.method setSliderEnabled(Z)V
    .registers 3

    .line 238
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->enabledSlider:Z

    .line 239
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->track:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;

    if-eqz p1, :cond_9

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_b

    :cond_9
    const/high16 p1, 0x3f000000    # 0.5f

    :goto_b
    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->setAlpha(F)V

    .line 240
    return-void
.end method

.method setValue(I)V
    .registers 4

    .line 232
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->track:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;->-$$Nest$fgetdragging(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Track;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 233
    :cond_9
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->min:I

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->max:I

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->value:I

    .line 234
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->show()V

    .line 235
    return-void
.end method

.method value()I
    .registers 2

    .line 227
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->value:I

    return v0
.end method
