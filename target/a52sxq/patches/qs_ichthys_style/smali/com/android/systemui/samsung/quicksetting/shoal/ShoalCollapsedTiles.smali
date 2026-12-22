.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedTiles;
.super Ljava/lang/Object;
.source "ShoalCollapsedTiles.java"


# static fields
.field static final COLUMNS_DEFAULT:I = 0x7

.field static final COLUMNS_MAX:I = 0x8

.field static final COLUMNS_MIN:I = 0x3

.field static final KEY_COLUMNS:Ljava/lang/String; = "k4_shoal_quick_columns"

.field static final KEY_ROWS:Ljava/lang/String; = "qqs_tiles_rows"

.field static final KEY_TILES:Ljava/lang/String; = "k4_shoal_quick_tiles"

.field static final ROWS_DEFAULT:I = 0x1

.field static final ROWS_MAX:I = 0x5

.field static final ROWS_MIN:I = 0x1

.field static final UNSET:I = -0x1


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static alphaFor(F)F
    .registers 2

    .line 107
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->contentAlpha(FF)F

    move-result p0

    sub-float/2addr v0, p0

    return v0
.end method

.method static cells(III)[I
    .registers 7

    .line 94
    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 95
    add-int/lit8 v0, p1, -0x1

    mul-int/2addr v0, p2

    sub-int v1, p0, v0

    div-int/2addr v1, p1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 97
    mul-int v3, v1, p1

    add-int/2addr v3, v0

    .line 98
    sub-int/2addr p0, v3

    div-int/lit8 p0, p0, 0x2

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 99
    add-int/lit8 v0, p1, 0x1

    new-array v0, v0, [I

    .line 100
    nop

    :goto_1f
    if-ge v2, p1, :cond_2a

    add-int v3, v1, p2

    mul-int/2addr v3, v2

    add-int/2addr v3, p0

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    .line 101
    :cond_2a
    aput v1, v0, p1

    .line 102
    return-object v0
.end method

.method private static clamp(III)I
    .registers 3

    .line 111
    if-ge p0, p1, :cond_3

    goto :goto_7

    :cond_3
    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    :goto_7
    return p1
.end method

.method static columns(I)I
    .registers 3

    .line 59
    const/4 v0, -0x1

    if-ne p0, v0, :cond_5

    const/4 p0, 0x7

    goto :goto_c

    :cond_5
    const/4 v0, 0x3

    const/16 v1, 0x8

    invoke-static {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedTiles;->clamp(III)I

    move-result p0

    :goto_c
    return p0
.end method

.method static decode(Ljava/lang/String;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 47
    if-eqz p0, :cond_34

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_34

    .line 48
    :cond_e
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 49
    const-string v2, ","

    const/4 v3, -0x1

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    :goto_1c
    if-ge v3, v2, :cond_30

    aget-object v4, p0, v3

    .line 50
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 51
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2d

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 49
    :cond_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    .line 53
    :cond_30
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 54
    return-object v0

    .line 47
    :cond_34
    :goto_34
    return-object v0
.end method

.method static rows(I)I
    .registers 3

    .line 64
    const/4 v0, -0x1

    const/4 v1, 0x1

    if-ne p0, v0, :cond_5

    goto :goto_a

    :cond_5
    const/4 v0, 0x5

    invoke-static {p0, v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedTiles;->clamp(III)I

    move-result v1

    :goto_a
    return v1
.end method

.method static select(Ljava/util/List;Ljava/util/List;II)[I
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;II)[I"
        }
    .end annotation

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 73
    const/4 v1, 0x0

    if-eqz p0, :cond_2f

    if-eqz p1, :cond_2f

    .line 74
    move v2, v1

    :goto_b
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2f

    .line 75
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 76
    if-ltz v3, :cond_2c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 74
    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 79
    :cond_2f
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_48

    if-eqz p1, :cond_48

    .line 80
    move p0, v1

    :goto_38
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge p0, v2, :cond_48

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p0, p0, 0x1

    goto :goto_38

    .line 82
    :cond_48
    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    mul-int/2addr p0, p1

    .line 83
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 84
    new-array p1, p0, [I

    .line 85
    nop

    :goto_5c
    if-ge v1, p0, :cond_6d

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    aput p2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5c

    .line 86
    :cond_6d
    return-object p1
.end method
