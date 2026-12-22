.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;
.super Landroid/widget/FrameLayout;
.source "ShoalFlashlightPopup.java"

# interfaces
.implements Lcom/android/systemui/plugins/qs/QSTile$Callback;
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;
    }
.end annotation


# static fields
.field private static final GAP:F = 8.0f

.field private static final HEADER_GAP:F = 8.0f

.field private static final HEADER_HEIGHT:F = 36.0f

.field private static final HOLD_MS:J = 0x2bcL

.field private static final PAD:F = 16.0f

.field private static final SIDE:F = 16.0f

.field static final SPEC:Ljava/lang/String; = "Flashlight"

.field private static final STATE_ACTIVE:I = 0x2

.field private static final TICK:F = 1.5f

.field private static final TITLE_SP:F = 16.0f

.field private static final TOGGLE_H:F = 28.0f

.field private static final TOGGLE_INSET:F = 4.0f

.field private static final TOGGLE_W:F = 52.0f

.field private static final WARNING_GAP:F = 10.0f

.field private static final WARNING_SP:F = 12.0f


# instance fields
.field private final anchor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

.field private final backCallback:Landroid/window/OnBackInvokedCallback;

.field private backDispatcher:Landroid/window/OnBackInvokedDispatcher;

.field private final card:Landroid/widget/LinearLayout;

.field private final cardGround:Landroid/graphics/drawable/GradientDrawable;

.field private final density:F

.field private holdUntil:J

.field private final levels:I

