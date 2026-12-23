.class final Lcom/samsung/android/settings/extended/ui/K4State$Stats;
.super Ljava/lang/Object;
.source "K4State.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/ui/K4State;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Stats"
.end annotation


# instance fields
.field private block:Ljava/lang/String;

.field private ending:Z

.field private lockBlock:Z

.field private final locks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private realtime:Ljava/lang/String;

.field private reasonBlock:Z

.field private final reasons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private uptime:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 248
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->locks:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->reasons:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/android/settings/extended/ui/K4State-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4State$Stats;-><init>()V

    return-void
.end method


# virtual methods
.method row(Ljava/lang/String;)Z
    .registers 10

    .line 252
    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->ending:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v1

    return p1

    .line 253
    :cond_b
    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4State;->-$$Nest$sfgetTOTALS()Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 254
    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->realtime:Ljava/lang/String;

    const/4 v3, 0x2

    if-nez v2, :cond_3e

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 255
    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/android/settings/extended/ui/K4State;->millis(Ljava/lang/String;)J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->realtime:Ljava/lang/String;

    .line 256
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4State;->millis(Ljava/lang/String;)J

    move-result-wide v4

    div-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->uptime:Ljava/lang/String;

    .line 258
    :cond_3e
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->block:Ljava/lang/String;

    const-string v2, "Wakeup reason"

    const-string v4, "Kernel Wake lock"

    const/4 v5, 0x0

    if-eqz v0, :cond_d4

    .line 259
    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4State;->-$$Nest$sfgetNAMED()Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 260
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_a7

    iget-object v6, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->block:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a7

    .line 261
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->block:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 262
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    if-eqz p1, :cond_70

    const-string v2, "other_kernel_lock"

    goto :goto_72

    :cond_70
    const-string v2, "other_wakeup_reason"

    :goto_72
    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4State;->kernelName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 263
    if-eqz p1, :cond_7b

    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->locks:Ljava/util/List;

    goto :goto_7d

    :cond_7b
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->reasons:Ljava/util/List;

    .line 264
    :goto_7d
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x1000

    if-ge v2, v3, :cond_a6

    const-string v2, "[^A-Za-z0-9_.-]"

    const-string v3, "_"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 265
    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/android/settings/extended/ui/K4State;->millis(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v2, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 264
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 266
    :cond_a6
    return v5

    .line 268
    :cond_a7
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->block:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c9

    return v5

    .line 269
    :cond_c9
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->block:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->ending:Z

    .line 270
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->block:Ljava/lang/String;

    .line 272
    :cond_d4
    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->lockBlock:Z

    if-nez v0, :cond_e5

    const-string v0, "  All kernel wake locks:"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e5

    .line 273
    iput-boolean v1, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->lockBlock:Z

    .line 274
    iput-object v4, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->block:Ljava/lang/String;

    goto :goto_f5

    .line 275
    :cond_e5
    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->reasonBlock:Z

    if-nez v0, :cond_f5

    const-string v0, "  All wakeup reasons:"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f5

    .line 276
    iput-boolean v1, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->reasonBlock:Z

    .line 277
    iput-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->block:Ljava/lang/String;

    .line 279
    :cond_f5
    :goto_f5
    return v5
.end method

.method write(Ljava/lang/StringBuilder;)V
    .registers 5

    .line 283
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->realtime:Ljava/lang/String;

    if-nez v0, :cond_7

    const-string v0, "unavailable"

    goto :goto_9

    :cond_7
    const-string v0, "ok"

    :goto_9
    const-string v1, "batterystats"

    invoke-static {p1, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->-$$Nest$smput(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->realtime:Ljava/lang/String;

    if-nez v0, :cond_13

    return-void

    .line 285
    :cond_13
    const-string v0, "batterystats_scope"

    const-string v1, "unplugged_time_only"

    invoke-static {p1, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->-$$Nest$smput(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    const-string v0, "screen_off_realtime_seconds"

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->realtime:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->-$$Nest$smput(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    const-string v0, "screen_off_uptime_seconds"

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->uptime:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->-$$Nest$smput(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->locks:Ljava/util/List;

    const/4 v1, 0x1

    const/4 v2, 0x5

    invoke-static {v0, v1, v2}, Lcom/samsung/android/settings/extended/ui/K4State;->-$$Nest$smtop(Ljava/util/List;II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "kernel_wakelocks"

    invoke-static {p1, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->-$$Nest$smput(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4State$Stats;->reasons:Ljava/util/List;

    const/4 v1, 0x2

    const/4 v2, 0x3

    invoke-static {v0, v1, v2}, Lcom/samsung/android/settings/extended/ui/K4State;->-$$Nest$smtop(Ljava/util/List;II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "wakeup_reasons"

    invoke-static {p1, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->-$$Nest$smput(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    return-void
.end method
