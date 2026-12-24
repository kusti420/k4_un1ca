# As decoded from the One UI 9 SettingsProvider.apk; used when no decoded APK is given.
.class final Lcom/android/providers/settings/SettingsState;
.super Ljava/lang/Object;

.method public setSettingsLocked(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Ljava/util/List;
    .locals 23

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v7, p2

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, v1, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/16 v3, 0x2f

    invoke-virtual {v0, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    if-gez v3, :cond_0

    const-string v3, ""

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :goto_0
    iget-object v4, v1, Lcom/android/providers/settings/SettingsState;->mNamespaceDefaults:Ljava/util/Map;

    const/4 v9, 0x0

    if-nez v4, :cond_1

    move-object v3, v9

    goto :goto_1

    :cond_1
    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    move-object v12, v5

    check-cast v12, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/providers/settings/SettingsState$Setting;

    if-eqz v12, :cond_2

    if-eqz v3, :cond_3

    invoke-interface {v3, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    :cond_3
    invoke-virtual {v12, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v7, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    invoke-static {v4}, Lcom/android/providers/settings/SettingsState$Setting;->-$$Nest$fgetvalue(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v14

    iget-wide v5, v1, Lcom/android/providers/settings/SettingsState;->mKey:J

    invoke-static {v5, v6}, Lcom/android/providers/settings/SettingsState;->getUserIdFromKey(J)I

    move-result v17

    const/16 v18, 0x2

    const/16 v10, 0x29

    move-object v11, v12

    const-string v12, ""

    const-string v13, ""

    const-string v15, ""

    const/16 v16, 0x0

    invoke-static/range {v10 .. v18}, Lcom/android/internal/util/FrameworkStatsLog;->write(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZII)V

    iget-object v10, v1, Lcom/android/providers/settings/SettingsState;->mStateHistoryHelper:Lcom/samsung/android/providers/settings/history/SecSettingsStateHistoryHelper;

    invoke-static {v4}, Lcom/android/providers/settings/SettingsState$Setting;->-$$Nest$fgetvalue(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v13

    const-string v14, ""

    move-object v12, v11

    const/4 v11, 0x2

    move-object/from16 v15, p3

    invoke-virtual/range {v10 .. v15}, Lcom/samsung/android/providers/settings/history/SecSettingsStateHistoryHelper;->updateStateHistoryLocked(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v11, v12

    const-string v5, "delete"

    invoke-direct {v1, v5, v4}, Lcom/android/providers/settings/SettingsState;->addHistoricalOperationLocked(Ljava/lang/String;Lcom/android/providers/settings/SettingsState$Setting;)V

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_5
    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/lang/String;

    invoke-interface {v7, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Ljava/lang/String;

    iget-object v0, v1, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v0, v12}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lcom/android/providers/settings/SettingsState$Setting;

    if-nez v15, :cond_6

    new-instance v0, Lcom/android/providers/settings/SettingsState$Setting;

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object/from16 v5, p3

    move-object v2, v12

    move-object v3, v13

    invoke-direct/range {v0 .. v6}, Lcom/android/providers/settings/SettingsState$Setting;-><init>(Lcom/android/providers/settings/SettingsState;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    iget-object v2, v1, Lcom/android/providers/settings/SettingsState;->mSettings:Landroid/util/ArrayMap;

    invoke-virtual {v2, v12, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v8, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v15, v9

    goto :goto_3

    :cond_6
    invoke-static {v15}, Lcom/android/providers/settings/SettingsState$Setting;->-$$Nest$fgetvalue(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v0

    if-eq v0, v13, :cond_5

    invoke-static {v15}, Lcom/android/providers/settings/SettingsState$Setting;->-$$Nest$fgetvalue(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v0

    const/16 v20, 0x1

    const/16 v21, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    move-object/from16 v18, p3

    move-object/from16 v16, v13

    invoke-virtual/range {v15 .. v21}, Lcom/android/providers/settings/SettingsState$Setting;->update(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;ZZ)Z

    invoke-interface {v8, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v22, v15

    move-object v15, v0

    move-object/from16 v0, v22

    :goto_3
    invoke-static {v0}, Lcom/android/providers/settings/SettingsState$Setting;->-$$Nest$fgetvalue(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v14

    iget-wide v2, v1, Lcom/android/providers/settings/SettingsState;->mKey:J

    invoke-static {v2, v3}, Lcom/android/providers/settings/SettingsState;->getUserIdFromKey(J)I

    move-result v18

    const/16 v19, 0x1

    const/16 v11, 0x29

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v19}, Lcom/android/internal/util/FrameworkStatsLog;->write(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZII)V

    iget-object v2, v1, Lcom/android/providers/settings/SettingsState;->mStateHistoryHelper:Lcom/samsung/android/providers/settings/history/SecSettingsStateHistoryHelper;

    const/16 v16, 0x1

    invoke-static {v0}, Lcom/android/providers/settings/SettingsState$Setting;->-$$Nest$fgetvalue(Lcom/android/providers/settings/SettingsState$Setting;)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v20, p3

    move-object/from16 v17, v12

    move-object/from16 v18, v15

    move-object v15, v2

    invoke-virtual/range {v15 .. v20}, Lcom/samsung/android/providers/settings/history/SecSettingsStateHistoryHelper;->updateStateHistoryLocked(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "update"

    invoke-direct {v1, v2, v0}, Lcom/android/providers/settings/SettingsState;->addHistoricalOperationLocked(Ljava/lang/String;Lcom/android/providers/settings/SettingsState$Setting;)V

    goto/16 :goto_2

    :cond_7
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-direct {v1}, Lcom/android/providers/settings/SettingsState;->scheduleWriteIfNeededLocked()V

    :cond_8
    return-object v8
.end method
