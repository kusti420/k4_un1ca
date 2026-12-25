.class final Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;
.super Ljava/lang/Object;
.source "K4PathLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/ui/K4PathLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Clock"
.end annotation


# instance fields
.field final bases:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[J>;"
        }
    .end annotation
.end field

.field count:J


# direct methods
.method constructor <init>(Ljava/lang/String;JJ)V
    .registers 20

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    .line 31
    move-wide/from16 v0, p2

    iput-wide v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->count:J

    .line 32
    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->-$$Nest$smsteps(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v1, :cond_a5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/regex/Matcher;

    .line 33
    const-string v7, "mark"

    invoke-virtual {v1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_34

    goto :goto_16

    .line 34
    :cond_34
    const/4 v7, 0x3

    invoke-virtual {v1, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    .line 35
    const-string v8, "begin_[0-9]{1,8}"

    invoke-virtual {v7, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    const/4 v9, 0x6

    if-eqz v8, :cond_4c

    invoke-virtual {v7, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    iput-wide v10, p0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->count:J

    .line 36
    :cond_4c
    const-string v8, "clock_[0-9a-z]{1,9}"

    invoke-virtual {v7, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_55

    goto :goto_16

    .line 37
    :cond_55
    invoke-virtual {v1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    invoke-virtual {v7, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const/16 v7, 0x24

    invoke-static {v1, v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v7

    .line 38
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7b

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    new-array v5, v5, [J

    aput-wide v2, v5, v4

    aput-wide v7, v5, v6

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a3

    .line 40
    :cond_7b
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v6

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    aget-wide v1, v1, v6

    sub-long v1, v7, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(J)J

    move-result-wide v1

    const-wide/16 v12, 0x7d0

    cmp-long v1, v1, v12

    if-lez v1, :cond_a3

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    new-array v2, v5, [J

    aput-wide v10, v2, v4

    aput-wide v7, v2, v6

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 41
    :cond_a3
    :goto_a3
    goto/16 :goto_16

    .line 42
    :cond_a5
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b8

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    new-array v1, v5, [J

    aput-wide v2, v1, v4

    aput-wide p4, v1, v6

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 43
    :cond_b8
    return-void
.end method


# virtual methods
.method base(J)J
    .registers 4

    .line 49
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->part(J)I

    move-result p1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    const/4 p2, 0x1

    aget-wide p1, p1, p2

    return-wide p1
.end method

.method changedAfter(J)Z
    .registers 4

    .line 50
    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->part(J)I

    move-result p1

    iget-object p2, p0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    if-ge p1, p2, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0
.end method

.method part(J)I
    .registers 8

    .line 45
    const/4 v0, 0x0

    move v1, v0

    .line 46
    :goto_2
    add-int/lit8 v2, v1, 0x1

    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1c

    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [J

    aget-wide v3, v3, v0

    cmp-long v3, v3, p1

    if-gtz v3, :cond_1c

    move v1, v2

    goto :goto_2

    .line 47
    :cond_1c
    return v1
.end method
