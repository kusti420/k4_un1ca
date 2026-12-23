.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;
.super Ljava/lang/Object;
.source "ShoalFit.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;
    }
.end annotation


# static fields
.field static final BESIDE_WIDTH:F = 560.0f

.field static final CIRCLES_BESIDE:[I

.field static final DOCK:F = 60.0f

.field static final LABEL_GAP:F = 10.0f

.field static final MARGIN:F = 4.0f

.field static final NORMAL:I = 0x0

.field static final ROW_GAP:F = 8.0f

.field static final SECTION_GAP:F = 12.0f

.field static final SIDE:F = 232.0f

.field static final SLIDER:F = 56.0f

.field static final SMALL_TILES:I = 0x3

.field private static final STEPS:[[F

.field static final TILES_GAP:F = 12.0f

.field static final WIDE:F = 52.0f


# instance fields
.field final dock:I

.field final labelGap:I

.field perRow:I

.field final rowGap:I

.field final sectionGap:I

.field final slider:I

.field final tilesGap:I

.field final wide:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 18
    const/4 v0, 0x7

    new-array v1, v0, [F

    fill-array-data v1, :array_24

    new-array v2, v0, [F

    fill-array-data v2, :array_36

    new-array v3, v0, [F

    fill-array-data v3, :array_48

    new-array v0, v0, [F

    fill-array-data v0, :array_5a

    filled-new-array {v1, v2, v3, v0}, [[F

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->STEPS:[[F

    .line 32
    const/4 v0, 0x3

    const/4 v1, 0x4

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->CIRCLES_BESIDE:[I

    return-void

    :array_24
    .array-data 4
        0x41000000    # 8.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41200000    # 10.0f
        0x42600000    # 56.0f
        0x42700000    # 60.0f
        0x42500000    # 52.0f
    .end array-data

    :array_36
    .array-data 4
        0x40c00000    # 6.0f
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x40c00000    # 6.0f
        0x42600000    # 56.0f
        0x42700000    # 60.0f
        0x42500000    # 52.0f
    .end array-data

    :array_48
    .array-data 4
        0x40c00000    # 6.0f
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x40c00000    # 6.0f
        0x42400000    # 48.0f
        0x42400000    # 48.0f
        0x42500000    # 52.0f
    .end array-data

    :array_5a
    .array-data 4
        0x40c00000    # 6.0f
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x40c00000    # 6.0f
        0x42400000    # 48.0f
        0x42400000    # 48.0f
        0x42400000    # 48.0f
    .end array-data
.end method

.method private constructor <init>([I)V
    .registers 3

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    const/4 v0, 0x0

    aget v0, p1, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->rowGap:I

    .line 52
    const/4 v0, 0x1

    aget v0, p1, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->tilesGap:I

    .line 53
    const/4 v0, 0x2

    aget v0, p1, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->sectionGap:I

    .line 54
    const/4 v0, 0x3

    aget v0, p1, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->labelGap:I

    .line 55
    const/4 v0, 0x4

    aget v0, p1, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->slider:I

    .line 56
    const/4 v0, 0x5

    aget v0, p1, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->dock:I

    .line 57
    const/4 v0, 0x6

    aget p1, p1, v0

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->wide:I

    .line 58
    return-void
.end method

.method static between(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;F)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;
    .registers 8

    .line 73
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->values()[I

    move-result-object p0

    invoke-direct {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->values()[I

    move-result-object v0

    .line 74
    const/4 v1, 0x0

    :goto_9
    array-length v2, p0

    if-ge v1, v2, :cond_20

    aget v2, p0, v1

    int-to-float v2, v2

    aget v3, v0, v1

    aget v4, p0, v1

    sub-int/2addr v3, v4

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    aput v2, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 75
    :cond_20
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    invoke-direct {p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;-><init>([I)V

    .line 76
    iget p0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->perRow:I

    iput p0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->perRow:I

    .line 77
    return-object p2
.end method

.method static choose(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;F)I
    .registers 6

    .line 172
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->STEPS:[[F

    array-length v2, v2

    if-ge v1, v2, :cond_27

    .line 173
    const/4 v2, 0x3

    if-ne v1, v2, :cond_f

    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->textFitsSmallTile:Z

    if-nez v2, :cond_f

    goto :goto_24

    .line 174
    :cond_f
    invoke-static {v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->of(IF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->needed(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;)I

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v2, v3

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->height:I

    if-gt v2, v3, :cond_24

    return v1

    .line 172
    :cond_24
    :goto_24
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 176
    :cond_27
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->firstRowStep(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;F)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static chooseBeside(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;F)I
    .registers 7

    .line 156
    nop

    .line 157
    const/4 v0, -0x1

    const/4 v1, 0x0

    :goto_3
    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->STEPS:[[F

    array-length v2, v2

    if-ge v1, v2, :cond_2f

    .line 158
    const/4 v2, 0x3

    if-ne v1, v2, :cond_10

    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->textFitsSmallTile:Z

    if-nez v2, :cond_10

    goto :goto_2c

    .line 159
    :cond_10
    invoke-static {v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->of(IF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    move-result-object v2

    .line 160
    invoke-virtual {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->besideSide(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;)I

    move-result v3

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->height:I

    if-le v3, v4, :cond_1d

    goto :goto_2c

    .line 161
    :cond_1d
    invoke-virtual {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->besideTiles(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;)I

    move-result v2

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->height:I

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->tileInset:I

    sub-int/2addr v3, v4

    if-gt v2, v3, :cond_29

    return v1

    .line 162
    :cond_29
    if-gez v0, :cond_2c

    move v0, v1

    .line 157
    :cond_2c
    :goto_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 164
    :cond_2f
    return v0
.end method

.method static firstRowStep(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;F)I
    .registers 5

    .line 131
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->STEPS:[[F

    array-length v1, v1

    if-ge v0, v1, :cond_1e

    .line 132
    const/4 v1, 0x3

    if-ne v0, v1, :cond_e

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->textFitsSmallTile:Z

    if-nez v1, :cond_e

    goto :goto_1b

    .line 133
    :cond_e
    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->of(IF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->firstRow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;)I

    move-result v1

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->height:I

    if-gt v1, v2, :cond_1b

    return v0

    .line 131
    :cond_1b
    :goto_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 135
    :cond_1e
    const/4 p0, -0x1

    return p0
.end method

.method static of(IF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;
    .registers 6

    .line 65
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->STEPS:[[F

    aget-object p0, v0, p0

    .line 66
    array-length v0, p0

    new-array v1, v0, [I

    .line 67
    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_16

    aget v3, p0, v2

    mul-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 68
    :cond_16
    new-instance p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;-><init>([I)V

    return-object p0
.end method

.method private values()[I
    .registers 8

    .line 61
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->rowGap:I

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->tilesGap:I

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->sectionGap:I

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->labelGap:I

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->slider:I

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->dock:I

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->wide:I

    filled-new-array/range {v0 .. v6}, [I

    move-result-object v0

    return-object v0
.end method

.method static wideEnough(IIF)Z
    .registers 3

    .line 44
    if-le p0, p1, :cond_d

    const/high16 p1, 0x440c0000    # 560.0f

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    if-lt p0, p1, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return p0
.end method


# virtual methods
.method beside(I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;
    .registers 4

    .line 38
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->values()[I

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;-><init>([I)V

    .line 39
    iput p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->perRow:I

    .line 40
    return-object v0
.end method

.method besideSide(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;)I
    .registers 6

    .line 147
    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sideFixed:I

    iget-boolean v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderShown:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_13

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderEdge:I

    iget v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderLabel:I

    add-int/2addr v1, v3

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->labelGap:I

    add-int/2addr v1, v3

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->slider:I

    add-int/2addr v1, v3

    goto :goto_14

    :cond_13
    move v1, v2

    :goto_14
    add-int/2addr v0, v1

    .line 148
    iget-boolean v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockShown:Z

    if-eqz v1, :cond_25

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockGap:I

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->dock:I

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockText:I

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int v2, v1, p1

    :cond_25
    add-int/2addr v0, v2

    .line 147
    return v0
.end method

.method besideTiles(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;)I
    .registers 9

    .line 140
    nop

    .line 141
    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->pages:[[I

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_7
    if-ge v2, v0, :cond_1f

    aget-object v4, p1, v2

    aget v5, v4, v1

    invoke-virtual {p0, v5, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->page(II)I

    move-result v5

    const/4 v6, 0x1

    aget v4, v4, v6

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 142
    :cond_1f
    return v3
.end method

.method firstRow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;)I
    .registers 9

    .line 122
    nop

    .line 123
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->pages:[[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_7
    if-ge v3, v1, :cond_22

    aget-object v5, v0, v3

    aget v6, v5, v2

    if-lez v6, :cond_12

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->wide:I

    goto :goto_1b

    :cond_12
    const/4 v6, 0x1

    aget v5, v5, v6

    iget v6, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->circle:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    :goto_1b
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 124
    :cond_22
    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->tilesTop:I

    add-int/2addr v4, v0

    .line 125
    iget-boolean v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderShown:Z

    if-eqz v0, :cond_3c

    iget-boolean v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderBelow:Z

    if-nez v0, :cond_3c

    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderEdge:I

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderLabel:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->labelGap:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->slider:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->tilesGap:I

    add-int/2addr v0, v1

    goto :goto_3d

    :cond_3c
    move v0, v2

    :goto_3d
    add-int/2addr v4, v0

    .line 126
    iget-boolean v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockShown:Z

    if-eqz v0, :cond_4e

    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockGap:I

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->dock:I

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockText:I

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int v2, v0, p1

    :cond_4e
    add-int/2addr v4, v2

    .line 124
    return v4
.end method

.method needed(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;)I
    .registers 10

    .line 114
    nop

    .line 115
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->pages:[[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_7
    if-ge v3, v1, :cond_1b

    aget-object v5, v0, v3

    aget v6, v5, v2

    const/4 v7, 0x1

    aget v5, v5, v7

    invoke-virtual {p0, v6, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->page(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 116
    :cond_1b
    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->tilesTop:I

    add-int/2addr v4, v0

    iget-boolean v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderShown:Z

    if-eqz v0, :cond_31

    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderEdge:I

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderLabel:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->labelGap:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->slider:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->tilesGap:I

    add-int/2addr v0, v1

    goto :goto_32

    :cond_31
    move v0, v2

    :goto_32
    add-int/2addr v4, v0

    .line 117
    iget-boolean v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockShown:Z

    if-eqz v0, :cond_43

    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockGap:I

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->dock:I

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockText:I

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int v2, v0, p1

    :cond_43
    add-int/2addr v4, v2

    .line 116
    return v4
.end method

.method page(II)I
    .registers 5

    .line 82
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->wide:I

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->rowGap:I

    invoke-static {p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->wideBlockHeight(III)I

    move-result p1

    .line 83
    if-lez p1, :cond_f

    if-lez p2, :cond_f

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->sectionGap:I

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    add-int/2addr p1, v0

    add-int/2addr p1, p2

    return p1
.end method
