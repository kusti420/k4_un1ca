.class public final Lcom/samsung/android/settings/extended/ui/K4Art;
.super Ljava/lang/Object;
.source "K4Art.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/ui/K4Art$Entry;
    }
.end annotation


# static fields
.field static final CAP:I = 0x800000

.field private static final NAMED:[[Ljava/lang/String;

.field private static final PACKAGE:Ljava/util/regex/Pattern;

.field private static final STATUS:Ljava/util/regex/Pattern;

.field private static final SYSTEM:Ljava/util/regex/Pattern;

.field private static final WORDS:[Ljava/lang/String;

.field static boxMillis:J


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 29
    const-wide/16 v0, 0x2710

    sput-wide v0, Lcom/samsung/android/settings/extended/ui/K4Art;->boxMillis:J

    .line 31
    const-string v0, "systemui"

    const-string v1, "com.android.systemui"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "launcher"

    const-string v2, "com.sec.android.app.launcher"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "settings"

    const-string v3, "com.android.settings"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Art;->NAMED:[[Ljava/lang/String;

    .line 35
    const-string v5, "other"

    const-string v6, "unknown"

    const-string v1, "verify"

    const-string v2, "speed-profile"

    const-string v3, "speed"

    const-string v4, "run-from-apk"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Art;->WORDS:[Ljava/lang/String;

    .line 36
    const-string v0, "\\[([A-Za-z][A-Za-z0-9_.]*)\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Art;->PACKAGE:Ljava/util/regex/Pattern;

    .line 37
    const-string v0, "\\[status=([A-Za-z0-9_-]+)\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Art;->STATUS:Ljava/util/regex/Pattern;

    .line 38
    const-string v0, "/(system|system_ext|product|vendor|odm|apex)/.*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Art;->SYSTEM:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$summary$0(Landroid/content/Context;Ljava/io/File;[Ljava/lang/Process;[Ljava/lang/String;)V
    .registers 12

    .line 55
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 56
    const-string v1, ""

    .line 57
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_3e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/PackageInfo;

    .line 58
    iget-object v5, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iget-object v6, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v6, v4

    if-eqz v6, :cond_2b

    goto :goto_2c

    :cond_2b
    move v4, v2

    .line 59
    :goto_2c
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 58
    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_3d

    iget-object v1, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 61
    :cond_3d
    goto :goto_14

    .line 62
    :cond_3e
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_45

    return-void

    .line 63
    :cond_45
    new-instance p0, Ljava/lang/ProcessBuilder;

    new-instance v3, Ljava/io/File;

    const-string v5, "system/bin/dumpsys"

    invoke-direct {v3, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const-string v3, "-t"

    const-string v5, "8"

    const-string v6, "package"

    const-string v7, "dexopt"

    filled-new-array {p1, v3, v5, v6, v7}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 64
    invoke-virtual {p0, v4}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    .line 65
    monitor-enter p2
    :try_end_6a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6a} :catch_7d
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_6a} :catch_7d
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_6a} :catch_7d
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_6a} :catch_7d

    :try_start_6a
    aput-object p0, p2, v2

    monitor-exit p2
    :try_end_6d
    .catchall {:try_start_6a .. :try_end_6d} :catchall_7a

    .line 66
    :try_start_6d
    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Art;->read(Ljava/lang/Process;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 67
    if-eqz p0, :cond_7e

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Art;->lines(Ljava/util/Map;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    aput-object p0, p3, v2
    :try_end_79
    .catch Ljava/io/IOException; {:try_start_6d .. :try_end_79} :catch_7d
    .catch Ljava/lang/RuntimeException; {:try_start_6d .. :try_end_79} :catch_7d
    .catch Ljava/lang/LinkageError; {:try_start_6d .. :try_end_79} :catch_7d
    .catch Ljava/lang/InterruptedException; {:try_start_6d .. :try_end_79} :catch_7d

    goto :goto_7e

    .line 65
    :catchall_7a
    move-exception p0

    :try_start_7b
    monitor-exit p2
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_7a

    :try_start_7c
    throw p0
    :try_end_7d
    .catch Ljava/io/IOException; {:try_start_7c .. :try_end_7d} :catch_7d
    .catch Ljava/lang/RuntimeException; {:try_start_7c .. :try_end_7d} :catch_7d
    .catch Ljava/lang/LinkageError; {:try_start_7c .. :try_end_7d} :catch_7d
    .catch Ljava/lang/InterruptedException; {:try_start_7c .. :try_end_7d} :catch_7d

    .line 68
    :catch_7d
    move-exception p0

    :cond_7e
    :goto_7e
    nop

    .line 69
    return-void
.end method

.method private static lines(Ljava/util/Map;Ljava/util/Map;)Ljava/lang/String;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/samsung/android/settings/extended/ui/K4Art$Entry;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 144
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Art;->WORDS:[Ljava/lang/String;

    array-length v0, v0

    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    aput v0, v2, v3

    const/4 v0, 0x0

    aput v1, v2, v0

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    .line 145
    nop

    .line 146
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v0

    :goto_1e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_75

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 147
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;

    .line 148
    iget-object v8, v7, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;->word:Ljava/lang/String;

    if-nez v8, :cond_35

    goto :goto_1e

    .line 149
    :cond_35
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {p1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    .line 151
    if-nez v6, :cond_51

    sget-object v6, Lcom/samsung/android/settings/extended/ui/K4Art;->SYSTEM:Ljava/util/regex/Pattern;

    iget-object v8, v7, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;->path:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    .line 152
    :cond_51
    move v8, v0

    :goto_52
    sget-object v9, Lcom/samsung/android/settings/extended/ui/K4Art;->WORDS:[Ljava/lang/String;

    array-length v9, v9

    if-ge v8, v9, :cond_72

    .line 153
    sget-object v9, Lcom/samsung/android/settings/extended/ui/K4Art;->WORDS:[Ljava/lang/String;

    aget-object v9, v9, v8

    iget-object v10, v7, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;->word:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6f

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    xor-int/2addr v9, v3

    aget-object v9, v2, v9

    aget v10, v9, v8

    add-int/2addr v10, v3

    aput v10, v9, v8

    .line 152
    :cond_6f
    add-int/lit8 v8, v8, 0x1

    goto :goto_52

    .line 154
    :cond_72
    add-int/lit8 v5, v5, 0x1

    .line 155
    goto :goto_1e

    .line 156
    :cond_75
    if-nez v5, :cond_79

    const/4 p0, 0x0

    return-object p0

    .line 157
    :cond_79
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 158
    sget-object v4, Lcom/samsung/android/settings/extended/ui/K4Art;->NAMED:[[Ljava/lang/String;

    array-length v5, v4

    move v6, v0

    :goto_82
    const/16 v7, 0xa

    const-string v8, "art_"

    if-ge v6, v5, :cond_b8

    aget-object v9, v4, v6

    .line 159
    aget-object v10, v9, v3

    invoke-interface {p0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;

    .line 160
    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget-object v9, v9, v0

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v9, 0x3d

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 161
    if-eqz v10, :cond_ac

    iget-object v9, v10, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;->word:Ljava/lang/String;

    if-nez v9, :cond_a9

    goto :goto_ac

    :cond_a9
    iget-object v9, v10, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;->word:Ljava/lang/String;

    goto :goto_ae

    :cond_ac
    :goto_ac
    const-string v9, "unknown"

    :goto_ae
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 158
    add-int/lit8 v6, v6, 0x1

    goto :goto_82

    .line 163
    :cond_b8
    const-string p0, "system"

    const-string v3, "user"

    filled-new-array {p0, v3}, [Ljava/lang/String;

    move-result-object p0

    .line 164
    move v3, v0

    :goto_c1
    if-ge v3, v1, :cond_101

    .line 165
    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v5, p0, v3

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_apps="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    move v4, v0

    :goto_d3
    sget-object v5, Lcom/samsung/android/settings/extended/ui/K4Art;->WORDS:[Ljava/lang/String;

    array-length v5, v5

    if-ge v4, v5, :cond_fb

    .line 167
    if-nez v4, :cond_dd

    const-string v5, ""

    goto :goto_df

    :cond_dd
    const-string v5, ","

    :goto_df
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/samsung/android/settings/extended/ui/K4Art;->WORDS:[Ljava/lang/String;

    aget-object v6, v6, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0x3a

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v6, v2, v3

    aget v6, v6, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 166
    add-int/lit8 v4, v4, 0x1

    goto :goto_d3

    .line 168
    :cond_fb
    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 164
    add-int/lit8 v3, v3, 0x1

    goto :goto_c1

    .line 170
    :cond_101
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static read(Ljava/lang/Process;Ljava/lang/String;)Ljava/util/Map;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Process;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/samsung/android/settings/extended/ui/K4Art$Entry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 95
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    .line 96
    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 97
    const/16 v2, 0x2000

    :try_start_17
    new-array v2, v2, [C

    .line 98
    :goto_19
    invoke-virtual {v1, v2}, Ljava/io/BufferedReader;->read([C)I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-ltz v3, :cond_32

    .line 99
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v6
    :try_end_25
    .catchall {:try_start_17 .. :try_end_25} :catchall_131

    add-int/2addr v6, v3

    const/high16 v7, 0x800000

    if-le v6, v7, :cond_2e

    .line 102
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 99
    return-object v5

    .line 100
    :cond_2e
    :try_start_2e
    invoke-virtual {v0, v2, v4, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_131

    goto :goto_19

    .line 102
    :cond_32
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 103
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    move-result p0

    if-nez p0, :cond_130

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-eqz p0, :cond_130

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    const/4 v1, 0x1

    sub-int/2addr p0, v1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p0

    const/16 v2, 0xa

    if-eq p0, v2, :cond_51

    goto/16 :goto_130

    .line 104
    :cond_51
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 105
    nop

    .line 106
    nop

    .line 107
    nop

    .line 108
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const-string v3, ""

    move v6, v4

    move-object v7, v5

    :goto_68
    if-ge v4, v2, :cond_128

    aget-object v8, v0, v4

    .line 109
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 110
    const-string v10, "DUMP TIMEOUT"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_127

    const-string v10, "Error dumping"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_127

    .line 111
    const-string v10, "Security exception"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8a

    goto/16 :goto_127

    .line 112
    :cond_8a
    if-nez v6, :cond_94

    const-string v6, "Dexopt state:"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    goto/16 :goto_123

    .line 114
    :cond_94
    const-string v10, "Package Usage Scores:"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_128

    const-string v10, "SPEG state:"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a6

    goto/16 :goto_128

    .line 115
    :cond_a6
    sget-object v10, Lcom/samsung/android/settings/extended/ui/K4Art;->PACKAGE:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    .line 116
    const/16 v11, 0x5b

    invoke-virtual {v8, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    const/4 v11, 0x2

    if-gt v8, v11, :cond_d6

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->matches()Z

    move-result v8

    if-eqz v8, :cond_d6

    .line 117
    new-instance v7, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;

    invoke-direct {v7, v5}, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;-><init>(Lcom/samsung/android/settings/extended/ui/K4Art-IA;)V

    .line 118
    invoke-virtual {v10, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {p0, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    invoke-virtual {v10, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v8

    if-lez v8, :cond_123

    invoke-virtual {v10, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_123

    .line 120
    :cond_d6
    if-eqz v7, :cond_123

    iget-boolean v8, v7, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;->done:Z

    if-eqz v8, :cond_dd

    .line 121
    goto :goto_123

    .line 122
    :cond_dd
    const-string v8, "known secondary dex files:"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e8

    .line 123
    iput-boolean v1, v7, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;->done:Z

    goto :goto_123

    .line 124
    :cond_e8
    const-string v8, "path: "

    invoke-virtual {v9, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_ff

    .line 125
    iget-object v8, v7, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;->path:Ljava/lang/String;

    if-nez v8, :cond_fc

    const/4 v8, 0x6

    invoke-virtual {v9, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;->path:Ljava/lang/String;

    goto :goto_123

    .line 126
    :cond_fc
    iput-boolean v1, v7, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;->done:Z

    goto :goto_123

    .line 127
    :cond_ff
    iget-object v8, v7, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;->path:Ljava/lang/String;

    if-eqz v8, :cond_123

    const-string v8, "[primary-abi]"

    invoke-virtual {v9, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_123

    .line 128
    sget-object v8, Lcom/samsung/android/settings/extended/ui/K4Art;->STATUS:Ljava/util/regex/Pattern;

    invoke-virtual {v8, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    .line 129
    invoke-virtual {v8}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_123

    invoke-virtual {v8, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/samsung/android/settings/extended/ui/K4Art;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;->word:Ljava/lang/String;

    iput-boolean v1, v7, Lcom/samsung/android/settings/extended/ui/K4Art$Entry;->done:Z

    .line 108
    :cond_123
    :goto_123
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_68

    .line 111
    :cond_127
    :goto_127
    return-object v5

    .line 132
    :cond_128
    :goto_128
    invoke-virtual {v3, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_12f

    move-object v5, p0

    :cond_12f
    return-object v5

    .line 103
    :cond_130
    :goto_130
    return-object v5

    .line 95
    :catchall_131
    move-exception p0

    :try_start_132
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_135
    .catchall {:try_start_132 .. :try_end_135} :catchall_136

    goto :goto_13a

    :catchall_136
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_13a
    throw p0
.end method

.method public static summary(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 46
    new-instance v0, Ljava/io/File;

    const-string v1, "/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Art;->summary(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static summary(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .registers 7

    .line 50
    const/4 v0, 0x0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    .line 51
    filled-new-array {v0}, [Ljava/lang/Process;

    move-result-object v0

    .line 52
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/samsung/android/settings/extended/ui/K4Art$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Art$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/io/File;[Ljava/lang/Process;[Ljava/lang/String;)V

    const-string p0, "k4-art"

    invoke-direct {v2, v3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 70
    const/4 p0, 0x1

    invoke-virtual {v2, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 71
    nop

    .line 73
    const/4 p1, 0x0

    :try_start_1b
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 74
    sget-wide v3, Lcom/samsung/android/settings/extended/ui/K4Art;->boxMillis:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/Thread;->join(J)V

    .line 76
    invoke-virtual {v2}, Ljava/lang/Thread;->isAlive()Z

    move-result v2
    :try_end_27
    .catch Ljava/lang/InterruptedException; {:try_start_1b .. :try_end_27} :catch_39
    .catchall {:try_start_1b .. :try_end_27} :catchall_37

    .line 80
    xor-int/2addr p0, v2

    monitor-enter v0

    :try_start_29
    aget-object v2, v0, p1

    if-eqz v2, :cond_32

    aget-object v2, v0, p1

    invoke-virtual {v2}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    :cond_32
    monitor-exit v0

    .line 81
    goto :goto_4d

    .line 80
    :catchall_34
    move-exception p0

    monitor-exit v0
    :try_end_36
    .catchall {:try_start_29 .. :try_end_36} :catchall_34

    throw p0

    :catchall_37
    move-exception p0

    goto :goto_85

    .line 77
    :catch_39
    move-exception p0

    .line 78
    :try_start_3a
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V
    :try_end_41
    .catchall {:try_start_3a .. :try_end_41} :catchall_37

    .line 80
    monitor-enter v0

    :try_start_42
    aget-object p0, v0, p1

    if-eqz p0, :cond_4b

    aget-object p0, v0, p1

    invoke-virtual {p0}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    :cond_4b
    monitor-exit v0
    :try_end_4c
    .catchall {:try_start_42 .. :try_end_4c} :catchall_82

    .line 81
    move p0, p1

    .line 82
    :goto_4d
    if-eqz p0, :cond_56

    aget-object p0, v1, p1

    if-eqz p0, :cond_56

    aget-object p0, v1, p1

    return-object p0

    .line 83
    :cond_56
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 84
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Art;->NAMED:[[Ljava/lang/String;

    array-length v1, v0

    move v2, p1

    :goto_5f
    if-ge v2, v1, :cond_77

    aget-object v3, v0, v2

    const-string v4, "art_"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v3, v3, p1

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "=unknown\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_5f

    .line 85
    :cond_77
    const-string p1, "art_system_apps=unknown\nart_user_apps=unknown\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 80
    :catchall_82
    move-exception p0

    :try_start_83
    monitor-exit v0
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_82

    throw p0

    :goto_85
    monitor-enter v0

    :try_start_86
    aget-object v1, v0, p1

    if-eqz v1, :cond_8f

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    :cond_8f
    monitor-exit v0
    :try_end_90
    .catchall {:try_start_86 .. :try_end_90} :catchall_91

    .line 81
    throw p0

    .line 80
    :catchall_91
    move-exception p0

    :try_start_92
    monitor-exit v0
    :try_end_93
    .catchall {:try_start_92 .. :try_end_93} :catchall_91

    throw p0
.end method

.method private static word(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 136
    const-string v0, "run-from-apk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_41

    const-string v1, "io-error"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_41

    .line 137
    const-string v1, "extract"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_41

    const-string v1, "error"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    goto :goto_41

    .line 138
    :cond_21
    const-string v0, "assume-verified"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const-string p0, "verify"

    return-object p0

    .line 139
    :cond_2c
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Art;->WORDS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_30
    if-ge v2, v1, :cond_3e

    aget-object v3, v0, v2

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3b

    return-object v3

    :cond_3b
    add-int/lit8 v2, v2, 0x1

    goto :goto_30

    .line 140
    :cond_3e
    const-string p0, "other"

    return-object p0

    .line 137
    :cond_41
    :goto_41
    return-object v0
.end method
