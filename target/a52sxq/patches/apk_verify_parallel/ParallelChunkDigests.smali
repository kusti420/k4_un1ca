.class final Landroid/util/apk/ParallelChunkDigests;
.super Ljava/lang/Object;
.source "ParallelChunkDigests.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Landroid/util/apk/DataDigester;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/util/apk/ParallelChunkDigests$Job;
    }
.end annotation


# static fields
.field private static final CHUNK:I = 0x100000

.field private static final MAX_THREADS:I = 0x4

.field private static final MIN_CHUNKS:I = 0x10


# instance fields
.field private final mHelper:Z

.field private final mJob:Landroid/util/apk/ParallelChunkDigests$Job;

.field private mMds:[Ljava/security/MessageDigest;


# direct methods
.method private constructor <init>(Landroid/util/apk/ParallelChunkDigests$Job;Z)V
    .registers 3

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    .line 42
    iput-boolean p2, p0, Landroid/util/apk/ParallelChunkDigests;->mHelper:Z

    .line 43
    return-void
.end method

.method static compute([I[Landroid/util/apk/DataSource;)[[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/DigestException;
        }
    .end annotation

    .line 47
    invoke-static {}, Landroid/app/ActivityThread;->isSystem()Z

    move-result v0

    if-nez v0, :cond_8

    .line 48
    const/4 p0, 0x0

    return-object p0

    .line 50
    :cond_8
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p0, p1, v0}, Landroid/util/apk/ParallelChunkDigests;->compute([I[Landroid/util/apk/DataSource;I)[[B

    move-result-object p0

    return-object p0
.end method

.method static compute([I[Landroid/util/apk/DataSource;I)[[B
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/DigestException;
        }
    .end annotation

    .line 54
    new-instance v0, Landroid/util/apk/ParallelChunkDigests$Job;

    invoke-direct {v0}, Landroid/util/apk/ParallelChunkDigests$Job;-><init>()V

    .line 55
    array-length v1, p1

    new-array v1, v1, [I

    iput-object v1, v0, Landroid/util/apk/ParallelChunkDigests$Job;->firstChunk:[I

    .line 56
    nop

    .line 57
    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move v4, v3

    :goto_f
    array-length v5, p1

    const/4 v6, 0x0

    if-ge v4, v5, :cond_32

    .line 58
    iget-object v5, v0, Landroid/util/apk/ParallelChunkDigests$Job;->firstChunk:[I

    long-to-int v7, v1

    aput v7, v5, v4

    .line 59
    aget-object v5, p1, v4

    invoke-interface {v5}, Landroid/util/apk/DataSource;->size()J

    move-result-wide v7

    const-wide/32 v9, 0x100000

    add-long/2addr v7, v9

    const-wide/16 v11, 0x1

    sub-long/2addr v7, v11

    div-long/2addr v7, v9

    add-long/2addr v1, v7

    .line 60
    const-wide/32 v7, 0x1fffff

    cmp-long v5, v1, v7

    if-ltz v5, :cond_2f

    .line 61
    return-object v6

    .line 57
    :cond_2f
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 64
    :cond_32
    const/4 v4, 0x2

    if-lt p2, v4, :cond_137

    const-wide/16 v4, 0x10

    cmp-long v4, v1, v4

    if-gez v4, :cond_3d

    goto/16 :goto_137

    .line 67
    :cond_3d
    iput-object p0, v0, Landroid/util/apk/ParallelChunkDigests$Job;->algorithms:[I

    .line 68
    iput-object p1, v0, Landroid/util/apk/ParallelChunkDigests$Job;->contents:[Landroid/util/apk/DataSource;

    .line 69
    long-to-int p1, v1

    iput p1, v0, Landroid/util/apk/ParallelChunkDigests$Job;->chunks:I

    .line 70
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->getThreadPriority(I)I

    move-result p1

    iput p1, v0, Landroid/util/apk/ParallelChunkDigests$Job;->priority:I

    .line 71
    array-length p1, p0

    new-array p1, p1, [[B

    iput-object p1, v0, Landroid/util/apk/ParallelChunkDigests$Job;->digestsOfChunks:[[B

    .line 72
    move p1, v3

    :goto_54
    array-length v1, p0

    const/4 v2, 0x1

    if-ge p1, v1, :cond_75

    .line 73
    iget v1, v0, Landroid/util/apk/ParallelChunkDigests$Job;->chunks:I

    aget v4, p0, p1

    invoke-static {v4}, Landroid/util/apk/ApkSigningBlockUtils;->getContentDigestAlgorithmOutputSizeBytes(I)I

    move-result v4

    mul-int/2addr v1, v4

    add-int/lit8 v1, v1, 0x5

    new-array v1, v1, [B

    .line 74
    const/16 v4, 0x5a

    aput-byte v4, v1, v3

    .line 75
    iget v4, v0, Landroid/util/apk/ParallelChunkDigests$Job;->chunks:I

    invoke-static {v4, v1, v2}, Landroid/util/apk/ApkSigningBlockUtils;->setUnsignedInt32LittleEndian(I[BI)V

    .line 76
    iget-object v2, v0, Landroid/util/apk/ParallelChunkDigests$Job;->digestsOfChunks:[[B

    aput-object v1, v2, p1

    .line 72
    add-int/lit8 p1, p1, 0x1

    goto :goto_54

    .line 79
    :cond_75
    sub-int/2addr p2, v2

    new-array p1, p2, [Ljava/lang/Thread;

    .line 81
    move v1, v3

    :goto_79
    if-ge v1, p2, :cond_a2

    .line 82
    :try_start_7b
    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Landroid/util/apk/ParallelChunkDigests;

    invoke-direct {v5, v0, v2}, Landroid/util/apk/ParallelChunkDigests;-><init>(Landroid/util/apk/ParallelChunkDigests$Job;Z)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ApkDigest-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 83
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 84
    aput-object v4, p1, v1
    :try_end_9d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_7b .. :try_end_9d} :catch_a0

    .line 81
    add-int/lit8 v1, v1, 0x1

    goto :goto_79

    .line 86
    :catch_a0
    move-exception v1

    goto :goto_a3

    .line 88
    :cond_a2
    nop

    .line 89
    :goto_a3
    new-instance v1, Landroid/util/apk/ParallelChunkDigests;

    invoke-direct {v1, v0, v3}, Landroid/util/apk/ParallelChunkDigests;-><init>(Landroid/util/apk/ParallelChunkDigests$Job;Z)V

    invoke-virtual {v1}, Landroid/util/apk/ParallelChunkDigests;->run()V

    .line 90
    nop

    .line 91
    move v1, v3

    move v4, v1

    :goto_ae
    if-ge v1, p2, :cond_bf

    aget-object v5, p1, v1

    .line 92
    :goto_b2
    if-eqz v5, :cond_bc

    .line 94
    :try_start_b4
    invoke-virtual {v5}, Ljava/lang/Thread;->join()V
    :try_end_b7
    .catch Ljava/lang/InterruptedException; {:try_start_b4 .. :try_end_b7} :catch_b8

    .line 95
    goto :goto_bc

    .line 96
    :catch_b8
    move-exception v4

    .line 97
    nop

    .line 98
    move v4, v2

    goto :goto_b2

    .line 91
    :cond_bc
    :goto_bc
    add-int/lit8 v1, v1, 0x1

    goto :goto_ae

    .line 101
    :cond_bf
    if-eqz v4, :cond_c8

    .line 102
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 105
    :cond_c8
    iget-object p1, v0, Landroid/util/apk/ParallelChunkDigests$Job;->failure:Ljava/lang/Throwable;

    .line 106
    instance-of p2, p1, Ljava/security/DigestException;

    if-nez p2, :cond_134

    .line 108
    instance-of p2, p1, Ljava/lang/RuntimeException;

    if-nez p2, :cond_131

    .line 110
    instance-of p2, p1, Ljava/lang/Error;

    if-nez p2, :cond_12e

    .line 112
    if-nez p1, :cond_fd

    iget-object p2, v0, Landroid/util/apk/ParallelChunkDigests$Job;->done:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p2

    iget v1, v0, Landroid/util/apk/ParallelChunkDigests$Job;->chunks:I

    if-ne p2, v1, :cond_fd

    .line 115
    array-length p1, p0

    new-array p1, p1, [[B

    .line 116
    nop

    :goto_e6
    array-length p2, p0

    if-ge v3, p2, :cond_fc

    .line 117
    aget p2, p0, v3

    invoke-static {p2}, Landroid/util/apk/ParallelChunkDigests;->newDigest(I)Ljava/security/MessageDigest;

    move-result-object p2

    iget-object v1, v0, Landroid/util/apk/ParallelChunkDigests$Job;->digestsOfChunks:[[B

    aget-object v1, v1, v3

    invoke-virtual {p2, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p2

    aput-object p2, p1, v3

    .line 116
    add-int/lit8 v3, v3, 0x1

    goto :goto_e6

    .line 119
    :cond_fc
    return-object p1

    .line 113
    :cond_fd
    new-instance p0, Ljava/security/DigestException;

    iget-object p2, v0, Landroid/util/apk/ParallelChunkDigests$Job;->done:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p2

    iget v0, v0, Landroid/util/apk/ParallelChunkDigests$Job;->chunks:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Digested "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " of "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " chunks"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Ljava/security/DigestException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    .line 111
    :cond_12e
    check-cast p1, Ljava/lang/Error;

    throw p1

    .line 109
    :cond_131
    check-cast p1, Ljava/lang/RuntimeException;

    throw p1

    .line 107
    :cond_134
    check-cast p1, Ljava/security/DigestException;

    throw p1

    .line 65
    :cond_137
    :goto_137
    return-object v6
.end method

.method private digest(I)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/DigestException;
        }
    .end annotation

    .line 152
    iget-object v0, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    iget-object v0, v0, Landroid/util/apk/ParallelChunkDigests$Job;->contents:[Landroid/util/apk/DataSource;

    array-length v0, v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 153
    :goto_7
    iget-object v2, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    iget-object v2, v2, Landroid/util/apk/ParallelChunkDigests$Job;->firstChunk:[I

    aget v2, v2, v0

    if-le v2, p1, :cond_12

    .line 154
    add-int/lit8 v0, v0, -0x1

    goto :goto_7

    .line 156
    :cond_12
    iget-object v2, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    iget-object v2, v2, Landroid/util/apk/ParallelChunkDigests$Job;->contents:[Landroid/util/apk/DataSource;

    aget-object v2, v2, v0

    .line 157
    iget-object v3, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    iget-object v3, v3, Landroid/util/apk/ParallelChunkDigests$Job;->firstChunk:[I

    aget v3, v3, v0

    sub-int v3, p1, v3

    int-to-long v3, v3

    const-wide/32 v5, 0x100000

    mul-long/2addr v3, v5

    .line 158
    invoke-interface {v2}, Landroid/util/apk/DataSource;->size()J

    move-result-wide v7

    sub-long/2addr v7, v3

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v5, v5

    .line 159
    const/4 v6, 0x5

    new-array v7, v6, [B

    .line 160
    const/16 v8, -0x5b

    const/4 v9, 0x0

    aput-byte v8, v7, v9

    .line 161
    invoke-static {v5, v7, v1}, Landroid/util/apk/ApkSigningBlockUtils;->setUnsignedInt32LittleEndian(I[BI)V

    .line 162
    iget-object v1, p0, Landroid/util/apk/ParallelChunkDigests;->mMds:[Ljava/security/MessageDigest;

    array-length v8, v1

    move v10, v9

    :goto_3e
    if-ge v10, v8, :cond_48

    aget-object v11, v1, v10

    .line 163
    invoke-virtual {v11, v7}, Ljava/security/MessageDigest;->update([B)V

    .line 162
    add-int/lit8 v10, v10, 0x1

    goto :goto_3e

    .line 166
    :cond_48
    :try_start_48
    invoke-interface {v2, p0, v3, v4, v5}, Landroid/util/apk/DataSource;->feedIntoDataDigester(Landroid/util/apk/DataDigester;JI)V
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_4b} :catch_9e

    .line 169
    nop

    .line 170
    nop

    :goto_4d
    iget-object v0, p0, Landroid/util/apk/ParallelChunkDigests;->mMds:[Ljava/security/MessageDigest;

    array-length v0, v0

    if-ge v9, v0, :cond_9d

    .line 171
    iget-object v0, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    iget-object v0, v0, Landroid/util/apk/ParallelChunkDigests$Job;->algorithms:[I

    aget v0, v0, v9

    invoke-static {v0}, Landroid/util/apk/ApkSigningBlockUtils;->getContentDigestAlgorithmOutputSizeBytes(I)I

    move-result v0

    .line 172
    iget-object v1, p0, Landroid/util/apk/ParallelChunkDigests;->mMds:[Ljava/security/MessageDigest;

    aget-object v1, v1, v9

    iget-object v2, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    iget-object v2, v2, Landroid/util/apk/ParallelChunkDigests$Job;->digestsOfChunks:[[B

    aget-object v2, v2, v9

    mul-int v3, p1, v0

    add-int/2addr v3, v6

    invoke-virtual {v1, v2, v3, v0}, Ljava/security/MessageDigest;->digest([BII)I

    move-result v1

    .line 173
    if-ne v1, v0, :cond_72

    .line 170
    add-int/lit8 v9, v9, 0x1

    goto :goto_4d

    .line 174
    :cond_72
    new-instance p1, Ljava/lang/RuntimeException;

    iget-object v0, p0, Landroid/util/apk/ParallelChunkDigests;->mMds:[Ljava/security/MessageDigest;

    aget-object v0, v0, v9

    invoke-virtual {v0}, Ljava/security/MessageDigest;->getAlgorithm()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected output size of "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " digest: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 177
    :cond_9d
    return-void

    .line 167
    :catch_9e
    move-exception v1

    .line 168
    new-instance v2, Ljava/security/DigestException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to digest chunk #"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " of section #"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1, v1}, Ljava/security/DigestException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private static newDigest(I)Ljava/security/MessageDigest;
    .registers 4

    .line 123
    invoke-static {p0}, Landroid/util/apk/ApkSigningBlockUtils;->getContentDigestAlgorithmJcaDigestAlgorithm(I)Ljava/lang/String;

    move-result-object p0

    .line 125
    :try_start_4
    invoke-static {p0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p0
    :try_end_8
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_4 .. :try_end_8} :catch_9

    return-object p0

    .line 126
    :catch_9
    move-exception v0

    .line 127
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " digest not supported"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public consume(Ljava/nio/ByteBuffer;)V
    .registers 7

    .line 181
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 182
    iget-object v0, p0, Landroid/util/apk/ParallelChunkDigests;->mMds:[Ljava/security/MessageDigest;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_9
    if-ge v3, v1, :cond_16

    aget-object v4, v0, v3

    .line 183
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    .line 184
    invoke-virtual {v4, p1}, Ljava/security/MessageDigest;->update(Ljava/nio/ByteBuffer;)V

    .line 182
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 186
    :cond_16
    return-void
.end method

.method public run()V
    .registers 4

    .line 134
    :try_start_0
    iget-boolean v0, p0, Landroid/util/apk/ParallelChunkDigests;->mHelper:Z

    if-eqz v0, :cond_b

    .line 135
    iget-object v0, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    iget v0, v0, Landroid/util/apk/ParallelChunkDigests$Job;->priority:I

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 137
    :cond_b
    iget-object v0, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    iget-object v0, v0, Landroid/util/apk/ParallelChunkDigests$Job;->algorithms:[I

    array-length v0, v0

    new-array v0, v0, [Ljava/security/MessageDigest;

    iput-object v0, p0, Landroid/util/apk/ParallelChunkDigests;->mMds:[Ljava/security/MessageDigest;

    .line 138
    const/4 v0, 0x0

    :goto_15
    iget-object v1, p0, Landroid/util/apk/ParallelChunkDigests;->mMds:[Ljava/security/MessageDigest;

    array-length v1, v1

    if-ge v0, v1, :cond_2b

    .line 139
    iget-object v1, p0, Landroid/util/apk/ParallelChunkDigests;->mMds:[Ljava/security/MessageDigest;

    iget-object v2, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    iget-object v2, v2, Landroid/util/apk/ParallelChunkDigests$Job;->algorithms:[I

    aget v2, v2, v0

    invoke-static {v2}, Landroid/util/apk/ParallelChunkDigests;->newDigest(I)Ljava/security/MessageDigest;

    move-result-object v2

    aput-object v2, v1, v0

    .line 138
    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    .line 142
    :cond_2b
    :goto_2b
    iget-object v0, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    iget-object v0, v0, Landroid/util/apk/ParallelChunkDigests$Job;->failure:Ljava/lang/Throwable;

    if-nez v0, :cond_4a

    iget-object v0, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    iget-object v0, v0, Landroid/util/apk/ParallelChunkDigests$Job;->next:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    iget-object v1, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    iget v1, v1, Landroid/util/apk/ParallelChunkDigests$Job;->chunks:I

    if-ge v0, v1, :cond_4a

    .line 143
    invoke-direct {p0, v0}, Landroid/util/apk/ParallelChunkDigests;->digest(I)V

    .line 144
    iget-object v0, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    iget-object v0, v0, Landroid/util/apk/ParallelChunkDigests$Job;->done:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
    :try_end_49
    .catchall {:try_start_0 .. :try_end_49} :catchall_4b

    goto :goto_2b

    .line 148
    :cond_4a
    goto :goto_50

    .line 146
    :catchall_4b
    move-exception v0

    .line 147
    iget-object v1, p0, Landroid/util/apk/ParallelChunkDigests;->mJob:Landroid/util/apk/ParallelChunkDigests$Job;

    iput-object v0, v1, Landroid/util/apk/ParallelChunkDigests$Job;->failure:Ljava/lang/Throwable;

    .line 149
    :goto_50
    return-void
.end method
