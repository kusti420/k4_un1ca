.class final Lorg/ichthys/abyss/SshSig;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/SshSig$Buf;,
        Lorg/ichthys/abyss/SshSig$BadSignature;,
        Lorg/ichthys/abyss/SshSig$Signer;
    }
.end annotation


# static fields
.field static final BEGIN:Ljava/lang/String; = "-----BEGIN SSH SIGNATURE-----"

.field static final END:Ljava/lang/String; = "-----END SSH SIGNATURE-----"


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dearmor(Ljava/lang/String;)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/SshSig$BadSignature;
        }
    .end annotation

    const-string v0, "-----BEGIN SSH SIGNATURE-----"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const-string v1, "-----END SSH SIGNATURE-----"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v0, :cond_2f

    if-lt v1, v0, :cond_2f

    add-int/lit8 v0, v0, 0x1d

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\s+"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :try_start_1e
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object p0
    :try_end_26
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1e .. :try_end_26} :catch_27

    return-object p0

    :catch_27
    new-instance p0, Lorg/ichthys/abyss/SshSig$BadSignature;

    const-string v0, "signature block is not base64"

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2f
    new-instance p0, Lorg/ichthys/abyss/SshSig$BadSignature;

    const-string v0, "no SSH signature block"

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static derSignature(Ljava/math/BigInteger;Ljava/math/BigInteger;)[B
    .registers 6

    invoke-virtual {p0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p0

    invoke-virtual {p1}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p1

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    array-length v1, p0

    add-int/lit8 v1, v1, 0x4

    array-length v2, p1

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    array-length v2, p0

    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    array-length v2, p0

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    array-length p0, p1

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    array-length p0, p1

    invoke-virtual {v0, p1, v3, p0}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method static fingerprint([B)Ljava/lang/String;
    .registers 3

    const-string v0, "SHA256:"

    :try_start_2
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Base64$Encoder;->withoutPadding()Ljava/util/Base64$Encoder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_24
    .catch Ljava/security/GeneralSecurityException; {:try_start_2 .. :try_end_24} :catch_25

    return-object p0

    :catch_25
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static putString(Ljava/io/ByteArrayOutputStream;[B)V
    .registers 4

    array-length v0, p1

    ushr-int/lit8 v0, v0, 0x18

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    array-length v0, p1

    ushr-int/lit8 v0, v0, 0x10

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    array-length v0, p1

    ushr-int/lit8 v0, v0, 0x8

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    array-length v0, p1

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    return-void
.end method

.method static verify(Ljava/lang/String;[BLjava/lang/String;)Lorg/ichthys/abyss/SshSig$Signer;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/SshSig$BadSignature;
        }
    .end annotation

    const-string v0, "Ed25519"

    const-string v1, "EC"

    const-string v2, "key type "

    invoke-static {p0}, Lorg/ichthys/abyss/SshSig;->dearmor(Ljava/lang/String;)[B

    move-result-object p0

    new-instance v3, Lorg/ichthys/abyss/SshSig$Buf;

    invoke-direct {v3, p0}, Lorg/ichthys/abyss/SshSig$Buf;-><init>([B)V

    const/4 p0, 0x6

    invoke-virtual {v3, p0}, Lorg/ichthys/abyss/SshSig$Buf;->raw(I)[B

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const-string v6, "SSHSIG"

    invoke-virtual {v6, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-static {v4, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_267

    invoke-virtual {v3}, Lorg/ichthys/abyss/SshSig$Buf;->u32()J

    move-result-wide v4

    const-wide/16 v7, 0x1

    cmp-long v4, v4, v7

    if-nez v4, :cond_25f

    invoke-virtual {v3}, Lorg/ichthys/abyss/SshSig$Buf;->string()[B

    move-result-object v4

    new-instance v5, Ljava/lang/String;

    invoke-virtual {v3}, Lorg/ichthys/abyss/SshSig$Buf;->string()[B

    move-result-object v7

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v7, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v3}, Lorg/ichthys/abyss/SshSig$Buf;->string()[B

    new-instance v7, Ljava/lang/String;

    invoke-virtual {v3}, Lorg/ichthys/abyss/SshSig$Buf;->string()[B

    move-result-object v8

    sget-object v9, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v7, v8, v9}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v3}, Lorg/ichthys/abyss/SshSig$Buf;->string()[B

    move-result-object v3

    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_23e

    :try_start_53
    const-string v5, "sha512"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5e

    const-string v5, "SHA-512"

    goto :goto_6b

    :cond_5e
    const-string v5, "sha256"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_69

    const-string v5, "SHA-256"

    goto :goto_6b

    :cond_69
    const-string v5, "none"

    :goto_6b
    invoke-static {v5}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p1
    :try_end_73
    .catch Ljava/security/GeneralSecurityException; {:try_start_53 .. :try_end_73} :catch_232

    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v8, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    const/4 v8, 0x0

    invoke-virtual {v5, v6, v8, p0}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-static {v5, p0}, Lorg/ichthys/abyss/SshSig;->putString(Ljava/io/ByteArrayOutputStream;[B)V

    new-array p0, v8, [B

    invoke-static {v5, p0}, Lorg/ichthys/abyss/SshSig;->putString(Ljava/io/ByteArrayOutputStream;[B)V

    sget-object p0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v7, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-static {v5, p0}, Lorg/ichthys/abyss/SshSig;->putString(Ljava/io/ByteArrayOutputStream;[B)V

    invoke-static {v5, p1}, Lorg/ichthys/abyss/SshSig;->putString(Ljava/io/ByteArrayOutputStream;[B)V

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    new-instance p1, Lorg/ichthys/abyss/SshSig$Buf;

    invoke-direct {p1, v4}, Lorg/ichthys/abyss/SshSig$Buf;-><init>([B)V

    new-instance p2, Ljava/lang/String;

    invoke-virtual {p1}, Lorg/ichthys/abyss/SshSig$Buf;->string()[B

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {p2, v5, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v5, Lorg/ichthys/abyss/SshSig$Buf;

    invoke-direct {v5, v3}, Lorg/ichthys/abyss/SshSig$Buf;-><init>([B)V

    new-instance v3, Ljava/lang/String;

    invoke-virtual {v5}, Lorg/ichthys/abyss/SshSig$Buf;->string()[B

    move-result-object v6

    sget-object v7, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v3, v6, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v5}, Lorg/ichthys/abyss/SshSig$Buf;->string()[B

    move-result-object v5

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_216

    :try_start_ca
    const-string v3, "ecdsa-sha2-nistp256"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_164

    new-instance v0, Ljava/lang/String;

    invoke-virtual {p1}, Lorg/ichthys/abyss/SshSig$Buf;->string()[B

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p1}, Lorg/ichthys/abyss/SshSig$Buf;->string()[B

    move-result-object p1

    const-string v2, "nistp256"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15c

    array-length v0, p1

    const/16 v2, 0x41

    if-ne v0, v2, :cond_15c

    aget-byte v0, p1, v8

    const/4 v3, 0x4

    if-ne v0, v3, :cond_15c

    invoke-static {v1}, Ljava/security/AlgorithmParameters;->getInstance(Ljava/lang/String;)Ljava/security/AlgorithmParameters;

    move-result-object v0

    new-instance v3, Ljava/security/spec/ECGenParameterSpec;

    const-string v6, "secp256r1"

    invoke-direct {v3, v6}, Ljava/security/spec/ECGenParameterSpec;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/security/AlgorithmParameters;->init(Ljava/security/spec/AlgorithmParameterSpec;)V

    const-class v3, Ljava/security/spec/ECParameterSpec;

    invoke-virtual {v0, v3}, Ljava/security/AlgorithmParameters;->getParameterSpec(Ljava/lang/Class;)Ljava/security/spec/AlgorithmParameterSpec;

    move-result-object v0

    check-cast v0, Ljava/security/spec/ECParameterSpec;

    new-instance v3, Ljava/security/spec/ECPoint;

    new-instance v6, Ljava/math/BigInteger;

    const/4 v7, 0x1

    const/16 v8, 0x21

    invoke-static {p1, v7, v8}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v9

    invoke-direct {v6, v7, v9}, Ljava/math/BigInteger;-><init>(I[B)V

    new-instance v9, Ljava/math/BigInteger;

    invoke-static {p1, v8, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    invoke-direct {v9, v7, p1}, Ljava/math/BigInteger;-><init>(I[B)V

    invoke-direct {v3, v6, v9}, Ljava/security/spec/ECPoint;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    invoke-static {v1}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object p1

    new-instance v1, Ljava/security/spec/ECPublicKeySpec;

    invoke-direct {v1, v3, v0}, Ljava/security/spec/ECPublicKeySpec;-><init>(Ljava/security/spec/ECPoint;Ljava/security/spec/ECParameterSpec;)V

    invoke-virtual {p1, v1}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p1

    new-instance v0, Lorg/ichthys/abyss/SshSig$Buf;

    invoke-direct {v0, v5}, Lorg/ichthys/abyss/SshSig$Buf;-><init>([B)V

    new-instance v1, Ljava/math/BigInteger;

    invoke-virtual {v0}, Lorg/ichthys/abyss/SshSig$Buf;->string()[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/math/BigInteger;-><init>([B)V

    new-instance v2, Ljava/math/BigInteger;

    invoke-virtual {v0}, Lorg/ichthys/abyss/SshSig$Buf;->string()[B

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/math/BigInteger;-><init>([B)V

    invoke-static {v1, v2}, Lorg/ichthys/abyss/SshSig;->derSignature(Ljava/math/BigInteger;Ljava/math/BigInteger;)[B

    move-result-object v0

    const-string v1, "SHA256withECDSA"

    invoke-static {v1}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    invoke-virtual {v1, p0}, Ljava/security/Signature;->update([B)V

    invoke-virtual {v1, v0}, Ljava/security/Signature;->verify([B)Z

    move-result p0

    goto :goto_1a6

    :cond_15c
    new-instance p0, Lorg/ichthys/abyss/SshSig$BadSignature;

    const-string p1, "bad nistp256 key"

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_164
    const-string v1, "ssh-ed25519"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e6

    invoke-virtual {p1}, Lorg/ichthys/abyss/SshSig$Buf;->string()[B

    move-result-object p1

    array-length v1, p1

    const/16 v2, 0x20

    if-ne v1, v2, :cond_1de

    array-length v1, v5

    const/16 v3, 0x40

    if-ne v1, v3, :cond_1de

    const/16 v1, 0x2c

    new-array v1, v1, [B

    const/16 v3, 0xc

    new-array v6, v3, [B

    fill-array-data v6, :array_270

    invoke-static {v6, v8, v1, v8, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {p1, v8, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_18b
    .catch Ljava/security/GeneralSecurityException; {:try_start_ca .. :try_end_18b} :catch_1fd
    .catch Ljava/lang/RuntimeException; {:try_start_ca .. :try_end_18b} :catch_1fd

    :try_start_18b
    invoke-static {v0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object p1

    new-instance v2, Ljava/security/spec/X509EncodedKeySpec;

    invoke-direct {v2, v1}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    invoke-virtual {p1, v2}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p1

    invoke-static {v0}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v0
    :try_end_19c
    .catch Ljava/security/GeneralSecurityException; {:try_start_18b .. :try_end_19c} :catch_1d6
    .catch Ljava/lang/RuntimeException; {:try_start_18b .. :try_end_19c} :catch_1fd

    :try_start_19c
    invoke-virtual {v0, p1}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    invoke-virtual {v0, p0}, Ljava/security/Signature;->update([B)V

    invoke-virtual {v0, v5}, Ljava/security/Signature;->verify([B)Z

    move-result p0
    :try_end_1a6
    .catch Ljava/security/GeneralSecurityException; {:try_start_19c .. :try_end_1a6} :catch_1fd
    .catch Ljava/lang/RuntimeException; {:try_start_19c .. :try_end_1a6} :catch_1fd

    :goto_1a6
    if-eqz p0, :cond_1ce

    new-instance p0, Lorg/ichthys/abyss/SshSig$Signer;

    invoke-static {v4}, Lorg/ichthys/abyss/SshSig;->fingerprint([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2, p1, v0}, Lorg/ichthys/abyss/SshSig$Signer;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_1ce
    new-instance p0, Lorg/ichthys/abyss/SshSig$BadSignature;

    const-string p1, "the signature does not match the files"

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_1d6
    :try_start_1d6
    new-instance p0, Lorg/ichthys/abyss/SshSig$BadSignature;

    const-string p1, "this phone can\'t check ed25519 signatures yet; sign with an ecdsa-sha2-nistp256 key"

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1de
    new-instance p0, Lorg/ichthys/abyss/SshSig$BadSignature;

    const-string p1, "bad ed25519 key or signature"

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1e6
    new-instance p0, Lorg/ichthys/abyss/SshSig$BadSignature;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " is not supported"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1fd
    .catch Ljava/security/GeneralSecurityException; {:try_start_1d6 .. :try_end_1fd} :catch_1fd
    .catch Ljava/lang/RuntimeException; {:try_start_1d6 .. :try_end_1fd} :catch_1fd

    :catch_1fd
    move-exception p0

    new-instance p1, Lorg/ichthys/abyss/SshSig$BadSignature;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "signature check failed: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_216
    new-instance p0, Lorg/ichthys/abyss/SshSig$BadSignature;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "signature type "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " does not match key "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_232
    new-instance p0, Lorg/ichthys/abyss/SshSig$BadSignature;

    const-string p1, "unknown hash "

    invoke-virtual {p1, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_23e
    new-instance p0, Lorg/ichthys/abyss/SshSig$BadSignature;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "signed for \""

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\", not \""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_25f
    new-instance p0, Lorg/ichthys/abyss/SshSig$BadSignature;

    const-string p1, "unknown SSH signature version"

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_267
    new-instance p0, Lorg/ichthys/abyss/SshSig$BadSignature;

    const-string p1, "not an SSH signature"

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :array_270
    .array-data 1
        0x30t
        0x2at
        0x30t
        0x5t
        0x6t
        0x3t
        0x2bt
        0x65t
        0x70t
        0x3t
        0x21t
        0x0t
    .end array-data
.end method
