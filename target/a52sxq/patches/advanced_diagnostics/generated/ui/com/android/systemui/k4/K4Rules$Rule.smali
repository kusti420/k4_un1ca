.class final Lcom/android/systemui/k4/K4Rules$Rule;
.super Ljava/lang/Object;
.source "K4Rules.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Rules;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Rule"
.end annotation


# instance fields
.field final applies:Ljava/lang/String;

.field armed:Z

.field final before:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field due:J

.field final exceptions:[Ljava/lang/String;

.field final expected:Ljava/lang/String;

.field final fields:[Ljava/lang/String;

.field fired:Z

.field final grace:J

.field final id:Ljava/lang/String;

.field interrupted:Z

.field final key:Ljava/lang/String;

.field final kind:Ljava/lang/String;

.field restoring:Z

.field final severity:Ljava/lang/String;

.field writer:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->before:Ljava/util/Map;

    .line 13
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->due:J

    .line 17
    const-string v0, "\t"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 18
    const/4 v0, 0x0

    aget-object v0, p1, v0

    iput-object v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->id:Ljava/lang/String;

    const/4 v0, 0x1

    aget-object v0, p1, v0

    iput-object v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->kind:Ljava/lang/String;

    const/4 v0, 0x2

    aget-object v0, p1, v0

    iput-object v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->key:Ljava/lang/String;

    const/4 v0, 0x3

    aget-object v0, p1, v0

    iput-object v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->expected:Ljava/lang/String;

    const/4 v0, 0x4

    aget-object v0, p1, v0

    iput-object v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->applies:Ljava/lang/String;

    .line 19
    const/4 v0, 0x5

    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->grace:J

    const/4 v0, 0x6

    aget-object v0, p1, v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->exceptions:[Ljava/lang/String;

    const/4 v0, 0x7

    aget-object p1, p1, v0

    iput-object p1, p0, Lcom/android/systemui/k4/K4Rules$Rule;->severity:Ljava/lang/String;

    .line 20
    iget-object p1, p0, Lcom/android/systemui/k4/K4Rules$Rule;->expected:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/k4/K4Rules$Rule;->fields:[Ljava/lang/String;

    .line 21
    return-void
.end method


# virtual methods
.method emit(Ljava/lang/StringBuilder;JLjava/lang/String;)V
    .registers 6

    .line 24
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 p2, 0x9

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p3, p0, Lcom/android/systemui/k4/K4Rules$Rule;->id:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "call_restore"

    iget-object v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->id:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_29

    const-string p3, "unknown"

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_29

    const-string p3, "warn"

    goto :goto_2b

    :cond_29
    iget-object p3, p0, Lcom/android/systemui/k4/K4Rules$Rule;->severity:Ljava/lang/String;

    :goto_2b
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 25
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 26
    return-void
.end method

.method flush(Ljava/lang/StringBuilder;J)V
    .registers 8

    .line 28
    iget-wide v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->due:J

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1d

    iget-wide v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->due:J

    cmp-long p2, v0, p2

    if-gtz p2, :cond_1d

    .line 29
    iget-wide p2, p0, Lcom/android/systemui/k4/K4Rules$Rule;->due:J

    iget-object v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->writer:Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/android/systemui/k4/K4Rules$Rule;->emit(Ljava/lang/StringBuilder;JLjava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/systemui/k4/K4Rules$Rule;->fired:Z

    iput-wide v2, p0, Lcom/android/systemui/k4/K4Rules$Rule;->due:J

    .line 31
    :cond_1d
    return-void
.end method

.method reset()V
    .registers 3

    .line 22
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->due:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Rules$Rule;->fired:Z

    return-void
.end method