.field private final locA:[I

.field private final locB:[I

.field private final main:Landroid/os/Handler;

.field private final model:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

.field private final name:Ljava/lang/CharSequence;

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field private released:Z

.field private final resync:Ljava/lang/Runnable;

.field private final slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;

.field private final sliderLabel:Ljava/lang/CharSequence;

.field private final tile:Lcom/android/systemui/plugins/qs/QSTile;

.field private final title:Landroid/widget/TextView;

.field private final toggle:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;

.field private final torch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;

.field private wantOn:Z

.field private final warning:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$Bv8dnRmJWHDB3P8lFW4ybwh6Ypo(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->dismiss()V

    return-void
.end method

.method public static synthetic $r8$lambda$sc24dB4wFjvklBjA5HWosHvocKg(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->syncFromTile()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)F
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->density:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlevels(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->levels:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmodel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->model:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetname(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Ljava/lang/CharSequence;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->name:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsliderLabel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Ljava/lang/CharSequence;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->sliderLabel:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstep(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->step()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mvalueText(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;I)Ljava/lang/CharSequence;
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->valueText(I)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;)V
    .registers 13

    .line 274
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 83
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->main:Landroid/os/Handler;

    .line 85
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->cardGround:Landroid/graphics/drawable/GradientDrawable;

    .line 91
    const/4 v0, 0x2

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->locA:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->locB:[I

    .line 100
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->backCallback:Landroid/window/OnBackInvokedCallback;

    .line 101
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->resync:Ljava/lang/Runnable;

    .line 275
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 276
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->anchor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    .line 277
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    .line 278
    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->torch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;

    .line 279
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->density:F

    .line 280
    invoke-virtual {p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->levels()I

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->levels:I

    .line 281
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    iget p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->levels:I

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->levels:I

    invoke-virtual {p5, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->savedLevel(I)I

    move-result p5

    invoke-direct {p2, p3, p5, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;-><init>(IILcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;)V

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->model:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    .line 282
    nop

    .line 284
    const/4 p2, 0x0

    :try_start_57
    invoke-interface {p4}, Lcom/android/systemui/plugins/qs/QSTile;->getTileLabel()Ljava/lang/CharSequence;

    move-result-object p3
    :try_end_5b
    .catchall {:try_start_57 .. :try_end_5b} :catchall_5c

    .line 287
    goto :goto_65

    .line 285
    :catchall_5c
    move-exception p3

    .line 286
    const-string p4, "ShoalQs"

    const-string p5, "flashlight: tile label"

    invoke-static {p4, p5, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object p3, p2

    .line 288
    :goto_65
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_73

    const-string p3, "quick_settings_flashlight_label"

    const-string p4, "Flashlight"

    invoke-static {p1, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p3

    :cond_73
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->name:Ljava/lang/CharSequence;

    .line 289
    const-string p3, "quick_settings_flashlight_detail_title"

    const-string p4, "Brightness"

    invoke-static {p1, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p3

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->sliderLabel:Ljava/lang/CharSequence;

    .line 292
    const/4 p3, 0x1

    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->setClickable(Z)V

    .line 293
    const/4 p4, 0x0

    invoke-virtual {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->setSoundEffectsEnabled(Z)V

    .line 294
    new-instance p5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$$ExternalSyntheticLambda2;

    invoke-direct {p5, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)V

    invoke-virtual {p0, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 295
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->setImportantForAccessibility(I)V

    .line 297
    new-instance p5, Landroid/widget/LinearLayout;

    invoke-direct {p5, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    .line 298
    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p5, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 299
    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p5, p3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 300
    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p5, p4}, Landroid/widget/LinearLayout;->setSoundEffectsEnabled(Z)V

    .line 301
    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result v5

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result v6

    invoke-virtual {p5, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 302
    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->cardGround:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p5, p4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 303
    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->cardGround:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p5, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 304
    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->cardGround:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p5, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 306
    :try_start_d9
    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->name:Ljava/lang/CharSequence;

    invoke-virtual {p5, v2}, Landroid/widget/LinearLayout;->setAccessibilityPaneTitle(Ljava/lang/CharSequence;)V
    :try_end_e0
    .catchall {:try_start_d9 .. :try_end_e0} :catchall_e1

    .line 309
    goto :goto_e2

    .line 307
    :catchall_e1
    move-exception p5

    .line 311
    :goto_e2
    new-instance p5, Landroid/widget/LinearLayout;

    invoke-direct {p5, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 312
    invoke-virtual {p5, p4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 313
    const/16 v2, 0x10

    invoke-virtual {p5, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 314
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->title:Landroid/widget/TextView;

    .line 315
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->title:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->name:Ljava/lang/CharSequence;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 316
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->title:Landroid/widget/TextView;

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 317
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->title:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 318
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->title:Landroid/widget/TextView;

    invoke-virtual {p3, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 319
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->title:Landroid/widget/TextView;

    const/16 v1, 0x258

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 320
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->title:Landroid/widget/TextView;

    const/4 v1, 0x5

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 321
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->title:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v2, p4, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p5, p3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 322
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;

    invoke-direct {p3, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->toggle:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;

    .line 323
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x42500000    # 52.0f

    invoke-direct {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result p4

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result v2

    invoke-direct {p3, p4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 324
    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 325
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->toggle:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;

    invoke-virtual {p5, p4, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42100000    # 36.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result v2

    const/4 v4, -0x1

    invoke-direct {p4, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, p5, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 328
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;

    invoke-direct {p3, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;

    .line 329
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    .line 330
    const/high16 p4, 0x42bc0000    # 94.0f

    invoke-direct {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result p4

    invoke-direct {p3, v4, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 331
    const/high16 p4, 0x41000000    # 8.0f

    invoke-direct {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result p4

    iput p4, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 332
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;

    invoke-virtual {p4, p5, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 335
    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->warning:Landroid/widget/TextView;

    .line 336
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->warning:Landroid/widget/TextView;

    invoke-virtual {p3, v0, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 337
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->warning:Landroid/widget/TextView;

    const/16 p4, 0x190

    invoke-static {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 338
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->warning:Landroid/widget/TextView;

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 339
    const-string p3, "quick_settings_flashlight_detail_warning"

    invoke-static {p1, p3, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 340
    if-eqz p1, :cond_1c0

    .line 342
    :try_start_1a6
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->warning:Landroid/widget/TextView;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->name:Ljava/lang/CharSequence;

    filled-new-array {p4}, [Ljava/lang/Object;

    move-result-object p4

    invoke-static {p3, p4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1b9
    .catchall {:try_start_1a6 .. :try_end_1b9} :catchall_1ba

    .line 345
    goto :goto_1c0

    .line 343
    :catchall_1ba
    move-exception p2

    .line 344
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->warning:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 347
    :cond_1c0
    :goto_1c0
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->warning:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 348
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 350
    const/high16 p2, 0x41200000    # 10.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 351
    const/high16 p2, 0x40800000    # 4.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 352
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->warning:Landroid/widget/TextView;

    invoke-virtual {p2, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p3, 0x31

    invoke-direct {p2, v4, v5, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 356
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->restyle()V

    .line 357
    return-void
.end method

.method private applyState(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    .registers 3

    .line 528
    if-eqz p1, :cond_9

    iget p1, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_9

    const/4 p1, 0x1

    goto :goto_a

    :cond_9
    const/4 p1, 0x0

    :goto_a
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->setOn(Z)V

    .line 529
    return-void
.end method

.method static close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 3

    .line 156
    const-string v0, "ShoalQs"

    :try_start_2
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    .line 157
    if-nez v1, :cond_7

    return-void

    .line 158
    :cond_7
    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->release()V

    .line 159
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->hidePopup()V

    .line 160
    const-string p0, "flashlight: popup closed"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catchall {:try_start_2 .. :try_end_12} :catchall_13

    .line 163
    goto :goto_19

    .line 161
    :catchall_13
    move-exception p0

    .line 162
    const-string v1, "flashlight: close failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 164
    :goto_19
    return-void
.end method

.method private dismiss()V
    .registers 2

    .line 418
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 419
    return-void
.end method

.method private static inside(Landroid/view/View;Landroid/view/View;)Z
    .registers 2

    .line 147
    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :goto_8
    if-eqz p0, :cond_13

    .line 148
    if-ne p0, p1, :cond_e

    const/4 p0, 0x1

    return p0

    .line 147
    :cond_e
    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_8

    .line 150
    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method static isFlashlight(Lcom/android/systemui/plugins/qs/QSTile;)Z
    .registers 3

    .line 107
    const/4 v0, 0x0

    if-eqz p0, :cond_13

    :try_start_3
    const-string v1, "Flashlight"

    invoke-interface {p0}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_11

    if-eqz p0, :cond_13

    const/4 v0, 0x1

    goto :goto_13

    .line 108
    :catchall_11
    move-exception p0

    .line 109
    return v0

    .line 107
    :cond_13
    :goto_13
    return v0
.end method

.method static open(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;Lcom/android/systemui/plugins/qs/QSTile;)Z
    .registers 13

    .line 120
    const-string v1, "ShoalQs"

    const/4 v2, 0x0

    if-nez p0, :cond_6

    return v2

    .line 121
    :cond_6
    :try_start_6
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    const/4 v3, 0x1

    if-eqz v0, :cond_c

    return v3

    .line 124
    :cond_c
    invoke-static {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->inside(Landroid/view/View;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_78

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_78

    .line 125
    :cond_19
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->find(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;

    move-result-object v9

    .line 126
    if-eqz v9, :cond_72

    invoke-virtual {v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->controllable()Z

    move-result v0

    if-nez v0, :cond_2a

    goto :goto_72

    .line 130
    :cond_2a
    invoke-interface {p2}, Lcom/android/systemui/plugins/qs/QSTile;->isDetailAvailable()Z

    move-result v0

    if-nez v0, :cond_39

    .line 131
    const-string p0, "flashlight: unavailable"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    invoke-interface {p2}, Lcom/android/systemui/plugins/qs/QSTile;->doDetailUnavailableAction()V

    .line 133
    return v3

    .line 135
    :cond_39
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v5

    move-object v6, p0

    move-object v7, p1

    move-object v8, p2

    invoke-direct/range {v4 .. v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;)V

    .line 136
    invoke-virtual {v6, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->showPopup(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)V

    .line 137
    invoke-direct {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->start()V

    .line 138
    iget-object p0, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->model:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->level:I

    iget p1, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->levels:I

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "flashlight: popup opened, level "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "/"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    return v3

    .line 127
    :cond_72
    :goto_72
    const-string p0, "flashlight: no strength levels, no popup"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_77
    .catchall {:try_start_6 .. :try_end_77} :catchall_79

    .line 128
    return v2

    .line 124
    :cond_78
    :goto_78
    return v2

    .line 140
    :catchall_79
    move-exception v0

    move-object p0, v0

    .line 141
    const-string p1, "flashlight: open failed"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 142
    return v2
.end method

.method private px(F)I
    .registers 3

    .line 370
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private refresh()V
    .registers 4

    .line 541
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->step()I

    move-result v0

    .line 542
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->model:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    iget-boolean v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->on:Z

    .line 543
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->toggle:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;

    iput-boolean v1, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->shown:Z

    .line 544
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->toggle:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->stateText(Z)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 545
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->toggle:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->invalidate()V

    .line 546
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->valueText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 547
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->invalidate()V

    .line 548
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchLevels;->warns(I)Z

    move-result v0

    if-eqz v0, :cond_3c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->warning:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3c

    const/4 v0, 0x0

    goto :goto_3e

    :cond_3c
    const/16 v0, 0x8

    .line 549
    :goto_3e
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->warning:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    if-eq v1, v0, :cond_4b

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->warning:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 550
    :cond_4b
    return-void
.end method

.method private release()V
    .registers 4

    .line 406
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->released:Z

    if-eqz v0, :cond_5

    return-void

    .line 407
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->released:Z

    .line 408
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 410
    :try_start_e
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v0, p0}, Lcom/android/systemui/plugins/qs/QSTile;->removeCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V
    :try_end_13
    .catchall {:try_start_e .. :try_end_13} :catchall_14

    .line 413
    goto :goto_1c

    .line 411
    :catchall_14
    move-exception v0

    .line 412
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: removeCallback"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 414
    :goto_1c
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->unregisterBack()V

    .line 415
    return-void
.end method

.method private scheduleResync()V
    .registers 7

    .line 510
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->resync:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 511
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->resync:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->holdUntil:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    const-wide/16 v4, 0x32

    add-long/2addr v2, v4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 512
    return-void
.end method

.method private setOn(Z)V
    .registers 3

    .line 532
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->model:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    iput-boolean p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->on:Z

    .line 533
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->refresh()V

    .line 534
    return-void
.end method

.method private start()V
    .registers 5

    .line 388
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->tileState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->applyState(Lcom/android/systemui/plugins/qs/QSTile$State;)V

    .line 390
    :try_start_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v0, p0}, Lcom/android/systemui/plugins/qs/QSTile;->addCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V
    :try_end_c
    .catchall {:try_start_7 .. :try_end_c} :catchall_d

    .line 393
    goto :goto_15

    .line 391
    :catchall_d
    move-exception v0

    .line 392
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: addCallback"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 396
    :goto_15
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->model:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    iget-boolean v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->on:Z

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->wantOn:Z

    .line 397
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->model:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    iget-boolean v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->on:Z

    if-nez v0, :cond_37

    .line 398
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x2bc

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->holdUntil:J

    .line 399
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->wantOn:Z

    .line 400
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->anchor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->click(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V

    .line 401
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->scheduleResync()V

    .line 403
    :cond_37
    return-void
.end method

.method private stateText(Z)Ljava/lang/CharSequence;
    .registers 4

    .line 553
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz p1, :cond_9

    const-string v1, "switch_bar_on"

    goto :goto_b

    :cond_9
    const-string v1, "switch_bar_off"

    :goto_b
    if-eqz p1, :cond_10

    const-string p1, "On"

    goto :goto_12

    :cond_10
    const-string p1, "Off"

    :goto_12
    invoke-static {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method private step()I
    .registers 2

    .line 537
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->model:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->step()I

    move-result v0

    return v0
.end method

.method private static string(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 6

    .line 361
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 362
    if-eqz p1, :cond_19

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_1a

    return-object p0

    .line 365
    :cond_19
    goto :goto_1b

    .line 363
    :catchall_1a
    move-exception p0

    .line 366
    :goto_1b
    return-object p2
.end method

.method private syncFromTile()V
    .registers 4

    .line 515
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->released:Z

    if-eqz v0, :cond_5

    return-void

    .line 517
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->model:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    iget-boolean v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->dragging:Z

    if-eqz v0, :cond_f

    .line 518
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->scheduleResync()V

    .line 519
    return-void

    .line 521
    :cond_f
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->tileState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->applyState(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    :try_end_16
    .catchall {:try_start_5 .. :try_end_16} :catchall_17

    .line 524
    goto :goto_1f

    .line 522
    :catchall_17
    move-exception v0

    .line 523
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: sync"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 525
    :goto_1f
    return-void
.end method

.method private tileState()Lcom/android/systemui/plugins/qs/QSTile$State;
    .registers 4

    .line 489
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/QSTile;->getState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return-object v0

    .line 490
    :catchall_7
    move-exception v0

    .line 491
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: getState"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 492
    const/4 v0, 0x0

    return-object v0
.end method

.method private unregisterBack()V
    .registers 4

    .line 444
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;

    .line 445
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;

    .line 446
    if-nez v0, :cond_8

    return-void

    .line 448
    :cond_8
    :try_start_8
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->backCallback:Landroid/window/OnBackInvokedCallback;

    invoke-interface {v0, v1}, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_e

    .line 451
    goto :goto_16

    .line 449
    :catchall_e
    move-exception v0

    .line 450
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: back callback removal"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 452
    :goto_16
    return-void
.end method

.method private valueText(I)Ljava/lang/CharSequence;
    .registers 4

    .line 557
    if-gtz p1, :cond_8

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->stateText(Z)Ljava/lang/CharSequence;

    move-result-object p1

    goto :goto_21

    :cond_8
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->levels:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_21
    return-object p1
.end method


# virtual methods
.method public changed()V
    .registers 5

    .line 602
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->model:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    iget-boolean v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->on:Z

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->wantOn:Z

    .line 603
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->released:Z

    if-eqz v0, :cond_b

    return-void

    .line 604
    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x2bc

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->holdUntil:J

    .line 605
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->refresh()V

    .line 606
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->scheduleResync()V

    .line 607
    return-void
.end method

.method public keep()V
    .registers 3

    .line 595
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 596
    if-eqz v0, :cond_c

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 597
    :cond_c
    return-void
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalFlashlightPopup(Landroid/view/View;)V
    .registers 2

    .line 294
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->dismiss()V

    return-void
.end method

.method synthetic lambda$onStateChanged$0$com-android-systemui-samsung-quicksetting-shoal-ShoalFlashlightPopup(Z)V
    .registers 7

    .line 502
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->released:Z

    if-eqz v0, :cond_5

    return-void

    .line 504
    :cond_5
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->wantOn:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->holdUntil:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_13

    const/4 v1, 0x1

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    :goto_14
    invoke-static {p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchLevels;->takesState(ZZZ)Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->setOn(Z)V

    goto :goto_21

    .line 505
    :cond_1e
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->scheduleResync()V

    .line 506
    :goto_21
    return-void
.end method

.method public off()V
    .registers 2

    .line 581
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->torch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->off()V

    .line 582
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 4

    .line 423
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 427
    :try_start_3
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->findOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    .line 428
    if-eqz v0, :cond_17

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->released:Z

    if-nez v1, :cond_17

    .line 429
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->backCallback:Landroid/window/OnBackInvokedCallback;

    const v2, 0xf4240

    invoke-interface {v0, v2, v1}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    .line 430
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_18

    .line 434
    :cond_17
    goto :goto_20

    .line 432
    :catchall_18
    move-exception v0

    .line 433
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: back callback"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 435
    :goto_20
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .line 439
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->unregisterBack()V

    .line 440
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 441
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 12

    .line 467
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    move-object p1, p0

    .line 469
    sub-int/2addr p5, p3

    .line 470
    :try_start_5
    div-int/lit8 p2, p5, 0x3

    div-int/lit8 p3, p5, 0x3

    .line 471
    iget-object p4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->anchor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-eqz p4, :cond_3d

    iget-object p4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->anchor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->isAttachedToWindow()Z

    move-result p4

    if-eqz p4, :cond_3d

    iget-object p4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->anchor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getHeight()I

    move-result p4

    if-lez p4, :cond_3d

    .line 472
    iget-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->anchor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->locA:[I

    invoke-virtual {p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getLocationInWindow([I)V

    .line 473
    iget-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->locB:[I

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->getLocationInWindow([I)V

    .line 474
    iget-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->locA:[I

    const/4 p3, 0x1

    aget p2, p2, p3

    iget-object p4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->locB:[I

    aget p3, p4, p3

    sub-int/2addr p2, p3

    .line 475
    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->anchor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-virtual {p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getHeight()I

    move-result p3

    add-int/2addr p3, p2

    move v0, p2

    move v1, p3

    goto :goto_3f

    .line 477
    :cond_3d
    move v0, p2

    move v1, p3

    :goto_3f
    iget-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v2

    iget-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 478
    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->overlayTop()I

    move-result p2

    const/high16 p3, 0x41000000    # 8.0f

    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result p4

    add-int v3, p2, p4

    iget-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->overlayBottom()I

    move-result p2

    invoke-static {p5, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result p4

    sub-int v4, p2, p4

    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result v5

    .line 477
    invoke-static/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchLevels;->cardTop(IIIIII)I

    move-result p2

    .line 479
    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getTop()I

    move-result p1

    sub-int/2addr p2, p1

    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->offsetTopAndBottom(I)V
    :try_end_77
    .catchall {:try_start_5 .. :try_end_77} :catchall_78

    .line 482
    goto :goto_81

    .line 480
    :catchall_78
    move-exception v0

    move-object p1, v0

    .line 481
    const-string p2, "ShoalQs"

    const-string p3, "flashlight: placement"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 483
    :goto_81
    return-void
.end method

.method protected onMeasure(II)V
    .registers 6

    .line 458
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 459
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentCapPx(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 460
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 461
    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-eq v2, v0, :cond_2c

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 462
    :cond_2c
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 463
    return-void
.end method

.method public onStateChanged(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    .registers 4

    .line 499
    if-nez p1, :cond_3

    return-void

    .line 500
    :cond_3
    iget p1, p1, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    .line 501
    :goto_b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;Z)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 507
    return-void
.end method

.method restyle()V
    .registers 5

    .line 375
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 376
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->cardGround:Landroid/graphics/drawable/GradientDrawable;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->container:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 377
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->cardGround:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->px(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->containerBorder:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 378
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->title:Landroid/widget/TextView;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 379
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->warning:Landroid/widget/TextView;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 380
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->restyle()V

    .line 381
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->toggle:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->invalidate()V

    .line 382
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->invalidate()V

    .line 383
    return-void
.end method

.method public set(IZ)V
    .registers 4

    .line 576
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->torch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;

    invoke-virtual {v0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->set(IZ)V

    .line 577
    return-void
.end method

.method public tick()V
    .registers 3

    .line 587
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;

    const/16 v1, 0x1b

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->performHapticFeedback(I)Z
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    .line 590
    goto :goto_9

    .line 588
    :catchall_8
    move-exception v0

    .line 591
    :goto_9
    return-void
.end method

.method public usable()Z
    .registers 4

    .line 566
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/QSTile;->isDetailAvailable()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    .line 567
    :cond_a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/QSTile;->doDetailUnavailableAction()V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 570
    goto :goto_18

    .line 568
    :catchall_10
    move-exception v0

    .line 569
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: isDetailAvailable"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 571
    :goto_18
    const/4 v0, 0x0

    return v0
.end method
