.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;
.super Landroid/view/ViewGroup;
.source "ShoalHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "RingerPill"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;
    }
.end annotation


# static fields
.field private static final DAMPING:D = 0.75

.field private static final STIFFNESS:D = 1500.0

.field private static final THUMB_MS:J = 0xf0L


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private final glyphs:[Landroid/graphics/drawable/Drawable;

.field private final labels:[Ljava/lang/String;

.field private mode:I

.field private final modes:[I

.field private final outline:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/RectF;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

.field private final thumb:Landroid/graphics/Paint;

.field private thumbFrom:F

.field private thumbPos:F

.field private final tintFrom:[I

.field private final tints:[I


# direct methods
.method static bridge synthetic -$$Nest$fgetlabels(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;)[Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->labels:[Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mindex(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->index()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mselect(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->select(I)V

    return-void
.end method

.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;Landroid/content/Context;)V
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

    .line 1034
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    .line 1035
    invoke-direct {p0, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 1020
    const/4 p1, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x2

    filled-new-array {p1, v0, v1}, [I

    move-result-object v2

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->modes:[I

    .line 1023
    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/String;

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->labels:[Ljava/lang/String;

    .line 1024
    new-array v3, v2, [Landroid/graphics/drawable/Drawable;

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->glyphs:[Landroid/graphics/drawable/Drawable;

    .line 1025
    new-array v3, v2, [I

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->tints:[I

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->tintFrom:[I

    .line 1026
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->outline:Landroid/graphics/Paint;

    .line 1027
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->thumb:Landroid/graphics/Paint;

    .line 1028
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->rect:Landroid/graphics/RectF;

    .line 1029
    const/4 v2, -0x1

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->mode:I

    .line 1031
    const/high16 v2, -0x40800000    # -1.0f

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->thumbPos:F

    .line 1036
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->glyphs:[Landroid/graphics/drawable/Drawable;

    const-string v3, "ic_volume_ringer_mute"

    invoke-static {p2, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$smicon(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    aput-object v3, v2, p1

    .line 1037
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->glyphs:[Landroid/graphics/drawable/Drawable;

    const-string v3, "ic_volume_ringer_vibrate"

    invoke-static {p2, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$smicon(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    aput-object v3, v2, v0

    .line 1038
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->glyphs:[Landroid/graphics/drawable/Drawable;

    const-string v3, "ic_volume_ringer"

    invoke-static {p2, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$smicon(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    aput-object v3, v2, v1

    .line 1039
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->labels:[Ljava/lang/String;

    const-string v3, "volume_ringer_status_silent"

    const-string v4, "Mute"

    invoke-static {p2, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$smstring(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, p1

    .line 1040
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->labels:[Ljava/lang/String;

    const-string v3, "volume_ringer_status_vibrate"

    const-string v4, "Vibrate"

    invoke-static {p2, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$smstring(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    .line 1041
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->labels:[Ljava/lang/String;

    const-string v3, "volume_ringer_status_normal"

    const-string v4, "Ring"

    invoke-static {p2, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$smstring(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    .line 1042
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->outline:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1043
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->setWillNotDraw(Z)V

    .line 1044
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->setImportantForAccessibility(I)V

    .line 1045
    nop

    :goto_8b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->modes:[I

    array-length v0, v0

    if-ge p1, v0, :cond_9b

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;

    invoke-direct {v0, p0, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;Landroid/content/Context;I)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->addView(Landroid/view/View;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_8b

    .line 1046
    :cond_9b
    return-void
.end method

.method private index()I
    .registers 5

    .line 1074
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->modes:[I

    array-length v2, v2

    if-ge v1, v2, :cond_13

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->modes:[I

    aget v2, v2, v1

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->mode:I

    if-ne v2, v3, :cond_10

    return v1

    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1075
    :cond_13
    return v0
.end method

.method private select(I)V
    .registers 4

    .line 1124
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->modes:[I

    aget v0, v0, p1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->mode:I

    if-eq v0, v1, :cond_14

    .line 1125
    const/16 v0, 0x1a

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->performHapticFeedback(I)Z

    .line 1126
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->modes:[I

    aget p1, v0, p1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->setMode(I)V

    .line 1128
    :cond_14
    return-void
.end method

.method private setMode(I)V
    .registers 5

    .line 1113
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$fgetaudio(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Landroid/media/AudioManager;

    move-result-object v0

    if-eqz v0, :cond_42

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->mode:I

    if-ne p1, v0, :cond_d

    goto :goto_42

    .line 1115
    :cond_d
    :try_start_d
    const-class v0, Landroid/media/AudioManager;

    const-string v1, "setRingerModeInternal"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$fgetaudio(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Landroid/media/AudioManager;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2c
    .catchall {:try_start_d .. :try_end_2c} :catchall_2d

    .line 1119
    goto :goto_3e

    .line 1116
    :catchall_2d
    move-exception v0

    .line 1117
    const-string v1, "ShoalQs"

    const-string v2, "setRingerModeInternal, public setRingerMode instead"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1118
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$fgetaudio(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->setRingerMode(I)V

    .line 1120
    :goto_3e
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->show(I)V

    .line 1121
    return-void

    .line 1113
    :cond_42
    :goto_42
    return-void
.end method

.method private show(I)V
    .registers 6

    .line 1080
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->mode:I

    .line 1081
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->index()I

    move-result p1

    .line 1082
    const/4 v0, 0x0

    move v1, v0

    :goto_8
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->modes:[I

    array-length v2, v2

    if-ge v1, v2, :cond_1c

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-ne v1, p1, :cond_15

    const/4 v3, 0x1

    goto :goto_16

    :cond_15
    move v3, v0

    :goto_16
    invoke-virtual {v2, v3}, Landroid/view/View;->setSelected(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 1083
    :cond_1c
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->thumbPos:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_73

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->isShown()Z

    move-result v1

    if-nez v1, :cond_2a

    goto :goto_73

    .line 1088
    :cond_2a
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->anim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_33

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1089
    :cond_33
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->thumbPos:F

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->thumbFrom:F

    .line 1090
    nop

    :goto_38
    const/4 v1, 0x3

    if-ge v0, v1, :cond_46

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->tintFrom:[I

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->tints:[I

    aget v2, v2, v0

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_38

    .line 1091
    :cond_46
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_7a

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->anim:Landroid/animation/ValueAnimator;

    .line 1092
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0xf0

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1093
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1094
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1101
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 1102
    return-void

    .line 1084
    :cond_73
    :goto_73
    int-to-float p1, p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->thumbPos:F

    .line 1085
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->restyle()V

    .line 1086
    return-void

    :array_7a
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private spring(F)F
    .registers 14

    .line 1106
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_7

    return v0

    .line 1107
    :cond_7
    const-wide v0, 0x4097700000000000L    # 1500.0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x3fdc000000000000L    # 0.4375

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    mul-double/2addr v2, v0

    .line 1108
    const/high16 v4, 0x43700000    # 240.0f

    mul-float/2addr p1, v4

    float-to-double v4, p1

    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double/2addr v4, v6

    .line 1109
    const-wide/high16 v6, -0x4018000000000000L    # -0.75

    mul-double/2addr v6, v0

    mul-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    mul-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    const-wide/high16 v10, 0x3fe8000000000000L    # 0.75

    mul-double/2addr v0, v10

    div-double/2addr v0, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    add-double/2addr v8, v0

    mul-double/2addr v6, v8

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v0, v6

    double-to-float p1, v0

    return p1
.end method

.method private target(I)I
    .registers 3

    .line 1054
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->index()I

    move-result v0

    if-ne p1, v0, :cond_11

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object p1

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->headerOnAccent:I

    goto :goto_1b

    :cond_11
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object p1

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->headerMuted:I

    :goto_1b
    return p1
.end method


# virtual methods
.method synthetic lambda$show$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeader$RingerPill(ILandroid/animation/ValueAnimator;)V
    .registers 6

    .line 1095
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p2

    .line 1096
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->thumbFrom:F

    int-to-float p1, p1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->thumbFrom:F

    sub-float/2addr p1, v1

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->spring(F)F

    move-result v1

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->thumbPos:F

    .line 1097
    const/high16 p1, 0x43700000    # 240.0f

    mul-float/2addr p2, p1

    const/high16 p1, 0x437a0000    # 250.0f

    div-float/2addr p2, p1

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->spring(F)F

    move-result p1

    .line 1098
    const/4 p2, 0x0

    :goto_23
    const/4 v0, 0x3

    if-ge p2, v0, :cond_39

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->tints:[I

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->tintFrom:[I

    aget v1, v1, p2

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->target(I)I

    move-result v2

    invoke-static {v1, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->lerp(IIF)I

    move-result v1

    aput v1, v0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_23

    .line 1099
    :cond_39
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->invalidate()V

    .line 1100
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .line 1216
    :try_start_0
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->mode:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_c

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->readMode()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->show(I)V

    .line 1217
    :cond_c
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_15

    goto :goto_16

    :cond_15
    move v2, v1

    .line 1218
    :goto_16
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40400000    # 3.0f

    div-float v4, v0, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v6, v3, v5

    .line 1219
    if-eqz v2, :cond_2f

    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->thumbPos:F

    sub-float v7, v5, v7

    goto :goto_31

    :cond_2f
    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->thumbPos:F

    .line 1220
    :goto_31
    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->thumb:Landroid/graphics/Paint;

    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object v9

    iget-object v9, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v9, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->headerAccent:I

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1221
    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->rect:Landroid/graphics/RectF;

    mul-float/2addr v7, v4

    const/4 v9, 0x0

    add-float v10, v7, v4

    invoke-virtual {v8, v7, v9, v10, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1222
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->rect:Landroid/graphics/RectF;

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->thumb:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v6, v6, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1223
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)F

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 1224
    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->outline:Landroid/graphics/Paint;

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1225
    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->outline:Landroid/graphics/Paint;

    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object v9

    iget-object v9, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v9, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->ringerOutline:I

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1226
    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->rect:Landroid/graphics/RectF;

    div-float/2addr v7, v5

    sub-float/2addr v0, v7

    sub-float v9, v3, v7

    invoke-virtual {v8, v7, v7, v0, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1227
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->rect:Landroid/graphics/RectF;

    sub-float/2addr v6, v7

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->outline:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v6, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1228
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static {v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;F)I

    move-result v0

    .line 1229
    nop

    :goto_8a
    const/4 v6, 0x3

    if-ge v1, v6, :cond_c0

    .line 1230
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->glyphs:[Landroid/graphics/drawable/Drawable;

    aget-object v6, v6, v1

    .line 1231
    if-nez v6, :cond_94

    goto :goto_bd

    .line 1232
    :cond_94
    if-eqz v2, :cond_99

    rsub-int/lit8 v7, v1, 0x2

    goto :goto_9a

    :cond_99
    move v7, v1

    .line 1233
    :goto_9a
    int-to-float v7, v7

    mul-float/2addr v7, v4

    int-to-float v8, v0

    sub-float v9, v4, v8

    div-float/2addr v9, v5

    add-float/2addr v7, v9

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    sub-float v8, v3, v8

    div-float/2addr v8, v5

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 1234
    add-int v9, v7, v0

    add-int v10, v8, v0

    invoke-virtual {v6, v7, v8, v9, v10}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1235
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->tints:[I

    aget v7, v7, v1

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 1236
    invoke-virtual {v6, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_bd
    .catchall {:try_start_0 .. :try_end_bd} :catchall_c1

    .line 1229
    :goto_bd
    add-int/lit8 v1, v1, 0x1

    goto :goto_8a

    .line 1240
    :cond_c0
    goto :goto_c9

    .line 1238
    :catchall_c1
    move-exception p1

    .line 1239
    const-string v0, "ShoalQs"

    const-string v1, "ringer draw"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1241
    :goto_c9
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 6

    .line 1176
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 1177
    const-string v0, "android.widget.RadioGroup"

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 1178
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->modes:[I

    array-length v1, v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v3, v1, v2, v3}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;-><init>(IIZI)V

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;)V

    .line 1180
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 12

    .line 1205
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getLayoutDirection()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_a

    move p1, v1

    goto :goto_b

    :cond_a
    move p1, v0

    .line 1206
    :goto_b
    sub-int/2addr p4, p2

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->modes:[I

    array-length p2, p2

    div-int/2addr p4, p2

    .line 1207
    move p2, v0

    :goto_11
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->modes:[I

    array-length v2, v2

    if-ge p2, v2, :cond_2f

    .line 1208
    if-eqz p1, :cond_1e

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->modes:[I

    array-length v2, v2

    sub-int/2addr v2, v1

    sub-int/2addr v2, p2

    goto :goto_1f

    :cond_1e
    move v2, p2

    .line 1209
    :goto_1f
    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    mul-int v4, v2, p4

    add-int/2addr v2, v1

    mul-int/2addr v2, p4

    sub-int v5, p5, p3

    invoke-virtual {v3, v4, v0, v2, v5}, Landroid/view/View;->layout(IIII)V

    .line 1207
    add-int/lit8 p2, p2, 0x1

    goto :goto_11

    .line 1211
    :cond_2f
    return-void
.end method

.method protected onMeasure(II)V
    .registers 5

    .line 1196
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onMeasure(II)V

    .line 1198
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getMeasuredWidth()I

    move-result p1

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->modes:[I

    array-length p2, p2

    div-int/2addr p1, p2

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 1199
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getMeasuredHeight()I

    move-result v0

    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 1200
    const/4 v0, 0x0

    :goto_1a
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->modes:[I

    array-length v1, v1

    if-ge v0, v1, :cond_29

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/view/View;->measure(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    .line 1201
    :cond_29
    return-void
.end method

.method readMode()I
    .registers 5

    .line 1058
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$fgetaudio(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Landroid/media/AudioManager;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x2

    return v0

    .line 1060
    :cond_a
    :try_start_a
    const-class v0, Landroid/media/AudioManager;

    const-string v1, "getRingerModeInternal"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$fgetaudio(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Landroid/media/AudioManager;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1061
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_2c

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_2b
    .catchall {:try_start_a .. :try_end_2b} :catchall_2d

    return v0

    .line 1064
    :cond_2c
    goto :goto_2e

    .line 1062
    :catchall_2d
    move-exception v0

    .line 1065
    :goto_2e
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$fgetaudio(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v0

    return v0
.end method

.method refresh()V
    .registers 3

    .line 1069
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->readMode()I

    move-result v0

    .line 1070
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->mode:I

    if-eq v0, v1, :cond_b

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->show(I)V

    .line 1071
    :cond_b
    return-void
.end method

.method restyle()V
    .registers 4

    .line 1049
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x3

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->tints:[I

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->target(I)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1050
    :cond_f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->invalidate()V

    .line 1051
    return-void
.end method

.method public setEnabled(Z)V
    .registers 4

    .line 1184
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->isEnabled()Z

    move-result v0

    if-ne p1, v0, :cond_7

    return-void

    .line 1185
    :cond_7
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setEnabled(Z)V

    .line 1186
    const/4 v0, 0x0

    :goto_b
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_21

    .line 1187
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1188
    invoke-virtual {v1, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 1189
    invoke-virtual {v1, p1}, Landroid/view/View;->setClickable(Z)V

    .line 1190
    invoke-virtual {v1, p1}, Landroid/view/View;->setFocusable(Z)V

    .line 1186
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 1192
    :cond_21
    return-void
.end method
