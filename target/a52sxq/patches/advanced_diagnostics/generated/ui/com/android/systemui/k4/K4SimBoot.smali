.class final Lcom/android/systemui/k4/K4SimBoot;
.super Ljava/lang/Object;
.source "K4SimBoot.java"


# static fields
.field static final WINDOW_MS:J = 0x927c0L


# instance fields
.field private final context:Landroid/content/Context;

.field private missing:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4SimBoot;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method sample(I[Ljava/lang/String;Z)Ljava/lang/String;
    .registers 24

    .line 23
    move-object/from16 v0, p0

    move/from16 v1, p1

    const-string v2, "slot_boot"

    const-string v3, "slot_used"

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eq v1, v6, :cond_10

    if-eq v1, v4, :cond_10

    return-object v5

    .line 25
    :cond_10
    :try_start_10
    iget-object v7, v0, Lcom/android/systemui/k4/K4SimBoot;->context:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const-string v8, "boot_count"

    const/4 v9, -0x1

    invoke-static {v7, v8, v9}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v7

    .line 26
    if-gez v7, :cond_20

    return-object v5

    .line 27
    :cond_20
    iget-object v8, v0, Lcom/android/systemui/k4/K4SimBoot;->context:Landroid/content/Context;

    const-string v10, "k4_diagnostics"

    const/4 v11, 0x0

    invoke-virtual {v8, v10, v11}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v8

    .line 28
    invoke-interface {v8, v3, v11}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    .line 29
    invoke-interface {v8, v2, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9
    :try_end_31
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_31} :catch_11b

    const-string v12, "slot_done"

    if-ne v9, v7, :cond_3a

    :try_start_35
    invoke-interface {v8, v12, v11}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    goto :goto_3b

    :cond_3a
    move v9, v11

    .line 30
    :goto_3b
    nop

    .line 31
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13
    :try_end_40
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_40} :catch_11b

    const-wide/32 v15, 0x927c0

    cmp-long v13, v13, v15

    if-gtz v13, :cond_49

    move v13, v6

    goto :goto_4a

    :cond_49
    move v13, v11

    .line 32
    :goto_4a
    nop

    .line 33
    move-object/from16 v16, v5

    move v5, v9

    move v15, v10

    move v14, v11

    move/from16 v17, v14

    :goto_52
    if-ge v14, v4, :cond_f5

    .line 34
    shl-int v4, v6, v14

    .line 35
    :try_start_56
    iget v11, v0, Lcom/android/systemui/k4/K4SimBoot;->missing:I

    and-int/2addr v11, v4

    if-eqz v11, :cond_5d

    move v11, v6

    goto :goto_5e

    :cond_5d
    const/4 v11, 0x0

    .line 36
    :goto_5e
    if-lt v14, v1, :cond_6d

    iget v6, v0, Lcom/android/systemui/k4/K4SimBoot;->missing:I

    not-int v4, v4

    and-int/2addr v4, v6

    iput v4, v0, Lcom/android/systemui/k4/K4SimBoot;->missing:I

    or-int v17, v17, v11

    move-object/from16 v18, v8

    const/4 v8, 0x1

    goto/16 :goto_e8

    .line 38
    :cond_6d
    iget-object v6, v0, Lcom/android/systemui/k4/K4SimBoot;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    add-int/lit8 v1, v14, 0x1

    move-object/from16 v18, v8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v19, v11

    const-string v11, "phone"

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, "_on"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v8, 0x1

    invoke-static {v6, v1, v8}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_a4

    .line 39
    iget v1, v0, Lcom/android/systemui/k4/K4SimBoot;->missing:I

    not-int v6, v4

    and-int/2addr v1, v6

    iput v1, v0, Lcom/android/systemui/k4/K4SimBoot;->missing:I

    or-int v17, v17, v19

    and-int/2addr v15, v6

    or-int/2addr v5, v4

    goto :goto_e8

    .line 40
    :cond_a4
    const-string v1, "present"

    aget-object v6, p2, v14

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c7

    .line 41
    if-nez v19, :cond_bb

    and-int v1, v5, v4

    if-nez v1, :cond_b9

    and-int v1, v15, v4

    if-eqz v1, :cond_b9

    goto :goto_bb

    :cond_b9
    const/4 v1, 0x0

    goto :goto_bc

    :cond_bb
    :goto_bb
    move v1, v8

    :goto_bc
    or-int v17, v17, v1

    .line 42
    iget v1, v0, Lcom/android/systemui/k4/K4SimBoot;->missing:I

    not-int v6, v4

    and-int/2addr v1, v6

    iput v1, v0, Lcom/android/systemui/k4/K4SimBoot;->missing:I

    or-int/2addr v15, v4

    or-int/2addr v5, v4

    goto :goto_e8

    .line 43
    :cond_c7
    const-string v1, "absent"

    aget-object v6, p2, v14

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e8

    and-int v1, v5, v4

    if-nez v1, :cond_e8

    if-nez p3, :cond_e8

    if-eqz v13, :cond_e8

    .line 45
    and-int v1, v15, v4

    if-eqz v1, :cond_e7

    iget v1, v0, Lcom/android/systemui/k4/K4SimBoot;->missing:I

    or-int/2addr v1, v4

    iput v1, v0, Lcom/android/systemui/k4/K4SimBoot;->missing:I

    not-int v1, v4

    and-int/2addr v1, v15

    move v15, v1

    move/from16 v17, v8

    .line 46
    :cond_e7
    or-int/2addr v5, v4

    .line 33
    :cond_e8
    :goto_e8
    add-int/lit8 v14, v14, 0x1

    move/from16 v1, p1

    move v6, v8

    move-object/from16 v8, v18

    const/4 v4, 0x2

    const/4 v11, 0x0

    goto/16 :goto_52

    .line 53
    :catch_f3
    move-exception v0

    goto :goto_11e

    .line 49
    :cond_f5
    move-object/from16 v18, v8

    if-ne v15, v10, :cond_fb

    if-eq v5, v9, :cond_10e

    .line 50
    :cond_fb
    invoke-interface/range {v18 .. v18}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v3, v15}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v12, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 51
    :cond_10e
    if-nez v17, :cond_111

    return-object v16

    .line 52
    :cond_111
    iget v0, v0, Lcom/android/systemui/k4/K4SimBoot;->missing:I

    if-eqz v0, :cond_118

    const-string v0, "bad"

    goto :goto_11a

    :cond_118
    const-string v0, "ok"
    :try_end_11a
    .catch Ljava/lang/RuntimeException; {:try_start_56 .. :try_end_11a} :catch_f3

    :goto_11a
    return-object v0

    .line 53
    :catch_11b
    move-exception v0

    move-object/from16 v16, v5

    .line 54
    :goto_11e
    return-object v16
.end method
