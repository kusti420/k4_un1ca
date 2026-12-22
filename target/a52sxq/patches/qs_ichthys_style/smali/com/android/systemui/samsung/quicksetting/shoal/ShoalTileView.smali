.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;
.super Landroid/view/View;
.source "ShoalTileView.java"

# interfaces
.implements Lcom/android/systemui/animation/LaunchableView;
.implements Lcom/android/systemui/plugins/qs/QSTile$Callback;


# static fields
.field private static final A11Y_ACTION_DETAILS:I = 0x7e5a0001

.field private static final COLORS:I = 0x5

.field private static final CONTENT:I = 0x1

.field private static final FILL:I = 0x0

.field private static final LABEL:I = 0x2

.field private static final LONG_DETAILS:I = 0x1

.field private static final LONG_NONE:I = 0x0

.field private static final LONG_POPUP:I = 0x3

.field private static final LONG_SETTINGS:I = 0x2

.field static final SHAPE_CIRCLE:I = 0x1

.field static final SHAPE_JUNCTION:I = 0x2

.field static final SHAPE_WIDE:I = 0x0

.field private static final STATE_ACTIVE:I = 0x2

.field private static final STATE_UNAVAILABLE:I = 0x0

.field private static final STROKE:I = 0x4

.field private static final SUB:I = 0x3

.field private static final WIDE_TEXT_INSET:F = 5.0f

.field private static sForceOnUi:Ljava/lang/reflect/Method;

.field private static sForceOnUiLooked:Z

.field private static sTextFamily:Landroid/graphics/Typeface;


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private final bg:Landroid/graphics/drawable/GradientDrawable;

.field private blockVisibility:Z

.field private final clip:Landroid/graphics/Path;

.field private clipDirty:Z

.field private contentColor:I

