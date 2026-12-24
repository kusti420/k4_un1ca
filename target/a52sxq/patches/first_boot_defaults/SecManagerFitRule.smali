.class final Lcom/samsung/android/server/util/SecManagerFitRule;
.super Ljava/lang/Object;
.source "SecManagerFitRule.java"


# static fields
.field static final LEAVE:I = 0x0

.field private static final MARK:[B

.field static final RESTORE:I = 0x1

.field static final TELL:I = 0x2


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 20
    const/4 v0, 0x7

    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lcom/samsung/android/server/util/SecManagerFitRule;->MARK:[B

    return-void

    nop

    :array_a
    .array-data 1
        0x28t
        0x75t
        0x61t
        0x70t
        0x69t
        0x3at
        0x20t
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static decide(IIIZ)I
    .registers 4

    .line 50
    if-lez p0, :cond_f

    if-lez p1, :cond_f

    if-ne p1, p0, :cond_7

    goto :goto_f

    .line 51
    :cond_7
    if-ne p2, p0, :cond_d

    if-nez p3, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x2

    :goto_e
    return p0

    .line 50
    :cond_f
    :goto_f
    const/4 p0, 0x0

    return p0
.end method

.method static uapiOf(Ljava/io/InputStream;)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    const/high16 v0, 0x10000

    new-array v0, v0, [B

    .line 27
    nop

    .line 28
    nop

    .line 29
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_d
    const/4 v5, -0x1

    if-eq v1, v5, :cond_51

    .line 30
    move v5, v2

    :goto_11
    if-ge v5, v1, :cond_4c

    .line 31
    aget-byte v6, v0, v5

    .line 32
    sget-object v7, Lcom/samsung/android/server/util/SecManagerFitRule;->MARK:[B

    array-length v7, v7

    if-ne v3, v7, :cond_37

    .line 33
    const/16 v7, 0x30

    if-lt v6, v7, :cond_2d

    const/16 v7, 0x39

    if-gt v6, v7, :cond_2d

    const v7, 0x186a0

    if-ge v4, v7, :cond_2d

    .line 34
    mul-int/lit8 v4, v4, 0xa

    add-int/lit8 v6, v6, -0x30

    add-int/2addr v4, v6

    .line 35
    goto :goto_49

    .line 37
    :cond_2d
    const/16 v3, 0x29

    if-ne v6, v3, :cond_34

    if-lez v4, :cond_34

    return v4

    .line 38
    :cond_34
    nop

    .line 39
    move v3, v2

    move v4, v3

    .line 42
    :cond_37
    sget-object v7, Lcom/samsung/android/server/util/SecManagerFitRule;->MARK:[B

    aget-byte v7, v7, v3

    if-ne v6, v7, :cond_40

    add-int/lit8 v3, v3, 0x1

    goto :goto_49

    :cond_40
    sget-object v3, Lcom/samsung/android/server/util/SecManagerFitRule;->MARK:[B

    aget-byte v3, v3, v2

    if-ne v6, v3, :cond_48

    const/4 v3, 0x1

    goto :goto_49

    :cond_48
    move v3, v2

    .line 30
    :goto_49
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 29
    :cond_4c
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    goto :goto_d

    .line 45
    :cond_51
    return v2
.end method
