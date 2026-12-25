.class final Lorg/ichthys/cause/Dump$Cut;
.super Ljava/io/FilterInputStream;
.source "Dump.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/cause/Dump;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Cut"
.end annotation


# instance fields
.field private left:I

.field private final start:J


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v0}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 39
    const p1, 0x5b8d80

    iput p1, p0, Lorg/ichthys/cause/Dump$Cut;->left:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/ichthys/cause/Dump$Cut;->start:J

    .line 40
    return-void
.end method


# virtual methods
.method public read([BII)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    iget v0, p0, Lorg/ichthys/cause/Dump$Cut;->left:I

    if-lez v0, :cond_27

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/ichthys/cause/Dump$Cut;->start:J

    sub-long/2addr v0, v2

    sget-wide v2, Lorg/ichthys/cause/Dump$P;->budgetNs:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_12

    goto :goto_27

    .line 43
    :cond_12
    iget v0, p0, Lorg/ichthys/cause/Dump$Cut;->left:I

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    invoke-super {p0, p1, p2, p3}, Ljava/io/FilterInputStream;->read([BII)I

    move-result p1

    iget p2, p0, Lorg/ichthys/cause/Dump$Cut;->left:I

    const/4 p3, 0x0

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    sub-int/2addr p2, p3

    iput p2, p0, Lorg/ichthys/cause/Dump$Cut;->left:I

    return p1

    .line 42
    :cond_27
    :goto_27
    const/4 p1, -0x1

    return p1
.end method
