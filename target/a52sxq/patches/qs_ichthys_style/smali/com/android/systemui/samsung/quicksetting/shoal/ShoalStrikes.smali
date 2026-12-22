.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;
.super Ljava/lang/Object;
.source "ShoalStrikes.java"


# static fields
.field static final CRASH_WINDOW_MS:J = 0x927c0L

.field static final HEALTHY_MS:J = 0x4e20L

.field static final LIMIT:I = 0x3

.field private static final PACKAGE:Ljava/lang/String; = "com.android.systemui.samsung.quicksetting.shoal."


# instance fields
.field at:J

.field boot:J

.field final crashes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field early:I

.field pending:Z


# direct methods
.method constructor <init>()V
    .registers 3

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->boot:J

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    return-void
.end method

.method static blames(Ljava/lang/Throwable;)Z
    .registers 8

    .line 138
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-eqz p0, :cond_33

    const/16 v2, 0x8

    if-ge v1, v2, :cond_33

    .line 139
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    .line 140
    if-nez v2, :cond_f

    goto :goto_2c

    .line 141
    :cond_f
    array-length v3, v2

    move v4, v0

    :goto_11
    if-ge v4, v3, :cond_2c

    aget-object v5, v2, v4

    .line 142
    if-eqz v5, :cond_1c

    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v5

    goto :goto_1d

    :cond_1c
    const/4 v5, 0x0

    .line 143
    :goto_1d
    if-eqz v5, :cond_29

    const-string v6, "com.android.systemui.samsung.quicksetting.shoal."

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_29

    const/4 p0, 0x1

    return p0

    .line 141
    :cond_29
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    .line 138
    :cond_2c
    :goto_2c
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    goto :goto_2

    .line 146
    :cond_33
    return v0
.end method

.method static parse(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;
    .registers 13

    .line 43
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;-><init>()V

    .line 44
    if-nez p0, :cond_8

    return-object v0

    .line 46
    :cond_8
    :try_start_8
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_15
    if-ge v3, v1, :cond_d1

    aget-object v4, p0, v3

    .line 47
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 48
    if-gtz v5, :cond_23

    goto/16 :goto_cd

    .line 49
    :cond_23
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 50
    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v7, 0x3

    sparse-switch v5, :sswitch_data_da

    :cond_3d
    goto :goto_70

    :sswitch_3e
    const-string v5, "crashes"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3d

    const/4 v5, 0x4

    goto :goto_71

    :sswitch_48
    const-string v5, "early"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3d

    move v5, v7

    goto :goto_71

    :sswitch_52
    const-string v5, "boot"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3d

    move v5, v2

    goto :goto_71

    :sswitch_5c
    const-string v5, "at"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3d

    const/4 v5, 0x1

    goto :goto_71

    :sswitch_66
    const-string v5, "pending"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3d

    const/4 v5, 0x2

    goto :goto_71

    :goto_70
    const/4 v5, -0x1

    :goto_71
    packed-switch v5, :pswitch_data_f0

    goto :goto_cd

    .line 56
    :pswitch_75
    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v6, v2

    :goto_7d
    if-ge v6, v5, :cond_a7

    aget-object v8, v4, v6

    .line 57
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_a4

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v9, v7, :cond_a4

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 56
    :cond_a4
    add-int/lit8 v6, v6, 0x1

    goto :goto_7d

    .line 59
    :cond_a7
    goto :goto_cd

    .line 54
    :pswitch_a8
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->early:I

    goto :goto_cd

    .line 53
    :pswitch_b7
    const-string v5, "1"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    iput-boolean v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->pending:Z

    goto :goto_cd

    .line 52
    :pswitch_c0
    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->at:J

    goto :goto_cd

    .line 51
    :pswitch_c7
    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->boot:J
    :try_end_cd
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_cd} :catch_d2

    .line 46
    :goto_cd
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_15

    .line 63
    :cond_d1
    return-object v0

    .line 64
    :catch_d2
    move-exception p0

    .line 65
    new-instance p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;-><init>()V

    return-object p0

    nop

    :sswitch_data_da
    .sparse-switch
        -0x28af7669 -> :sswitch_66
        0xc33 -> :sswitch_5c
        0x2e3af2 -> :sswitch_52
        0x5bd1763 -> :sswitch_48
        0x3d1e2295 -> :sswitch_3e
    .end sparse-switch

    :pswitch_data_f0
    .packed-switch 0x0
        :pswitch_c7
        :pswitch_c0
        :pswitch_b7
        :pswitch_a8
        :pswitch_75
    .end packed-switch
.end method

.method private prune(J)V
    .registers 8

    .line 87
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-ltz v0, :cond_2b

    .line 88
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 89
    cmp-long v3, v1, p1

    if-gtz v3, :cond_23

    sub-long v1, p1, v1

    const-wide/32 v3, 0x927c0

    cmp-long v1, v1, v3

    if-lez v1, :cond_28

    :cond_23
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 87
    :cond_28
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 91
    :cond_2b
    :goto_2b
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 p2, 0x3

    if-le p1, p2, :cond_3b

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_2b

    .line 92
    :cond_3b
    return-void
.end method


# virtual methods
.method begin(JJ)Z
    .registers 7

    .line 99
    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->boot:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_c

    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->at:J

    cmp-long v0, p3, v0

    if-gez v0, :cond_11

    .line 100
    :cond_c
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->clear()V

    .line 101
    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->boot:J

    .line 103
    :cond_11
    iput-wide p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->at:J

    .line 104
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->pending:Z

    const/4 p2, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x3

    if-eqz p1, :cond_25

    .line 105
    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->pending:Z

    .line 106
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->early:I

    if-ge p1, v1, :cond_25

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->early:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->early:I

    .line 108
    :cond_25
    invoke-direct {p0, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->prune(J)V

    .line 109
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->early:I

    if-ge p1, v1, :cond_38

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lt p1, v1, :cond_35

    goto :goto_38

    .line 110
    :cond_35
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->pending:Z

    .line 111
    return p2

    .line 109
    :cond_38
    :goto_38
    return v0
.end method

.method clear()V
    .registers 2

    .line 81
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->pending:Z

    .line 82
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->early:I

    .line 83
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 84
    return-void
.end method

.method crash(J)V
    .registers 5

    .line 129
    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->at:J

    .line 130
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->pending:Z

    .line 131
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->prune(J)V

    .line 132
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 133
    :goto_11
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 p2, 0x3

    if-le p1, p2, :cond_20

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_11

    .line 134
    :cond_20
    return-void
.end method

.method deliberate(J)V
    .registers 3

    .line 123
    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->at:J

    .line 124
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->pending:Z

    .line 125
    return-void
.end method

.method encode()Ljava/lang/String;
    .registers 5

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 71
    const-string v1, "boot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->boot:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ";at="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->at:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ";pending="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->pending:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 72
    const-string v2, ";early="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->early:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ";crashes="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    const/4 v1, 0x0

    :goto_3b
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_56

    .line 74
    if-lez v1, :cond_4a

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 75
    :cond_4a
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 73
    add-int/lit8 v1, v1, 0x1

    goto :goto_3b

    .line 77
    :cond_56
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method healthy(J)V
    .registers 3

    .line 116
    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->at:J

    .line 117
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->pending:Z

    .line 118
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->early:I

    .line 119
    return-void
.end method
