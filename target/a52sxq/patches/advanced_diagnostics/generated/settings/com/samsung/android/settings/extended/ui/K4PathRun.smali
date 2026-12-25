.class final Lcom/samsung/android/settings/extended/ui/K4PathRun;
.super Ljava/lang/Object;
.source "K4PathRun.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;,
        Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;
    }
.end annotation


# static fields
.field static final ACTIONS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;",
            ">;"
        }
    .end annotation
.end field

.field static final CANCELLED:Ljava/lang/String; = "cancelled"

.field static final FAILED:Ljava/lang/String; = "failed"

.field static final FINISHED:Ljava/lang/String; = "finished"

.field static final GOTS:Ljava/lang/String; = "none|timeout|camera_error|disconnected|turned_off|hung_up|not_installed|replaced|no_connection|switched_off|camera_closed|sim_gone|new_call|recorder_restart|recorder_stopped|reboot|user_switch|id_missing"

.field private static final LINE:Ljava/util/regex/Pattern;

.field static final REACHED:Ljava/lang/String; = "reached"

.field static final STATES:Ljava/lang/String; = "reached|finished|failed|cancelled|unknown"

.field static final UNKNOWN:Ljava/lang/String; = "unknown"


# instance fields
.field final action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

.field asleep:J

.field final at:[J

.field base:J

.field end:J

.field got:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field mark:Ljava/lang/String;

.field final order:J

.field pid:I

.field reached:I

.field refused:I

.field state:Ljava/lang/String;

.field wait:J


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 34
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->ACTIONS:Ljava/util/Map;

    .line 35
    const-string v0, "text_scan|log||tap:person:0 request:camera_app:10000 sequence:camera_app:10000 accepted:camera_hal:10000 capture_started:camera_hal:60000 captured:camera_hal:60000 image_sent:camera_hal:60000 image_received:camera_app:30000 done:camera_app:30000\nphoto|log||request:person:0 sequence:camera_app:10000 accepted:camera_hal:10000 capture_started:camera_hal:60000 captured:camera_hal:60000 image_sent:camera_hal:60000 image_received:camera_app:30000 done:camera_app:30000\ncamera_hal|log|detail|queued:camera_app:0 submitted:camera_hal:60000 snapshot:camera_hal:60000 jpeg:camera_hal:60000\ncall_start|ui||dialing:person:0 alerting:radio:30000:opt answered:person:0\ncall_answer|ui||ringing:radio:0 answered:person:0\ncall_end|ui||ending:person:0 ended:radio:15000 idle:phone_service:30000\naudio_release|ui||ended:radio:0 audio_normal:audio_service:15000\nbt_audio|ui||connecting:person:0 connected:bluetooth:60000\nbt_call|ui||connecting:person:0 connected:bluetooth:60000\nwifi|ui||connecting:person:0 address:wifi:60000:opt connected:wifi:60000\nnfc_on|ui||turning_on:person:0 on:nfc_service:95000\nnfc_off|ui||turning_off:person:0 off:nfc_service:30000\ninstall|ui||created:person:0 installed:person:0\nunlock|ui||unlocked:person:0\nboot|boot|detail|started:system:0 preloaded:system:0 system:system:0 packages:system:0 activities:system:0 screen:system:0\n"

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_24

    aget-object v3, v0, v2

    new-instance v4, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    invoke-direct {v4, v3}, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4PathRun;->ACTIONS:Ljava/util/Map;

    iget-object v5, v4, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->name:Ljava/lang/String;

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 108
    :cond_24
    const-string v0, "run=([a-z_]{1,20}) id=([a-z0-9]{1,40}) order=([0-9]{1,18}) pid=([0-9]{1,7}) state=(reached|finished|failed|cancelled|unknown) got=(none|timeout|camera_error|disconnected|turned_off|hung_up|not_installed|replaced|no_connection|switched_off|camera_closed|sim_gone|new_call|recorder_restart|recorder_stopped|reboot|user_switch|id_missing) end=(-1|[0-9]{1,14}) refused=([0-9]{1,6}) steps=([a-z_:0-9,]{1,600})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->LINE:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 8

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const/4 v0, -0x1

    iput v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->reached:I

    .line 50
    const-string v0, "reached"

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->state:Ljava/lang/String;

    const-string v0, "none"

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->got:Ljava/lang/String;

    .line 51
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->end:J

    .line 54
    sget-object v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->ACTIONS:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->id:Ljava/lang/String;

    iput-wide p3, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->order:J

    .line 55
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object p1, p1, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->steps:[Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    array-length p1, p1

    new-array p1, p1, [J

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    .line 56
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->fill([JJ)V

    .line 57
    return-void
.end method

.method static order(JJ)J
    .registers 6

    .line 86
    const-wide v0, 0x174876e800L

    mul-long/2addr p0, v0

    add-long/2addr p0, p2

    return-wide p0
.end method

.method static parse(Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4PathRun;
    .registers 12

    .line 113
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 114
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_bc

    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->ACTIONS:Ljava/util/Map;

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    goto/16 :goto_bc

    .line 115
    :cond_1c
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {p0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x3

    invoke-virtual {p0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-direct {v0, v3, v5, v6, v7}, Lcom/samsung/android/settings/extended/ui/K4PathRun;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    .line 116
    const/16 v3, 0x9

    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    const-string v5, ","

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 117
    array-length v5, v3

    iget-object v6, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    array-length v6, v6

    if-eq v5, v6, :cond_46

    return-object v1

    .line 118
    :cond_46
    const/4 v5, 0x0

    move v6, v5

    :goto_48
    array-length v7, v3

    if-ge v6, v7, :cond_8b

    .line 119
    aget-object v7, v3, v6

    const-string v8, ":"

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 120
    array-length v8, v7

    if-ne v8, v4, :cond_8a

    aget-object v8, v7, v5

    iget-object v9, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v9, v9, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->steps:[Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    aget-object v9, v9, v6

    iget-object v9, v9, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->name:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8a

    aget-object v8, v7, v2

    const-string v9, "none|[0-9]{1,14}"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_71

    goto :goto_8a

    .line 121
    :cond_71
    const-string v8, "none"

    aget-object v9, v7, v2

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_87

    iget-object v8, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    aget-object v7, v7, v2

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    aput-wide v9, v8, v6

    iput v6, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->reached:I

    .line 118
    :cond_87
    add-int/lit8 v6, v6, 0x1

    goto :goto_48

    .line 120
    :cond_8a
    :goto_8a
    return-object v1

    .line 123
    :cond_8b
    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->pid:I

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->state:Ljava/lang/String;

    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->got:Ljava/lang/String;

    .line 124
    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->end:J

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->refused:I

    .line 125
    return-object v0

    .line 114
    :cond_bc
    :goto_bc
    return-object v1
.end method


# virtual methods
.method begin()J
    .registers 8

    .line 59
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_12

    aget-wide v3, v0, v2

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-ltz v5, :cond_f

    return-wide v3

    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_12
    iget-wide v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->end:J

    return-wide v0
.end method

.method close(Ljava/lang/String;Ljava/lang/String;J)Z
    .registers 7

    .line 71
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_27

    const-string v0, "reached"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "finished"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_27

    .line 72
    :cond_18
    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->state:Ljava/lang/String;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->got:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->last()J

    move-result-wide p1

    invoke-static {p3, p4, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->end:J

    .line 73
    return v1

    .line 71
    :cond_27
    :goto_27
    iget p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->refused:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->refused:I

    const/4 p1, 0x0

    return p1
.end method

.method gaps()I
    .registers 7

    .line 82
    nop

    .line 83
    const/4 v0, 0x0

    move v1, v0

    :goto_3
    iget v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->reached:I

    if-ge v0, v2, :cond_20

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    aget-wide v2, v2, v0

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-gez v2, :cond_1d

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v2, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->steps:[Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    aget-object v2, v2, v0

    iget-boolean v2, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->optional:Z

    if-nez v2, :cond_1d

    add-int/lit8 v1, v1, 0x1

    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 84
    :cond_20
    return v1
.end method

.method last()J
    .registers 3

    .line 60
    iget v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->reached:I

    if-gez v0, :cond_7

    iget-wide v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->end:J

    goto :goto_d

    :cond_7
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    iget v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->reached:I

    aget-wide v0, v0, v1

    :goto_d
    return-wide v0
.end method

.method line()Ljava/lang/String;
    .registers 14

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v1, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->id:Ljava/lang/String;

    iget-wide v3, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->order:J

    iget v5, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->pid:I

    iget-object v6, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->state:Ljava/lang/String;

    iget-object v7, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->got:Ljava/lang/String;

    iget-wide v8, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->end:J

    iget v10, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->refused:I

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "run="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v11, " id="

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " order="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " got="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " end="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " refused="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " steps="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 105
    const/4 v1, 0x0

    :goto_77
    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    array-length v2, v2

    if-ge v1, v2, :cond_b4

    if-nez v1, :cond_81

    const-string v2, ""

    goto :goto_83

    :cond_81
    const-string v2, ","

    :goto_83
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v3, v3, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->steps:[Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    aget-object v3, v3, v1

    iget-object v3, v3, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    aget-wide v3, v3, v1

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-gez v3, :cond_a6

    const-string v3, "none"

    goto :goto_ae

    :cond_a6
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    aget-wide v3, v3, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    :goto_ae
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_77

    .line 106
    :cond_b4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method look(JJ)V
    .registers 7

    .line 89
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->seen()J

    move-result-wide v0

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->wait:J

    iget-wide p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->wait:J

    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->asleep:J

    return-void
.end method

.method missing()Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;
    .registers 3

    .line 77
    iget v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->reached:I

    :cond_2
    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    array-length v1, v1

    if-ge v0, v1, :cond_1a

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v1, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->steps:[Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    aget-object v1, v1, v0

    iget-boolean v1, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->optional:Z

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v1, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->steps:[Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    aget-object v0, v1, v0

    return-object v0

    .line 78
    :cond_1a
    const/4 v0, 0x0

    return-object v0
.end method

.method open()Z
    .registers 3

    .line 58
    const-string v0, "reached"

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method overdue()Z
    .registers 6

    .line 91
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->missing()Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    move-result-object v0

    .line 92
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v1

    if-eqz v1, :cond_21

    if-eqz v0, :cond_21

    iget-wide v1, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->limit:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_21

    iget-wide v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->wait:J

    iget-wide v3, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->asleep:J

    sub-long/2addr v1, v3

    iget-wide v3, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->limit:J

    cmp-long v0, v1, v3

    if-lez v0, :cond_21

    const/4 v0, 0x1

    goto :goto_22

    :cond_21
    const/4 v0, 0x0

    :goto_22
    return v0
.end method

.method seen()J
    .registers 5

    .line 87
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->last()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method settle(Ljava/lang/String;)V
    .registers 8

    .line 96
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 97
    :cond_7
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->overdue()Z

    move-result v0

    .line 98
    const-string v1, "timeout"

    if-eqz v0, :cond_26

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->mark:Ljava/lang/String;

    if-nez v2, :cond_26

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-boolean v2, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->detail:Z

    if-nez v2, :cond_26

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->last()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->wait:J

    add-long/2addr v2, v4

    const-string p1, "failed"

    invoke-virtual {p0, p1, v1, v2, v3}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->close(Ljava/lang/String;Ljava/lang/String;J)Z

    goto :goto_3e

    .line 99
    :cond_26
    if-eqz v0, :cond_2f

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->mark:Ljava/lang/String;

    if-eqz v2, :cond_2f

    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->mark:Ljava/lang/String;

    goto :goto_32

    :cond_2f
    if-eqz v0, :cond_32

    move-object p1, v1

    :cond_32
    :goto_32
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->last()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->wait:J

    add-long/2addr v0, v2

    const-string v2, "unknown"

    invoke-virtual {p0, v2, p1, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->close(Ljava/lang/String;Ljava/lang/String;J)Z

    .line 100
    :goto_3e
    return-void
.end method

.method step(Ljava/lang/String;J)Z
    .registers 8

    .line 63
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    invoke-virtual {v0, p1}, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->index(Ljava/lang/String;)I

    move-result p1

    .line 64
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_33

    iget v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->reached:I

    if-le p1, v0, :cond_33

    iget v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->reached:I

    if-ltz v0, :cond_20

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    iget v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->reached:I

    aget-wide v2, v0, v2

    cmp-long v0, p2, v2

    if-gez v0, :cond_20

    goto :goto_33

    .line 65
    :cond_20
    iput p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->reached:I

    .line 66
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    aput-wide p2, v0, p1

    .line 67
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    array-length v0, v0

    sub-int/2addr v0, v1

    if-ne p1, v0, :cond_32

    const-string p1, "finished"

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->state:Ljava/lang/String;

    iput-wide p2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->end:J

    .line 68
    :cond_32
    return v1

    .line 64
    :cond_33
    :goto_33
    iget p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->refused:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->refused:I

    const/4 p1, 0x0

    return p1
.end method
