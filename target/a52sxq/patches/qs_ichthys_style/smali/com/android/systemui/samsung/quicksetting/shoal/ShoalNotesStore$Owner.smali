.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;
.super Ljava/lang/Object;
.source "ShoalNotesStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Owner"
.end annotation


# static fields
.field static final NONE:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;


# instance fields
.field final created:J

.field final id:I

.field final serial:J


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 50
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    const-wide/16 v2, -0x1

    const-wide/16 v4, 0x0

    const/4 v1, -0x1

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;-><init>(IJJ)V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->NONE:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    return-void
.end method

.method constructor <init>(IJJ)V
    .registers 6

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    .line 56
    iput-wide p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->serial:J

    .line 57
    iput-wide p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->created:J

    .line 58
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 8

    .line 61
    instance-of v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 62
    :cond_6
    check-cast p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    .line 63
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    iget v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-ne v0, v2, :cond_1f

    iget-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->serial:J

    iget-wide v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->serial:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_1f

    iget-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->created:J

    iget-wide v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->created:J

    cmp-long p1, v2, v4

    if-nez p1, :cond_1f

    const/4 v1, 0x1

    :cond_1f
    return v1
.end method

.method fileName(Z)Ljava/lang/String;
    .registers 9

    .line 71
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-ltz v0, :cond_57

    .line 73
    const-string v0, ".json"

    const-string v1, "shoal_notes_"

    if-nez p1, :cond_3f

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-nez p1, :cond_f

    goto :goto_3f

    .line 74
    :cond_f
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    iget-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->serial:J

    iget-wide v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->created:J

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_s"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_56

    .line 73
    :cond_3f
    :goto_3f
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_56
    return-object p1

    .line 71
    :cond_57
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "unknown Notes user"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public hashCode()I
    .registers 5

    .line 67
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->serial:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->created:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
