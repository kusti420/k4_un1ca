.class public final Lcom/samsung/android/settings/extended/SelectionSave;
.super Ljava/lang/Object;
.source "SelectionSave.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static commit(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/ArrayList;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ContentResolver;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 113
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 114
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 115
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2a

    goto :goto_8

    .line 116
    :cond_2a
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, p1, v4}, Lcom/samsung/android/settings/extended/SelectionSave;->read(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_39

    return v2

    .line 118
    :cond_39
    invoke-virtual {p4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 119
    invoke-static {p0, p1, p2, v4}, Lcom/samsung/android/settings/extended/SelectionSave;->write(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    .line 122
    :cond_43
    invoke-interface {p3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_4b
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_66

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Integer;

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    .line 123
    invoke-static {p0, p1, p4}, Lcom/samsung/android/settings/extended/SelectionSave;->read(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_4b

    return v2

    :cond_66
    const/4 p0, 0x1

    return p0
.end method

.method public static declared-synchronized load(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/samsung/android/settings/extended/SelectionSave;

    monitor-enter v0

    if-eqz p1, :cond_25

    .line 41
    :try_start_5
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_25

    .line 42
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 43
    invoke-virtual {p0}, Landroid/content/ContentResolver;->getUserId()I

    move-result v1

    if-ltz v1, :cond_1f

    .line 45
    invoke-static {p0, p1, v1}, Lcom/samsung/android/settings/extended/SelectionSave;->read(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/SelectionSave;->parse(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_2b

    monitor-exit v0

    return-object p0

    .line 44
    :cond_1f
    :try_start_1f
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    .line 41
    :cond_25
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    :catchall_2b
    move-exception p0

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_1f .. :try_end_2d} :catchall_2b

    throw p0
.end method

.method private static parse(Ljava/lang/String;)Ljava/util/Set;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 32
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    if-eqz p0, :cond_1f

    .line 34
    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_1f

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1c

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_1f
    return-object v0
.end method

.method private static read(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;
    .registers 5

    .line 24
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 25
    const-string v1, "_user"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 26
    sget-object p2, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;

    const-string v1, "GET_secure"

    invoke-virtual {p0, p2, v1, p1, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_23

    .line 27
    const-string p1, "value"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_23

    .line 28
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 27
    :cond_23
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public static declared-synchronized update(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 14

    const-class v0, Lcom/samsung/android/settings/extended/SelectionSave;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p0, :cond_dc

    if-eqz p1, :cond_dc

    .line 55
    :try_start_8
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_dc

    if-eqz p2, :cond_20

    .line 56
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_dc

    const/16 v2, 0x2c

    invoke-virtual {p2, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_20

    goto/16 :goto_dc

    .line 57
    :cond_20
    invoke-static {p0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v2
    :try_end_24
    .catchall {:try_start_8 .. :try_end_24} :catchall_d9

    if-nez v2, :cond_28

    monitor-exit v0

    return v1

    .line 58
    :cond_28
    :try_start_28
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 59
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V
    :try_end_32
    .catchall {:try_start_28 .. :try_end_32} :catchall_d9

    .line 63
    :try_start_32
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 64
    invoke-virtual {v4}, Landroid/content/ContentResolver;->getUserId()I

    move-result v5

    .line 67
    invoke-static {p0}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/UserManager;->getUsers()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v6, v1

    :goto_47
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_79

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/UserInfo;

    .line 68
    iget v7, v7, Landroid/content/pm/UserInfo;->id:I

    if-ltz v7, :cond_77

    .line 69
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9
    :try_end_60
    .catch Ljava/lang/RuntimeException; {:try_start_32 .. :try_end_60} :catch_d7
    .catchall {:try_start_32 .. :try_end_60} :catchall_d9

    if-eqz v9, :cond_63

    goto :goto_77

    :cond_63
    if-ne v7, v5, :cond_6b

    if-eqz v6, :cond_69

    .line 71
    monitor-exit v0

    return v1

    :cond_69
    move v6, v8

    goto :goto_47

    .line 74
    :cond_6b
    :try_start_6b
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v4, p1, v7}, Lcom/samsung/android/settings/extended/SelectionSave;->read(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_76
    .catch Ljava/lang/RuntimeException; {:try_start_6b .. :try_end_76} :catch_d7
    .catchall {:try_start_6b .. :try_end_76} :catchall_d9

    goto :goto_47

    .line 69
    :cond_77
    :goto_77
    monitor-exit v0

    return v1

    :cond_79
    if-nez v6, :cond_7d

    .line 77
    monitor-exit v0

    return v1

    .line 78
    :cond_7d
    :try_start_7d
    invoke-static {v4, p1, v5}, Lcom/samsung/android/settings/extended/SelectionSave;->read(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 79
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_88
    .catch Ljava/lang/RuntimeException; {:try_start_7d .. :try_end_88} :catch_d7
    .catchall {:try_start_7d .. :try_end_88} :catchall_d9

    if-nez p0, :cond_90

    if-eqz p2, :cond_8e

    if-nez p3, :cond_90

    .line 80
    :cond_8e
    monitor-exit v0

    return v8

    .line 82
    :cond_90
    :try_start_90
    invoke-static {p0}, Lcom/samsung/android/settings/extended/SelectionSave;->parse(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    if-eqz p2, :cond_9f

    if-eqz p3, :cond_9c

    .line 84
    invoke-interface {p0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_9f

    .line 85
    :cond_9c
    invoke-interface {p0, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 87
    :cond_9f
    :goto_9f
    const-string p2, ","

    invoke-static {p2, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0
    :try_end_a5
    .catch Ljava/lang/RuntimeException; {:try_start_90 .. :try_end_a5} :catch_d7
    .catchall {:try_start_90 .. :try_end_a5} :catchall_d9

    .line 93
    :try_start_a5
    invoke-static {v4, p1, p0, v2, v3}, Lcom/samsung/android/settings/extended/SelectionSave;->commit(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/ArrayList;)Z

    move-result p2
    :try_end_a9
    .catch Ljava/lang/RuntimeException; {:try_start_a5 .. :try_end_a9} :catch_ad
    .catchall {:try_start_a5 .. :try_end_a9} :catchall_d9

    if-eqz p2, :cond_ad

    monitor-exit v0

    return v8

    .line 98
    :catch_ad
    :cond_ad
    :try_start_ad
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p2

    sub-int/2addr p2, v8

    :goto_b2
    if-ltz p2, :cond_d5

    .line 99
    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v5
    :try_end_be
    .catchall {:try_start_ad .. :try_end_be} :catchall_d9

    .line 101
    :try_start_be
    invoke-static {v4, p1, v5}, Lcom/samsung/android/settings/extended/SelectionSave;->read(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d2

    invoke-interface {v2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-static {v4, p1, p3, v5}, Lcom/samsung/android/settings/extended/SelectionSave;->write(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p3
    :try_end_d2
    .catch Ljava/lang/RuntimeException; {:try_start_be .. :try_end_d2} :catch_d2
    .catchall {:try_start_be .. :try_end_d2} :catchall_d9

    :catch_d2
    :cond_d2
    add-int/lit8 p2, p2, -0x1

    goto :goto_b2

    .line 108
    :cond_d5
    monitor-exit v0

    return v1

    .line 89
    :catch_d7
    monitor-exit v0

    return v1

    :catchall_d9
    move-exception p0

    :try_start_da
    monitor-exit v0
    :try_end_db
    .catchall {:try_start_da .. :try_end_db} :catchall_d9

    throw p0

    .line 56
    :cond_dc
    :goto_dc
    monitor-exit v0

    return v1
.end method

.method private static write(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 5

    .line 49
    invoke-static {p0, p1, p2, p3}, Landroid/provider/Settings$Secure;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 50
    invoke-static {p0, p1, p3}, Lcom/samsung/android/settings/extended/SelectionSave;->read(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method
