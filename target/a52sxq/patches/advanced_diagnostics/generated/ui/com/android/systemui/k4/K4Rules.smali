.class final Lcom/android/systemui/k4/K4Rules;
.super Ljava/lang/Object;
.source "K4Rules.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/k4/K4Rules$Rule;
    }
.end annotation


# static fields
.field private static final NEVER:J = 0x7fffffffffffffffL


# instance fields
.field private final rules:[Lcom/android/systemui/k4/K4Rules$Rule;

.field private final state:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 5

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Rules;->state:Ljava/util/Map;

    .line 34
    sget-object v0, Lcom/android/systemui/k4/K4Catalog;->ROWS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Lcom/android/systemui/k4/K4Rules$Rule;

    iput-object v0, p0, Lcom/android/systemui/k4/K4Rules;->rules:[Lcom/android/systemui/k4/K4Rules$Rule;

    .line 36
    const/4 v0, 0x0

    :goto_12
    iget-object v1, p0, Lcom/android/systemui/k4/K4Rules;->rules:[Lcom/android/systemui/k4/K4Rules$Rule;

    array-length v1, v1

    if-ge v0, v1, :cond_27

    iget-object v1, p0, Lcom/android/systemui/k4/K4Rules;->rules:[Lcom/android/systemui/k4/K4Rules$Rule;

    new-instance v2, Lcom/android/systemui/k4/K4Rules$Rule;

    sget-object v3, Lcom/android/systemui/k4/K4Catalog;->ROWS:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-direct {v2, v3}, Lcom/android/systemui/k4/K4Rules$Rule;-><init>(Ljava/lang/String;)V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 37
    :cond_27
    return-void
.end method

.method private static active(Ljava/lang/String;)Z
    .registers 2

    .line 39
    const-string v0, "active"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "begin"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "on"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    :goto_1c
    return p0
.end method

.method private broken(Lcom/android/systemui/k4/K4Rules$Rule;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 16

    .line 92
    const-string v0, "restore"

    iget-object v1, p1, Lcom/android/systemui/k4/K4Rules$Rule;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/systemui/k4/K4Rules;->restore(Lcom/android/systemui/k4/K4Rules$Rule;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 93
    :cond_f
    iget-object v0, p1, Lcom/android/systemui/k4/K4Rules$Rule;->applies:Ljava/lang/String;

    const-string v1, "awake"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "off"

    const-string v3, "screen"

    const/4 v4, 0x0

    if-eqz v0, :cond_2b

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    return v4

    .line 94
    :cond_2b
    const-string v0, "boot"

    iget-object v5, p1, Lcom/android/systemui/k4/K4Rules$Rule;->applies:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    iget-object v0, p1, Lcom/android/systemui/k4/K4Rules$Rule;->applies:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    const-string v0, "export"

    iget-object v5, p1, Lcom/android/systemui/k4/K4Rules$Rule;->applies:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    :cond_47
    iget-object v0, p1, Lcom/android/systemui/k4/K4Rules$Rule;->key:Ljava/lang/String;

    .line 95
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    iget-boolean p1, p1, Lcom/android/systemui/k4/K4Rules$Rule;->fired:Z

    return p1

    .line 96
    :cond_52
    iget-object v0, p1, Lcom/android/systemui/k4/K4Rules$Rule;->applies:Ljava/lang/String;

    const-string v5, "wifi_on"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v6, "after_"

    if-nez v0, :cond_70

    const-string v0, "screen_on"

    iget-object v7, p1, Lcom/android/systemui/k4/K4Rules$Rule;->applies:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_70

    iget-object v0, p1, Lcom/android/systemui/k4/K4Rules$Rule;->applies:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7d

    :cond_70
    iget-object v0, p0, Lcom/android/systemui/k4/K4Rules;->state:Ljava/util/Map;

    .line 97
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7d

    return v4

    .line 98
    :cond_7d
    iget-object v0, p0, Lcom/android/systemui/k4/K4Rules;->state:Ljava/util/Map;

    iget-object v7, p1, Lcom/android/systemui/k4/K4Rules$Rule;->key:Ljava/lang/String;

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 99
    const-string v7, "display"

    iget-object v8, p1, Lcom/android/systemui/k4/K4Rules$Rule;->key:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9a

    const-string v7, "bad"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9a

    return v4

    .line 101
    :cond_9a
    const-string v7, "wifi_fw"

    iget-object v8, p1, Lcom/android/systemui/k4/K4Rules$Rule;->key:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ad

    const-string v7, "stuck"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_ad

    return v4

    .line 102
    :cond_ad
    iget-object v7, p1, Lcom/android/systemui/k4/K4Rules$Rule;->applies:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_c0

    iget-object v7, p1, Lcom/android/systemui/k4/K4Rules$Rule;->expected:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c0

    iput-boolean v8, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    .line 103
    :cond_c0
    iget-object v7, p1, Lcom/android/systemui/k4/K4Rules$Rule;->applies:Ljava/lang/String;

    const-string v9, "wake_request"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v10, "on"

    if-eqz v7, :cond_f3

    .line 104
    invoke-virtual {p2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d8

    invoke-static {p3}, Lcom/android/systemui/k4/K4Rules;->active(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    .line 105
    :cond_d8
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_ee

    iget-object p2, p0, Lcom/android/systemui/k4/K4Rules;->state:Ljava/util/Map;

    const-string p3, "cancelled"

    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Lcom/android/systemui/k4/K4Rules;->active(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_f0

    :cond_ee
    iput-boolean v4, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    .line 106
    :cond_f0
    iget-boolean p1, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    return p1

    .line 108
    :cond_f3
    if-eqz v0, :cond_187

    iget-object p3, p1, Lcom/android/systemui/k4/K4Rules$Rule;->expected:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_ff

    goto/16 :goto_187

    .line 109
    :cond_ff
    iget-object p3, p1, Lcom/android/systemui/k4/K4Rules$Rule;->key:Ljava/lang/String;

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_10e

    invoke-direct {p0, p1, p4}, Lcom/android/systemui/k4/K4Rules;->exception(Lcom/android/systemui/k4/K4Rules$Rule;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_10e

    return v4

    .line 110
    :cond_10e
    const-string p3, "unknown"

    invoke-direct {p0, p1, p3}, Lcom/android/systemui/k4/K4Rules;->exception(Lcom/android/systemui/k4/K4Rules$Rule;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_117

    return v4

    .line 111
    :cond_117
    const-string p3, "unchanged"

    iget-object p4, p1, Lcom/android/systemui/k4/K4Rules$Rule;->kind:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_12c

    iget-object p3, p1, Lcom/android/systemui/k4/K4Rules$Rule;->key:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_12c

    iget-boolean p1, p1, Lcom/android/systemui/k4/K4Rules$Rule;->fired:Z

    return p1

    .line 112
    :cond_12c
    iget-object p2, p1, Lcom/android/systemui/k4/K4Rules$Rule;->applies:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p3

    sparse-switch p3, :sswitch_data_188

    :cond_135
    goto :goto_150

    :sswitch_136
    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_135

    move p2, v4

    goto :goto_151

    :sswitch_13e
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_135

    const/4 p2, 0x2

    goto :goto_151

    :sswitch_146
    const-string p3, "screen_off"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_135

    move p2, v8

    goto :goto_151

    :goto_150
    const/4 p2, -0x1

    :goto_151
    packed-switch p2, :pswitch_data_196

    .line 116
    iget-object p2, p1, Lcom/android/systemui/k4/K4Rules$Rule;->applies:Ljava/lang/String;

    invoke-virtual {p2, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_185

    iget-boolean p1, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    if-eqz p1, :cond_186

    goto :goto_185

    .line 115
    :pswitch_161
    iget-object p1, p0, Lcom/android/systemui/k4/K4Rules;->state:Ljava/util/Map;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v8

    return p1

    .line 114
    :pswitch_16d
    iget-object p1, p0, Lcom/android/systemui/k4/K4Rules;->state:Ljava/util/Map;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 113
    :pswitch_178
    iget-object p1, p0, Lcom/android/systemui/k4/K4Rules;->state:Ljava/util/Map;

    const-string p2, "wifi"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v10, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 116
    :cond_185
    :goto_185
    move v4, v8

    :cond_186
    return v4

    .line 108
    :cond_187
    :goto_187
    return v4

    :sswitch_data_188
    .sparse-switch
        -0x18db78e4 -> :sswitch_146
        0x58e7985 -> :sswitch_13e
        0x5000ef49 -> :sswitch_136
    .end sparse-switch

    :pswitch_data_196
    .packed-switch 0x0
        :pswitch_178
        :pswitch_16d
        :pswitch_161
    .end packed-switch
.end method

.method private exception(Lcom/android/systemui/k4/K4Rules$Rule;Ljava/lang/String;)Z
    .registers 8

    .line 42
    iget-object p1, p1, Lcom/android/systemui/k4/K4Rules$Rule;->exceptions:[Ljava/lang/String;

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    if-ge v2, v0, :cond_23

    aget-object v3, p1, v2

    .line 43
    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_21

    iget-object v4, p0, Lcom/android/systemui/k4/K4Rules;->state:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/android/systemui/k4/K4Rules;->active(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1e

    goto :goto_21

    .line 42
    :cond_1e
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 43
    :cond_21
    :goto_21
    const/4 p1, 0x1

    return p1

    .line 44
    :cond_23
    return v1
.end method

.method private restore(Lcom/android/systemui/k4/K4Rules$Rule;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 14

    .line 47
    iget-object v0, p1, Lcom/android/systemui/k4/K4Rules$Rule;->key:Ljava/lang/String;

    const-string v1, "call"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "end"

    const-string v3, "idle"

    const-string v4, "off"

    const-string v5, "unknown"

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v0, :cond_ce

    .line 48
    const-string v0, "call_window"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_94

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_28

    invoke-virtual {v5, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_94

    :cond_28
    iget-boolean v8, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    if-nez v8, :cond_30

    iget-boolean v8, p1, Lcom/android/systemui/k4/K4Rules$Rule;->restoring:Z

    if-eqz v8, :cond_61

    .line 49
    :cond_30
    const-string v8, "user_switch"

    invoke-virtual {v8, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_94

    .line 50
    const-string v8, "subscriptions"

    invoke-virtual {v8, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_94

    const-string v8, "off_subscriptions"

    invoke-virtual {v8, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_50

    const-string v8, "1"

    invoke-virtual {v8, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_94

    .line 51
    :cond_50
    const-string v8, "off_airplane"

    invoke-virtual {v8, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_94

    const-string v8, "airplane"

    invoke-virtual {v8, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_61

    goto :goto_94

    .line 59
    :cond_61
    iget-boolean v0, p1, Lcom/android/systemui/k4/K4Rules$Rule;->interrupted:Z

    if-eqz v0, :cond_7a

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 60
    invoke-virtual {v3, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_77

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_79

    :cond_77
    iput-boolean v7, p1, Lcom/android/systemui/k4/K4Rules$Rule;->interrupted:Z

    .line 61
    :cond_79
    return v7

    .line 63
    :cond_7a
    invoke-virtual {v5, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_85

    iget-object v0, p1, Lcom/android/systemui/k4/K4Rules$Rule;->before:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    :cond_85
    iget-object v0, p0, Lcom/android/systemui/k4/K4Rules;->state:Ljava/util/Map;

    const-string v1, "screen"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ce

    return v7

    .line 52
    :cond_94
    :goto_94
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_9f

    invoke-virtual {v5, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    goto :goto_a1

    :cond_9f
    iget-boolean p4, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    :goto_a1
    iput-boolean p4, p1, Lcom/android/systemui/k4/K4Rules$Rule;->interrupted:Z

    .line 53
    iget-object p4, p1, Lcom/android/systemui/k4/K4Rules$Rule;->before:Ljava/util/Map;

    invoke-interface {p4}, Ljava/util/Map;->clear()V

    .line 54
    iput-boolean v7, p1, Lcom/android/systemui/k4/K4Rules$Rule;->restoring:Z

    .line 55
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_bf

    const-string p2, "on"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_be

    invoke-virtual {v4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_bf

    :cond_be
    goto :goto_c0

    :cond_bf
    move v6, v7

    :goto_c0
    iput-boolean v6, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    .line 56
    iget-boolean p2, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    if-eqz p2, :cond_cd

    iget-object p1, p1, Lcom/android/systemui/k4/K4Rules$Rule;->before:Ljava/util/Map;

    const-string p2, "wifi"

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    :cond_cd
    return v7

    .line 67
    :cond_ce
    iget-object v0, p1, Lcom/android/systemui/k4/K4Rules$Rule;->key:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_145

    .line 68
    const-string v0, "camera"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ef

    invoke-virtual {v5, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ef

    iget-boolean v0, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    if-eqz v0, :cond_ef

    .line 69
    iget-object v0, p1, Lcom/android/systemui/k4/K4Rules$Rule;->before:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 70
    iput-boolean v7, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    .line 72
    :cond_ef
    invoke-static {p3}, Lcom/android/systemui/k4/K4Rules;->active(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_123

    iget-boolean v0, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    if-nez v0, :cond_123

    .line 73
    iget-object p3, p1, Lcom/android/systemui/k4/K4Rules$Rule;->before:Ljava/util/Map;

    invoke-interface {p3}, Ljava/util/Map;->clear()V

    .line 74
    iget-object p3, p1, Lcom/android/systemui/k4/K4Rules$Rule;->fields:[Ljava/lang/String;

    array-length v0, p3

    move v1, v7

    :goto_102
    if-ge v1, v0, :cond_11e

    aget-object v2, p3, v1

    iget-object v3, p0, Lcom/android/systemui/k4/K4Rules;->state:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11b

    iget-object v3, p1, Lcom/android/systemui/k4/K4Rules$Rule;->before:Ljava/util/Map;

    iget-object v4, p0, Lcom/android/systemui/k4/K4Rules;->state:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11b
    add-int/lit8 v1, v1, 0x1

    goto :goto_102

    .line 75
    :cond_11e
    iput-boolean v6, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    iput-boolean v7, p1, Lcom/android/systemui/k4/K4Rules$Rule;->restoring:Z

    goto :goto_145

    .line 76
    :cond_123
    iget-boolean v0, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    if-eqz v0, :cond_145

    const-string v0, "observed_end"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_141

    invoke-virtual {v3, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_141

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_141

    invoke-virtual {v4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_145

    .line 77
    :cond_141
    iput-boolean v7, p1, Lcom/android/systemui/k4/K4Rules$Rule;->armed:Z

    iput-boolean v6, p1, Lcom/android/systemui/k4/K4Rules$Rule;->restoring:Z

    .line 80
    :cond_145
    :goto_145
    invoke-direct {p0, p1, p4}, Lcom/android/systemui/k4/K4Rules;->exception(Lcom/android/systemui/k4/K4Rules$Rule;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_150

    iget-object p3, p1, Lcom/android/systemui/k4/K4Rules$Rule;->before:Ljava/util/Map;

    invoke-interface {p3, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    :cond_150
    iget-boolean p2, p1, Lcom/android/systemui/k4/K4Rules$Rule;->restoring:Z

    if-nez p2, :cond_155

    return v7

    .line 82
    :cond_155
    nop

    .line 83
    iget-object p2, p1, Lcom/android/systemui/k4/K4Rules$Rule;->before:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move p3, v7

    :goto_161
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_189

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/util/Map$Entry;

    .line 84
    iget-object v0, p0, Lcom/android/systemui/k4/K4Rules;->state:Ljava/util/Map;

    invoke-interface {p4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 85
    if-nez v0, :cond_17d

    move p3, v6

    goto :goto_188

    .line 86
    :cond_17d
    invoke-interface {p4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {v0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_188

    return v6

    .line 87
    :cond_188
    :goto_188
    goto :goto_161

    .line 88
    :cond_189
    if-nez p3, :cond_18d

    iput-boolean v7, p1, Lcom/android/systemui/k4/K4Rules$Rule;->restoring:Z

    .line 89
    :cond_18d
    return v7
.end method


# virtual methods
.method accept(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 15

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 126
    const-string v1, "unknown"

    invoke-virtual {v1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    iget-object v1, p0, Lcom/android/systemui/k4/K4Rules;->state:Ljava/util/Map;

    invoke-interface {v1, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_18

    :cond_13
    iget-object v1, p0, Lcom/android/systemui/k4/K4Rules;->state:Ljava/util/Map;

    invoke-interface {v1, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    :goto_18
    iget-object v1, p0, Lcom/android/systemui/k4/K4Rules;->rules:[Lcom/android/systemui/k4/K4Rules$Rule;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1c
    if-ge v3, v2, :cond_49

    aget-object v4, v1, v3

    .line 128
    invoke-virtual {v4, v0, p1, p2}, Lcom/android/systemui/k4/K4Rules$Rule;->flush(Ljava/lang/StringBuilder;J)V

    .line 129
    invoke-direct {p0, v4, p3, p4, p5}, Lcom/android/systemui/k4/K4Rules;->broken(Lcom/android/systemui/k4/K4Rules$Rule;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2d

    invoke-virtual {v4}, Lcom/android/systemui/k4/K4Rules$Rule;->reset()V

    goto :goto_46

    .line 130
    :cond_2d
    iget-boolean v5, v4, Lcom/android/systemui/k4/K4Rules$Rule;->fired:Z

    if-nez v5, :cond_46

    iget-wide v5, v4, Lcom/android/systemui/k4/K4Rules$Rule;->due:J

    const-wide v7, 0x7fffffffffffffffL

    cmp-long v5, v5, v7

    if-nez v5, :cond_46

    .line 131
    iget-wide v5, v4, Lcom/android/systemui/k4/K4Rules$Rule;->grace:J

    add-long/2addr v5, p1

    iput-wide v5, v4, Lcom/android/systemui/k4/K4Rules$Rule;->due:J

    iput-object p5, v4, Lcom/android/systemui/k4/K4Rules$Rule;->writer:Ljava/lang/String;

    invoke-virtual {v4, v0, p1, p2}, Lcom/android/systemui/k4/K4Rules$Rule;->flush(Ljava/lang/StringBuilder;J)V

    .line 127
    :cond_46
    :goto_46
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    .line 134
    :cond_49
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method deadline()J
    .registers 8

    .line 120
    nop

    .line 121
    iget-object v0, p0, Lcom/android/systemui/k4/K4Rules;->rules:[Lcom/android/systemui/k4/K4Rules$Rule;

    array-length v1, v0

    const-wide v2, 0x7fffffffffffffffL

    const/4 v4, 0x0

    :goto_a
    if-ge v4, v1, :cond_17

    aget-object v5, v0, v4

    iget-wide v5, v5, Lcom/android/systemui/k4/K4Rules$Rule;->due:J

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 122
    :cond_17
    return-wide v2
.end method
