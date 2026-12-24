.class public final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNavBar;
.super Ljava/lang/Object;
.source "ShoalNavBar.java"


# static fields
.field public static final DARK:I = 0x2

.field public static final LIGHT:I = 0x1

.field public static final NONE:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dark(ZIZZ)Z
    .registers 4

    .line 26
    if-eqz p1, :cond_d

    if-eqz p2, :cond_d

    if-eqz p3, :cond_7

    goto :goto_d

    .line 27
    :cond_7
    const/4 p0, 0x1

    if-ne p1, p0, :cond_b

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return p0

    .line 26
    :cond_d
    :goto_d
    return p0
.end method

.method public static surface(ZII)I
    .registers 3

    .line 16
    if-eqz p0, :cond_20

    if-gtz p1, :cond_5

    goto :goto_20

    .line 17
    :cond_5
    shr-int/lit8 p0, p2, 0x10

    and-int/lit16 p0, p0, 0xff

    mul-int/lit16 p0, p0, 0x12b

    shr-int/lit8 p1, p2, 0x8

    and-int/lit16 p1, p1, 0xff

    mul-int/lit16 p1, p1, 0x24b

    add-int/2addr p0, p1

    and-int/lit16 p1, p2, 0xff

    mul-int/lit8 p1, p1, 0x72

    add-int/2addr p0, p1

    .line 18
    const p1, 0x1f20c

    if-le p0, p1, :cond_1e

    const/4 p0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 p0, 0x2

    :goto_1f
    return p0

    .line 16
    :cond_20
    :goto_20
    const/4 p0, 0x0

    return p0
.end method
