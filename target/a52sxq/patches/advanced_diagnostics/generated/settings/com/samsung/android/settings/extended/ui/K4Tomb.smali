.class final Lcom/samsung/android/settings/extended/ui/K4Tomb;
.super Ljava/lang/Object;
.source "K4Tomb.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/ui/K4Tomb$Field;
    }
.end annotation


# static fields
.field private static final FUNCTION:Ljava/util/regex/Pattern;

.field static final LIMIT:I = 0x800000

.field private static final NAME:Ljava/util/regex/Pattern;

.field private static final PLACE:Ljava/util/regex/Pattern;

.field private static final PLUMBING:Ljava/util/regex/Pattern;


# instance fields
.field crashed:I

.field pid:I

.field signal:Ljava/lang/String;

.field final threads:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 53
    const-string v0, "/(system|system_ext|vendor|product|odm|apex)/.*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->PLACE:Ljava/util/regex/Pattern;

    .line 54
    const-string v0, "[A-Za-z0-9_.@+-]{1,90}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->NAME:Ljava/util/regex/Pattern;

    .line 55
    const-string v0, "[A-Za-z0-9_:~<>*&, ()\\[\\]-]{1,300}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->FUNCTION:Ljava/util/regex/Pattern;

    .line 118
    const-string v0, "(libc|libc\\+\\+|libutils|libhidlbase|libbinder|libbinder_ndk|linker64)\\.so .*|other_library"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->PLUMBING:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const-string v0, "unknown"

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->signal:Ljava/lang/String;

    .line 23
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->threads:Ljava/util/Map;

    .line 118
    return-void
.end method

