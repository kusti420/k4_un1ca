.class final Landroid/util/apk/ParallelChunkDigests$Job;
.super Ljava/lang/Object;
.source "ParallelChunkDigests.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/util/apk/ParallelChunkDigests;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Job"
.end annotation


# instance fields
.field algorithms:[I

.field chunks:I

.field contents:[Landroid/util/apk/DataSource;

.field digestsOfChunks:[[B

.field final done:Ljava/util/concurrent/atomic/AtomicInteger;

.field volatile failure:Ljava/lang/Throwable;

.field firstChunk:[I

.field final next:Ljava/util/concurrent/atomic/AtomicInteger;

.field priority:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Landroid/util/apk/ParallelChunkDigests$Job;->next:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 29
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Landroid/util/apk/ParallelChunkDigests$Job;->done:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 33
    return-void
.end method
