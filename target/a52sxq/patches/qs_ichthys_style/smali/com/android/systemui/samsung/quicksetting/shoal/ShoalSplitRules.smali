.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;
.super Ljava/lang/Object;
.source "ShoalSplitRules.java"


# static fields
.field static final BUDGET:I = 0x4

.field static final REST_MS:J = 0xea60L

.field static final WINDOW_MS:J = 0x2710L


# instance fields
.field private count:I

.field private final recent:[J

.field private restUntil:J


# direct methods
.method constructor <init>()V
    .registers 3

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const/4 v0, 0x4

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->recent:[J

    .line 34
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->restUntil:J

    return-void
.end method

.method static isSplit(Ljava/lang/String;)Z
    .registers 2

    .line 15
    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 17
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_c
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_c} :catch_11

    if-eqz p0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0

    .line 18
    :catch_11
    move-exception p0

    .line 19
    return v0
.end method

.method static restored(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 28
    if-eqz p0, :cond_a

    const-string v0, "default"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    :cond_a
    const-string p0, "1"

    :cond_c
    return-object p0
.end method


# virtual methods
.method mayCorrect(J)Z
    .registers 11

    .line 41
    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->restUntil:J

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-gez v0, :cond_8

    return v1

    .line 42
    :cond_8
    nop

    .line 43
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->count:I

    const/4 v2, 0x4

    rsub-int/lit8 v0, v0, 0x4

    move v3, v1

    :goto_f
    if-ge v0, v2, :cond_2a

    .line 44
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->recent:[J

    aget-wide v4, v4, v0

    cmp-long v4, p1, v4

    if-ltz v4, :cond_27

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->recent:[J

    aget-wide v4, v4, v0

    sub-long v4, p1, v4

    const-wide/16 v6, 0x2710

    cmp-long v4, v4, v6

    if-gez v4, :cond_27

    add-int/lit8 v3, v3, 0x1

    .line 43
    :cond_27
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 46
    :cond_2a
    if-lt v3, v2, :cond_35

    .line 47
    const-wide/32 v2, 0xea60

    add-long/2addr p1, v2

    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->restUntil:J

    .line 48
    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->count:I

    .line 49
    return v1

    .line 51
    :cond_35
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->recent:[J

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->recent:[J

    const/4 v4, 0x1

    const/4 v5, 0x3

    invoke-static {v0, v4, v3, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 52
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->recent:[J

    aput-wide p1, v0, v5

    .line 53
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->count:I

    if-ge p1, v2, :cond_4b

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->count:I

    add-int/2addr p1, v4

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->count:I

    .line 54
    :cond_4b
    return v4
.end method

.method resting(J)Z
    .registers 5

    .line 59
    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplitRules;->restUntil:J

    cmp-long p1, p1, v0

    if-gez p1, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method
