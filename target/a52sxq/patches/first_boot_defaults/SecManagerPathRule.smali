.class final Lcom/samsung/android/server/util/SecManagerPathRule;
.super Ljava/lang/Object;
.source "SecManagerPathRule.java"


# static fields
.field private static final BASE_APK:Ljava/lang/String; = "base.apk"

.field static final DATA_APP:Ljava/lang/String; = "/data/app"

.field private static final DATA_PATH_LEN:I = 0x180

.field private static final KSU_MAX_PACKAGE_NAME:I = 0x100


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static kernelCrowns(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .line 44
    const/4 v0, 0x0

    if-eqz p0, :cond_8e

    if-eqz p1, :cond_8e

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    goto/16 :goto_8e

    .line 45
    :cond_d
    const-string v1, "/data/app/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_16

    return v0

    .line 46
    :cond_16
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x180

    if-lt v1, v2, :cond_1f

    return v0

    .line 47
    :cond_1f
    const-string v1, "/data/app"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "/"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 49
    array-length v2, v1

    const/4 v3, 0x2

    if-eq v2, v3, :cond_3b

    array-length v2, v1

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3b

    return v0

    .line 50
    :cond_3b
    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    aget-object v2, v1, v2

    const-string v3, "base.apk"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_49

    return v0

    .line 51
    :cond_49
    move v2, v0

    :goto_4a
    array-length v3, v1

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_85

    .line 52
    aget-object v3, v1, v2

    .line 53
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_84

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_84

    const-string v4, ".."

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_68

    goto :goto_84

    .line 54
    :cond_68
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x8

    if-lt v4, v5, :cond_81

    const-string v4, "vmdl"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_81

    const-string v4, ".tmp"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_81

    return v0

    .line 51
    :cond_81
    add-int/lit8 v2, v2, 0x1

    goto :goto_4a

    .line 53
    :cond_84
    :goto_84
    return v0

    .line 56
    :cond_85
    invoke-static {p0}, Lcom/samsung/android/server/util/SecManagerPathRule;->kernelPackageOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 44
    :cond_8e
    :goto_8e
    return v0
.end method

.method static kernelPackageOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 28
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 29
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 30
    const/4 v2, 0x1

    if-lt v1, v2, :cond_3a

    const/16 v3, 0x100

    if-lt v1, v3, :cond_10

    goto :goto_3a

    .line 31
    :cond_10
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 32
    if-gtz v3, :cond_19

    return-object v0

    .line 33
    :cond_19
    add-int/lit8 v4, v3, -0x1

    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v1

    .line 34
    if-gez v1, :cond_22

    return-object v0

    .line 35
    :cond_22
    const/16 v4, 0x2d

    invoke-virtual {p0, v4, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    .line 36
    if-ltz v4, :cond_39

    if-le v4, v3, :cond_2d

    goto :goto_39

    .line 37
    :cond_2d
    sub-int v3, v4, v1

    sub-int/2addr v3, v2

    .line 38
    if-gtz v3, :cond_33

    return-object v0

    .line 39
    :cond_33
    add-int/2addr v1, v2

    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 36
    :cond_39
    :goto_39
    return-object v0

    .line 30
    :cond_3a
    :goto_3a
    return-object v0
.end method

.method static needsReinstall(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 65
    const/4 v0, 0x0

    if-eqz p0, :cond_1c

    if-eqz p1, :cond_1c

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_1c

    .line 66
    :cond_c
    const-string v1, "/data/app/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_15

    return v0

    .line 67
    :cond_15
    invoke-static {p0, p1}, Lcom/samsung/android/server/util/SecManagerPathRule;->kernelCrowns(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 65
    :cond_1c
    :goto_1c
    return v0
.end method
