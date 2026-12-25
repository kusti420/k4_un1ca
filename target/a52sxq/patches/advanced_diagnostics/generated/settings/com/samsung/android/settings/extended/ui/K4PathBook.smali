.class final Lcom/samsung/android/settings/extended/ui/K4PathBook;
.super Ljava/lang/Object;
.source "K4PathBook.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;
    }
.end annotation


# static fields
.field static final BAD:I = 0x4

.field static final HEADER:Ljava/lang/String; = "K4PATHS v1"

.field static final KEYS:I = 0x20

.field private static final ROW:Ljava/util/regex/Pattern;


# instance fields
.field final entries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;",
            ">;"
        }
    .end annotation
.end field

.field final open:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/ui/K4PathRun;",
            ">;"
        }
    .end annotation
.end field

.field final unread:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 116
    const-string v0, "action=([a-z_]{1,20}) good=([0-9]{1,9}) failed=([0-9]{1,9}) cancelled=([0-9]{1,9}) unknown=([0-9]{1,9}) first_failed=(-1|[0-9]{1,14}) floor=(-1|[0-9]{1,18}) good_rom=([0-9.]{1,20}(?:-degoogled)?|unknown) counted=(none|[a-z0-9/,]{1,3000})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->ROW:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>()V
    .registers 5

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->entries:Ljava/util/Map;

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->open:Ljava/util/List;

    .line 34
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->unread:Ljava/util/Set;

    .line 36
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->ACTIONS:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->entries:Ljava/util/Map;

    new-instance v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;

    invoke-direct {v3}, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;-><init>()V

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_22

    :cond_39
    return-void
.end method

.method static got(Lcom/samsung/android/settings/extended/ui/K4PathRun;)Ljava/lang/String;
    .registers 2

    .line 86
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->overdue()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "timeout"

    goto :goto_b

    :cond_9
    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->got:Ljava/lang/String;

    :goto_b
    return-object p0
.end method

.method static synthetic lambda$add$0(Lcom/samsung/android/settings/extended/ui/K4PathRun;Lcom/samsung/android/settings/extended/ui/K4PathRun;)Z
    .registers 4

    .line 43
    iget-object v0, p1, Lcom/samsung/android/settings/extended/ui/K4PathRun;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object p1, p1, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    if-ne p1, p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private newest(Z)Lcom/samsung/android/settings/extended/ui/K4PathRun;
    .registers 9

    .line 72
    nop

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->open:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 74
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;

    iget-object v2, v2, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->bad:Ljava/util/ArrayDeque;

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_12

    .line 75
    :cond_24
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_29
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_69

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    .line 76
    iget-object v3, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-boolean v3, v3, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->detail:Z

    if-eqz v3, :cond_3c

    goto :goto_29

    .line 77
    :cond_3c
    if-eqz p1, :cond_53

    const-string v3, "failed"

    iget-object v4, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->state:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_51

    invoke-virtual {v2}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->overdue()Z

    move-result v3

    if-eqz v3, :cond_4f

    goto :goto_51

    :cond_4f
    const/4 v3, 0x0

    goto :goto_5b

    :cond_51
    :goto_51
    const/4 v3, 0x1

    goto :goto_5b

    :cond_53
    const-string v3, "unknown"

    iget-object v4, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->state:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 78
    :goto_5b
    if-eqz v3, :cond_68

    if-eqz v1, :cond_67

    iget-wide v3, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->order:J

    iget-wide v5, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun;->order:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_68

    :cond_67
    move-object v1, v2

    .line 79
    :cond_68
    goto :goto_29

    .line 80
    :cond_69
    return-object v1
.end method

