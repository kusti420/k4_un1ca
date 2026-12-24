.class final Lcom/samsung/android/settings/extended/ui/K4Failures$Count;
.super Ljava/lang/Object;
.source "K4Failures.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/ui/K4Failures;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Count"
.end annotation


# instance fields
.field ahead:I

.field day:I

.field newest:J

.field private final now:J

.field week:I


# direct methods
.method constructor <init>(J)V
    .registers 5

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->newest:J

    .line 41
    iput-wide p1, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->now:J

    return-void
.end method


# virtual methods
.method add(J)V
    .registers 5

    .line 43
    iget-wide v0, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->newest:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->newest:J

    .line 44
    iget-wide v0, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->now:J

    sub-long/2addr v0, p1

    .line 45
    const-wide/16 p1, 0x0

    cmp-long p1, v0, p1

    if-gez p1, :cond_18

    iget p1, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->ahead:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->ahead:I

    return-void

    .line 46
    :cond_18
    const-wide/32 p1, 0x5265c00

    cmp-long p1, v0, p1

    if-gtz p1, :cond_25

    iget p1, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->day:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->day:I

    .line 47
    :cond_25
    const-wide/32 p1, 0x240c8400

    cmp-long p1, v0, p1

    if-gtz p1, :cond_32

    iget p1, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->week:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->week:I

    .line 48
    :cond_32
    return-void
.end method

.method words()Ljava/lang/String;
    .registers 8

    .line 50
    iget v0, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->day:I

    iget v1, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->week:I

    iget v2, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->ahead:I

    .line 51
    iget-wide v3, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->newest:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-gez v3, :cond_11

    const-string v3, "none"

    goto :goto_17

    :cond_11
    iget-wide v3, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$Count;->newest:J

    invoke-static {v3, v4}, Lcom/samsung/android/settings/extended/ui/K4State;->time(J)Ljava/lang/String;

    move-result-object v3

    :goto_17
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "24h:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ",7d:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",ahead:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",newest:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 50
    return-object v0
.end method
