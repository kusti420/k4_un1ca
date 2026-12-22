.class final Lorg/ichthys/abyss/ModulePackage;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/ModulePackage$Entry;,
        Lorg/ichthys/abyss/ModulePackage$Refused;
    }
.end annotation


# static fields
.field private static final LINE:Ljava/util/regex/Pattern;

.field static final LISTING_HEADER:Ljava/lang/String; = "#abyss-tree v1\n"

.field static final MAX_FILES:I = 0x100

.field static final MAX_FILE_BYTES:I = 0x100000

.field static final MAX_TOTAL_BYTES:I = 0x400000

.field static final NAMESPACE:Ljava/lang/String; = "abyss-app"

.field private static final SEGMENT:Ljava/util/regex/Pattern;


# instance fields
.field final files:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/ichthys/abyss/ModulePackage$Entry;",
            ">;"
        }
    .end annotation
.end field

.field final signatureFile:[B

.field final signer:Lorg/ichthys/abyss/SshSig$Signer;

.field final treeSha256:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "[A-Za-z0-9._-]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/ModulePackage;->SEGMENT:Ljava/util/regex/Pattern;

    const-string v0, "(644|755)\t([0-9a-f]{64})\t([0-9]{1,10})\t(.+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/ModulePackage;->LINE:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>(Ljava/util/Map;[BLjava/lang/String;Lorg/ichthys/abyss/SshSig$Signer;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/ichthys/abyss/ModulePackage$Entry;",
            ">;[B",
            "Ljava/lang/String;",
            "Lorg/ichthys/abyss/SshSig$Signer;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/ModulePackage;->files:Ljava/util/Map;

    iput-object p2, p0, Lorg/ichthys/abyss/ModulePackage;->signatureFile:[B

    iput-object p3, p0, Lorg/ichthys/abyss/ModulePackage;->treeSha256:Ljava/lang/String;

    iput-object p4, p0, Lorg/ichthys/abyss/ModulePackage;->signer:Lorg/ichthys/abyss/SshSig$Signer;

    return-void
.end method

.method private static checkPath(Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModulePackage$Refused;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "A file name in it is not allowed: \"%1$s\"."

    if-nez v0, :cond_4d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0xc8

    if-gt v0, v2, :cond_4d

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4d

    const/4 v2, -0x1

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_1f
    if-ge v3, v2, :cond_4c

    aget-object v4, v0, v3

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_42

    const-string v5, ".."

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_42

    sget-object v5, Lorg/ichthys/abyss/ModulePackage;->SEGMENT:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-eqz v4, :cond_42

    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    :cond_42
    new-instance v0, Lorg/ichthys/abyss/ModulePackage$Refused;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_4c
    return-void

    :cond_4d
    new-instance v0, Lorg/ichthys/abyss/ModulePackage$Refused;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method private static compareUtf8(Ljava/lang/String;Ljava/lang/String;)I
    .registers 5

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const/4 v0, 0x0

    :goto_d
    array-length v1, p0

    array-length v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v0, v1, :cond_24

    aget-byte v1, p0, v0

    and-int/lit16 v1, v1, 0xff

    aget-byte v2, p1, v0

    and-int/lit16 v2, v2, 0xff

    sub-int/2addr v1, v2

    if-eqz v1, :cond_21

    return v1

    :cond_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_24
    array-length p0, p0

    array-length p1, p1

    sub-int/2addr p0, p1

    return p0
.end method

.method static read(Ljava/io/InputStream;)Lorg/ichthys/abyss/ModulePackage;
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/ichthys/abyss/ModulePackage$Refused;
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v1, Ljava/util/zip/ZipInputStream;

    move-object/from16 v2, p0

    invoke-direct {v1, v2}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    const-wide/16 v2, 0x0

    :goto_e
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v4

    const/4 v5, 0x1

    const/16 v6, 0x100

    const/4 v7, 0x0

    if-eqz v4, :cond_80

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_37

    const-string v4, "/"

    invoke-virtual {v8, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_33

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v5

    invoke-virtual {v8, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    :cond_33
    invoke-static {v8}, Lorg/ichthys/abyss/ModulePackage;->checkPath(Ljava/lang/String;)V

    goto :goto_e

    :cond_37
    invoke-static {v8}, Lorg/ichthys/abyss/ModulePackage;->checkPath(Ljava/lang/String;)V

    invoke-interface {v0, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_74

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v4

    if-gt v4, v6, :cond_64

    const/high16 v4, 0x100000

    invoke-static {v1, v4, v8}, Lorg/ichthys/abyss/ModulePackage;->readBounded(Ljava/io/InputStream;ILjava/lang/String;)[B

    move-result-object v4

    array-length v5, v4

    int-to-long v5, v5

    add-long/2addr v2, v5

    const-wide/32 v5, 0x500000

    cmp-long v5, v2, v5

    if-gtz v5, :cond_5a

    invoke-interface {v0, v8, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    :cond_5a
    new-instance v0, Lorg/ichthys/abyss/ModulePackage$Refused;

    const-string v1, "Too big (at most 4 MiB)."

    new-array v2, v7, [Ljava/lang/Object;

    invoke-direct {v0, v1, v2}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_64
    new-instance v0, Lorg/ichthys/abyss/ModulePackage$Refused;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Too many files (at most %1$s)."

    invoke-direct {v0, v2, v1}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_74
    new-instance v0, Lorg/ichthys/abyss/ModulePackage$Refused;

    const-string v1, "The file has \"%1$s\" twice."

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_80
    const-string v1, "SIGNATURE"

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-eqz v1, :cond_1d5

    new-instance v4, Ljava/lang/String;

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v1, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v8, "-----BEGIN SSH SIGNATURE-----"

    invoke-virtual {v4, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    if-ltz v8, :cond_1ca

    const-string v9, "#abyss-tree v1\n"

    invoke-virtual {v4, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1ca

    invoke-virtual {v4, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v9, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10}, Ljava/util/LinkedHashMap;-><init>()V

    const/16 v11, 0xf

    invoke-virtual {v4, v11, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    const-string v12, "\n"

    const/4 v13, -0x1

    invoke-virtual {v11, v12, v13}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    move v13, v7

    :goto_bf
    array-length v14, v11

    if-ge v13, v14, :cond_164

    aget-object v14, v11, v13

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_d0

    array-length v15, v11

    sub-int/2addr v15, v5

    if-ne v13, v15, :cond_d0

    goto/16 :goto_164

    :cond_d0
    sget-object v15, Lorg/ichthys/abyss/ModulePackage;->LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v15, v14}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v14

    invoke-virtual {v14}, Ljava/util/regex/Matcher;->matches()Z

    move-result v15

    if-eqz v15, :cond_150

    const/4 v15, 0x4

    invoke-virtual {v14, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lorg/ichthys/abyss/ModulePackage;->checkPath(Ljava/lang/String;)V

    if-eqz v12, :cond_f7

    invoke-static {v12, v15}, Lorg/ichthys/abyss/ModulePackage;->compareUtf8(Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    if-gez v12, :cond_ed

    goto :goto_f7

    :cond_ed
    new-instance v0, Lorg/ichthys/abyss/ModulePackage$Refused;

    const-string v1, "SIGNATURE lists files out of order."

    new-array v2, v7, [Ljava/lang/Object;

    invoke-direct {v0, v1, v2}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_f7
    :goto_f7
    invoke-interface {v0, v15}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    if-eqz v12, :cond_144

    array-length v7, v12

    int-to-long v5, v7

    const/4 v7, 0x3

    invoke-virtual {v14, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v17

    cmp-long v5, v5, v17

    if-nez v5, :cond_138

    invoke-static {v12}, Lorg/ichthys/abyss/ModulePackage;->sha256([B)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    invoke-virtual {v14, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_138

    new-instance v5, Lorg/ichthys/abyss/ModulePackage$Entry;

    const-string v6, "755"

    const/4 v7, 0x1

    invoke-virtual {v14, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    invoke-direct {v5, v15, v6, v12}, Lorg/ichthys/abyss/ModulePackage$Entry;-><init>(Ljava/lang/String;Z[B)V

    invoke-interface {v10, v15, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v13, v13, 0x1

    move v5, v7

    move-object v12, v15

    const/16 v6, 0x100

    const/4 v7, 0x0

    goto :goto_bf

    :cond_138
    new-instance v0, Lorg/ichthys/abyss/ModulePackage$Refused;

    const-string v1, "\"%1$s\" was changed after it was signed."

    filled-new-array {v15}, [Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_144
    new-instance v0, Lorg/ichthys/abyss/ModulePackage$Refused;

    const-string v1, "\"%1$s\" is signed but missing from the file."

    filled-new-array {v15}, [Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_150
    new-instance v0, Lorg/ichthys/abyss/ModulePackage$Refused;

    const/16 v16, 0x2

    add-int/lit8 v13, v13, 0x2

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "SIGNATURE line %1$s is malformed."

    invoke-direct {v0, v2, v1}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_164
    :goto_164
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1b2

    invoke-interface {v10}, Ljava/util/Map;->size()I

    move-result v0

    const/16 v5, 0x100

    if-gt v0, v5, :cond_1a0

    const/high16 v0, 0x400000

    array-length v5, v1

    add-int/2addr v5, v0

    int-to-long v5, v5

    cmp-long v0, v2, v5

    if-gtz v0, :cond_1a0

    :try_start_17b
    invoke-virtual {v4, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "abyss-app"

    invoke-static {v0, v9, v2}, Lorg/ichthys/abyss/SshSig;->verify(Ljava/lang/String;[BLjava/lang/String;)Lorg/ichthys/abyss/SshSig$Signer;

    move-result-object v0
    :try_end_185
    .catch Lorg/ichthys/abyss/SshSig$BadSignature; {:try_start_17b .. :try_end_185} :catch_18f

    new-instance v2, Lorg/ichthys/abyss/ModulePackage;

    invoke-static {v9}, Lorg/ichthys/abyss/ModulePackage;->sha256([B)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v10, v1, v3, v0}, Lorg/ichthys/abyss/ModulePackage;-><init>(Ljava/util/Map;[BLjava/lang/String;Lorg/ichthys/abyss/SshSig$Signer;)V

    return-object v2

    :catch_18f
    move-exception v0

    new-instance v1, Lorg/ichthys/abyss/ModulePackage$Refused;

    invoke-virtual {v0}, Lorg/ichthys/abyss/SshSig$BadSignature;->getMessage()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Signature not valid: %1$s."

    invoke-direct {v1, v2, v0}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    :cond_1a0
    new-instance v0, Lorg/ichthys/abyss/ModulePackage$Refused;

    const/16 v5, 0x100

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Too big (at most %1$s files, 4 MiB)."

    invoke-direct {v0, v2, v1}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_1b2
    new-instance v1, Lorg/ichthys/abyss/ModulePackage$Refused;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "\"%1$s\" is in the file but not signed."

    invoke-direct {v1, v2, v0}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v1

    :cond_1ca
    new-instance v0, Lorg/ichthys/abyss/ModulePackage$Refused;

    const-string v1, "SIGNATURE is not an Abyss app signature (#abyss-tree v1)."

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v0, v1, v2}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_1d5
    move v2, v7

    new-instance v0, Lorg/ichthys/abyss/ModulePackage$Refused;

    const-string v1, "Not signed: the file has no SIGNATURE."

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v0, v1, v2}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method private static readBounded(Ljava/io/InputStream;ILjava/lang/String;)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/ichthys/abyss/ModulePackage$Refused;
        }
    .end annotation

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [B

    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_26

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    if-gt v2, p1, :cond_1a

    goto :goto_9

    :cond_1a
    new-instance p0, Lorg/ichthys/abyss/ModulePackage$Refused;

    const-string p1, "\"%1$s\" is too big (at most 1 MiB)."

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/ModulePackage$Refused;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0

    :cond_26
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method static sha256([B)Ljava/lang/String;
    .registers 6

    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_2b

    aget-byte v3, p0, v2

    const-string v4, "%02x"

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_2b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2f
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_2f} :catch_30

    return-object p0

    :catch_30
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method text(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object p0, p0, Lorg/ichthys/abyss/ModulePackage;->files:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/ichthys/abyss/ModulePackage$Entry;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return-object p0

    :cond_c
    new-instance p1, Ljava/lang/String;

    iget-object p0, p0, Lorg/ichthys/abyss/ModulePackage$Entry;->data:[B

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p0, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p1
.end method
