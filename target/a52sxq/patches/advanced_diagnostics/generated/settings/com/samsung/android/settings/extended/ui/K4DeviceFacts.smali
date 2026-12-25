.class final Lcom/samsung/android/settings/extended/ui/K4DeviceFacts;
.super Ljava/lang/Object;
.source "K4DeviceFacts.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static allowed(ILjava/lang/String;)Z
    .registers 4

    .line 29
    if-eqz p1, :cond_22

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x60

    if-gt v0, v1, :cond_22

    .line 30
    const-string v0, "unknown"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4DeviceSchema;->RULES:[Ljava/util/regex/Pattern;

    aget-object p0, v0, p0

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_22

    :cond_20
    const/4 p0, 0x1

    goto :goto_23

    :cond_22
    const/4 p0, 0x0

    .line 29
    :goto_23
    return p0
.end method

.method static summary(Landroid/content/Context;)Ljava/lang/String;
    .registers 6

    .line 12
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 14
    :try_start_5
    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4BoardFacts;->collect(Landroid/content/Context;Ljava/util/Map;)V
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_8} :catch_9
    .catch Ljava/lang/LinkageError; {:try_start_5 .. :try_end_8} :catch_9

    goto :goto_a

    :catch_9
    move-exception v1

    .line 15
    :goto_a
    :try_start_a
    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->collect(Landroid/content/Context;Ljava/util/Map;)V
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_d} :catch_e
    .catch Ljava/lang/LinkageError; {:try_start_a .. :try_end_d} :catch_e

    goto :goto_f

    :catch_e
    move-exception v1

    .line 16
    :goto_f
    :try_start_f
    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4InstallFacts;->collect(Landroid/content/Context;Ljava/util/Map;)V
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_12} :catch_13
    .catch Ljava/lang/LinkageError; {:try_start_f .. :try_end_12} :catch_13

    goto :goto_14

    :catch_13
    move-exception v1

    .line 17
    :goto_14
    :try_start_14
    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->collect(Landroid/content/Context;Ljava/util/Map;)V
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_17} :catch_18
    .catch Ljava/lang/LinkageError; {:try_start_14 .. :try_end_17} :catch_18

    goto :goto_19

    :catch_18
    move-exception p0

    .line 18
    :goto_19
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 19
    const/4 v1, 0x0

    :goto_1f
    sget-object v2, Lcom/samsung/android/settings/extended/ui/K4DeviceSchema;->KEYS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_53

    .line 20
    sget-object v2, Lcom/samsung/android/settings/extended/ui/K4DeviceSchema;->KEYS:[Ljava/lang/String;

    aget-object v2, v2, v1

    .line 21
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 22
    const-string v4, "device."

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v4, 0x3d

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 23
    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4DeviceFacts;->allowed(ILjava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_45

    goto :goto_47

    :cond_45
    const-string v3, "unknown"

    :goto_47
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 19
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    .line 25
    :cond_53
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static valid(Ljava/lang/String;)Z
    .registers 7

    .line 35
    const/4 v0, 0x0

    if-eqz p0, :cond_6a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x2000

    if-le v1, v2, :cond_c

    goto :goto_6a

    .line 36
    :cond_c
    nop

    .line 37
    move v1, v0

    move v2, v1

    :goto_f
    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4DeviceSchema;->KEYS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v1, v3, :cond_56

    .line 38
    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4DeviceSchema;->KEYS:[Ljava/lang/String;

    aget-object v3, v3, v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "device."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 39
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v4

    if-nez v4, :cond_38

    return v0

    .line 40
    :cond_38
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v2, v3

    .line 41
    const/16 v3, 0xa

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    .line 42
    if-ltz v3, :cond_55

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4DeviceFacts;->allowed(ILjava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_50

    goto :goto_55

    .line 43
    :cond_50
    add-int/lit8 v2, v3, 0x1

    .line 37
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 42
    :cond_55
    :goto_55
    return v0

    .line 47
    :cond_56
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eq v2, v1, :cond_68

    .line 48
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v1, "device[.]param_byte0=(unknown|[0-9]{1,3})\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_69

    :cond_68
    const/4 v0, 0x1

    .line 47
    :cond_69
    return v0

    .line 35
    :cond_6a
    :goto_6a
    return v0
.end method
