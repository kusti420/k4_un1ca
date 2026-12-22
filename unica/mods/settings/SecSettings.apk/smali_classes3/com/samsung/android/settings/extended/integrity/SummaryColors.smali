.class public final Lcom/samsung/android/settings/extended/integrity/SummaryColors;
.super Ljava/lang/Object;
.source "SummaryColors.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bad(Landroid/content/Context;)I
    .registers 1

    .line 22
    invoke-static {p0}, Lcom/samsung/android/settings/extended/integrity/SummaryColors;->night(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_a

    const p0, -0x94a2

    return p0

    :cond_a
    const p0, -0x26cfdb

    return p0
.end method

.method private static night(Landroid/content/Context;)Z
    .registers 2

    .line 12
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v0, 0x20

    if-ne p0, v0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public static normal(Landroid/content/Context;)I
    .registers 3

    const v0, 0x1010038

    const v1, -0x777778

    .line 28
    :try_start_6
    filled-new-array {v0}, [I

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    const/4 v0, 0x0

    .line 30
    invoke-virtual {p0, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    .line 31
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_16} :catch_17

    return v0

    :catch_17
    return v1
.end method

.method public static pending(Landroid/content/Context;)I
    .registers 1

    .line 18
    invoke-static {p0}, Lcom/samsung/android/settings/extended/integrity/SummaryColors;->night(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_a

    const p0, -0xa8400

    return p0

    :cond_a
    const p0, -0x4bacf7

    return p0
.end method
