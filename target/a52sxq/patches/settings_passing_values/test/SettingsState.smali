.method public insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Z)Z
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v5, p6

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v9, 0x0

    if-eqz v1, :cond_0

    return v9

    :cond_0
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v1

    const v2, 0x8000

    const/4 v10, 0x1

    if-le v1, v2, :cond_1

    move v1, v10

    goto :goto_0

    :cond_1
    move v1, v9

    :goto_0
    if-eqz p2, :cond_2

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v2, :cond_2

    move v2, v10

    goto :goto_1

    :cond_2
    move v2, v9

    :goto_1
    if-nez v1, :cond_3

    if-eqz v2, :cond_4

    :cond_3
    move-object v2, v7

    goto/16 :goto_f

    :cond_4
    iget-object v1, v0, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v1, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/android/providers/settings/SettingsState$Setting;

    const/4 v1, 0x0

    if-eqz v8, :cond_5

    invoke-static {v8}, Lcom/android/providers/settings/SettingsState$Setting;->-$$Nest$fgetpackageName(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v2

    move-object v11, v2

    goto :goto_2

    :cond_5
    move-object v11, v1

    :goto_2
    if-eqz v11, :cond_6

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    move v12, v10

    goto :goto_3

    :cond_6
    move v12, v9

    :goto_3
    if-eqz v8, :cond_7

    invoke-static {v8}, Lcom/android/providers/settings/SettingsState$Setting;->-$$Nest$fgetvalue(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v2

    move-object v13, v2

    goto :goto_4

    :cond_7
    move-object v13, v1

    :goto_4
    if-eqz v8, :cond_8

    invoke-static {v8}, Lcom/android/providers/settings/SettingsState$Setting;->-$$Nest$fgetdefaultValue(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v2

    move-object v14, v2

    goto :goto_5

    :cond_8
    move-object v14, v1

    :goto_5
    if-eqz p4, :cond_9

    move-object/from16 v6, p2

    goto :goto_6

    :cond_9
    move-object v6, v14

    :goto_6
    if-eqz v8, :cond_b

    if-eqz v12, :cond_a

    goto :goto_7

    :cond_a
    move v2, v9

    goto :goto_8

    :cond_b
    :goto_7
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v2

    :goto_8
    if-eqz v12, :cond_c

    move-object v3, v1

    goto :goto_9

    :cond_c
    move-object v3, v13

    :goto_9
    if-eqz v12, :cond_d

    move-object v4, v5

    move-object v5, v1

    move-object v1, v4

    :goto_a
    move-object/from16 v4, p2

    goto :goto_b

    :cond_d
    move-object v1, v5

    move-object v5, v14

    goto :goto_a

    :goto_b
    invoke-direct/range {v0 .. v6}, Lcom/android/providers/settings/SettingsState;->getNewMemoryUsagePerPackageLocked(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v15

    move-object v5, v1

    invoke-direct {v0, v5, v15}, Lcom/android/providers/settings/SettingsState;->checkNewMemoryUsagePerPackageLocked(Ljava/lang/String;I)V

    if-eqz v8, :cond_f

    move-object/from16 v1, p2

    move-object/from16 v4, p3

    move/from16 v2, p4

    move/from16 v6, p7

    move-object v3, v5

    move-object v0, v8

    move/from16 v5, p5

    invoke-virtual/range {v0 .. v6}, Lcom/android/providers/settings/SettingsState$Setting;->update(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;ZZ)Z

    move-result v5

    move-object/from16 v16, v0

    if-nez v5, :cond_e

    return v9

    :cond_e
    move-object/from16 v1, p0

    move-object v2, v7

    move-object/from16 v8, v16

    goto :goto_c

    :cond_f
    move-object/from16 v16, v8

    new-instance v0, Lcom/android/providers/settings/SettingsState$Setting;

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v6, p3

    move/from16 v4, p4

    move-object/from16 v5, p6

    move-object v2, v7

    move/from16 v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/android/providers/settings/SettingsState$Setting;-><init>(Lcom/android/providers/settings/SettingsState;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Z)V

    iget-object v3, v1, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v3, v2, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v8, v0

    :goto_c
    invoke-static {v8}, Lcom/android/providers/settings/SettingsState$Setting;->-$$Nest$fgetvalue(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v3

    iget-wide v4, v1, Lcom/android/providers/settings/SettingsState;->mKey:J

    invoke-static {v4, v5}, Lcom/android/providers/settings/SettingsState;->getUserIdFromKey(J)I

    move-result v7

    move-object v0, v8

    const/4 v8, 0x1

    move-object v4, v0

    const/16 v0, 0x29

    move-object/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 p5, v4

    move-object v4, v13

    move-object v13, v1

    move-object v1, v2

    move-object/from16 v2, p2

    invoke-static/range {v0 .. v8}, Lcom/android/internal/util/FrameworkStatsLog;->write(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZII)V

    move-object v3, v4

    iget-object v0, v13, Lcom/android/providers/settings/SettingsState;->mStateHistoryHelper:Lcom/samsung/android/providers/settings/history/SecSettingsStateHistoryHelper;

    if-nez v16, :cond_10

    move v1, v9

    goto :goto_d

    :cond_10
    move v1, v10

    :goto_d
    invoke-static/range {p5 .. p5}, Lcom/android/providers/settings/SettingsState$Setting;->-$$Nest$fgetvalue(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v2, p1

    move/from16 v6, p4

    move-object/from16 v5, p6

    invoke-virtual/range {v0 .. v6}, Lcom/samsung/android/providers/settings/history/SecSettingsStateHistoryHelper;->updateStateHistoryLocked(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v0, "update"

    move-object/from16 v4, p5

    invoke-direct {v13, v0, v4}, Lcom/android/providers/settings/SettingsState;->addHistoricalOperationLocked(Ljava/lang/String;Lcom/android/providers/settings/SettingsState$Setting;)V

    invoke-direct {v13, v5, v15}, Lcom/android/providers/settings/SettingsState;->updateMemoryUsagePerPackageLocked(Ljava/lang/String;I)V

    if-eqz v12, :cond_11

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    neg-int v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move/from16 p3, v0

    move-object/from16 p5, v1

    move-object/from16 p7, v2

    move-object/from16 p4, v3

    move-object/from16 p2, v11

    move-object/from16 p1, v13

    move-object/from16 p6, v14

    invoke-direct/range {p1 .. p7}, Lcom/android/providers/settings/SettingsState;->getNewMemoryUsagePerPackageLocked(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct {v1, v2, v0}, Lcom/android/providers/settings/SettingsState;->updateMemoryUsagePerPackageLocked(Ljava/lang/String;I)V

    goto :goto_e

    :cond_11
    move-object v1, v13

    :goto_e
    invoke-direct {v1}, Lcom/android/providers/settings/SettingsState;->scheduleWriteIfNeededLocked()V

    return v10

    :goto_f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "The "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v1, :cond_12

    const-string v1, "name"

    goto :goto_10

    :cond_12
    const-string v1, "value"

    :goto_10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " of your setting ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x14

    if-le v1, v3, :cond_13

    invoke-virtual {v2, v9, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const-string v2, "..."

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_11

    :cond_13
    move-object v1, v2

    :goto_11
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] is too long. The max length allowed for the string is 32768."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
