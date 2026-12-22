.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;
.super Ljava/lang/Object;
.source "ShoalIcons.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Owned;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;
    }
.end annotation


# static fields
.field private static final ALPHA_MIN:I = 0x8

.field private static final BOXES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/graphics/drawable/Drawable;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;",
            ">;"
        }
    .end annotation
.end field

.field private static final OWN:Z

.field private static final PLACEMENT:[F

.field private static final PROBE:I = 0xc0

.field static final PROP_OWN:Ljava/lang/String; = "debug.shoal.own_icon"

.field private static final SAMSUNG_ART_MIN_DP:F = 100.0f

.field private static final SAMSUNG_GLYPH:F = 0.54f

.field private static final TINT:Landroid/graphics/Paint;

.field private static probe:Landroid/graphics/Bitmap;

.field private static probeCanvas:Landroid/graphics/Canvas;

.field private static probePixels:[I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 45
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->BOXES:Ljava/util/WeakHashMap;

    .line 89
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->TINT:Landroid/graphics/Paint;

    .line 91
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->TINT:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 164
    const/4 v0, 0x3

    new-array v0, v0, [F

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->PLACEMENT:[F

    .line 199
    const-string v0, "debug.shoal.own_icon"

    const-string v2, "1"

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "0"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v1

    sput-boolean v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->OWN:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    return-void
.end method

.method static disturbed(Landroid/graphics/drawable/Drawable;)Ljava/lang/String;
    .registers 10

    .line 260
    instance-of v0, p0, Landroid/graphics/drawable/DrawableWrapper;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 261
    :cond_6
    move-object v0, p0

    check-cast v0, Landroid/graphics/drawable/DrawableWrapper;

    invoke-virtual {v0}, Landroid/graphics/drawable/DrawableWrapper;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 262
    if-nez v0, :cond_10

    return-object v1

    .line 263
    :cond_10
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 264
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq v3, p0, :cond_26

    move v3, v4

    goto :goto_27

    :cond_26
    move v3, v5

    .line 265
    :goto_27
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v6

    if-nez v6, :cond_2e

    goto :goto_2f

    :cond_2e
    move v4, v5

    .line 266
    :goto_2f
    if-eqz v2, :cond_36

    if-nez v3, :cond_36

    if-nez v4, :cond_36

    return-object v1

    .line 267
    :cond_36
    const-string v1, " "

    const-string v5, ""

    if-nez v2, :cond_6e

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "bounds "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " want "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_6f

    :cond_6e
    move-object v2, v5

    .line 268
    :goto_6f
    if-eqz v3, :cond_9e

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v3

    if-eqz v3, :cond_84

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    invoke-interface {v0}, Landroid/graphics/drawable/Drawable$Callback;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_86

    :cond_84
    const-string v0, "null"

    :goto_86
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "callback "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9f

    :cond_9e
    move-object v0, v5

    .line 269
    :goto_9f
    if-eqz v4, :cond_a3

    const-string v5, "alpha 0 "

    :cond_a3
    instance-of p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Owned;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "owned="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 267
    return-object p0
.end method

.method static finalFrame(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    .line 337
    instance-of v0, p0, Lcom/airbnb/lottie/LottieDrawable;

    if-nez v0, :cond_5

    return-void

    .line 339
    :cond_5
    :try_start_5
    check-cast p0, Lcom/airbnb/lottie/LottieDrawable;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieDrawable;->setProgress(F)V
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_d

    .line 341
    goto :goto_e

    .line 340
    :catchall_d
    move-exception p0

    .line 342
    :goto_e
    return-void
.end method

.method static glyphBox(Landroid/graphics/drawable/Drawable;)[F
    .registers 11

    .line 275
    const/4 v1, 0x0

    :try_start_1
    instance-of v2, p0, Landroid/graphics/drawable/Animatable;

    .line 276
    instance-of v0, p0, Landroid/graphics/drawable/AnimationDrawable;

    const/4 v3, 0x1

    if-eqz v0, :cond_18

    .line 277
    move-object v0, p0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    .line 278
    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->getNumberOfFrames()I

    move-result v4

    .line 279
    if-lez v4, :cond_16

    sub-int/2addr v4, v3

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/AnimationDrawable;->getFrame(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 280
    :cond_16
    move-object v4, p0

    goto :goto_2c

    :cond_18
    instance-of v0, p0, Landroid/graphics/drawable/Animatable;

    if-eqz v0, :cond_2b

    move-object v0, p0

    check-cast v0, Landroid/graphics/drawable/Animatable;

    invoke-interface {v0}, Landroid/graphics/drawable/Animatable;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 281
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->BOXES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    return-object v1

    .line 284
    :cond_2b
    move-object v4, p0

    :goto_2c
    instance-of p0, v4, Landroid/graphics/drawable/DrawableWrapper;

    if-eqz p0, :cond_38

    move-object p0, v4

    check-cast p0, Landroid/graphics/drawable/DrawableWrapper;

    invoke-virtual {p0}, Landroid/graphics/drawable/DrawableWrapper;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_3c

    :cond_38
    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 285
    :goto_3c
    if-ne p0, v4, :cond_40

    move-object v5, v1

    goto :goto_41

    :cond_40
    move-object v5, p0

    .line 286
    :goto_41
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->BOXES:Ljava/util/WeakHashMap;

    invoke-virtual {p0, v4}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;

    .line 287
    if-eqz p0, :cond_52

    invoke-virtual {p0, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;->matches(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-eqz v0, :cond_52

    goto :goto_53

    :cond_52
    const/4 v3, 0x0

    .line 288
    :goto_53
    if-eqz v3, :cond_5c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;->box:[F

    if-eqz v0, :cond_5c

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;->box:[F

    return-object p0

    .line 289
    :cond_5c
    if-eqz v3, :cond_69

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;->retryAfter:J
    :try_end_64
    .catchall {:try_start_1 .. :try_end_64} :catchall_90

    cmp-long p0, v6, v8

    if-gez p0, :cond_69

    return-object v1

    .line 292
    :cond_69
    :try_start_69
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->measure(Landroid/graphics/drawable/Drawable;)[F

    move-result-object p0
    :try_end_6d
    .catch Ljava/lang/RuntimeException; {:try_start_69 .. :try_end_6d} :catch_6e
    .catchall {:try_start_69 .. :try_end_6d} :catchall_90

    .line 295
    goto :goto_70

    .line 293
    :catch_6e
    move-exception v0

    .line 294
    move-object p0, v1

    .line 300
    :goto_70
    if-nez p0, :cond_82

    if-eqz v3, :cond_82

    .line 301
    :try_start_74
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    if-eqz v2, :cond_7d

    const/16 v0, 0xfa

    goto :goto_7f

    :cond_7d
    const/16 v0, 0x3e8

    :goto_7f
    int-to-long v2, v0

    add-long/2addr v6, v2

    goto :goto_84

    :cond_82
    const-wide/16 v6, 0x0

    .line 302
    :goto_84
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->BOXES:Ljava/util/WeakHashMap;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;-><init>([FLandroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;J)V

    invoke-virtual {v0, v4, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8f
    .catchall {:try_start_74 .. :try_end_8f} :catchall_90

    .line 303
    return-object v3

    .line 304
    :catchall_90
    move-exception v0

    .line 305
    return-object v1
.end method

.method private static measure(Landroid/graphics/drawable/Drawable;)[F
    .registers 16

    .line 310
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->probe:Landroid/graphics/Bitmap;

    const/16 v1, 0xc0

    if-nez v0, :cond_1e

    .line 311
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->probe:Landroid/graphics/Bitmap;

    .line 312
    new-instance v0, Landroid/graphics/Canvas;

    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->probe:Landroid/graphics/Bitmap;

    invoke-direct {v0, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->probeCanvas:Landroid/graphics/Canvas;

    .line 313
    const v0, 0x9000

    new-array v0, v0, [I

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->probePixels:[I

    .line 315
    :cond_1e
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->probe:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 316
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->copyBounds()Landroid/graphics/Rect;

    move-result-object v3

    .line 317
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->sharedInner(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 318
    if-nez v4, :cond_30

    const/4 v0, 0x0

    goto :goto_34

    :cond_30
    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->copyBounds()Landroid/graphics/Rect;

    move-result-object v0

    :goto_34
    move-object v5, v0

    .line 319
    if-nez v4, :cond_38

    goto :goto_3c

    :cond_38
    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v2

    .line 320
    :goto_3c
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->probeCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    move-result v6

    .line 322
    :try_start_42
    invoke-static {p0, v4, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->prepare(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;I)V

    .line 323
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->probeCanvas:Landroid/graphics/Canvas;

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_4a
    .catchall {:try_start_42 .. :try_end_4a} :catchall_6f

    .line 325
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->probeCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 326
    invoke-virtual {p0, v3}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 328
    invoke-static {v4, v5, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->restoreInner(Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;I)V

    .line 329
    nop

    .line 330
    sget-object v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->probe:Landroid/graphics/Bitmap;

    sget-object v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->probePixels:[I

    const/16 v13, 0xc0

    const/16 v14, 0xc0

    const/4 v9, 0x0

    const/16 v10, 0xc0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 331
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->probePixels:[I

    const/16 v0, 0x8

    invoke-static {p0, v1, v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->alphaBox([IIII)[F

    move-result-object p0

    return-object p0

    .line 325
    :catchall_6f
    move-exception v0

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->probeCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v1, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 326
    invoke-virtual {p0, v3}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 328
    invoke-static {v4, v5, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->restoreInner(Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;I)V

    .line 329
    throw v0
.end method

.method static oneLine(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 5

    .line 346
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 347
    :cond_4
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 348
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/16 v3, 0xd

    if-gez v2, :cond_19

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_19

    return-object p0

    .line 349
    :cond_19
    const/16 p0, 0x20

    invoke-virtual {v0, v3, p0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1, p0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const-string v0, " {2,}"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static own(Landroid/graphics/drawable/Drawable;Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;
    .registers 4

    .line 221
    instance-of v0, p0, Landroid/graphics/drawable/DrawableWrapper;

    if-eqz v0, :cond_36

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->ownIcons()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_36

    .line 222
    :cond_b
    move-object v0, p0

    check-cast v0, Landroid/graphics/drawable/DrawableWrapper;

    invoke-virtual {v0}, Landroid/graphics/drawable/DrawableWrapper;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 223
    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    .line 224
    :goto_1a
    if-nez v0, :cond_1d

    return-object p0

    .line 227
    :cond_1d
    :try_start_1d
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_25} :catch_34

    .line 230
    nop

    .line 231
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Owned;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p0

    invoke-direct {v0, p1, v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Owned;-><init>(Landroid/graphics/drawable/Drawable;II)V

    return-object v0

    .line 228
    :catch_34
    move-exception p1

    .line 229
    return-object p0

    .line 221
    :cond_36
    :goto_36
    return-object p0
.end method

.method static ownIcons()Z
    .registers 1

    .line 202
    sget-boolean v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->OWN:Z

    return v0
.end method

.method static paint(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFFFI)V
    .registers 15

    .line 103
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->glyphBox(Landroid/graphics/drawable/Drawable;)[F

    move-result-object v7

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->paint(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFFFI[F)V

    .line 104
    return-void
.end method

.method static paint(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;FFFFI[F)V
    .registers 24

    .line 113
    sget-object v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->PLACEMENT:[F

    .line 114
    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p7

    invoke-static/range {v1 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->place(Landroid/graphics/drawable/Drawable;FFFF[F[F)V

    .line 115
    move-object v0, v7

    move-object v7, v1

    const/4 v1, 0x2

    aget v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 116
    const/4 v1, 0x0

    aget v3, v0, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-float v3, v3

    aget v0, v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    .line 119
    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 120
    iget v9, v2, Landroid/graphics/Rect;->left:I

    iget v10, v2, Landroid/graphics/Rect;->top:I

    iget v11, v2, Landroid/graphics/Rect;->right:I

    iget v12, v2, Landroid/graphics/Rect;->bottom:I

    .line 121
    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->sharedInner(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    .line 122
    if-nez v13, :cond_42

    const/4 v2, 0x0

    goto :goto_46

    :cond_42
    invoke-virtual {v13}, Landroid/graphics/drawable/Drawable;->copyBounds()Landroid/graphics/Rect;

    move-result-object v2

    :goto_46
    move-object v14, v2

    .line 123
    if-nez v13, :cond_4a

    goto :goto_4e

    :cond_4a
    invoke-virtual {v13}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v1

    :goto_4e
    move v15, v1

    .line 124
    int-to-float v1, v8

    add-float v4, v3, v1

    add-float v5, v0, v1

    const/4 v6, 0x0

    move v2, v3

    move v3, v0

    move v0, v1

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v4

    .line 126
    :try_start_5e
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 127
    invoke-static {v7, v13, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->prepare(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;I)V

    .line 128
    invoke-virtual {v7, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 129
    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->TINT:Landroid/graphics/Paint;

    move/from16 v3, p6

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 130
    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->TINT:Landroid/graphics/Paint;
    :try_end_70
    .catch Ljava/lang/RuntimeException; {:try_start_5e .. :try_end_70} :catch_8d
    .catchall {:try_start_5e .. :try_end_70} :catchall_8b

    const/4 v3, 0x0

    const/4 v5, 0x0

    move v6, v0

    move/from16 p5, v0

    move-object/from16 p2, v1

    move-object/from16 p7, v2

    move/from16 p3, v3

    move/from16 p4, v5

    move/from16 p6, v6

    :try_start_7f
    invoke-virtual/range {p2 .. p7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
    :try_end_82
    .catch Ljava/lang/RuntimeException; {:try_start_7f .. :try_end_82} :catch_87
    .catchall {:try_start_7f .. :try_end_82} :catchall_83

    goto :goto_9b

    .line 137
    :catchall_83
    move-exception v0

    move-object/from16 v1, p2

    goto :goto_a0

    .line 131
    :catch_87
    move-exception v0

    move-object/from16 v1, p2

    goto :goto_8e

    .line 137
    :catchall_8b
    move-exception v0

    goto :goto_a0

    .line 131
    :catch_8d
    move-exception v0

    .line 133
    :goto_8e
    :try_start_8e
    invoke-virtual {v7, v9, v10, v11, v12}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 134
    invoke-static {v13, v14, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->restoreInner(Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;I)V

    .line 135
    const-string v2, "ShoalQs"

    const-string v3, "Tile icon draw failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_9b
    .catchall {:try_start_8e .. :try_end_9b} :catchall_8b

    .line 137
    :goto_9b
    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 138
    nop

    .line 139
    return-void

    .line 137
    :goto_a0
    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 138
    throw v0
.end method

.method private static place(Landroid/graphics/drawable/Drawable;FFFF[F[F)V
    .registers 23

    .line 168
    move-object/from16 v0, p5

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v1, p4

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v2, p4

    .line 169
    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->materialCanvas(FF)Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v2, :cond_47

    .line 170
    const v2, 0x3f555555

    if-eqz v0, :cond_3a

    array-length v6, v0

    const/4 v7, 0x4

    if-ne v6, v7, :cond_3a

    .line 171
    aget v9, v0, v5

    aget v10, v0, v4

    aget v11, v0, v3

    const/4 v6, 0x3

    aget v12, v0, v6

    mul-float v15, p3, v2

    move/from16 v13, p1

    move/from16 v14, p2

    move-object/from16 v8, p6

    invoke-static/range {v8 .. v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->glyphPlacement([FFFFFFFF)Z

    move-result v0

    .line 173
    if-eqz v0, :cond_3a

    return-void

    .line 175
    :cond_3a
    const/high16 v0, 0x42c80000    # 100.0f

    cmpl-float v0, v1, v0

    if-ltz v0, :cond_47

    .line 176
    mul-float v0, p3, v2

    const v1, 0x3f0a3d71    # 0.54f

    div-float/2addr v0, v1

    goto :goto_49

    .line 179
    :cond_47
    move/from16 v0, p3

    :goto_49
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v0, v1

    sub-float v2, p1, v1

    aput v2, p6, v5

    .line 180
    sub-float v1, p2, v1

    aput v1, p6, v4

    .line 181
    aput v0, p6, v3

    .line 182
    return-void
.end method

.method private static prepare(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;I)V
    .registers 4

    .line 149
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0, p2, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 150
    if-eqz p1, :cond_26

    .line 151
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p2

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1b

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 152
    :cond_1b
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result p0

    if-nez p0, :cond_26

    const/16 p0, 0xff

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 154
    :cond_26
    return-void
.end method

.method private static restoreInner(Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;I)V
    .registers 3

    .line 157
    if-nez p0, :cond_3

    return-void

    .line 158
    :cond_3
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 159
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result p1

    if-eq p1, p2, :cond_f

    invoke-virtual {p0, p2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 160
    :cond_f
    return-void
.end method

.method private static sharedInner(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .registers 2

    .line 143
    instance-of v0, p0, Landroid/graphics/drawable/DrawableWrapper;

    if-eqz v0, :cond_15

    instance-of v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Owned;

    if-nez v0, :cond_15

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->ownIcons()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 144
    check-cast p0, Landroid/graphics/drawable/DrawableWrapper;

    invoke-virtual {p0}, Landroid/graphics/drawable/DrawableWrapper;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_16

    :cond_15
    const/4 p0, 0x0

    .line 143
    :goto_16
    return-object p0
.end method
