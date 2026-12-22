.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPages;
.super Ljava/lang/Object;
.source "ShoalPages.java"


# static fields
.field static final CIRCLES_PER_PAGE:I = 0x11

.field static final WIDE_PER_PAGE:I = 0xa


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ceil(II)I
    .registers 2

    .line 45
    if-gtz p0, :cond_4

    const/4 p0, 0x0

    goto :goto_8

    :cond_4
    add-int/2addr p0, p1

    add-int/lit8 p0, p0, -0x1

    div-int/2addr p0, p1

    :goto_8
    return p0
.end method

.method static split(II)[[I
    .registers 4

    .line 41
    const/16 v0, 0xa

    const/16 v1, 0x11

    invoke-static {p0, p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPages;->split(IIII)[[I

    move-result-object p0

    return-object p0
.end method

.method static split(IIII)[[I
    .registers 11

    .line 23
    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 24
    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 25
    const/4 v1, 0x1

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 26
    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 27
    sub-int/2addr p0, p1

    .line 28
    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPages;->ceil(II)I

    move-result v2

    invoke-static {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPages;->ceil(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 29
    new-array v2, v1, [[I

    .line 30
    nop

    :goto_2a
    if-ge v0, v1, :cond_4e

    .line 31
    mul-int v3, v0, p2

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 32
    sub-int v4, p1, v3

    invoke-static {p2, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 33
    mul-int v5, v0, p3

    invoke-static {p0, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 34
    sub-int v6, p0, v5

    invoke-static {p3, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 35
    add-int/2addr v5, p1

    filled-new-array {v3, v4, v5, v6}, [I

    move-result-object v3

    aput-object v3, v2, v0

    .line 30
    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    .line 37
    :cond_4e
    return-object v2
.end method