.method static parse(Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4PathBook;
    .registers 11

    .line 121
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4PathBook;

    invoke-direct {v0}, Lcom/samsung/android/settings/extended/ui/K4PathBook;-><init>()V

    .line 122
    if-eqz p0, :cond_10b

    const-string v1, "K4PATHS v1\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10b

    const-string v1, "END\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_19

    goto/16 :goto_10b

    .line 123
    :cond_19
    nop

    .line 124
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 125
    const/4 v1, 0x0

    const/4 v2, 0x1

    move-object v4, v1

    move v3, v2

    :goto_24
    array-length v5, p0

    sub-int/2addr v5, v2

    if-ge v3, v5, :cond_10a

    .line 126
    sget-object v5, Lcom/samsung/android/settings/extended/ui/K4PathBook;->ROW:Ljava/util/regex/Pattern;

    aget-object v6, p0, v3

    invoke-virtual {v5, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 127
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_c4

    .line 128
    iget-object v4, v0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->entries:Ljava/util/Map;

    invoke-virtual {v5, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;

    .line 129
    if-nez v4, :cond_46

    goto/16 :goto_100

    .line 130
    :cond_46
    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    iput v6, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->good:I

    const/4 v6, 0x3

    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    iput v6, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->failed:I

    .line 131
    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    iput v6, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->cancelled:I

    const/4 v6, 0x5

    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    iput v6, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->unknown:I

    .line 132
    const/4 v6, 0x6

    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->firstFailed:J

    const/4 v6, 0x7

    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->floor:J

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->goodRom:Ljava/lang/String;

    .line 133
    const-string v6, "none"

    const/16 v7, 0x9

    invoke-virtual {v5, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_100

    invoke-virtual {v5, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    :goto_aa
    if-ge v7, v6, :cond_100

    aget-object v8, v5, v7

    .line 134
    const-string v9, "[0-9]{1,18}/[a-z0-9]{1,40}"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_bc

    new-instance p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4PathBook;-><init>()V

    return-object p0

    .line 135
    :cond_bc
    iget-object v9, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->counted:Ljava/util/ArrayDeque;

    invoke-virtual {v9, v8}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 133
    add-int/lit8 v7, v7, 0x1

    goto :goto_aa

    .line 139
    :cond_c4
    aget-object v5, p0, v3

    const/16 v6, 0x20

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 140
    if-gez v5, :cond_d0

    move-object v5, v1

    goto :goto_dc

    :cond_d0
    aget-object v6, p0, v3

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->parse(Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-result-object v5

    .line 141
    :goto_dc
    if-eqz v5, :cond_fe

    iget-object v6, v0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->entries:Ljava/util/Map;

    iget-object v7, v5, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v7, v7, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->name:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eq v6, v4, :cond_eb

    goto :goto_fe

    .line 142
    :cond_eb
    aget-object v6, p0, v3

    const-string v7, "last_good "

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_f8

    iput-object v5, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->lastGood:Lcom/samsung/android/settings/extended/ui/K4PathRun;

    goto :goto_100

    :cond_f8
    iget-object v6, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->bad:Ljava/util/ArrayDeque;

    invoke-virtual {v6, v5}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    goto :goto_100

    .line 141
    :cond_fe
    :goto_fe
    if-nez v4, :cond_104

    .line 125
    :cond_100
    :goto_100
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_24

    .line 141
    :cond_104
    new-instance p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4PathBook;-><init>()V

    return-object p0

    .line 144
    :cond_10a
    return-object v0

    .line 122
    :cond_10b
    :goto_10b
    return-object v0
.end method

.method static time(J)Ljava/lang/String;
    .registers 4

    .line 84
    const-wide v0, 0xdc6acfac00L

    cmp-long v0, p0, v0

    if-ltz v0, :cond_22

    const-wide v0, 0x3bb2cc3d800L

    cmp-long v0, p0, v0

    if-ltz v0, :cond_13

    goto :goto_22

    :cond_13
    invoke-static {p0, p1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object p0

    sget-object p1, Ljava/time/temporal/ChronoUnit;->SECONDS:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {p0, p1}, Ljava/time/Instant;->truncatedTo(Ljava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/Instant;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_24

    :cond_22
    :goto_22
    const-string p0, "unknown"

    :goto_24
    return-object p0
.end method

.method static waited(Lcom/samsung/android/settings/extended/ui/K4PathRun;)J
    .registers 5

    .line 88
    const-string v0, "unknown"

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-wide/16 v0, -0x1

    goto :goto_23

    :cond_d
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-wide v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->wait:J

    goto :goto_23

    :cond_16
    iget-wide v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->end:J

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->last()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :goto_23
    return-wide v0
.end method


# virtual methods
.method add(Ljava/util/List;Ljava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/ui/K4PathRun;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 39
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    .line 40
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->entries:Ljava/util/Map;

    iget-object v2, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v2, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->name:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;

    .line 41
    iget-wide v2, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->order:J

    iget-object v4, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->id:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 42
    iget-wide v3, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->order:J

    iget-wide v5, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->floor:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_4

    iget-object v3, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->counted:Ljava/util/ArrayDeque;

    invoke-virtual {v3, v2}, Ljava/util/ArrayDeque;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_48

    goto :goto_4

    .line 43
    :cond_48
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->open:Ljava/util/List;

    new-instance v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0}, Lcom/samsung/android/settings/extended/ui/K4PathBook$$ExternalSyntheticLambda0;-><init>(Lcom/samsung/android/settings/extended/ui/K4PathRun;)V

    invoke-interface {v3, v4}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 44
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v3

    if-eqz v3, :cond_5e

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->open:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 45
    :cond_5e
    iget-object v3, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->counted:Ljava/util/ArrayDeque;

    invoke-virtual {v3, v2}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 46
    iget-object v2, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->counted:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->size()I

    move-result v2

    const/16 v3, 0x20

    const/4 v4, 0x0

    if-le v2, v3, :cond_8c

    .line 47
    iget-object v2, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->counted:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 48
    iget-wide v5, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->floor:J

    const/16 v3, 0x2f

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->floor:J

    .line 50
    :cond_8c
    iget-object v2, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->state:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v5, 0x1

    sparse-switch v3, :sswitch_data_10e

    :cond_96
    goto :goto_b4

    :sswitch_97
    const-string v3, "cancelled"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_96

    move v4, v5

    goto :goto_b5

    :sswitch_a1
    const-string v3, "finished"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_96

    goto :goto_b5

    :sswitch_aa
    const-string v3, "failed"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_96

    const/4 v4, 0x2

    goto :goto_b5

    :goto_b4
    const/4 v4, -0x1

    :goto_b5
    packed-switch v4, :pswitch_data_11c

    .line 60
    iget v2, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->unknown:I

    add-int/2addr v2, v5

    iput v2, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->unknown:I

    goto :goto_f8

    .line 57
    :pswitch_be
    iget v2, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->failed:I

    add-int/2addr v2, v5

    iput v2, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->failed:I

    .line 58
    iget-wide v2, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->firstFailed:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-gez v2, :cond_f8

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->begin()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->firstFailed:J

    goto :goto_f8

    .line 55
    :pswitch_d2
    iget v0, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->cancelled:I

    add-int/2addr v0, v5

    iput v0, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->cancelled:I

    goto/16 :goto_4

    .line 52
    :pswitch_d9
    iget v2, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->good:I

    add-int/2addr v2, v5

    iput v2, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->good:I

    .line 53
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->gaps()I

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->lastGood:Lcom/samsung/android/settings/extended/ui/K4PathRun;

    if-eqz v2, :cond_f2

    iget-wide v2, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->order:J

    iget-object v4, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->lastGood:Lcom/samsung/android/settings/extended/ui/K4PathRun;

    iget-wide v4, v4, Lcom/samsung/android/settings/extended/ui/K4PathRun;->order:J

    cmp-long v2, v2, v4

    if-ltz v2, :cond_4

    :cond_f2
    iput-object v0, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->lastGood:Lcom/samsung/android/settings/extended/ui/K4PathRun;

    iput-object p2, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->goodRom:Ljava/lang/String;

    goto/16 :goto_4

    .line 62
    :cond_f8
    :goto_f8
    iget-object v2, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->bad:Ljava/util/ArrayDeque;

    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 63
    iget-object v0, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->bad:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/4 v2, 0x4

    if-le v0, v2, :cond_10b

    iget-object v0, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->bad:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 64
    :cond_10b
    goto/16 :goto_4

    .line 65
    :cond_10d
    return-void

    :sswitch_data_10e
    .sparse-switch
        -0x4c696bc3 -> :sswitch_aa
        -0x28273f8e -> :sswitch_a1
        0x1c682951 -> :sswitch_97
    .end sparse-switch

    :pswitch_data_11c
    .packed-switch 0x0
        :pswitch_d9
        :pswitch_d2
        :pswitch_be
    .end packed-switch
.end method

.method cause(Lcom/samsung/android/settings/extended/ui/K4PathRun;)Ljava/lang/String;
    .registers 14

    .line 92
    invoke-virtual {p1}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->missing()Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    move-result-object v0

    .line 93
    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->waited(Lcom/samsung/android/settings/extended/ui/K4PathRun;)J

    move-result-wide v1

    .line 94
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->entries:Ljava/util/Map;

    iget-object v4, p1, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v4, v4, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->name:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;

    .line 95
    iget-object v4, p1, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v4, v4, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->name:Ljava/lang/String;

    const-string v5, "unknown"

    if-nez v0, :cond_1e

    move-object v6, v5

    goto :goto_39

    :cond_1e
    iget-object v6, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->who:Ljava/lang/String;

    iget-object v7, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->name:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "/"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 96
    :goto_39
    if-nez v0, :cond_3d

    move-object v7, v5

    goto :goto_3f

    :cond_3d
    iget-object v7, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->name:Ljava/lang/String;

    :goto_3f
    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->got(Lcom/samsung/android/settings/extended/ui/K4PathRun;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "none"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4d

    move-object p1, v5

    goto :goto_51

    :cond_4d
    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->got(Lcom/samsung/android/settings/extended/ui/K4PathRun;)Ljava/lang/String;

    move-result-object p1

    .line 97
    :goto_51
    if-nez v0, :cond_55

    move-object v9, v5

    goto :goto_62

    :cond_55
    const-string v8, "person"

    iget-object v10, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->who:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_60

    goto :goto_62

    :cond_60
    iget-object v9, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->who:Ljava/lang/String;

    .line 98
    :goto_62
    const-wide/16 v10, 0x0

    cmp-long v0, v1, v10

    if-gez v0, :cond_6a

    move-object v0, v5

    goto :goto_6e

    :cond_6a
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    :goto_6e
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->lastGood:Lcom/samsung/android/settings/extended/ui/K4PathRun;

    if-nez v1, :cond_77

    goto :goto_7f

    :cond_77
    iget-object v1, v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->lastGood:Lcom/samsung/android/settings/extended/ui/K4PathRun;

    iget-wide v1, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun;->end:J

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->time(J)Ljava/lang/String;

    move-result-object v5

    :goto_7f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "K4CAUSE action="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " step="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " expected="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " got="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " waiting_on="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " since="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " last_good="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " src=advanced_diagnostics"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 95
    return-object p1
.end method

.method headline()Lcom/samsung/android/settings/extended/ui/K4PathRun;
    .registers 2

    .line 68
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->newest(Z)Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-result-object v0

    return-object v0
.end method

.method text()Ljava/lang/String;
    .registers 7

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "K4PATHS v1\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 104
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 105
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;

    .line 106
    const-string v4, "action="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " good="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->good:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " failed="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->failed:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 107
    const-string v4, " cancelled="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->cancelled:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " unknown="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->unknown:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " first_failed="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->firstFailed:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 108
    const-string v4, " floor="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->floor:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " good_rom="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->goodRom:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 109
    const-string v4, " counted="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->counted:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_98

    const-string v4, "none"

    goto :goto_a0

    :cond_98
    const-string v4, ","

    iget-object v5, v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->counted:Ljava/util/ArrayDeque;

    invoke-static {v4, v5}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v4

    :goto_a0
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v4, 0xa

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 110
    iget-object v2, v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->lastGood:Lcom/samsung/android/settings/extended/ui/K4PathRun;

    if-eqz v2, :cond_c0

    const-string v2, "last_good "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->lastGood:Lcom/samsung/android/settings/extended/ui/K4PathRun;

    invoke-virtual {v5}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->line()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 111
    :cond_c0
    iget-object v2, v3, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->bad:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_c6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    const-string v5, "not_good "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->line()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_c6

    .line 112
    :cond_e4
    goto/16 :goto_11

    .line 113
    :cond_e6
    const-string v1, "END\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method unclear()Lcom/samsung/android/settings/extended/ui/K4PathRun;
    .registers 2

    .line 70
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->newest(Z)Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-result-object v0

    return-object v0
.end method
