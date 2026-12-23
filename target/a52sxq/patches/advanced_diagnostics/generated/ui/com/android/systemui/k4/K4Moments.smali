.class final Lcom/android/systemui/k4/K4Moments;
.super Ljava/lang/Object;
.source "K4Moments.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/k4/K4Moments$Reader;,
        Lcom/android/systemui/k4/K4Moments$Host;
    }
.end annotation


# static fields
.field private static final CHANGES:I = 0x2

.field private static final ENTRY:Ljava/util/regex/Pattern;

.field private static final EPISODES:I = 0x4

.field private static final READS:I = 0x6


# instance fields
.field private afterNoted:Z

.field private again:Z

.field private busy:Z

.field private callNoted:Z

.field private cause:Ljava/lang/String;

.field private causeWritten:Z

.field private closed:Z

.field private final explained:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final extra:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final faulty:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final had:[Z

.field private final hidden:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final host:Lcom/android/systemui/k4/K4Moments$Host;

.field private hour:J

.field private final level:[Ljava/lang/String;

.field private final levelAt:[J

.field private lossSlot:Ljava/lang/String;

.field private netSlot:Ljava/lang/String;

.field private netSub:I

.field private final openKey:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final rat:[Ljava/lang/String;

.field private final reader:Lcom/android/systemui/k4/K4Moments$Reader;

.field private rild:I

.field private since:J

.field private final skipped:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final skippedAt:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final state:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final used:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final vrat:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 38
    const-string v0, "([0-9]{1,13})\t([a-z0-9_]{2,40})(?: dir=(?:sent|got))?(?: slot=([01]))?(?: (cause|reason|state|errno)=([A-Za-z0-9_-]{1,62}))?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/k4/K4Moments;->ENTRY:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Lcom/android/systemui/k4/K4Moments$Reader;Lcom/android/systemui/k4/K4Moments$Host;)V
    .registers 5

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    .line 44
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Moments;->faulty:Ljava/util/HashSet;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Moments;->explained:Ljava/util/HashSet;

    .line 46
    const/4 v0, 0x2

    new-array v1, v0, [Z

    iput-object v1, p0, Lcom/android/systemui/k4/K4Moments;->had:[Z

    .line 53
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/android/systemui/k4/K4Moments;->level:[Ljava/lang/String;

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/android/systemui/k4/K4Moments;->rat:[Ljava/lang/String;

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/android/systemui/k4/K4Moments;->vrat:[Ljava/lang/String;

    .line 54
    new-array v0, v0, [J

    iput-object v0, p0, Lcom/android/systemui/k4/K4Moments;->levelAt:[J

    .line 56
    const-string v0, ""

    iput-object v0, p0, Lcom/android/systemui/k4/K4Moments;->lossSlot:Ljava/lang/String;

    .line 57
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/k4/K4Moments;->netSub:I

    .line 60
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Moments;->used:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Moments;->extra:Ljava/util/HashMap;

    .line 62
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Moments;->skipped:Ljava/util/LinkedHashMap;

    .line 63
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Moments;->skippedAt:Ljava/util/HashMap;

    .line 64
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Moments;->openKey:Ljava/util/HashMap;

    .line 66
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Moments;->hidden:Ljava/util/HashSet;

    .line 69
    iput-object p1, p0, Lcom/android/systemui/k4/K4Moments;->reader:Lcom/android/systemui/k4/K4Moments$Reader;

    .line 70
    iput-object p2, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    .line 71
    return-void
.end method

.method private apply(Ljava/lang/String;)V
    .registers 12

    .line 306
    const-string v0, ""

    if-nez p1, :cond_5

    goto :goto_1a

    :cond_5
    const-string v1, "status=ok\n"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    const-string v0, "ok"

    goto :goto_1a

    .line 307
    :cond_10
    const-string v1, "status=cut\n"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a

    const-string v0, "cut"

    .line 308
    :cond_1a
    :goto_1a
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, "log_read"

    if-eqz v1, :cond_2a

    .line 309
    iget-object p1, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    const-string v0, "unavailable"

    invoke-interface {p1, v2, v0}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    return-void

    .line 312
    :cond_2a
    iget-object v1, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    invoke-interface {v1, v2, v0}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    invoke-interface {v0}, Lcom/android/systemui/k4/K4Moments$Host;->now()J

    move-result-wide v0

    .line 314
    const-string v2, "\n"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_3e
    if-ge v4, v2, :cond_bc

    aget-object v5, p1, v4

    .line 315
    const-string v6, "last=[0-9]{1,13}"

    invoke-virtual {v5, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x5

    if-eqz v6, :cond_5c

    iget-wide v8, p0, Lcom/android/systemui/k4/K4Moments;->since:J

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v8, v9, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    iput-wide v5, p0, Lcom/android/systemui/k4/K4Moments;->since:J

    goto :goto_b9

    .line 316
    :cond_5c
    const-string v6, "rild=[1-9][0-9]{0,6},[1-9][0-9]{0,2}"

    invoke-virtual {v5, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    const/4 v8, 0x1

    if-eqz v6, :cond_97

    .line 317
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 318
    aget-object v6, v5, v3

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 319
    iget-object v7, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    const-string v9, "1"

    aget-object v5, v5, v8

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8d

    iget v5, p0, Lcom/android/systemui/k4/K4Moments;->rild:I

    if-eqz v5, :cond_8a

    iget v5, p0, Lcom/android/systemui/k4/K4Moments;->rild:I

    if-eq v6, v5, :cond_8a

    goto :goto_8d

    :cond_8a
    const-string v5, "same"

    goto :goto_8f

    :cond_8d
    :goto_8d
    const-string v5, "changed"

    :goto_8f
    const-string v8, "log_rild"

    invoke-interface {v7, v8, v5}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    iput v6, p0, Lcom/android/systemui/k4/K4Moments;->rild:I

    .line 321
    goto :goto_b9

    .line 322
    :cond_97
    sget-object v6, Lcom/android/systemui/k4/K4Moments;->ENTRY:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 323
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_b9

    invoke-virtual {v5, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    sub-long v6, v0, v6

    const-wide/16 v8, 0x0

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    invoke-direct {p0, v5, v6, v7}, Lcom/android/systemui/k4/K4Moments;->entry(Ljava/util/regex/Matcher;J)V

    .line 314
    :cond_b9
    :goto_b9
    add-int/lit8 v4, v4, 0x1

    goto :goto_3e

    .line 326
    :cond_bc
    return-void
.end method

.method private ask()V
    .registers 4

    .line 191
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Moments;->busy:Z

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Moments;->again:Z

    if-eqz v0, :cond_9

    return-void

    .line 192
    :cond_9
    const/4 v0, 0x6

    const-string v1, "log_read"

    invoke-direct {p0, v1, v0}, Lcom/android/systemui/k4/K4Moments;->take(Ljava/lang/String;I)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_21

    .line 193
    const-string v0, "skipped"

    invoke-direct {p0, v0, v2}, Lcom/android/systemui/k4/K4Moments;->take(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_2b

    iget-object v2, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    invoke-interface {v2, v1, v0}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2b

    .line 194
    :cond_21
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Moments;->busy:Z

    if-eqz v0, :cond_28

    iput-boolean v2, p0, Lcom/android/systemui/k4/K4Moments;->again:Z

    goto :goto_2b

    .line 195
    :cond_28
    invoke-direct {p0}, Lcom/android/systemui/k4/K4Moments;->read()V

    .line 196
    :cond_2b
    :goto_2b
    return-void
.end method

.method private call(Ljava/lang/String;)V
    .registers 6

    .line 233
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    const-string v1, "call"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->faulty:Ljava/util/HashSet;

    const-string v2, "data"

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->hidden:Ljava/util/HashSet;

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_71

    .line 235
    :cond_1a
    const-string v0, "active"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "mo_data"

    const/4 v3, 0x1

    if-eqz v0, :cond_44

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Moments;->callNoted:Z

    if-nez v0, :cond_44

    .line 236
    iput-boolean v3, p0, Lcom/android/systemui/k4/K4Moments;->callNoted:Z

    .line 237
    iget-object p1, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->lossSlot:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_70

    .line 238
    :cond_44
    const-string v0, "idle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_70

    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Moments;->callNoted:Z

    if-eqz p1, :cond_70

    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Moments;->afterNoted:Z

    if-nez p1, :cond_70

    .line 239
    iput-boolean v3, p0, Lcom/android/systemui/k4/K4Moments;->afterNoted:Z

    .line 240
    iget-object p1, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->lossSlot:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "after_call"

    invoke-interface {p1, v0, v1}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    :cond_70
    :goto_70
    return-void

    .line 234
    :cond_71
    :goto_71
    return-void
.end method

.method private cause(Ljava/lang/String;)V
    .registers 3

    .line 265
    const-string v0, "ok"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/k4/K4Moments;->cause:Ljava/lang/String;

    goto :goto_2b

    .line 266
    :cond_c
    const-string v0, "cause_[0-9]{1,6}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 267
    iput-object p1, p0, Lcom/android/systemui/k4/K4Moments;->cause:Ljava/lang/String;

    .line 268
    iget-object p1, p0, Lcom/android/systemui/k4/K4Moments;->faulty:Ljava/util/HashSet;

    const-string v0, "data"

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2b

    iget-object p1, p0, Lcom/android/systemui/k4/K4Moments;->hidden:Ljava/util/HashSet;

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2b

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Moments;->writeCause()V

    .line 270
    :cond_2b
    :goto_2b
    return-void
.end method

.method private data(Ljava/lang/String;)V
    .registers 7

    .line 209
    const-string v0, "connected"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "disconnected"

    if-nez v1, :cond_11

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    return-void

    .line 210
    :cond_11
    iget-object v1, p0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    const-string v3, "data"

    invoke-virtual {v1, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 211
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    return-void

    .line 212
    :cond_22
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_33

    .line 213
    invoke-direct {p0}, Lcom/android/systemui/k4/K4Moments;->network()V

    .line 214
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/k4/K4Moments;->cause:Ljava/lang/String;

    .line 215
    invoke-direct {p0, v0}, Lcom/android/systemui/k4/K4Moments;->dataEnd(Ljava/lang/String;)V

    goto/16 :goto_b3

    .line 216
    :cond_33
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b3

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Moments;->lossCounts()Z

    move-result p1

    if-eqz p1, :cond_b3

    .line 217
    iget-object p1, p0, Lcom/android/systemui/k4/K4Moments;->faulty:Ljava/util/HashSet;

    invoke-virtual {p1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 218
    iget-object p1, p0, Lcom/android/systemui/k4/K4Moments;->netSlot:Ljava/lang/String;

    if-nez p1, :cond_4b

    const-string p1, ""

    goto :goto_4d

    :cond_4b
    iget-object p1, p0, Lcom/android/systemui/k4/K4Moments;->netSlot:Ljava/lang/String;

    :goto_4d
    iput-object p1, p0, Lcom/android/systemui/k4/K4Moments;->lossSlot:Ljava/lang/String;

    .line 219
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/k4/K4Moments;->afterNoted:Z

    iput-boolean p1, p0, Lcom/android/systemui/k4/K4Moments;->causeWritten:Z

    .line 220
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    const-string v1, "call"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v4, "active"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Moments;->callNoted:Z

    .line 221
    const/4 v0, 0x4

    invoke-direct {p0, v3, v0}, Lcom/android/systemui/k4/K4Moments;->take(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_82

    iget-object p1, p0, Lcom/android/systemui/k4/K4Moments;->lossSlot:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v3}, Lcom/android/systemui/k4/K4Moments;->skip(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 222
    :cond_82
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->netSlot:Ljava/lang/String;

    if-eqz v0, :cond_91

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->netSlot:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    add-int/lit8 p1, p1, -0x30

    invoke-direct {p0, p1}, Lcom/android/systemui/k4/K4Moments;->signal(I)V

    .line 223
    :cond_91
    iget-object p1, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->lossSlot:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mo_data"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-boolean v3, p0, Lcom/android/systemui/k4/K4Moments;->callNoted:Z

    if-eqz v3, :cond_ad

    move-object v2, v1

    :cond_ad
    invoke-interface {p1, v0, v2}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    invoke-direct {p0}, Lcom/android/systemui/k4/K4Moments;->writeCause()V

    .line 226
    :cond_b3
    :goto_b3
    return-void
.end method

.method private dataEnd(Ljava/lang/String;)V
    .registers 6

    .line 259
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->faulty:Ljava/util/HashSet;

    const-string v1, "data"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 260
    :cond_b
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->hidden:Ljava/util/HashSet;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Moments;->lossSlot:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mo_data"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    :cond_2d
    return-void
.end method

.method private done(Ljava/lang/String;)V
    .registers 4

    .line 298
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Moments;->busy:Z

    .line 299
    iget-boolean v1, p0, Lcom/android/systemui/k4/K4Moments;->closed:Z

    if-eqz v1, :cond_8

    return-void

    .line 300
    :cond_8
    invoke-direct {p0, p1}, Lcom/android/systemui/k4/K4Moments;->apply(Ljava/lang/String;)V

    .line 301
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Moments;->again:Z

    if-eqz p1, :cond_14

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Moments;->again:Z

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Moments;->read()V

    .line 302
    :cond_14
    return-void
.end method

.method private entry(Ljava/util/regex/Matcher;J)V
    .registers 14

    .line 329
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    invoke-virtual {p1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x5

    invoke-virtual {p1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 330
    const-wide/32 v7, 0x98967f

    invoke-static {p2, p3, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "_ago_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 331
    const/4 p3, 0x1

    const/4 v7, 0x0

    if-eqz v3, :cond_40

    iget-object v8, p0, Lcom/android/systemui/k4/K4Moments;->had:[Z

    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v9

    add-int/lit8 v9, v9, -0x30

    aget-boolean v8, v8, v9

    if-eqz v8, :cond_40

    move v8, p3

    goto :goto_41

    :cond_40
    move v8, v7

    .line 332
    :goto_41
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_24e

    :cond_48
    goto :goto_8e

    :sswitch_49
    const-string p3, "radio_power_off"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_48

    goto :goto_8f

    :sswitch_52
    const-string p3, "ril_unsol_response_radio_state_changed"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_48

    move v0, v2

    goto :goto_8f

    :sswitch_5c
    const-string p3, "ril_unsol_modem_restart"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_48

    const/4 v0, 0x6

    goto :goto_8f

    :sswitch_66
    const-string v0, "sim_card_state"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    move v0, p3

    goto :goto_8f

    :sswitch_70
    const-string p3, "sim_card_error"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_48

    move v0, v7

    goto :goto_8f

    :sswitch_7a
    const-string p3, "radio_held"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_48

    move v0, v4

    goto :goto_8f

    :sswitch_84
    const-string p3, "sim_slot_count"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_48

    move v0, v6

    goto :goto_8f

    :goto_8e
    const/4 v0, -0x1

    :goto_8f
    const-string p3, "reason_"

    const-string v2, "log_modem"

    const-string v4, "reason"

    const-string v6, "[0-9]{1,6}"

    const-string v7, "state"

    packed-switch v0, :pswitch_data_26c

    .line 360
    const-string p1, "cp_"

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_237

    const-string p1, "card_swap"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_237

    const-string p1, "sim_count_unreadable"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_237

    const-string p1, "modem_"

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_24d

    goto/16 :goto_237

    .line 357
    :pswitch_be
    iget-object p1, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "modem_restart"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v2, p2}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    .line 358
    goto/16 :goto_24d

    .line 354
    :pswitch_d8
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_24d

    const-string p3, "[0-9]"

    invoke-virtual {p1, p3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_24d

    iget-object p3, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "count_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "log_sim_slots"

    invoke-interface {p3, p2, p1}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_24d

    .line 350
    :pswitch_106
    if-eqz v3, :cond_24d

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24d

    invoke-virtual {p1, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24d

    .line 351
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "log_held"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_24d

    .line 346
    :pswitch_143
    if-eqz v3, :cond_24d

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_24d

    const-string p3, "on|off|unavailable"

    invoke-virtual {p1, p3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_24d

    .line 347
    iget-object p3, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "log_radio"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, v0, p1}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_24d

    .line 342
    :pswitch_17e
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24d

    invoke-virtual {p1, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24d

    .line 343
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    if-nez v3, :cond_190

    const-string v3, ""

    :cond_190
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "log_radio_off"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_24d

    .line 338
    :pswitch_1bd
    if-eqz v8, :cond_24d

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_24d

    const-string p3, "present|absent|error"

    invoke-virtual {p1, p3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_24d

    .line 339
    iget-object p3, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "log_card"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, v0, p1}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_24d

    .line 334
    :pswitch_1f7
    if-eqz v8, :cond_24d

    const-string p3, "cause"

    invoke-virtual {p3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_24d

    invoke-virtual {p1, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_24d

    .line 335
    iget-object p3, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "log_sim_error"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cause_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, v0, p1}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_24d

    .line 361
    :cond_237
    :goto_237
    iget-object p1, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v2, p2}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    .line 363
    :cond_24d
    :goto_24d
    return-void

    :sswitch_data_24e
    .sparse-switch
        -0x39895c0a -> :sswitch_84
        -0x244707 -> :sswitch_7a
        0xc4c2081 -> :sswitch_70
        0xd12130a -> :sswitch_66
        0x13bdc9e8 -> :sswitch_5c
        0x54000916 -> :sswitch_52
        0x5499ebf1 -> :sswitch_49
    .end sparse-switch

    :pswitch_data_26c
    .packed-switch 0x0
        :pswitch_1f7
        :pswitch_1bd
        :pswitch_17e
        :pswitch_143
        :pswitch_106
        :pswitch_d8
        :pswitch_be
    .end packed-switch
.end method

.method private flush()V
    .registers 8

    .line 179
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Moments;->closed:Z

    if-eqz v0, :cond_5

    return-void

    .line 180
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->skipped:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 181
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/android/systemui/k4/K4Moments;->openKey:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const v4, 0xf423f

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "count_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 182
    const-string v4, "data"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6e

    iget-object v5, p0, Lcom/android/systemui/k4/K4Moments;->lossSlot:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a9

    :cond_6e
    iget-object v4, p0, Lcom/android/systemui/k4/K4Moments;->hidden:Ljava/util/HashSet;

    invoke-virtual {v4, v3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a9

    .line 183
    iget-object v3, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    invoke-interface {v3}, Lcom/android/systemui/k4/K4Moments$Host;->now()J

    move-result-wide v3

    iget-object v5, p0, Lcom/android/systemui/k4/K4Moments;->skippedAt:Ljava/util/HashMap;

    invoke-virtual {v5, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "_ago_"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 184
    :cond_a9
    iget-object v3, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mo_more_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2, v1}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    goto/16 :goto_f

    .line 186
    :cond_c3
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->skipped:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 187
    return-void
.end method

.method private lossCounts()Z
    .registers 7

    .line 247
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    invoke-interface {v0}, Lcom/android/systemui/k4/K4Moments$Host;->airplane()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b9

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    invoke-interface {v0}, Lcom/android/systemui/k4/K4Moments$Host;->dataOn()Z

    move-result v0

    if-nez v0, :cond_13

    goto/16 :goto_b9

    .line 248
    :cond_13
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    const-string v2, "default_net"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 249
    const-string v2, "wifi"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b8

    const-string v2, "other"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b8

    .line 250
    const-string v2, "vpn"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    const-string v2, "wifi_network"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "connected"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    goto :goto_b8

    .line 251
    :cond_46
    iget v0, p0, Lcom/android/systemui/k4/K4Moments;->netSub:I

    if-ltz v0, :cond_55

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    invoke-interface {v0}, Lcom/android/systemui/k4/K4Moments$Host;->dataSub()I

    move-result v0

    iget v2, p0, Lcom/android/systemui/k4/K4Moments;->netSub:I

    if-eq v0, v2, :cond_55

    return v1

    .line 252
    :cond_55
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    const-string v2, "data_slot"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Moments;->slot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 253
    iget-object v2, p0, Lcom/android/systemui/k4/K4Moments;->netSlot:Ljava/lang/String;

    if-eqz v2, :cond_72

    if-eqz v0, :cond_72

    iget-object v2, p0, Lcom/android/systemui/k4/K4Moments;->netSlot:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_72

    return v1

    .line 254
    :cond_72
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->netSlot:Ljava/lang/String;

    const-string v2, "absent"

    if-eqz v0, :cond_9a

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    iget-object v3, p0, Lcom/android/systemui/k4/K4Moments;->netSlot:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "sim"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9a

    return v1

    .line 255
    :cond_9a
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    const-string v3, "sim0"

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b6

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    const-string v3, "sim1"

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b7

    :cond_b6
    const/4 v1, 0x1

    :cond_b7
    return v1

    .line 250
    :cond_b8
    :goto_b8
    return v1

    .line 247
    :cond_b9
    :goto_b9
    return v1
.end method

.method private network()V
    .registers 3

    .line 204
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    const-string v1, "data_slot"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Moments;->slot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/k4/K4Moments;->netSlot:Ljava/lang/String;

    .line 205
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    invoke-interface {v0}, Lcom/android/systemui/k4/K4Moments$Host;->dataSub()I

    move-result v0

    iput v0, p0, Lcom/android/systemui/k4/K4Moments;->netSub:I

    .line 206
    return-void
.end method

.method private read()V
    .registers 5

    .line 286
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Moments;->busy:Z

    .line 287
    iget-wide v0, p0, Lcom/android/systemui/k4/K4Moments;->since:J

    .line 288
    iget-object v2, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    new-instance v3, Lcom/android/systemui/k4/K4Moments$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v0, v1}, Lcom/android/systemui/k4/K4Moments$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/k4/K4Moments;J)V

    invoke-interface {v2, v3}, Lcom/android/systemui/k4/K4Moments$Host;->worker(Ljava/lang/Runnable;)V

    .line 295
    return-void
.end method

.method private signal(I)V
    .registers 8

    .line 279
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->rat:[Ljava/lang/String;

    aget-object v0, v0, p1

    const-string v1, "unknown"

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->rat:[Ljava/lang/String;

    aget-object v0, v0, p1

    goto :goto_19

    :cond_d
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->vrat:[Ljava/lang/String;

    aget-object v0, v0, p1

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->vrat:[Ljava/lang/String;

    aget-object v0, v0, p1

    goto :goto_19

    :cond_18
    move-object v0, v1

    .line 280
    :goto_19
    iget-object v2, p0, Lcom/android/systemui/k4/K4Moments;->level:[Ljava/lang/String;

    aget-object v2, v2, p1

    if-nez v2, :cond_20

    goto :goto_4f

    .line 281
    :cond_20
    iget-object v1, p0, Lcom/android/systemui/k4/K4Moments;->level:[Ljava/lang/String;

    aget-object v1, v1, p1

    iget-object v2, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    invoke-interface {v2}, Lcom/android/systemui/k4/K4Moments$Host;->now()J

    move-result-wide v2

    iget-object v4, p0, Lcom/android/systemui/k4/K4Moments;->levelAt:[J

    aget-wide v4, v4, p1

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "_ago_"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 282
    :goto_4f
    iget-object v2, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mo_sig"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "level_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_rat_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, p1, v0}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    return-void
.end method

.method private skip(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 171
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->hidden:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 172
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->skipped:Ljava/util/LinkedHashMap;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/systemui/k4/K4Moments$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/systemui/k4/K4Moments$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, p1, v1, v2}, Ljava/util/LinkedHashMap;->merge(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    .line 173
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->skippedAt:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    invoke-interface {v1}, Lcom/android/systemui/k4/K4Moments$Host;->now()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->openKey:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    return-void
.end method

.method private static slot(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 199
    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :cond_12
    :goto_12
    return-object p0
.end method

.method private take(Ljava/lang/String;I)Z
    .registers 7

    .line 162
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    invoke-interface {v0}, Lcom/android/systemui/k4/K4Moments$Host;->now()J

    move-result-wide v0

    const-wide/32 v2, 0x36ee80

    div-long/2addr v0, v2

    .line 163
    iget-wide v2, p0, Lcom/android/systemui/k4/K4Moments;->hour:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1a

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Moments;->flush()V

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Moments;->hour:J

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->used:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 164
    :cond_1a
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->used:Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 165
    if-lt v0, p2, :cond_2e

    return v1

    .line 166
    :cond_2e
    iget-object p2, p0, Lcom/android/systemui/k4/K4Moments;->used:Ljava/util/HashMap;

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    return v1
.end method

.method private writeCause()V
    .registers 5

    .line 273
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->cause:Ljava/lang/String;

    if-eqz v0, :cond_29

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Moments;->causeWritten:Z

    if-eqz v0, :cond_9

    goto :goto_29

    .line 274
    :cond_9
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Moments;->causeWritten:Z

    .line 275
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Moments;->lossSlot:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mo_cause"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/k4/K4Moments;->cause:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    return-void

    .line 273
    :cond_29
    :goto_29
    return-void
.end method


# virtual methods
.method change(Ljava/lang/String;Ljava/lang/String;)V
    .registers 21

    .line 83
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-boolean v3, v0, Lcom/android/systemui/k4/K4Moments;->closed:Z

    if-nez v3, :cond_310

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x4

    if-ge v3, v4, :cond_13

    goto/16 :goto_310

    .line 84
    :cond_13
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const-string v6, "data"

    const/4 v7, -0x1

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x1

    sparse-switch v3, :sswitch_data_312

    :cond_20
    goto :goto_65

    :sswitch_21
    const-string v3, "data_cause"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    move v3, v8

    goto :goto_66

    :sswitch_2b
    const-string v3, "data_network"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    const/4 v3, 0x3

    goto :goto_66

    :sswitch_35
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    move v3, v9

    goto :goto_66

    :sswitch_3d
    const-string v3, "call"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    move v3, v10

    goto :goto_66

    :sswitch_47
    const-string v3, "data_slot"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    move v3, v4

    goto :goto_66

    :sswitch_51
    const-string v3, "default_net"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    const/4 v3, 0x6

    goto :goto_66

    :sswitch_5b
    const-string v3, "wifi_network"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    const/4 v3, 0x5

    goto :goto_66

    :goto_65
    move v3, v7

    :goto_66
    packed-switch v3, :pswitch_data_330

    .line 100
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v10

    invoke-virtual {v1, v9, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 101
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v10

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 102
    const/16 v11, 0x30

    if-eq v6, v11, :cond_c9

    const/16 v12, 0x31

    if-eq v6, v12, :cond_c9

    return-void

    .line 95
    :pswitch_84
    iget-object v3, v0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    invoke-virtual {v3, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    const-string v1, "wifi"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_94

    invoke-direct {v0, v1}, Lcom/android/systemui/k4/K4Moments;->dataEnd(Ljava/lang/String;)V

    .line 97
    :cond_94
    return-void

    .line 93
    :pswitch_95
    iget-object v0, v0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 90
    :pswitch_9b
    iget-object v3, v0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    invoke-virtual {v3, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    iget-object v1, v0, Lcom/android/systemui/k4/K4Moments;->netSlot:Ljava/lang/String;

    if-nez v1, :cond_b8

    iget-object v1, v0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    invoke-virtual {v1, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "connected"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b8

    invoke-static {v2}, Lcom/android/systemui/k4/K4Moments;->slot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/systemui/k4/K4Moments;->netSlot:Ljava/lang/String;

    .line 92
    :cond_b8
    return-void

    .line 88
    :pswitch_b9
    invoke-direct {v0}, Lcom/android/systemui/k4/K4Moments;->network()V

    return-void

    .line 87
    :pswitch_bd
    invoke-direct {v0, v2}, Lcom/android/systemui/k4/K4Moments;->cause(Ljava/lang/String;)V

    return-void

    .line 86
    :pswitch_c1
    invoke-direct {v0, v2}, Lcom/android/systemui/k4/K4Moments;->call(Ljava/lang/String;)V

    return-void

    .line 85
    :pswitch_c5
    invoke-direct {v0, v2}, Lcom/android/systemui/k4/K4Moments;->data(Ljava/lang/String;)V

    return-void

    .line 103
    :cond_c9
    sub-int/2addr v6, v11

    .line 104
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v11

    sparse-switch v11, :sswitch_data_342

    :cond_d1
    goto :goto_f0

    :sswitch_d2
    const-string v11, "vrat"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d1

    move v11, v8

    goto :goto_f1

    :sswitch_dc
    const-string v11, "sig"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d1

    move v11, v9

    goto :goto_f1

    :sswitch_e6
    const-string v11, "rat"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d1

    move v11, v10

    goto :goto_f1

    :goto_f0
    move v11, v7

    :goto_f1
    const-string v12, "[2-5]g"

    packed-switch v11, :pswitch_data_350

    .line 113
    const-string v11, "sim"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    const-string v13, "absent"

    const-string v14, "svc"

    if-eqz v12, :cond_136

    invoke-virtual {v13, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_14a

    goto :goto_136

    .line 109
    :pswitch_109
    invoke-virtual {v2, v12}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_113

    iget-object v0, v0, Lcom/android/systemui/k4/K4Moments;->vrat:[Ljava/lang/String;

    aput-object v2, v0, v6

    :cond_113
    return-void

    .line 108
    :pswitch_114
    invoke-virtual {v2, v12}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11e

    iget-object v0, v0, Lcom/android/systemui/k4/K4Moments;->rat:[Ljava/lang/String;

    aput-object v2, v0, v6

    :cond_11e
    return-void

    .line 106
    :pswitch_11f
    const-string v1, "[0-4]"

    invoke-virtual {v2, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_135

    iget-object v1, v0, Lcom/android/systemui/k4/K4Moments;->level:[Ljava/lang/String;

    aput-object v2, v1, v6

    iget-object v1, v0, Lcom/android/systemui/k4/K4Moments;->levelAt:[J

    iget-object v0, v0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    invoke-interface {v0}, Lcom/android/systemui/k4/K4Moments$Host;->now()J

    move-result-wide v2

    aput-wide v2, v1, v6

    .line 107
    :cond_135
    return-void

    .line 114
    :cond_136
    :goto_136
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_158

    invoke-virtual {v13, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_14a

    const-string v12, "unknown"

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_158

    .line 115
    :cond_14a
    iget-object v12, v0, Lcom/android/systemui/k4/K4Moments;->level:[Ljava/lang/String;

    iget-object v15, v0, Lcom/android/systemui/k4/K4Moments;->rat:[Ljava/lang/String;

    iget-object v5, v0, Lcom/android/systemui/k4/K4Moments;->vrat:[Ljava/lang/String;

    const/16 v17, 0x0

    aput-object v17, v5, v6

    aput-object v17, v15, v6

    aput-object v17, v12, v6

    .line 118
    :cond_158
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v12, "radio"

    if-nez v5, :cond_166

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_172

    :cond_166
    invoke-virtual {v13, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_172

    .line 119
    iget-object v0, v0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    return-void

    .line 122
    :cond_172
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v5

    const-string v15, "rej"

    sparse-switch v5, :sswitch_data_35a

    :cond_17b
    goto :goto_19c

    :sswitch_17c
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17b

    move v5, v8

    goto :goto_19d

    :sswitch_184
    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17b

    move v5, v10

    goto :goto_19d

    :sswitch_18c
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17b

    move v5, v9

    goto :goto_19d

    :sswitch_194
    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17b

    const/4 v5, 0x3

    goto :goto_19d

    :goto_19c
    move v5, v7

    :goto_19d
    const-string v7, "present"

    packed-switch v5, :pswitch_data_36c

    .line 127
    return-void

    .line 126
    :pswitch_1a3
    const-string v5, "none|denied|cause_[0-9]{1,6}"

    invoke-virtual {v2, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1cb

    return-void

    .line 125
    :pswitch_1ac
    const-string v5, "on|off|unavailable"

    invoke-virtual {v2, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1cb

    return-void

    .line 124
    :pswitch_1b5
    const-string v5, "in|out|emergency|off"

    invoke-virtual {v2, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1cb

    return-void

    .line 123
    :pswitch_1be
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1cb

    invoke-virtual {v13, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1cb

    return-void

    .line 129
    :cond_1cb
    iget-object v5, v0, Lcom/android/systemui/k4/K4Moments;->state:Ljava/util/HashMap;

    invoke-virtual {v5, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 130
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1da

    return-void

    .line 131
    :cond_1da
    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1ea

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1ea

    iget-object v12, v0, Lcom/android/systemui/k4/K4Moments;->had:[Z

    aput-boolean v10, v12, v6

    .line 132
    :cond_1ea
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    const-string v13, "on"

    move/from16 v16, v9

    const-string v9, "in"

    if-nez v12, :cond_20e

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_20e

    invoke-virtual {v13, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_20e

    const-string v12, "none"

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_20b

    goto :goto_20e

    :cond_20b
    move/from16 v12, v16

    goto :goto_20f

    :cond_20e
    :goto_20e
    move v12, v10

    .line 133
    :goto_20f
    move/from16 v17, v10

    const-string v10, "mo_"

    if-eqz v12, :cond_23c

    .line 134
    iget-object v3, v0, Lcom/android/systemui/k4/K4Moments;->faulty:Ljava/util/HashSet;

    invoke-virtual {v3, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23b

    iget-object v3, v0, Lcom/android/systemui/k4/K4Moments;->hidden:Ljava/util/HashSet;

    invoke-virtual {v3, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23b

    iget-object v0, v0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    :cond_23b
    return-void

    .line 138
    :cond_23c
    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_247

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    goto :goto_278

    .line 140
    :cond_247
    iget-object v7, v0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    invoke-interface {v7}, Lcom/android/systemui/k4/K4Moments$Host;->airplane()Z

    move-result v7

    if-eqz v7, :cond_250

    return-void

    .line 141
    :cond_250
    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_259

    move/from16 v5, v17

    goto :goto_278

    .line 143
    :cond_259
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_264

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    goto :goto_268

    :cond_264
    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 144
    :goto_268
    if-nez v5, :cond_276

    iget-object v5, v0, Lcom/android/systemui/k4/K4Moments;->faulty:Ljava/util/HashSet;

    invoke-virtual {v5, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_273

    goto :goto_276

    :cond_273
    move/from16 v5, v16

    goto :goto_278

    :cond_276
    :goto_276
    move/from16 v5, v17

    .line 146
    :goto_278
    if-nez v5, :cond_27b

    return-void

    .line 147
    :cond_27b
    iget-object v5, v0, Lcom/android/systemui/k4/K4Moments;->faulty:Ljava/util/HashSet;

    invoke-virtual {v5, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2b2

    .line 148
    iget-object v5, v0, Lcom/android/systemui/k4/K4Moments;->extra:Ljava/util/HashMap;

    invoke-virtual {v5, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    invoke-direct {v0, v1, v4}, Lcom/android/systemui/k4/K4Moments;->take(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_2ae

    .line 150
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_297

    invoke-direct {v0, v6}, Lcom/android/systemui/k4/K4Moments;->signal(I)V

    .line 151
    :cond_297
    iget-object v3, v0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2ed

    .line 152
    :cond_2ae
    invoke-direct {v0, v1, v1}, Lcom/android/systemui/k4/K4Moments;->skip(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2ed

    .line 153
    :cond_2b2
    iget-object v3, v0, Lcom/android/systemui/k4/K4Moments;->hidden:Ljava/util/HashSet;

    invoke-virtual {v3, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2ed

    .line 154
    iget-object v3, v0, Lcom/android/systemui/k4/K4Moments;->extra:Ljava/util/HashMap;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 155
    if-ge v3, v8, :cond_2ed

    iget-object v4, v0, Lcom/android/systemui/k4/K4Moments;->extra:Ljava/util/HashMap;

    add-int/lit8 v3, v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Lcom/android/systemui/k4/K4Moments$Host;->record(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    :cond_2ed
    :goto_2ed
    iget-object v3, v0, Lcom/android/systemui/k4/K4Moments;->explained:Ljava/util/HashSet;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30f

    invoke-direct {v0}, Lcom/android/systemui/k4/K4Moments;->ask()V

    .line 158
    :cond_30f
    return-void

    .line 83
    :cond_310
    :goto_310
    return-void

    nop

    :sswitch_data_312
    .sparse-switch
        -0x3ad934fc -> :sswitch_5b
        -0x1a065961 -> :sswitch_51
        -0x15a9128d -> :sswitch_47
        0x2e7a5e -> :sswitch_3d
        0x2eefaa -> :sswitch_35
        0x45b2a699 -> :sswitch_2b
        0x5fa05f94 -> :sswitch_21
    .end sparse-switch

    :pswitch_data_330
    .packed-switch 0x0
        :pswitch_c5
        :pswitch_c1
        :pswitch_bd
        :pswitch_b9
        :pswitch_9b
        :pswitch_95
        :pswitch_84
    .end packed-switch

    :sswitch_data_342
    .sparse-switch
        0x1b825 -> :sswitch_e6
        0x1bcd1 -> :sswitch_dc
        0x375bef -> :sswitch_d2
    .end sparse-switch

    :pswitch_data_350
    .packed-switch 0x0
        :pswitch_11f
        :pswitch_114
        :pswitch_109
    .end packed-switch

    :sswitch_data_35a
    .sparse-switch
        0x1b897 -> :sswitch_194
        0x1bcd7 -> :sswitch_18c
        0x1be60 -> :sswitch_184
        0x67413fb -> :sswitch_17c
    .end sparse-switch

    :pswitch_data_36c
    .packed-switch 0x0
        :pswitch_1be
        :pswitch_1b5
        :pswitch_1ac
        :pswitch_1a3
    .end packed-switch
.end method

.method close()V
    .registers 2

    .line 79
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Moments;->closed:Z

    return-void
.end method

.method dark()V
    .registers 1

    .line 77
    invoke-direct {p0}, Lcom/android/systemui/k4/K4Moments;->flush()V

    return-void
.end method

.method synthetic lambda$read$0$com-android-systemui-k4-K4Moments(J)V
    .registers 4

    .line 290
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->reader:Lcom/android/systemui/k4/K4Moments$Reader;

    invoke-interface {v0, p1, p2}, Lcom/android/systemui/k4/K4Moments$Reader;->read(J)Ljava/lang/String;

    move-result-object p1
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_6} :catch_7
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_6} :catch_7

    .line 291
    goto :goto_9

    :catch_7
    move-exception p1

    const/4 p1, 0x0

    .line 292
    :goto_9
    nop

    .line 293
    iget-object p2, p0, Lcom/android/systemui/k4/K4Moments;->host:Lcom/android/systemui/k4/K4Moments$Host;

    new-instance v0, Lcom/android/systemui/k4/K4Moments$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/k4/K4Moments$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/k4/K4Moments;Ljava/lang/String;)V

    invoke-interface {p2, v0}, Lcom/android/systemui/k4/K4Moments$Host;->main(Ljava/lang/Runnable;)V

    .line 294
    return-void
.end method

.method synthetic lambda$read$1$com-android-systemui-k4-K4Moments(Ljava/lang/String;)V
    .registers 2

    .line 293
    invoke-direct {p0, p1}, Lcom/android/systemui/k4/K4Moments;->done(Ljava/lang/String;)V

    return-void
.end method

.method woke()V
    .registers 2

    .line 74
    invoke-direct {p0}, Lcom/android/systemui/k4/K4Moments;->flush()V

    iget-object v0, p0, Lcom/android/systemui/k4/K4Moments;->explained:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    return-void
.end method
