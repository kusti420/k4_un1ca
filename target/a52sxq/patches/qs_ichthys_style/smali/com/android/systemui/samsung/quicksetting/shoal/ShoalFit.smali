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
.field static final DOCK:F = 60.0f

.field static final LABEL_GAP:F = 10.0f

.field static final MARGIN:F = 4.0f

.field static final NORMAL:I = 0x0

.field static final ROW_GAP:F = 8.0f

.field static final SECTION_GAP:F = 12.0f

.field static final SLIDER:F = 56.0f

.field static final SMALL_TILES:I = 0x3

.field private static final STEPS:[[F

.field static final TILES_GAP:F = 12.0f

.field static final WIDE:F = 52.0f


# instance fields
.field final dock:I

.field final labelGap:I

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

    fill-array-data v1, :array_1c

    new-array v2, v0, [F

    fill-array-data v2, :array_2e

    new-array v3, v0, [F

    fill-array-data v3, :array_40

    new-array v0, v0, [F

    fill-array-data v0, :array_52

    filled-new-array {v1, v2, v3, v0}, [[F

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->STEPS:[[F

    return-void

    :array_1c
    .array-data 4
        0x41000000    # 8.0f
        0x41400000    # 12.0f
        0x41400000    # 12.0f
        0x41200000    # 10.0f
        0x42600000    # 56.0f
        0x42700000    # 60.0f
        0x42500000    # 52.0f
    .end array-data

    :array_2e
    .array-data 4
        0x40c00000    # 6.0f
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x40c00000    # 6.0f
        0x42600000    # 56.0f
        0x42700000    # 60.0f
        0x42500000    # 52.0f
    .end array-data

    :array_40
    .array-data 4
        0x40c00000    # 6.0f
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x40c00000    # 6.0f
        0x42400000    # 48.0f
        0x42400000    # 48.0f
        0x42500000    # 52.0f
    .end array-data

    :array_52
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

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const/4 v0, 0x0

    aget v0, p1, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->rowGap:I

    .line 31
    const/4 v0, 0x1

    aget v0, p1, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->tilesGap:I

    .line 32
    const/4 v0, 0x2

    aget v0, p1, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->sectionGap:I

    .line 33
    const/4 v0, 0x3

    aget v0, p1, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->labelGap:I

    .line 34
    const/4 v0, 0x4

    aget v0, p1, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->slider:I

    .line 35
    const/4 v0, 0x5

    aget v0, p1, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->dock:I

    .line 36
    const/4 v0, 0x6

    aget p1, p1, v0

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->wide:I

    .line 37
    return-void
.end method

.method static between(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;F)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;
    .registers 7

    .line 52
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->values()[I

    move-result-object p0

    invoke-direct {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->values()[I

    move-result-object p1

    .line 53
    const/4 v0, 0x0

    :goto_9
    array-length v1, p0

    if-ge v0, v1, :cond_20

    aget v1, p0, v0

    int-to-float v1, v1

    aget v2, p1, v0

    aget v3, p0, v0

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    aput v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 54
    :cond_20
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;-><init>([I)V

    return-object p1
.end method

.method static choose(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;F)I
    .registers 6

    .line 87
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->STEPS:[[F

    array-length v2, v2

    if-ge v1, v2, :cond_27

    .line 88
    const/4 v2, 0x3

    if-ne v1, v2, :cond_f

    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->textFitsSmallTile:Z

    if-nez v2, :cond_f

    goto :goto_24

    .line 89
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

    .line 87
    :cond_24
    :goto_24
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 91
    :cond_27
    return v0
.end method

.method static of(IF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;
    .registers 6

    .line 44
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->STEPS:[[F

    aget-object p0, v0, p0

    .line 45
    array-length v0, p0

    new-array v1, v0, [I

    .line 46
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

    .line 47
    :cond_16
    new-instance p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;-><init>([I)V

    return-object p0
.end method

.method private values()[I
    .registers 8

    .line 40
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


# virtual methods
.method needed(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;)I
    .registers 10

    .line 79
    nop

    .line 80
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

    .line 81
    :cond_1b
    iget-boolean v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderShown:Z

    if-eqz v0, :cond_2e

    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderEdge:I

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderLabel:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->labelGap:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->slider:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->tilesGap:I

    add-int/2addr v0, v1

    goto :goto_2f

    :cond_2e
    move v0, v2

    :goto_2f
    add-int/2addr v4, v0

    .line 82
    iget-boolean v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockShown:Z

    if-eqz v0, :cond_3a

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockGap:I

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->dock:I

    add-int v2, p1, v0

    :cond_3a
    add-int/2addr v4, v2

    .line 81
    return v4
.end method

.method page(II)I
    .registers 5

    .line 59
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->wide:I

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->rowGap:I

    invoke-static {p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->wideBlockHeight(III)I

    move-result p1

    .line 60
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