.field private final current:[I

.field private final density:F

.field private downX:F

.field private final edgePaint:Landroid/graphics/Paint;

.field private fillColor:I

.field private fitWidth:I

.field private final fromColors:[I

.field private icon:Landroid/graphics/drawable/Drawable;

.field private iconKey:Ljava/lang/Object;

.field private iconLogPending:Z

.field private inSharedLayer:Z

.field private label:Ljava/lang/CharSequence;

.field private final labelCentre:F

.field private labelFit:Ljava/lang/CharSequence;

.field private final labelHeight:F

.field private final labelPaint:Landroid/text/TextPaint;

.field private lastGlyphBox:[F

.field private lastIconFault:Ljava/lang/String;

.field private lastVisibility:I

.field private final mixed:[I

.field private nullIconLogged:Z

.field onShade:Z

.field private final owner:I

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field released:Z

.field private final replacing:Z

.field private final ripple:Landroid/graphics/drawable/RippleDrawable;

.field private final rippleMask:Landroid/graphics/drawable/GradientDrawable;

.field private scoopAboveY:F

.field private scoopBelowY:F

.field private scoopRadius:F

.field private scoopX:F

.field private shape:I

.field private final sharedBackground:Landroid/graphics/drawable/GradientDrawable;

.field private final sharedClip:Landroid/graphics/Path;

.field private final sharedOutline:Landroid/graphics/Path;

.field private sharedRenderer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

.field private shownState:Z

.field private state:Lcom/android/systemui/plugins/qs/QSTile$State;

.field private sub:Ljava/lang/CharSequence;

.field private final subCentre:F

.field private subFit:Ljava/lang/CharSequence;

.field private final subHeight:F

.field private final subPaint:Landroid/text/TextPaint;

.field private tapAt:J

.field private tapWasActive:Z

.field private final target:[I

.field private final textCentres:[F

.field private final textFit:F

.field final tile:Lcom/android/systemui/plugins/qs/QSTile;

.field private final toColors:[I

.field final wide:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/plugins/qs/QSTile;ZZ)V
    .registers 10

    .line 206
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 64
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->bg:Landroid/graphics/drawable/GradientDrawable;

    .line 65
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->rippleMask:Landroid/graphics/drawable/GradientDrawable;

    .line 67
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelPaint:Landroid/text/TextPaint;

    .line 68
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subPaint:Landroid/text/TextPaint;

    .line 69
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->clip:Landroid/graphics/Path;

    .line 70
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->edgePaint:Landroid/graphics/Paint;

    .line 76
    const-string v0, ""

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->label:Ljava/lang/CharSequence;

    .line 77
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sub:Ljava/lang/CharSequence;

    .line 79
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->fitWidth:I

    .line 80
    const/4 v2, 0x2

    new-array v2, v2, [F

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->textCentres:[F

    .line 86
    const/high16 v2, -0x40800000    # -1.0f

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->downX:F

    .line 92
    const/high16 v2, 0x7fc00000    # Float.NaN

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopAboveY:F

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopBelowY:F

    .line 93
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->clipDirty:Z

    .line 96
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedBackground:Landroid/graphics/drawable/GradientDrawable;

    .line 97
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedClip:Landroid/graphics/Path;

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedOutline:Landroid/graphics/Path;

    .line 369
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tapAt:J

    .line 497
    const/4 v2, 0x5

    new-array v3, v2, [I

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->target:[I

    new-array v3, v2, [I

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->toColors:[I

    new-array v3, v2, [I

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->fromColors:[I

    new-array v3, v2, [I

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->current:[I

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->mixed:[I

    .line 207
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 208
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    .line 209
    iget p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->owner:I

    .line 210
    iput-boolean p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->replacing:Z

    .line 211
    iput-boolean p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->wide:Z

    .line 212
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->density:F

    .line 213
    xor-int/lit8 p1, p4, 0x1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shape:I

    .line 214
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->bg:Landroid/graphics/drawable/GradientDrawable;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 215
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->rippleMask:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 216
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->rippleMask:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 217
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->edgePaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 218
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->applyCorners()V

    .line 219
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 220
    new-instance p1, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    const/4 p3, 0x0

    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->rippleMask:Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1, p2, p3, p4}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->ripple:Landroid/graphics/drawable/RippleDrawable;

    .line 221
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->ripple:Landroid/graphics/drawable/RippleDrawable;

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 223
    const/high16 p1, 0x42280000    # 42.0f

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->dp(F)F

    move-result p1

    .line 224
    const/high16 p2, 0x41880000    # 17.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sp(F)F

    move-result p2

    const/high16 p3, 0x41600000    # 14.0f

    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sp(F)F

    move-result p4

    add-float/2addr p2, p4

    div-float/2addr p1, p2

    .line 223
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->textFit:F

    .line 225
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelPaint:Landroid/text/TextPaint;

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->textFit:F

    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sp(F)F

    move-result p3

    mul-float/2addr p2, p3

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 226
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelPaint:Landroid/text/TextPaint;

    const/16 p2, 0x258

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->textFace(I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 227
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subPaint:Landroid/text/TextPaint;

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->textFit:F

    const/high16 p3, 0x41400000    # 12.0f

    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sp(F)F

    move-result p3

    mul-float/2addr p2, p3

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 228
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subPaint:Landroid/text/TextPaint;

    const/16 p2, 0x190

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->textFace(I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 229
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {p1}, Landroid/text/TextPaint;->ascent()F

    move-result p1

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {p2}, Landroid/text/TextPaint;->descent()F

    move-result p2

    .line 230
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subPaint:Landroid/text/TextPaint;

    invoke-virtual {p3}, Landroid/text/TextPaint;->ascent()F

    move-result p3

    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subPaint:Landroid/text/TextPaint;

    invoke-virtual {p4}, Landroid/text/TextPaint;->descent()F

    move-result p4

    .line 231
    add-float p5, p1, p2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p5, v0

    iput p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelCentre:F

    .line 232
    add-float p5, p3, p4

    div-float/2addr p5, v0

    iput p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subCentre:F

    .line 233
    sub-float/2addr p2, p1

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelHeight:F

    .line 234
    sub-float/2addr p4, p3

    iput p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subHeight:F

    .line 235
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setClickable(Z)V

    .line 236
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setLongClickable(Z)V

    .line 237
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setFocusable(Z)V

    .line 238
    return-void
.end method

.method private animateTo(Z)V
    .registers 6

    .line 502
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 503
    if-eqz p1, :cond_19

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->target:[I

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->toColors:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v0

    if-eqz v0, :cond_19

    return-void

    .line 504
    :cond_19
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 506
    :cond_1e
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->target:[I

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->toColors:[I

    const/4 v2, 0x0

    const/4 v3, 0x5

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 507
    if-eqz p1, :cond_6c

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->target:[I

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->current:[I

    invoke-static {p1, v0}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p1

    if-eqz p1, :cond_34

    goto :goto_6c

    .line 511
    :cond_34
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->current:[I

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->fromColors:[I

    invoke-static {p1, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 512
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->anim:Landroid/animation/ValueAnimator;

    if-nez p1, :cond_66

    .line 513
    const/4 p1, 0x2

    new-array p1, p1, [F

    fill-array-data p1, :array_72

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->anim:Landroid/animation/ValueAnimator;

    .line 514
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xfa

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 515
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->anim:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 516
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->anim:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 522
    :cond_66
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 523
    return-void

    .line 508
    :cond_6c
    :goto_6c
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->toColors:[I

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setColors([I)V

    .line 509
    return-void

    :array_72
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private applyCorners()V
    .registers 3

    .line 297
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shape:I

    if-nez v0, :cond_7

    const/high16 v0, 0x41b00000    # 22.0f

    goto :goto_9

    :cond_7
    const/high16 v0, 0x42400000    # 48.0f

    :goto_9
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->dp(F)F

    move-result v0

    .line 298
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 299
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->rippleMask:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 300
    return-void
.end method

.method private diagnosticSpec()Ljava/lang/String;
    .registers 2

    .line 718
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object v0

    .line 719
    :catchall_7
    move-exception v0

    .line 720
    const/4 v0, 0x0

    return-object v0
.end method

.method private dp(F)F
    .registers 3

    .line 265
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawContent(Landroid/graphics/Canvas;IIF)V
    .registers 27

    .line 601
    move-object/from16 v0, p0

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    iget v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shape:I

    const/4 v2, 0x2

    const/high16 v3, 0x41a00000    # 20.0f

    if-ne v1, v2, :cond_15

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {v3, v1, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->lerp(FFF)F

    move-result v3

    .line 602
    :cond_15
    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->dp(F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 603
    iget-boolean v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->wide:Z

    const/high16 v2, 0x40000000    # 2.0f

    if-eqz v1, :cond_17c

    .line 606
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getLayoutDirection()I

    move-result v1

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-ne v1, v10, :cond_35

    move v11, v10

    goto :goto_36

    :cond_35
    move v11, v9

    .line 607
    :goto_36
    const/high16 v12, 0x41600000    # 14.0f

    invoke-direct {v0, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->dp(F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v13

    .line 608
    const/high16 v1, 0x42100000    # 36.0f

    invoke-direct {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->dp(F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 609
    add-int v1, v13, v5

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->dp(F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int v14, v1, v3

    .line 610
    if-eqz v11, :cond_61

    sub-int v1, v6, v13

    int-to-float v1, v1

    int-to-float v3, v4

    div-float/2addr v3, v2

    sub-float/2addr v1, v3

    goto :goto_65

    :cond_61
    int-to-float v1, v13

    int-to-float v3, v4

    div-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 611
    :goto_65
    int-to-float v3, v6

    div-float/2addr v3, v2

    invoke-static {v3, v1, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->lerp(FFF)F

    move-result v1

    int-to-float v15, v7

    div-float v3, v15, v2

    move v2, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->drawIcon(Landroid/graphics/Canvas;FFII)V

    .line 612
    if-eqz v11, :cond_78

    move v2, v13

    goto :goto_79

    :cond_78
    move v2, v14

    .line 613
    :goto_79
    if-eqz v11, :cond_7e

    sub-int v3, v6, v14

    goto :goto_80

    :cond_7e
    sub-int v3, v6, v13

    .line 615
    :goto_80
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getWidth()I

    move-result v4

    sub-int/2addr v4, v13

    sub-int/2addr v4, v14

    .line 616
    if-lez v4, :cond_17b

    if-gt v3, v2, :cond_8c

    goto/16 :goto_17b

    .line 617
    :cond_8c
    const v5, 0x3eb851ec    # 0.36f

    const v6, 0x3f666666    # 0.9f

    invoke-static {v8, v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->ramp(FFF)F

    move-result v5

    .line 618
    const/4 v6, 0x0

    cmpl-float v6, v5, v6

    if-nez v6, :cond_9c

    return-void

    .line 619
    :cond_9c
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v8

    .line 620
    invoke-virtual {v1, v2, v9, v3, v7}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 621
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->getAlpha()I

    move-result v7

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subPaint:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->getAlpha()I

    move-result v13

    .line 622
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelPaint:Landroid/text/TextPaint;

    int-to-float v14, v7

    mul-float/2addr v14, v5

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-virtual {v6, v14}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 623
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subPaint:Landroid/text/TextPaint;

    int-to-float v14, v13

    mul-float/2addr v14, v5

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 624
    iget v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->fitWidth:I

    if-eq v5, v4, :cond_e7

    .line 626
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->label:Ljava/lang/CharSequence;

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelPaint:Landroid/text/TextPaint;

    int-to-float v14, v4

    move/from16 v21, v9

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v5, v6, v14, v9}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v5

    iput-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelFit:Ljava/lang/CharSequence;

    .line 627
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sub:Ljava/lang/CharSequence;

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subPaint:Landroid/text/TextPaint;

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v5, v6, v14, v9}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v5

    iput-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subFit:Ljava/lang/CharSequence;

    .line 628
    iput v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->fitWidth:I

    goto :goto_e9

    .line 624
    :cond_e7
    move/from16 v21, v9

    .line 630
    :goto_e9
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelPaint:Landroid/text/TextPaint;

    if-eqz v11, :cond_f0

    sget-object v5, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    goto :goto_f2

    :cond_f0
    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_f2
    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 631
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subPaint:Landroid/text/TextPaint;

    if-eqz v11, :cond_fc

    sget-object v5, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    goto :goto_fe

    :cond_fc
    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_fe
    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 632
    if-eqz v11, :cond_105

    int-to-float v2, v3

    goto :goto_106

    :cond_105
    int-to-float v2, v2

    :goto_106
    move v4, v2

    .line 634
    move/from16 v16, v15

    iget-object v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->textCentres:[F

    .line 635
    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->textFit:F

    const/high16 v3, 0x41880000    # 17.0f

    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sp(F)F

    move-result v3

    mul-float v17, v2, v3

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelHeight:F

    .line 636
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sub:Ljava/lang/CharSequence;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_122

    const/high16 v3, 0x7fc00000    # Float.NaN

    goto :goto_129

    :cond_122
    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->textFit:F

    invoke-direct {v0, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sp(F)F

    move-result v5

    mul-float/2addr v3, v5

    :goto_129
    move/from16 v19, v3

    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subHeight:F

    .line 635
    move/from16 v18, v2

    move/from16 v20, v3

    invoke-static/range {v15 .. v20}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->textCentres([FFFFFF)V

    .line 638
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelFit:Ljava/lang/CharSequence;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelFit:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    aget v2, v15, v21

    iget v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelCentre:F

    sub-float v5, v2, v5

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelPaint:Landroid/text/TextPaint;

    const/4 v2, 0x0

    move-object v9, v0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    .line 639
    iget-object v0, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sub:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_16b

    .line 640
    iget-object v1, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subFit:Ljava/lang/CharSequence;

    iget-object v0, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subFit:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    aget v0, v15, v10

    iget v2, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subCentre:F

    sub-float v5, v0, v2

    iget-object v6, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subPaint:Landroid/text/TextPaint;

    const/4 v2, 0x0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    move-object v1, v0

    goto :goto_16d

    .line 639
    :cond_16b
    move-object/from16 v1, p1

    .line 642
    :goto_16d
    iget-object v0, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v7}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 643
    iget-object v0, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v13}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 644
    invoke-virtual {v1, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 645
    goto :goto_18c

    .line 616
    :cond_17b
    :goto_17b
    return-void

    .line 646
    :cond_17c
    move-object/from16 v1, p1

    move-object v9, v0

    int-to-float v0, v6

    div-float/2addr v0, v2

    int-to-float v3, v7

    div-float/2addr v3, v2

    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v5

    move v2, v0

    move-object v0, v9

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->drawIcon(Landroid/graphics/Canvas;FFII)V

    .line 648
    :goto_18c
    return-void
.end method

.method private drawCutEdge(Landroid/graphics/Canvas;Landroid/graphics/Path;)V
    .registers 6

    .line 190
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->current:[I

    const/4 v1, 0x4

    aget v0, v0, v1

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v0

    if-nez v0, :cond_c

    return-void

    .line 191
    :cond_c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->edgePaint:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->current:[I

    aget v1, v2, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 192
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->edgePaint:Landroid/graphics/Paint;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->strokePx()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 193
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->edgePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 194
    return-void
.end method

.method private drawIcon(Landroid/graphics/Canvas;FFII)V
    .registers 31

    .line 665
    move-object/from16 v0, p0

    move/from16 v9, p4

    move/from16 v10, p5

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->icon:Landroid/graphics/drawable/Drawable;

    .line 666
    const-string v1, ": "

    const-string v3, "icon disturbed "

    const-string v11, "ShoalQs"

    if-eqz v2, :cond_1d1

    .line 670
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->glyphBox(Landroid/graphics/drawable/Drawable;)[F

    move-result-object v12

    .line 671
    if-eqz v12, :cond_18

    iput-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->lastGlyphBox:[F

    .line 676
    :cond_18
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    if-lez v4, :cond_27

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->disturbed(Landroid/graphics/drawable/Drawable;)Ljava/lang/String;

    move-result-object v4

    goto :goto_28

    :cond_27
    const/4 v4, 0x0

    .line 677
    :goto_28
    const-string v13, " color=#"

    const-string v14, " room="

    const-string v15, " size="

    if-nez v4, :cond_dc

    .line 678
    if-nez v12, :cond_38

    instance-of v6, v2, Landroid/graphics/drawable/Animatable;

    if-nez v6, :cond_38

    const/4 v6, 0x1

    goto :goto_39

    :cond_38
    const/4 v6, 0x0

    .line 679
    :goto_39
    if-nez v6, :cond_56

    if-lez v9, :cond_56

    if-lez v10, :cond_56

    iget v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->contentColor:I

    ushr-int/lit8 v7, v7, 0x18

    if-eqz v7, :cond_56

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v7

    if-gtz v7, :cond_4c

    goto :goto_56

    :cond_4c
    move-object/from16 v19, v1

    move-object/from16 v16, v2

    move-object/from16 v18, v11

    move-object/from16 v17, v12

    goto/16 :goto_e4

    .line 680
    :cond_56
    :goto_56
    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->contentColor:I

    .line 681
    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    .line 682
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v8

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v5

    move-object/from16 v16, v2

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v2

    move-object/from16 v17, v12

    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->lastGlyphBox:[F

    .line 683
    invoke-static {v12}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v18, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v1

    const-string v1, "paints nothing: measuredEmpty="

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " drawable="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "x"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " alpha="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " lastBox="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_e4

    .line 677
    :cond_dc
    move-object/from16 v19, v1

    move-object/from16 v16, v2

    move-object/from16 v18, v11

    move-object/from16 v17, v12

    .line 686
    :goto_e4
    if-eqz v4, :cond_113

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->lastIconFault:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_113

    .line 687
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->diagnosticSpec()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v19

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v11, v18

    invoke-static {v11, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_115

    .line 686
    :cond_113
    move-object/from16 v11, v18

    .line 689
    :goto_115
    iput-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->lastIconFault:Ljava/lang/String;

    .line 690
    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v5, v1

    iget v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->density:F

    iget v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->contentColor:I

    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->lastGlyphBox:[F

    move-object/from16 v1, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v2, v16

    const/4 v12, 0x0

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->paint(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFFFI[F)V

    .line 691
    iget-boolean v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->iconLogPending:Z

    if-eqz v1, :cond_1ce

    .line 692
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->diagnosticSpec()Ljava/lang/String;

    move-result-object v1

    .line 693
    if-eqz v1, :cond_140

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_140

    iput-boolean v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->iconLogPending:Z

    .line 694
    :cond_140
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->isCustomSpec(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1cb

    .line 695
    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->contentColor:I

    .line 696
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->lastGlyphBox:[F

    .line 697
    invoke-static {v3}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v17 .. v17}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v5

    .line 698
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getHeight()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "custom icon drawn "

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, " at "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v8, p2

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v12, ","

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " box="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " measured="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " w="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " h="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 695
    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1d0

    .line 694
    :cond_1cb
    move/from16 v8, p2

    goto :goto_1d0

    .line 691
    :cond_1ce
    move/from16 v8, p2

    .line 702
    :goto_1d0
    goto :goto_22f

    .line 703
    :cond_1d1
    move/from16 v8, p2

    move/from16 v4, p3

    move-object/from16 v16, v2

    move-object v2, v1

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->label:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    if-eqz v5, :cond_1e7

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    iget v5, v5, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    goto :goto_1e8

    :cond_1e7
    const/4 v5, -0x1

    :goto_1e8
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "no icon: label="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " state="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 704
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->lastIconFault:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_22d

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->diagnosticSpec()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 705
    :cond_22d
    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->lastIconFault:Ljava/lang/String;

    .line 707
    :goto_22f
    if-nez v16, :cond_257

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->label:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_257

    .line 709
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelPaint:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 710
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->label:Ljava/lang/CharSequence;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelCentre:F

    sub-float v23, v4, v2

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelPaint:Landroid/text/TextPaint;

    const/16 v20, 0x0

    const/16 v21, 0x1

    move-object/from16 v18, p1

    move-object/from16 v24, v0

    move-object/from16 v19, v1

    move/from16 v22, v8

    invoke-virtual/range {v18 .. v24}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    .line 712
    :cond_257
    return-void
.end method

.method private drawRowOutline(Landroid/graphics/Canvas;IIFF)V
    .registers 23

    .line 162
    move-object/from16 v0, p0

    move/from16 v1, p5

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    const/4 v3, 0x1

    if-eqz v2, :cond_e

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    iget v2, v2, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    goto :goto_f

    :cond_e
    move v2, v3

    :goto_f
    invoke-direct {v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->strokeFor(IZ)I

    move-result v2

    .line 163
    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v4, v1, v3

    if-gez v4, :cond_66

    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->current:[I

    const/4 v5, 0x4

    aget v4, v4, v5

    if-ne v2, v4, :cond_21

    goto :goto_66

    .line 164
    :cond_21
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->strokePx()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v4, v5

    iget v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shape:I

    const/4 v7, 0x2

    const/4 v8, 0x0

    if-ne v6, v7, :cond_38

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->dp(F)F

    move-result v6

    mul-float/2addr v6, v1

    goto :goto_39

    :cond_38
    move v6, v8

    :goto_39
    add-float v10, v5, v6

    .line 165
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->edgePaint:Landroid/graphics/Paint;

    invoke-static {v8, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float/2addr v3, v1

    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->withAlpha(IF)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 166
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->edgePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 167
    move/from16 v1, p2

    int-to-float v1, v1

    sub-float v12, v1, v10

    move/from16 v1, p3

    int-to-float v1, v1

    sub-float v13, v1, v10

    sub-float v14, p4, v10

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->edgePaint:Landroid/graphics/Paint;

    move v11, v10

    move v15, v14

    move-object/from16 v9, p1

    move-object/from16 v16, v0

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 168
    return-void

    .line 163
    :cond_66
    :goto_66
    return-void
.end method

.method private dualTarget()Z
    .registers 2

    .line 814
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->hasDetails(Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v0

    return v0
.end method

.method private fillFor(IZ)I
    .registers 5

    .line 171
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 172
    const/4 v1, 0x2

    if-ne p1, v1, :cond_a

    iget p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveFill:I

    return p1

    .line 173
    :cond_a
    if-nez p1, :cond_14

    if-eqz p2, :cond_11

    iget p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->rowUnavailableFill:I

    goto :goto_13

    :cond_11
    iget p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileUnavailableFill:I

    :goto_13
    return p1

    .line 174
    :cond_14
    if-eqz p2, :cond_19

    iget p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->rowInactiveFill:I

    goto :goto_1b

    :cond_19
    iget p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileInactiveFill:I

    :goto_1b
    return p1
.end method

.method private static forceAnimationOnUi(Landroid/graphics/drawable/AnimatedVectorDrawable;)V
    .registers 6

    .line 770
    sget-boolean v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sForceOnUiLooked:Z

    const-string v1, "ShoalQs"

    const-string v2, "forceAnimationOnUI"

    const/4 v3, 0x0

    if-nez v0, :cond_1d

    .line 771
    const/4 v0, 0x1

    sput-boolean v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sForceOnUiLooked:Z

    .line 773
    :try_start_c
    const-class v0, Landroid/graphics/drawable/AnimatedVectorDrawable;

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sForceOnUi:Ljava/lang/reflect/Method;
    :try_end_16
    .catchall {:try_start_c .. :try_end_16} :catchall_17

    .line 776
    goto :goto_1d

    .line 774
    :catchall_17
    move-exception v0

    .line 775
    const-string v4, "no AnimatedVectorDrawable.forceAnimationOnUI"

    invoke-static {v1, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 778
    :cond_1d
    :goto_1d
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sForceOnUi:Ljava/lang/reflect/Method;

    if-nez v0, :cond_22

    return-void

    .line 780
    :cond_22
    :try_start_22
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sForceOnUi:Ljava/lang/reflect/Method;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_29
    .catchall {:try_start_22 .. :try_end_29} :catchall_2a

    .line 783
    goto :goto_2e

    .line 781
    :catchall_2a
    move-exception p0

    .line 782
    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 784
    :goto_2e
    return-void
.end method

.method private handlesMainClick()Z
    .registers 2

    .line 819
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    .line 820
    if-eqz v0, :cond_b

    iget v0, v0, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    if-eqz v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method private invalidateContent()V
    .registers 2

    .line 107
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedRenderer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedRenderer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->tileChanged()V

    goto :goto_11

    .line 108
    :cond_a
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->inSharedLayer:Z

    if-nez v0, :cond_11

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->invalidate()V

    .line 109
    :cond_11
    :goto_11
    return-void
.end method

.method private static isCustomSpec(Ljava/lang/String;)Z
    .registers 2

    .line 725
    if-eqz p0, :cond_1c

    const-string v0, "custom("

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const-string v0, "custom(com.samsung"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1c

    .line 726
    const-string v0, "custom(com.sec"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1c

    const/4 p0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 p0, 0x0

    .line 725
    :goto_1d
    return p0
.end method

.method private longClick()V
    .registers 6

    .line 901
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->downX:F

    .line 903
    const/4 v0, 0x2

    :try_start_5
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sendAccessibilityEvent(I)V

    .line 904
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->longClickAction()I

    move-result v1

    .line 905
    if-nez v1, :cond_f

    return-void

    .line 910
    :cond_f
    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_4b

    .line 911
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {v1, p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->open(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v1

    .line 915
    if-nez v1, :cond_24

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->show(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v1

    .line 916
    :cond_24
    if-nez v1, :cond_3b

    .line 918
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->stockLongClickAction()I

    move-result v2

    .line 919
    if-ne v2, v4, :cond_33

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {p0, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->openDetails(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Z)Z

    move-result v1

    goto :goto_3b

    .line 920
    :cond_33
    if-ne v2, v0, :cond_3b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->openSettings(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v1

    .line 922
    :cond_3b
    :goto_3b
    if-eqz v1, :cond_4a

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHaptics;->tileHaptics(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->longPressHaptic(Landroid/view/View;)V

    .line 923
    :cond_4a
    return-void

    .line 926
    :cond_4b
    if-ne v1, v4, :cond_54

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {p0, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->openDetails(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Z)Z

    move-result v0

    goto :goto_5a

    .line 927
    :cond_54
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->openSettings(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v0

    .line 928
    :goto_5a
    if-eqz v0, :cond_69

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHaptics;->tileHaptics(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_69

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->longPressHaptic(Landroid/view/View;)V
    :try_end_69
    .catchall {:try_start_5 .. :try_end_69} :catchall_6a

    .line 931
    :cond_69
    goto :goto_72

    .line 929
    :catchall_6a
    move-exception v0

    .line 930
    const-string v1, "ShoalQs"

    const-string v2, "long click failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 932
    :goto_72
    return-void
.end method

.method private longClickAction()I
    .registers 2

    .line 827
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->isFlashlight(Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x3

    return v0

    .line 829
    :cond_a
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->stockLongClickAction()I

    move-result v0

    return v0
.end method

.method private onIcon(F)Z
    .registers 6

    .line 852
    const/high16 v0, 0x42480000    # 50.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->dp(F)F

    move-result v0

    .line 853
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getLayoutDirection()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_19

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v0

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_1e

    goto :goto_1d

    :cond_19
    cmpg-float p1, p1, v0

    if-gtz p1, :cond_1e

    :goto_1d
    move v2, v3

    :cond_1e
    return v2
.end method

.method private restyle(Z)V
    .registers 10

    .line 443
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-eqz v0, :cond_5

    return-void

    .line 444
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    .line 445
    const/4 v1, 0x1

    if-eqz v0, :cond_d

    iget v2, v0, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    goto :goto_e

    :cond_d
    move v2, v1

    .line 449
    :goto_e
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 450
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->target:[I

    .line 451
    const/4 v5, 0x3

    const/4 v6, 0x2

    if-ne v2, v6, :cond_25

    .line 452
    iget v7, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveContent:I

    aput v7, v4, v1

    .line 453
    iget v7, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveLabel:I

    aput v7, v4, v6

    .line 454
    iget v6, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveSub:I

    aput v6, v4, v5

    goto :goto_40

    .line 455
    :cond_25
    if-nez v2, :cond_34

    .line 456
    iget v7, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileUnavailableContent:I

    aput v7, v4, v1

    .line 457
    iget v7, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileUnavailableLabel:I

    aput v7, v4, v6

    .line 458
    iget v6, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileUnavailableSub:I

    aput v6, v4, v5

    goto :goto_40

    .line 460
    :cond_34
    iget v7, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileInactiveContent:I

    aput v7, v4, v1

    .line 461
    iget v7, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileInactiveLabel:I

    aput v7, v4, v6

    .line 462
    iget v6, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileInactiveSub:I

    aput v6, v4, v5

    .line 464
    :goto_40
    iget-boolean v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->onShade:Z

    invoke-direct {p0, v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->fillFor(IZ)I

    move-result v5

    const/4 v6, 0x0

    aput v5, v4, v6

    .line 465
    iget-boolean v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->onShade:Z

    invoke-direct {p0, v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->strokeFor(IZ)I

    move-result v2

    const/4 v5, 0x4

    aput v2, v4, v5

    .line 466
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->ripple:Landroid/graphics/drawable/RippleDrawable;

    iget v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileRipple:I

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/RippleDrawable;->setColor(Landroid/content/res/ColorStateList;)V

    .line 467
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->animateTo(Z)V

    .line 470
    const/4 p1, 0x0

    if-eqz v0, :cond_66

    iget-object v2, v0, Lcom/android/systemui/plugins/qs/QSTile$State;->label:Ljava/lang/CharSequence;

    goto :goto_67

    :cond_66
    move-object v2, p1

    .line 471
    :goto_67
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7c

    if-nez v0, :cond_73

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->replacing:Z

    if-nez v3, :cond_7c

    .line 473
    :cond_73
    :try_start_73
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v2}, Lcom/android/systemui/plugins/qs/QSTile;->getTileLabel()Ljava/lang/CharSequence;

    move-result-object v2
    :try_end_79
    .catchall {:try_start_73 .. :try_end_79} :catchall_7a

    .line 476
    goto :goto_7c

    .line 474
    :catchall_7a
    move-exception v2

    .line 475
    move-object v2, p1

    .line 478
    :cond_7c
    :goto_7c
    const-string v3, ""

    if-eqz v2, :cond_85

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->oneLine(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    goto :goto_86

    :cond_85
    move-object v2, v3

    :goto_86
    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->label:Ljava/lang/CharSequence;

    .line 479
    if-eqz v0, :cond_94

    iget-object v2, v0, Lcom/android/systemui/plugins/qs/QSTile$State;->secondaryLabel:Ljava/lang/CharSequence;

    if-eqz v2, :cond_94

    iget-object v2, v0, Lcom/android/systemui/plugins/qs/QSTile$State;->secondaryLabel:Ljava/lang/CharSequence;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->oneLine(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    :cond_94
    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sub:Ljava/lang/CharSequence;

    .line 480
    const/4 v2, -0x1

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->fitWidth:I

    .line 484
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->longClickAction()I

    move-result v2

    if-eqz v2, :cond_a0

    goto :goto_a1

    :cond_a0
    move v1, v6

    :goto_a1
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setLongClickable(Z)V

    .line 486
    if-eqz v0, :cond_b1

    iget-object v1, v0, Lcom/android/systemui/plugins/qs/QSTile$State;->contentDescription:Ljava/lang/CharSequence;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b1

    iget-object v1, v0, Lcom/android/systemui/plugins/qs/QSTile$State;->contentDescription:Ljava/lang/CharSequence;

    goto :goto_b3

    :cond_b1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->label:Ljava/lang/CharSequence;

    .line 487
    :goto_b3
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 488
    if-eqz v0, :cond_bb

    iget-object v0, v0, Lcom/android/systemui/plugins/qs/QSTile$State;->stateDescription:Ljava/lang/CharSequence;

    goto :goto_bc

    :cond_bb
    move-object v0, p1

    .line 489
    :goto_bc
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c4

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sub:Ljava/lang/CharSequence;

    .line 490
    :cond_c4
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_cb

    goto :goto_cc

    :cond_cb
    move-object p1, v0

    :goto_cc
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 491
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->invalidateContent()V

    .line 492
    return-void
.end method

.method private static same(FF)Z
    .registers 3

    .line 293
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p0

    goto :goto_12

    :cond_b
    cmpl-float p0, p0, p1

    if-nez p0, :cond_11

    const/4 p0, 0x1

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :goto_12
    return p0
.end method

.method private scoopedWide()Z
    .registers 2

    .line 185
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shape:I

    if-nez v0, :cond_16

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopAboveY:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_14

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopBelowY:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return v0
.end method

.method private setColors([I)V
    .registers 6

    .line 526
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->current:[I

    const/4 v1, 0x0

    if-eq p1, v0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->current:[I

    const/4 v2, 0x5

    invoke-static {p1, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 527
    :cond_b
    aget v0, p1, v1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->fillColor:I

    .line 528
    const/4 v0, 0x1

    aget v0, p1, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->contentColor:I

    .line 529
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->bg:Landroid/graphics/drawable/GradientDrawable;

    aget v2, p1, v1

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 530
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedBackground:Landroid/graphics/drawable/GradientDrawable;

    aget v2, p1, v1

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 532
    const/4 v0, 0x4

    aget v2, p1, v0

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v2

    if-nez v2, :cond_2c

    goto :goto_30

    :cond_2c
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->strokePx()I

    move-result v1

    .line 533
    :goto_30
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedBackground:Landroid/graphics/drawable/GradientDrawable;

    aget v3, p1, v0

    invoke-virtual {v2, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 534
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->bg:Landroid/graphics/drawable/GradientDrawable;

    aget v0, p1, v0

    invoke-virtual {v2, v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 535
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelPaint:Landroid/text/TextPaint;

    const/4 v1, 0x2

    aget v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    .line 536
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subPaint:Landroid/text/TextPaint;

    const/4 v1, 0x3

    aget p1, p1, v1

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 538
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->invalidateContent()V

    .line 539
    return-void
.end method

.method private setIcon(Landroid/graphics/drawable/Drawable;)V
    .registers 4

    .line 730
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->icon:Landroid/graphics/drawable/Drawable;

    if-ne v0, p1, :cond_5

    return-void

    .line 731
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1e

    .line 732
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->icon:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 733
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->icon:Landroid/graphics/drawable/Drawable;

    instance-of v0, v0, Landroid/graphics/drawable/Animatable;

    if-eqz v0, :cond_1e

    .line 735
    :try_start_15
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->icon:Landroid/graphics/drawable/Drawable;

    check-cast v0, Landroid/graphics/drawable/Animatable;

    invoke-interface {v0}, Landroid/graphics/drawable/Animatable;->stop()V
    :try_end_1c
    .catchall {:try_start_15 .. :try_end_1c} :catchall_1d

    .line 737
    goto :goto_1e

    .line 736
    :catchall_1d
    move-exception v0

    .line 740
    :cond_1e
    :goto_1e
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->icon:Landroid/graphics/drawable/Drawable;

    .line 741
    if-eqz p1, :cond_25

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 742
    :cond_25
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->invalidateContent()V

    .line 743
    return-void
.end method

.method private sp(F)F
    .registers 4

    .line 270
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method private startIcon(Landroid/graphics/drawable/Drawable;Z)V
    .registers 4

    .line 750
    instance-of v0, p1, Landroid/graphics/drawable/Animatable;

    if-nez v0, :cond_5

    return-void

    .line 752
    :cond_5
    :try_start_5
    instance-of v0, p1, Lcom/airbnb/lottie/LottieDrawable;

    if-eqz v0, :cond_19

    .line 753
    if-eqz p2, :cond_11

    check-cast p1, Lcom/airbnb/lottie/LottieDrawable;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieDrawable;->start()V

    goto :goto_18

    .line 754
    :cond_11
    check-cast p1, Lcom/airbnb/lottie/LottieDrawable;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Lcom/airbnb/lottie/LottieDrawable;->setProgress(F)V

    .line 755
    :goto_18
    return-void

    .line 757
    :cond_19
    instance-of v0, p1, Landroid/graphics/drawable/AnimatedVectorDrawable;

    if-eqz v0, :cond_23

    move-object v0, p1

    check-cast v0, Landroid/graphics/drawable/AnimatedVectorDrawable;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->forceAnimationOnUi(Landroid/graphics/drawable/AnimatedVectorDrawable;)V

    .line 758
    :cond_23
    move-object v0, p1

    check-cast v0, Landroid/graphics/drawable/Animatable;

    invoke-interface {v0}, Landroid/graphics/drawable/Animatable;->start()V

    .line 759
    if-nez p2, :cond_30

    check-cast p1, Landroid/graphics/drawable/Animatable;

    invoke-interface {p1}, Landroid/graphics/drawable/Animatable;->stop()V
    :try_end_30
    .catchall {:try_start_5 .. :try_end_30} :catchall_31

    .line 762
    :cond_30
    goto :goto_39

    .line 760
    :catchall_31
    move-exception p1

    .line 761
    const-string p2, "ShoalQs"

    const-string v0, "icon animation"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 763
    :goto_39
    return-void
.end method

.method private stockLongClickAction()I
    .registers 5

    .line 833
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    .line 834
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_d

    iget-boolean v0, v0, Lcom/android/systemui/plugins/qs/QSTile$State;->handlesLongClick:Z

    if-eqz v0, :cond_b

    goto :goto_d

    :cond_b
    move v0, v1

    goto :goto_e

    :cond_d
    :goto_d
    move v0, v2

    .line 835
    :goto_e
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->dualTarget()Z

    move-result v3

    if-eqz v3, :cond_1b

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->handlesMainClick()Z

    move-result v3

    if-eqz v3, :cond_1b

    return v2

    .line 836
    :cond_1b
    if-eqz v0, :cond_1e

    const/4 v1, 0x2

    :cond_1e
    return v1
.end method

.method private string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 6

    .line 991
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 992
    if-eqz p1, :cond_1d

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1e

    return-object p1

    .line 994
    :cond_1d
    goto :goto_1f

    .line 993
    :catchall_1e
    move-exception p1

    .line 995
    :goto_1f
    return-object p2
.end method

.method private strokeFor(IZ)I
    .registers 5

    .line 178
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 179
    const/4 v1, 0x2

    if-ne p1, v1, :cond_f

    if-eqz p2, :cond_c

    iget p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->rowActiveStroke:I

    goto :goto_e

    :cond_c
    iget p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveStroke:I

    :goto_e
    return p1

    .line 180
    :cond_f
    if-nez p1, :cond_19

    if-eqz p2, :cond_16

    iget p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->rowUnavailableStroke:I

    goto :goto_18

    :cond_16
    iget p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileUnavailableStroke:I

    :goto_18
    return p1

    .line 181
    :cond_19
    if-eqz p2, :cond_1e

    iget p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->rowInactiveStroke:I

    goto :goto_20

    :cond_1e
    iget p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileInactiveStroke:I

    :goto_20
    return p1
.end method

.method private strokePx()I
    .registers 3

    .line 197
    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->dp(F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private static textFace(I)Landroid/graphics/Typeface;
    .registers 4

    .line 256
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sTextFamily:Landroid/graphics/Typeface;

    const/4 v1, 0x0

    if-nez v0, :cond_1c

    .line 257
    const/4 v0, 0x0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    .line 258
    const-string v2, "instrument-sans"

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    .line 259
    if-eqz v2, :cond_18

    if-eq v2, v0, :cond_18

    goto :goto_1a

    :cond_18
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_1a
    sput-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sTextFamily:Landroid/graphics/Typeface;

    .line 261
    :cond_1c
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sTextFamily:Landroid/graphics/Typeface;

    invoke-static {v0, p0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method static textFits(Landroid/content/Context;I)Z
    .registers 5

    .line 242
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 243
    const/high16 v0, 0x41880000    # 17.0f

    const/4 v1, 0x2

    invoke-static {v1, v0, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    .line 244
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v1, v2, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    add-float/2addr v0, v1

    .line 246
    int-to-float p1, p1

    const/high16 v1, 0x41200000    # 10.0f

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, v1

    sub-float/2addr p1, p0

    cmpg-float p0, v0, p1

    if-gtz p0, :cond_23

    const/4 p0, 0x1

    goto :goto_24

    :cond_23
    const/4 p0, 0x0

    :goto_24
    return p0
.end method


# virtual methods
.method apply(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    .registers 13

    .line 373
    const-string v0, "ShoalQs"

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-nez v1, :cond_1f7

    if-nez p1, :cond_a

    goto/16 :goto_1f7

    .line 375
    :cond_a
    iget-wide v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tapAt:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const/4 v2, 0x1

    if-ltz v1, :cond_4e

    .line 376
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tapWasActive:Z

    iget v3, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tapAt:J

    sub-long/2addr v4, v6

    invoke-static {v1, v3, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSteps;->toggleHaptic(ZIJ)I

    move-result v1

    .line 377
    if-nez v1, :cond_32

    iget v3, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    if-eqz v4, :cond_2f

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    iget v4, v4, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    goto :goto_30

    :cond_2f
    const/4 v4, -0x1

    :goto_30
    if-eq v3, v4, :cond_36

    :cond_32
    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tapAt:J

    .line 378
    :cond_36
    if-eqz v1, :cond_4e

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHaptics;->tileHaptics(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_4e

    .line 380
    if-ne v1, v2, :cond_47

    const/16 v1, 0x15

    goto :goto_49

    .line 381
    :cond_47
    const/16 v1, 0x16

    .line 380
    :goto_49
    :try_start_49
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->performHapticFeedback(I)Z
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_4d

    .line 383
    goto :goto_4e

    .line 382
    :catchall_4d
    move-exception v1

    .line 387
    :cond_4e
    :goto_4e
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shownState:Z

    const/4 v3, 0x0

    if-eqz v1, :cond_61

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_61

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->isShown()Z

    move-result v1

    if-eqz v1, :cond_61

    move v1, v2

    goto :goto_62

    :cond_61
    move v1, v3

    .line 388
    :goto_62
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    .line 389
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shownState:Z

    .line 390
    nop

    .line 392
    const/4 v4, 0x0

    :try_start_68
    iget-object v5, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->iconSupplier:Ljava/util/function/Supplier;

    if-eqz v5, :cond_75

    iget-object v5, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->iconSupplier:Ljava/util/function/Supplier;

    invoke-interface {v5}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/plugins/qs/QSTile$Icon;
    :try_end_74
    .catchall {:try_start_68 .. :try_end_74} :catchall_77

    goto :goto_76

    :cond_75
    move-object v5, v4

    .line 395
    :goto_76
    goto :goto_7e

    .line 393
    :catchall_77
    move-exception v5

    .line 394
    const-string v6, "icon supplier failed"

    invoke-static {v0, v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v5, v4

    .line 396
    :goto_7e
    if-nez v5, :cond_82

    iget-object v5, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->icon:Lcom/android/systemui/plugins/qs/QSTile$Icon;

    .line 397
    :cond_82
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v6}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->is(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b5

    .line 398
    iget p1, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_94

    goto :goto_95

    :cond_94
    move v2, v3

    :goto_95
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 399
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_a5

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->iconKey:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b3

    .line 400
    :cond_a5
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-direct {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;-><init>(Z)V

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    .line 401
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->iconKey:Ljava/lang/Object;

    .line 403
    :cond_b3
    goto/16 :goto_1f3

    :cond_b5
    const-string v6, "custom icon "

    if-nez v5, :cond_100

    .line 404
    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    .line 405
    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->iconKey:Ljava/lang/Object;

    .line 406
    iget-boolean v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->nullIconLogged:Z

    if-eqz v5, :cond_c3

    goto :goto_c7

    :cond_c3
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->diagnosticSpec()Ljava/lang/String;

    move-result-object v4

    .line 407
    :goto_c7
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->isCustomSpec(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_10d

    .line 408
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->nullIconLogged:Z

    .line 409
    iget-object v5, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->iconSupplier:Ljava/util/function/Supplier;

    if-eqz v5, :cond_d4

    goto :goto_d5

    :cond_d4
    move v2, v3

    :goto_d5
    iget p1, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " none: supplier="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " state.icon=null state="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_10d

    .line 412
    :cond_100
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v7, :cond_10f

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->iconKey:Ljava/lang/Object;

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_10d

    goto :goto_10f

    :cond_10d
    :goto_10d
    goto/16 :goto_1f3

    .line 413
    :cond_10f
    :goto_10f
    nop

    .line 415
    :try_start_110
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/android/systemui/plugins/qs/QSTile$Icon;->getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->own(Landroid/graphics/drawable/Drawable;Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v7
    :try_end_120
    .catchall {:try_start_110 .. :try_end_120} :catchall_121

    .line 418
    goto :goto_128

    .line 416
    :catchall_121
    move-exception v7

    .line 417
    const-string v8, "icon load failed"

    invoke-static {v0, v8, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v7, v4

    .line 419
    :goto_128
    if-eqz v7, :cond_12e

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    :cond_12e
    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    .line 420
    iput-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->iconKey:Ljava/lang/Object;

    .line 422
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->diagnosticSpec()Ljava/lang/String;

    move-result-object v4

    .line 423
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->isCustomSpec(Ljava/lang/String;)Z

    move-result v8

    .line 425
    if-nez v8, :cond_147

    if-eqz v4, :cond_147

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_146

    goto :goto_147

    :cond_146
    move v2, v3

    :cond_147
    :goto_147
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->iconLogPending:Z

    .line 426
    if-eqz v8, :cond_1ea

    .line 427
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    .line 428
    if-eqz v7, :cond_1a4

    .line 429
    nop

    .line 428
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    .line 429
    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v8

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v9

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v10, " "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "x"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " alpha="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " visible="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1a6

    :cond_1a4
    const-string v3, "null"

    :goto_1a6
    iget v5, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    iget-object p1, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->label:Ljava/lang/CharSequence;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " key="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " drawable="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " state="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " label="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 427
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    :cond_1ea
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_1f3

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->icon:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->startIcon(Landroid/graphics/drawable/Drawable;Z)V

    .line 434
    :cond_1f3
    :goto_1f3
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->restyle(Z)V

    .line 435
    return-void

    .line 373
    :cond_1f7
    :goto_1f7
    return-void
.end method

.method canReplace()Z
    .registers 4

    .line 331
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    instance-of v0, v0, Lcom/android/systemui/qs/external/CustomTile;

    const/4 v1, 0x1

    if-eqz v0, :cond_16

    .line 332
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    check-cast v0, Lcom/android/systemui/qs/external/CustomTile;

    invoke-virtual {v0}, Lcom/android/systemui/qs/external/CustomTile;->getUser()I

    move-result v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    if-ne v0, v2, :cond_31

    return v1

    .line 333
    :cond_16
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->owner:I

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    if-eq v0, v2, :cond_32

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    instance-of v0, v0, Lcom/android/systemui/qs/tileimpl/QSTileImpl;

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    .line 334
    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/QSTile;->getCurrentTileUser()I

    move-result v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_33

    if-ne v0, v2, :cond_31

    goto :goto_32

    .line 338
    :cond_31
    goto :goto_34

    .line 335
    :cond_32
    :goto_32
    return v1

    .line 337
    :catchall_33
    move-exception v0

    .line 339
    :goto_34
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 340
    const/4 v0, 0x0

    return v0
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 9

    .line 569
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->inSharedLayer:Z

    if-eqz v0, :cond_5

    return-void

    .line 570
    :cond_5
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getHeight()I

    move-result v1

    .line 571
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shape:I

    const/4 v3, 0x0

    if-nez v2, :cond_24

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopAboveY:F

    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_22

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopBelowY:F

    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_24

    :cond_22
    const/4 v2, 0x1

    goto :goto_25

    :cond_24
    move v2, v3

    .line 572
    :goto_25
    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shape:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_30

    if-nez v2, :cond_30

    .line 573
    invoke-super {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 574
    return-void

    .line 576
    :cond_30
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->clipDirty:Z

    if-eqz v2, :cond_89

    .line 577
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 578
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shape:I

    if-ne v2, v5, :cond_5d

    .line 579
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->dp(F)F

    move-result v6

    sub-float/2addr v2, v6

    const/4 v6, 0x0

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 580
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->clip:Landroid/graphics/Path;

    int-to-float v0, v0

    div-float/2addr v0, v4

    int-to-float v1, v1

    div-float/2addr v1, v4

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v0, v1, v2, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 581
    goto :goto_87

    .line 582
    :cond_5d
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopAboveY:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_72

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->clip:Landroid/graphics/Path;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopX:F

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopAboveY:F

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopRadius:F

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v4, v6}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 583
    :cond_72
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopBelowY:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_87

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->clip:Landroid/graphics/Path;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopX:F

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopBelowY:F

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopRadius:F

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v4, v6}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 585
    :cond_87
    :goto_87
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->clipDirty:Z

    .line 587
    :cond_89
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 588
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shape:I

    if-ne v1, v5, :cond_97

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    goto :goto_9c

    :cond_97
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 589
    :goto_9c
    invoke-super {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 590
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->clip:Landroid/graphics/Path;

    invoke-direct {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->drawCutEdge(Landroid/graphics/Canvas;Landroid/graphics/Path;)V

    .line 591
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 592
    return-void
.end method

.method drawShared(Landroid/graphics/Canvas;FFF)V
    .registers 23

    .line 121
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p4

    invoke-static/range {p2 .. p2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 123
    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shape:I

    const/4 v6, 0x0

    const/high16 v7, 0x40000000    # 2.0f

    const/4 v8, 0x2

    if-ne v4, v8, :cond_3e

    .line 124
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v7

    const/high16 v9, 0x40400000    # 3.0f

    invoke-direct {v0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->dp(F)F

    move-result v9

    mul-float/2addr v9, v5

    sub-float/2addr v4, v9

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 125
    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedClip:Landroid/graphics/Path;

    invoke-virtual {v9}, Landroid/graphics/Path;->reset()V

    .line 126
    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedClip:Landroid/graphics/Path;

    int-to-float v10, v2

    div-float/2addr v10, v7

    int-to-float v11, v3

    div-float/2addr v11, v7

    sget-object v12, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v9, v10, v11, v4, v12}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 127
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedClip:Landroid/graphics/Path;

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    goto :goto_9f

    .line 128
    :cond_3e
    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shape:I

    if-nez v4, :cond_9f

    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopAboveY:F

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-eqz v4, :cond_52

    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopBelowY:F

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-nez v4, :cond_9f

    .line 129
    :cond_52
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedClip:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 130
    int-to-float v4, v2

    iget v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopX:F

    mul-float/2addr v4, v9

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getWidth()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v4, v9

    .line 131
    iget v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopAboveY:F

    invoke-static {v9}, Ljava/lang/Float;->isNaN(F)Z

    move-result v9

    if-nez v9, :cond_7d

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedClip:Landroid/graphics/Path;

    int-to-float v10, v3

    iget v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopAboveY:F

    mul-float/2addr v10, v11

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getHeight()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v10, v11

    iget v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopRadius:F

    mul-float/2addr v11, v5

    sget-object v12, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v9, v4, v10, v11, v12}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 132
    :cond_7d
    iget v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopBelowY:F

    invoke-static {v9}, Ljava/lang/Float;->isNaN(F)Z

    move-result v9

    if-nez v9, :cond_99

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedClip:Landroid/graphics/Path;

    int-to-float v10, v3

    iget v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopBelowY:F

    mul-float/2addr v10, v11

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getHeight()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v10, v11

    iget v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopRadius:F

    mul-float/2addr v11, v5

    sget-object v12, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v9, v4, v10, v11, v12}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 133
    :cond_99
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedClip:Landroid/graphics/Path;

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    goto :goto_a0

    .line 128
    :cond_9f
    :goto_9f
    nop

    .line 135
    :goto_a0
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedBackground:Landroid/graphics/drawable/GradientDrawable;

    const/4 v9, 0x0

    invoke-virtual {v4, v9, v9, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 136
    iget-boolean v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->wide:Z

    if-eqz v4, :cond_b7

    int-to-float v4, v3

    div-float/2addr v4, v7

    const/high16 v7, 0x41b00000    # 22.0f

    invoke-direct {v0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->dp(F)F

    move-result v7

    invoke-static {v4, v7, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->lerp(FFF)F

    move-result v4

    goto :goto_b9

    :cond_b7
    int-to-float v4, v3

    div-float/2addr v4, v7

    :goto_b9
    move v15, v4

    .line 137
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedBackground:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v15}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 138
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    const/4 v7, 0x1

    if-eqz v4, :cond_c9

    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    iget v4, v4, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    goto :goto_ca

    :cond_c9
    move v4, v7

    .line 139
    :goto_ca
    invoke-direct {v0, v4, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->fillFor(IZ)I

    move-result v7

    .line 140
    invoke-direct {v0, v4, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->fillFor(IZ)I

    move-result v4

    if-eq v7, v4, :cond_eb

    .line 141
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedBackground:Landroid/graphics/drawable/GradientDrawable;

    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->current:[I

    aget v10, v10, v9

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v5}, Ljava/lang/Math;->min(FF)F

    move-result v11

    invoke-static {v6, v11}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-static {v7, v10, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->blendARGB(IIF)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 143
    :cond_eb
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedBackground:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 144
    invoke-virtual {v1, v9, v9, v2, v3}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 145
    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shape:I

    if-ne v4, v8, :cond_fd

    .line 146
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedClip:Landroid/graphics/Path;

    invoke-direct {v0, v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->drawCutEdge(Landroid/graphics/Canvas;Landroid/graphics/Path;)V

    goto :goto_131

    .line 147
    :cond_fd
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopedWide()Z

    move-result v4

    if-eqz v4, :cond_131

    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->current:[I

    const/4 v6, 0x4

    aget v4, v4, v6

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v4

    if-eqz v4, :cond_131

    .line 149
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedOutline:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 150
    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedOutline:Landroid/graphics/Path;

    int-to-float v13, v2

    int-to-float v14, v3

    sget-object v17, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v11, 0x0

    const/4 v12, 0x0

    move/from16 v16, v15

    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 151
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 152
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedOutline:Landroid/graphics/Path;

    invoke-virtual {v1, v6}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 153
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedClip:Landroid/graphics/Path;

    invoke-direct {v0, v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->drawCutEdge(Landroid/graphics/Canvas;Landroid/graphics/Path;)V

    .line 154
    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 156
    :cond_131
    :goto_131
    move v4, v15

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->drawRowOutline(Landroid/graphics/Canvas;IIFF)V

    .line 157
    invoke-direct {v0, v1, v2, v3, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->drawContent(Landroid/graphics/Canvas;IIF)V

    .line 158
    return-void
.end method

.method protected drawableStateChanged()V
    .registers 1

    .line 788
    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    .line 789
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->invalidate()V

    .line 790
    return-void
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 3

    .line 554
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->wide:Z

    if-nez v0, :cond_d

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->dualTarget()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "android.widget.Switch"

    return-object v0

    .line 555
    :cond_d
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    .line 556
    if-eqz v0, :cond_18

    iget-object v1, v0, Lcom/android/systemui/plugins/qs/QSTile$State;->expandedAccessibilityClassName:Ljava/lang/String;

    if-eqz v1, :cond_18

    .line 557
    iget-object v0, v0, Lcom/android/systemui/plugins/qs/QSTile$State;->expandedAccessibilityClassName:Ljava/lang/String;

    goto :goto_1a

    :cond_18
    const-string v0, "android.widget.Button"

    .line 556
    :goto_1a
    return-object v0
.end method

.method initialState()Lcom/android/systemui/plugins/qs/QSTile$State;
    .registers 2

    .line 345
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->restyle()V

    .line 346
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->replacing:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/QSTile;->getState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v0

    return-object v0

    .line 348
    :cond_e
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/QSTile;->refreshState()V

    .line 349
    const/4 v0, 0x0

    return-object v0
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    .line 112
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->icon:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_c

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->inSharedLayer:Z

    if-eqz v0, :cond_c

    .line 113
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->invalidateContent()V

    goto :goto_f

    .line 115
    :cond_c
    invoke-super {p0, p1}, Landroid/view/View;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 117
    :goto_f
    return-void
.end method

.method synthetic lambda$animateTo$0$com-android-systemui-samsung-quicksetting-shoal-ShoalTileView(Landroid/animation/ValueAnimator;)V
    .registers 6

    .line 517
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 518
    const/4 v0, 0x0

    :goto_b
    const/4 v1, 0x5

    if-ge v0, v1, :cond_21

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->mixed:[I

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->fromColors:[I

    aget v2, v2, v0

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->toColors:[I

    aget v3, v3, v0

    invoke-static {v2, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->lerp(IIF)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 519
    :cond_21
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->mixed:[I

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setColors([I)V

    .line 520
    return-void
.end method

.method synthetic lambda$onStateChanged$0$com-android-systemui-samsung-quicksetting-shoal-ShoalTileView(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    .registers 2

    .line 364
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->apply(Lcom/android/systemui/plugins/qs/QSTile$State;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 543
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 544
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 545
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->toColors:[I

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setColors([I)V

    .line 547
    :cond_16
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 548
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 5

    .line 596
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getHeight()I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->drawContent(Landroid/graphics/Canvas;IIF)V

    .line 597
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 10

    .line 938
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 939
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-eqz v0, :cond_8

    return-void

    .line 941
    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    .line 942
    const/4 v1, 0x1

    if-eqz v0, :cond_10

    iget v2, v0, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    goto :goto_11

    :cond_10
    move v2, v1

    .line 944
    :goto_11
    const/4 v3, 0x0

    if-eqz v0, :cond_17

    iget-object v4, v0, Lcom/android/systemui/plugins/qs/QSTile$State;->stateDescription:Ljava/lang/CharSequence;

    goto :goto_18

    :cond_17
    move-object v4, v3

    .line 945
    :goto_18
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x2

    if-eqz v5, :cond_52

    .line 946
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {v4, v5, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->stateText(Landroid/content/Context;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/plugins/qs/QSTile$State;)Ljava/lang/CharSequence;

    move-result-object v4

    .line 947
    if-eqz v0, :cond_2e

    iget-object v3, v0, Lcom/android/systemui/plugins/qs/QSTile$State;->secondaryLabel:Ljava/lang/CharSequence;

    .line 948
    :cond_2e
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_36

    move-object v4, v3

    goto :goto_52

    .line 949
    :cond_36
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_52

    invoke-static {v4, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_43

    goto :goto_52

    .line 950
    :cond_43
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/CharSequence;

    aput-object v4, v0, v6

    const-string v4, ", "

    aput-object v4, v0, v1

    aput-object v3, v0, v7

    invoke-static {v0}, Landroid/text/TextUtils;->concat([Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    .line 952
    :cond_52
    :goto_52
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5b

    invoke-virtual {p1, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 953
    :cond_5b
    const-string v0, "android.widget.Switch"

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getAccessibilityClassName()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_77

    if-eqz v2, :cond_77

    .line 955
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCheckable(Z)V

    .line 956
    if-ne v2, v7, :cond_73

    goto :goto_74

    :cond_73
    move v1, v6

    :goto_74
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    .line 958
    :cond_77
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->hasDetails(Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v0

    .line 959
    new-instance v1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 961
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->wide:Z
    :try_end_81
    .catchall {:try_start_8 .. :try_end_81} :catchall_b4

    const-string v3, "Open more details"

    const-string v4, "accessibility_long_click_tile_details"

    if-nez v2, :cond_8e

    if-eqz v0, :cond_8e

    .line 962
    :try_start_89
    invoke-direct {p0, v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    goto :goto_96

    .line 963
    :cond_8e
    const-string v2, "accessibility_long_click_tile"

    const-string v5, "Open settings"

    invoke-direct {p0, v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    :goto_96
    const/16 v5, 0x20

    invoke-direct {v1, v5, v2}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 959
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 964
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->wide:Z

    if-eqz v1, :cond_b3

    if-eqz v0, :cond_b3

    .line 965
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 966
    invoke-direct {p0, v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->string(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    const v2, 0x7e5a0001

    invoke-direct {v0, v2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 965
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V
    :try_end_b3
    .catchall {:try_start_89 .. :try_end_b3} :catchall_b4

    .line 970
    :cond_b3
    goto :goto_bc

    .line 968
    :catchall_b4
    move-exception p1

    .line 969
    const-string v0, "ShoalQs"

    const-string v1, "accessibility info"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 971
    :goto_bc
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 304
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 305
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->clipDirty:Z

    .line 306
    return-void
.end method

.method public onStateChanged(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    .registers 4

    .line 355
    if-nez p1, :cond_3

    return-void

    .line 358
    :cond_3
    :try_start_3
    invoke-virtual {p1}, Lcom/android/systemui/plugins/qs/QSTile$State;->copy()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_16

    .line 362
    nop

    .line 363
    if-nez p1, :cond_b

    return-void

    .line 364
    :cond_b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;Lcom/android/systemui/plugins/qs/QSTile$State;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 365
    return-void

    .line 359
    :catchall_16
    move-exception p1

    .line 360
    const-string v0, "ShoalQs"

    const-string v1, "state copy failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 361
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 844
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 845
    if-nez v0, :cond_c

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->downX:F

    .line 846
    :cond_c
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    .line 847
    const/4 v1, 0x3

    if-ne v0, v1, :cond_17

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->downX:F

    .line 848
    :cond_17
    return p1
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 5

    .line 975
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 976
    :cond_6
    const v0, 0x7e5a0001

    if-ne p1, v0, :cond_2b

    .line 979
    :try_start_b
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->wide:Z

    if-eqz p1, :cond_21

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->hasDetails(Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result p1

    if-eqz p1, :cond_21

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->openDetails(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Z)Z

    move-result p1
    :try_end_1e
    .catchall {:try_start_b .. :try_end_1e} :catchall_22

    if-eqz p1, :cond_21

    move v1, p2

    :cond_21
    return v1

    .line 980
    :catchall_22
    move-exception p1

    .line 981
    const-string p2, "ShoalQs"

    const-string v0, "accessibility details"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 982
    return v1

    .line 985
    :cond_2b
    invoke-super {p0, p1, p2}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method

.method public performClick()Z
    .registers 6

    .line 859
    const-string v0, "ShoalQs"

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_8

    return v2

    .line 860
    :cond_8
    nop

    .line 861
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->downX:F

    .line 863
    :try_start_d
    invoke-super {p0}, Landroid/view/View;->performClick()Z
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_11

    .line 867
    goto :goto_17

    .line 865
    :catchall_11
    move-exception v1

    .line 866
    const-string v3, "click feedback"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 869
    :goto_17
    const/4 v1, 0x1

    :try_start_18
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->handlesMainClick()Z

    move-result v3

    if-nez v3, :cond_3f

    .line 870
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->diagnosticSpec()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tap on unavailable "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": ignored"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_60

    .line 876
    :cond_3f
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    if-eqz v3, :cond_4b

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    iget v3, v3, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_4b

    move v2, v1

    :cond_4b
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tapWasActive:Z

    .line 877
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tapAt:J

    .line 878
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->cycleTap(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v2

    if-nez v2, :cond_60

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->click(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V
    :try_end_60
    .catchall {:try_start_18 .. :try_end_60} :catchall_61

    .line 882
    :cond_60
    :goto_60
    goto :goto_67

    .line 880
    :catchall_61
    move-exception v2

    .line 881
    const-string v3, "click failed"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 883
    :goto_67
    return v1
.end method

.method public performLongClick()Z
    .registers 2

    .line 888
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    return v0

    .line 889
    :cond_6
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->longClick()V

    .line 890
    const/4 v0, 0x1

    return v0
.end method

.method public performLongClick(FF)Z
    .registers 3

    .line 895
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-eqz p1, :cond_6

    const/4 p1, 0x0

    return p1

    .line 896
    :cond_6
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->longClick()V

    .line 897
    const/4 p1, 0x1

    return p1
.end method

.method restyle()V
    .registers 2

    .line 439
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->restyle(Z)V

    .line 440
    return-void
.end method

.method retire()V
    .registers 4

    .line 312
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    .line 313
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->state:Lcom/android/systemui/plugins/qs/QSTile$State;

    .line 314
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tapAt:J

    .line 315
    const-string v1, ""

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sub:Ljava/lang/CharSequence;

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->label:Ljava/lang/CharSequence;

    .line 316
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->subFit:Ljava/lang/CharSequence;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->labelFit:Ljava/lang/CharSequence;

    .line 317
    const/4 v1, -0x1

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->fitWidth:I

    .line 318
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->iconKey:Ljava/lang/Object;

    .line 319
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    .line 320
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setEnabled(Z)V

    .line 321
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 322
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 323
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->invalidateContent()V

    .line 324
    return-void
.end method

.method setInSharedLayer(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;)V
    .registers 4

    .line 100
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->inSharedLayer:Z

    if-ne p1, v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedRenderer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    if-ne p2, v0, :cond_9

    return-void

    .line 101
    :cond_9
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->inSharedLayer:Z

    .line 102
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->sharedRenderer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    .line 103
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->invalidate()V

    .line 104
    return-void
.end method

.method setShape(IFFFF)V
    .registers 7

    .line 278
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shape:I

    if-ne p1, v0, :cond_21

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopAboveY:F

    invoke-static {p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->same(FF)Z

    move-result v0

    if-eqz v0, :cond_21

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopBelowY:F

    invoke-static {p3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->same(FF)Z

    move-result v0

    if-eqz v0, :cond_21

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopX:F

    cmpl-float v0, p4, v0

    if-nez v0, :cond_21

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopRadius:F

    cmpl-float v0, p5, v0

    if-nez v0, :cond_21

    .line 280
    return-void

    .line 282
    :cond_21
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->shape:I

    .line 283
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopAboveY:F

    .line 284
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopBelowY:F

    .line 285
    iput p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopX:F

    .line 286
    iput p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->scoopRadius:F

    .line 287
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->clipDirty:Z

    .line 288
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->applyCorners()V

    .line 289
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->invalidateContent()V

    .line 290
    return-void
.end method

.method public setShouldBlockVisibilityChanges(Z)V
    .registers 3

    .line 1002
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->blockVisibility:Z

    if-ne p1, v0, :cond_5

    return-void

    .line 1003
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->blockVisibility:Z

    .line 1004
    if-eqz p1, :cond_10

    .line 1005
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getVisibility()I

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->lastVisibility:I

    goto :goto_15

    .line 1007
    :cond_10
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->lastVisibility:I

    invoke-super {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 1009
    :goto_15
    return-void
.end method

.method public setVisibility(I)V
    .registers 3

    .line 1013
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->blockVisibility:Z

    if-eqz v0, :cond_7

    .line 1014
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->lastVisibility:I

    .line 1015
    return-void

    .line 1017
    :cond_7
    invoke-super {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 1018
    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .registers 3

    .line 794
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->icon:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_d

    invoke-super {p0, p1}, Landroid/view/View;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    if-eqz p1, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 p1, 0x1

    :goto_e
    return p1
.end method
