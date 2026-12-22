.class final Lcom/android/systemui/k4/Geometry;
.super Ljava/lang/Object;
.source "Geometry.java"


# static fields
.field static final CLIPPED_Y:I = 0x10

.field static final HEIGHT_DRIFT:I = 0x2

.field static final OFF_CENTER_Y:I = 0x80

.field static final OUTSIDE_X:I = 0x4

.field static final OUTSIDE_Y:I = 0x8

.field static final UNEQUAL_SCALE:I = 0x20

.field static final WIDTH_DRIFT:I = 0x1

.field static final ZERO_EXTENT:I = 0x40


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static flags(IIIIIIIIIIII)I
    .registers 27

    .line 25
    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p9

    .line 26
    if-lez v2, :cond_96

    if-lez v3, :cond_96

    if-lez v4, :cond_96

    if-gtz v5, :cond_1a

    goto/16 :goto_96

    .line 27
    :cond_1a
    int-to-long v9, v4

    int-to-long v11, v2

    sub-long v11, v9, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->abs(J)J

    move-result-wide v11

    const-wide/16 v13, 0x1

    cmp-long v2, v11, v13

    if-lez v2, :cond_2a

    const/4 v2, 0x1

    goto :goto_2b

    :cond_2a
    const/4 v2, 0x0

    .line 28
    :goto_2b
    int-to-long v11, v5

    const/16 p2, 0x1

    int-to-long v4, v3

    sub-long v3, v11, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    cmp-long v3, v3, v13

    if-lez v3, :cond_3b

    or-int/lit8 v2, v2, 0x2

    .line 29
    :cond_3b
    const/4 v3, -0x1

    if-lez p0, :cond_4a

    if-lt v6, v3, :cond_48

    int-to-long v4, v6

    add-long/2addr v4, v9

    int-to-long v9, p0

    add-long/2addr v9, v13

    cmp-long v0, v4, v9

    if-lez v0, :cond_4a

    :cond_48
    or-int/lit8 v2, v2, 0x4

    .line 30
    :cond_4a
    if-lez v1, :cond_72

    .line 31
    if-lt v7, v3, :cond_56

    int-to-long v3, v7

    add-long/2addr v3, v11

    int-to-long v5, v1

    add-long/2addr v5, v13

    cmp-long v0, v3, v5

    if-lez v0, :cond_58

    :cond_56
    or-int/lit8 v2, v2, 0x8

    .line 33
    :cond_58
    int-to-long v3, v7

    const-wide/16 v5, 0x2

    mul-long/2addr v3, v5

    add-long/2addr v3, v11

    int-to-long v9, v1

    sub-long/2addr v3, v9

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    div-int/lit8 v0, v1, 0x8

    const/4 v1, 0x2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long v0, v0

    mul-long/2addr v0, v5

    cmp-long v0, v3, v0

    if-lez v0, :cond_72

    or-int/lit16 v2, v2, 0x80

    .line 35
    :cond_72
    if-ltz v8, :cond_7a

    add-int/lit8 v0, p5, -0x1

    if-ge v8, v0, :cond_7a

    or-int/lit8 v2, v2, 0x10

    .line 36
    :cond_7a
    move/from16 v0, p10

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    move/from16 v3, p11

    int-to-long v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    sub-long/2addr v0, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/16 v3, 0x14

    cmp-long v0, v0, v3

    if-lez v0, :cond_95

    or-int/lit8 v2, v2, 0x20

    .line 37
    :cond_95
    return v2

    .line 26
    :cond_96
    :goto_96
    const/16 v0, 0x40

    return v0
.end method

.method static overlaps(IIIIIIII)Z
    .registers 15

    .line 42
    const/4 v0, 0x0

    if-lez p2, :cond_38

    if-lez p3, :cond_38

    if-lez p6, :cond_38

    if-gtz p7, :cond_a

    goto :goto_38

    .line 43
    :cond_a
    int-to-long v1, p0

    int-to-long v3, p2

    add-long/2addr v1, v3

    int-to-long v3, p4

    int-to-long v5, p6

    add-long/2addr v3, v5

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    invoke-static {p0, p4}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-long v3, p0

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x1

    cmp-long p0, v1, v3

    if-lez p0, :cond_36

    int-to-long v1, p1

    int-to-long p2, p3

    add-long/2addr v1, p2

    int-to-long p2, p5

    int-to-long p6, p7

    add-long/2addr p2, p6

    .line 44
    invoke-static {v1, v2, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    invoke-static {p1, p5}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-long p0, p0

    sub-long/2addr p2, p0

    cmp-long p0, p2, v3

    if-lez p0, :cond_36

    const/4 v0, 0x1

    goto :goto_37

    :cond_36
    nop

    .line 43
    :goto_37
    return v0

    .line 42
    :cond_38
    :goto_38
    return v0
.end method