.method private static all(Ljava/io/InputStream;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 110
    const/16 v1, 0x4000

    new-array v1, v1, [B

    .line 111
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_24

    .line 112
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 113
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    const/high16 v3, 0x800000

    if-gt v2, v3, :cond_1c

    goto :goto_9

    :cond_1c
    new-instance p0, Ljava/io/IOException;

    const-string v0, "too large"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 115
    :cond_24
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method static entry(Ljava/io/InputStream;)Lcom/samsung/android/settings/extended/ui/K4Tomb;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->all(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 97
    array-length v0, p0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-le v0, v1, :cond_28

    aget-byte v0, p0, v2

    const/16 v1, 0x1f

    if-ne v0, v1, :cond_28

    const/4 v0, 0x1

    aget-byte v0, p0, v0

    const/16 v1, -0x75

    if-ne v0, v1, :cond_28

    .line 98
    :try_start_17
    new-instance v0, Ljava/util/zip/GZIPInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->all(Ljava/io/InputStream;)[B

    move-result-object p0
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_25} :catch_26

    .line 99
    goto :goto_28

    :catch_26
    move-exception p0

    return-object v3

    .line 101
    :cond_28
    :goto_28
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->parse([B)Lcom/samsung/android/settings/extended/ui/K4Tomb;

    move-result-object v0

    .line 102
    if-eqz v0, :cond_2f

    return-object v0

    .line 103
    :cond_2f
    filled-new-array {v3}, [[B

    move-result-object v0

    .line 104
    :try_start_33
    new-instance v1, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda5;

    invoke-direct {v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda5;-><init>([[B)V

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->fields([BLcom/samsung/android/settings/extended/ui/K4Tomb$Field;)V
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_3b} :catch_48

    .line 105
    nop

    .line 106
    aget-object p0, v0, v2

    if-nez p0, :cond_41

    goto :goto_47

    :cond_41
    aget-object p0, v0, v2

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->parse([B)Lcom/samsung/android/settings/extended/ui/K4Tomb;

    move-result-object v3

    :goto_47
    return-object v3

    .line 105
    :catch_48
    move-exception p0

    return-object v3
.end method

.method private static fields([BLcom/samsung/android/settings/extended/ui/K4Tomb$Field;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput v2, v1, v2

    .line 30
    :goto_6
    aget v3, v1, v2

    array-length v4, p0

    if-ge v3, v4, :cond_6b

    .line 31
    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->number([B[I)J

    move-result-wide v3

    .line 32
    const/4 v5, 0x3

    ushr-long v5, v3, v5

    long-to-int v5, v5

    const-wide/16 v6, 0x7

    and-long/2addr v3, v6

    long-to-int v3, v3

    .line 33
    if-eqz v5, :cond_63

    .line 34
    if-nez v3, :cond_24

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->number([B[I)J

    move-result-wide v3

    const/4 v6, 0x0

    invoke-interface {p1, v5, v3, v4, v6}, Lcom/samsung/android/settings/extended/ui/K4Tomb$Field;->at(IJ[B)V

    goto :goto_6

    .line 35
    :cond_24
    const/4 v4, 0x2

    if-ne v3, v4, :cond_2c

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->number([B[I)J

    move-result-wide v3

    goto :goto_39

    :cond_2c
    if-ne v3, v0, :cond_31

    const-wide/16 v3, 0x8

    goto :goto_39

    :cond_31
    const/4 v4, 0x5

    if-ne v3, v4, :cond_37

    const-wide/16 v3, 0x4

    goto :goto_39

    :cond_37
    const-wide/16 v3, -0x1

    .line 36
    :goto_39
    const-wide/16 v6, 0x0

    cmp-long v8, v3, v6

    if-ltz v8, :cond_5b

    array-length v8, p0

    aget v9, v1, v2

    sub-int/2addr v8, v9

    int-to-long v8, v8

    cmp-long v8, v3, v8

    if-gtz v8, :cond_5b

    .line 37
    aget v8, v1, v2

    aget v9, v1, v2

    long-to-int v3, v3

    add-int/2addr v9, v3

    invoke-static {p0, v8, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 38
    aget v8, v1, v2

    add-int/2addr v8, v3

    aput v8, v1, v2

    .line 39
    invoke-interface {p1, v5, v6, v7, v4}, Lcom/samsung/android/settings/extended/ui/K4Tomb$Field;->at(IJ[B)V

    .line 40
    goto :goto_6

    .line 36
    :cond_5b
    new-instance p0, Ljava/io/IOException;

    const-string p1, "size"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 33
    :cond_63
    new-instance p0, Ljava/io/IOException;

    const-string p1, "field"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 41
    :cond_6b
    return-void
.end method

.method private static frame([B)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    const-string v0, ""

    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 58
    new-instance v1, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda0;-><init>([Ljava/lang/String;)V

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->fields([BLcom/samsung/android/settings/extended/ui/K4Tomb$Field;)V

    .line 62
    const/4 p0, 0x1

    aget-object v1, v0, p0

    aget-object v2, v0, p0

    const/16 v3, 0x2f

    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/2addr v2, p0

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 63
    sget-object v2, Lcom/samsung/android/settings/extended/ui/K4Tomb;->PLACE:Ljava/util/regex/Pattern;

    aget-object p0, v0, p0

    invoke-virtual {v2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_74

    sget-object p0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->NAME:Ljava/util/regex/Pattern;

    invoke-virtual {p0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-nez p0, :cond_39

    goto :goto_74

    .line 65
    :cond_39
    const/4 p0, 0x0

    aget-object v2, v0, p0

    const/16 v3, 0x28

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 66
    if-lez v2, :cond_4b

    aget-object v0, v0, p0

    invoke-virtual {v0, p0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_4d

    :cond_4b
    aget-object p0, v0, p0

    .line 67
    :goto_4d
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->FUNCTION:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_5a

    goto :goto_5c

    :cond_5a
    const-string p0, "unnamed"

    :goto_5c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 63
    :cond_74
    :goto_74
    const-string p0, "other_library"

    return-object p0
.end method

.method static synthetic lambda$entry$0([[BIJ[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    const/4 p2, 0x1

    if-ne p1, p2, :cond_8

    if-eqz p4, :cond_8

    const/4 p1, 0x0

    aput-object p4, p0, p1

    :cond_8
    return-void
.end method

.method static synthetic lambda$frame$0([Ljava/lang/String;IJ[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    const/4 p2, 0x4

    if-ne p1, p2, :cond_f

    if-eqz p4, :cond_f

    new-instance p2, Ljava/lang/String;

    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, p4, p3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 p3, 0x0

    aput-object p2, p0, p3

    .line 60
    :cond_f
    const/4 p2, 0x6

    if-ne p1, p2, :cond_1e

    if-eqz p4, :cond_1e

    new-instance p1, Ljava/lang/String;

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p4, p2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 p2, 0x1

    aput-object p1, p0, p2

    .line 61
    :cond_1e
    return-void
.end method

.method static synthetic lambda$parse$0(Lcom/samsung/android/settings/extended/ui/K4Tomb;IJ[B)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    const/4 v0, 0x5

    if-ne p1, v0, :cond_8

    if-nez p4, :cond_8

    long-to-int v0, p2

    iput v0, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->pid:I

    .line 75
    :cond_8
    const/4 v0, 0x6

    if-ne p1, v0, :cond_10

    if-nez p4, :cond_10

    long-to-int p2, p2

    iput p2, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->crashed:I

    .line 76
    :cond_10
    const/16 p2, 0xa

    if-ne p1, p2, :cond_1e

    if-eqz p4, :cond_1e

    new-instance p2, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda1;-><init>(Lcom/samsung/android/settings/extended/ui/K4Tomb;)V

    invoke-static {p4, p2}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->fields([BLcom/samsung/android/settings/extended/ui/K4Tomb$Field;)V

    .line 79
    :cond_1e
    const/16 p2, 0x10

    if-ne p1, p2, :cond_2c

    if-eqz p4, :cond_2c

    new-instance p1, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda2;-><init>(Lcom/samsung/android/settings/extended/ui/K4Tomb;)V

    invoke-static {p4, p1}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->fields([BLcom/samsung/android/settings/extended/ui/K4Tomb$Field;)V

    .line 89
    :cond_2c
    return-void
.end method

.method static synthetic lambda$parse$1(Lcom/samsung/android/settings/extended/ui/K4Tomb;IJ[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    const/4 p2, 0x2

    if-ne p1, p2, :cond_16

    if-eqz p4, :cond_16

    new-instance p1, Ljava/lang/String;

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p4, p2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string p2, "SIG[A-Z0-9]{2,10}"

    invoke-virtual {p1, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_16

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->signal:Ljava/lang/String;

    .line 78
    :cond_16
    return-void
.end method

.method static synthetic lambda$parse$2(Lcom/samsung/android/settings/extended/ui/K4Tomb;IJ[B)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    const/4 p2, 0x2

    if-ne p1, p2, :cond_24

    if-nez p4, :cond_6

    goto :goto_24

    .line 81
    :cond_6
    const/4 p1, 0x0

    filled-new-array {p1}, [I

    move-result-object p2

    .line 82
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 83
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda4;

    invoke-direct {v0, p2, p3}, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda4;-><init>([ILjava/util/List;)V

    invoke-static {p4, v0}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->fields([BLcom/samsung/android/settings/extended/ui/K4Tomb$Field;)V

    .line 87
    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->threads:Ljava/util/Map;

    aget p1, p2, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    return-void

    .line 80
    :cond_24
    :goto_24
    return-void
.end method

.method static synthetic lambda$parse$3([ILjava/util/List;IJ[B)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    const/4 v0, 0x1

    if-ne p2, v0, :cond_9

    if-nez p5, :cond_9

    const/4 v0, 0x0

    long-to-int p3, p3

    aput p3, p0, v0

    .line 85
    :cond_9
    const/4 p0, 0x4

    if-ne p2, p0, :cond_1d

    if-eqz p5, :cond_1d

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    const/16 p2, 0x40

    if-ge p0, p2, :cond_1d

    invoke-static {p5}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->frame([B)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    :cond_1d
    return-void
.end method

.method private static number([B[I)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    nop

    .line 44
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    const/16 v4, 0x46

    if-ge v3, v4, :cond_29

    .line 45
    aget v4, p1, v2

    array-length v5, p0

    if-ge v4, v5, :cond_21

    .line 46
    aget v4, p1, v2

    add-int/lit8 v5, v4, 0x1

    aput v5, p1, v2

    aget-byte v4, p0, v4

    .line 47
    and-int/lit8 v5, v4, 0x7f

    int-to-long v5, v5

    shl-long/2addr v5, v3

    or-long/2addr v0, v5

    .line 48
    if-ltz v4, :cond_1e

    return-wide v0

    .line 44
    :cond_1e
    add-int/lit8 v3, v3, 0x7

    goto :goto_5

    .line 45
    :cond_21
    new-instance p0, Ljava/io/IOException;

    const-string p1, "end"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 50
    :cond_29
    new-instance p0, Ljava/io/IOException;

    const-string p1, "number"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static own(Ljava/util/List;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 120
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4Tomb;->PLUMBING:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-nez v1, :cond_4

    return-object v0

    .line 121
    :cond_1d
    const/4 p0, 0x0

    return-object p0
.end method

.method static parse([B)Lcom/samsung/android/settings/extended/ui/K4Tomb;
    .registers 4

    .line 71
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4Tomb;

    invoke-direct {v0}, Lcom/samsung/android/settings/extended/ui/K4Tomb;-><init>()V

    .line 73
    const/4 v1, 0x0

    :try_start_6
    new-instance v2, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0}, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda3;-><init>(Lcom/samsung/android/settings/extended/ui/K4Tomb;)V

    invoke-static {p0, v2}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->fields([BLcom/samsung/android/settings/extended/ui/K4Tomb$Field;)V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_e} :catch_1e
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_e} :catch_1e

    .line 90
    nop

    .line 91
    iget p0, v0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->pid:I

    if-lez p0, :cond_1c

    iget-object p0, v0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->threads:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object v0, v1

    :goto_1d
    return-object v0

    .line 90
    :catch_1e
    move-exception p0

    return-object v1
.end method


# virtual methods
.method text()Ljava/lang/String;
    .registers 9

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->signal:Ljava/lang/String;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->threads:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "signal="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " threads="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\ncrashed thread, innermost first\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 125
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->threads:Ljava/util/Map;

    iget v2, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->crashed:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 126
    const/4 v2, 0x0

    :goto_44
    const/16 v3, 0x8

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/16 v4, 0xa

    const-string v5, "  "

    if-ge v2, v3, :cond_68

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_44

    .line 127
    :cond_68
    const-string v1, "where the other threads stood (first function outside the system\'s basic libraries)\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    .line 129
    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->threads:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_7c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 130
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget v7, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb;->crashed:I

    if-ne v6, v7, :cond_98

    const/4 v3, 0x0

    goto :goto_a2

    :cond_98
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->own(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    .line 131
    :goto_a2
    if-eqz v3, :cond_b1

    const/4 v6, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v7, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$$ExternalSyntheticLambda0;

    invoke-direct {v7}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v3, v6, v7}, Ljava/util/Map;->merge(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    .line 132
    :cond_b1
    goto :goto_7c

    .line 133
    :cond_b2
    nop

    .line 134
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/16 v2, 0x1e

    :goto_bd
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_ee

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    add-int/lit8 v6, v2, -0x1

    if-lez v2, :cond_ec

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, "x "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_ec
    move v2, v6

    goto :goto_bd

    .line 135
    :cond_ee
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
