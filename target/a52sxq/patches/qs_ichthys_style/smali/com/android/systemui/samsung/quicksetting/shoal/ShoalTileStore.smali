.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;
.super Ljava/lang/Object;
.source "ShoalTileStore.java"


# static fields
.field static final BIG_KEY:Ljava/lang/String; = "k4_shoal_big_tiles"

.field static final DEFAULT_BIG_TILES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final JUNCTIONS_KEY:Ljava/lang/String; = "k4_shoal_junctions"

.field static final QUICK_COLUMNS_KEY:Ljava/lang/String; = "k4_shoal_quick_columns"

.field static final QUICK_COLUMNS_MAX:I = 0x8

.field static final QUICK_COLUMNS_MIN:I = 0x3

.field static final QUICK_KEY:Ljava/lang/String; = "k4_shoal_quick_tiles"

.field static final QUICK_ONLY_KEY:Ljava/lang/String; = "k4_shoal_quick_only_tiles"

.field static final QUICK_ROWS_KEY:Ljava/lang/String; = "qqs_tiles_rows"

.field static final QUICK_ROWS_MAX:I = 0x5

.field static final QUICK_ROWS_MIN:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 55
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->DEFAULT_BIG:Ljava/util/List;

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->DEFAULT_BIG_TILES:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static apply(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;Ljava/util/List;Ljava/util/List;Z[Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/systemui/qs/QSHost;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "*>;Z[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 196
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 197
    array-length v1, p5

    new-array v1, v1, [Ljava/lang/String;

    .line 198
    nop

    .line 199
    nop

    .line 201
    const/4 v2, 0x0

    const/4 v3, -0x1

    :try_start_b
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->userOf(Landroid/content/Context;)I

    move-result v4
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_9d

    .line 202
    move v5, v2

    :goto_10
    :try_start_10
    array-length v6, p5

    if-ge v5, v6, :cond_1e

    aget-object v6, p5, v5

    invoke-static {v0, v4, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v1, v5
    :try_end_1b
    .catchall {:try_start_10 .. :try_end_1b} :catchall_9b

    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    .line 203
    :cond_1e
    move v5, v3

    move v3, v2

    :goto_20
    :try_start_20
    array-length v6, p5
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_98

    const-string v7, "Tile user changed"

    if-ge v3, v6, :cond_74

    .line 204
    :try_start_25
    aget-object v6, v1, v3

    aget-object v8, p6, v3

    invoke-static {v6, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_30

    goto :goto_50

    .line 205
    :cond_30
    invoke-static {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->mayWrite(Lcom/android/systemui/qs/QSHost;Landroid/content/Context;)Z

    move-result v6
    :try_end_34
    .catchall {:try_start_25 .. :try_end_34} :catchall_98

    if-eqz v6, :cond_6e

    .line 206
    nop

    .line 207
    :try_start_37
    aget-object v5, p5, v3

    aget-object v6, p6, v3

    invoke-static {v0, v5, v6}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_53

    aget-object v5, p5, v3

    .line 208
    invoke-static {v0, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aget-object v6, p6, v3

    invoke-static {v5, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_53

    move v5, v3

    .line 203
    :goto_50
    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    .line 209
    :cond_53
    new-instance p0, Ljava/lang/IllegalStateException;

    aget-object p1, p5, v3

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Tile setting rejected: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_6e
    .catchall {:try_start_37 .. :try_end_6e} :catchall_9b

    .line 205
    :cond_6e
    :try_start_6e
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 213
    :cond_74
    invoke-static {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->mayWrite(Lcom/android/systemui/qs/QSHost;Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_92

    .line 214
    if-nez p4, :cond_88

    invoke-interface {p3, p2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_90

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_90

    .line 215
    :cond_88
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {p1, p0, p3, p4}, Lcom/android/systemui/qs/QSHost;->changeTilesByUser(Ljava/util/List;Ljava/util/List;Z)V

    .line 217
    :cond_90
    const/4 p0, 0x1

    return p0

    .line 213
    :cond_92
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_98
    .catchall {:try_start_6e .. :try_end_98} :catchall_98

    .line 218
    :catchall_98
    move-exception p0

    move v3, v5

    goto :goto_9f

    :catchall_9b
    move-exception p0

    goto :goto_9f

    :catchall_9d
    move-exception p0

    move v4, v3

    .line 219
    :goto_9f
    const-string p1, "store: layout write failed"

    const-string p2, "ShoalQs"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 220
    nop

    :goto_a7
    if-ltz v3, :cond_110

    .line 221
    aget-object p0, v1, v3

    aget-object p1, p6, v3

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b4

    goto :goto_10d

    .line 224
    :cond_b4
    :try_start_b4
    aget-object p0, p5, v3

    invoke-static {v0, v4, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    aget-object p1, p6, v3

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c3

    goto :goto_10d

    .line 225
    :cond_c3
    aget-object p0, p5, v3

    aget-object p1, v1, v3

    invoke-static {v0, p0, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_db

    aget-object p0, p5, v3

    .line 226
    invoke-static {v0, v4, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    aget-object p1, v1, v3

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f3

    .line 227
    :cond_db
    aget-object p0, p5, v3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "store: could not restore "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f3
    .catchall {:try_start_b4 .. :try_end_f3} :catchall_f4

    .line 231
    :cond_f3
    goto :goto_10d

    .line 229
    :catchall_f4
    move-exception p0

    .line 230
    aget-object p1, p5, v3

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "store: restore "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 220
    :goto_10d
    add-int/lit8 v3, v3, -0x1

    goto :goto_a7

    .line 233
    :cond_110
    return v2
.end method

.method static bigSpecs(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/systemui/qs/QSHost;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 136
    const-string v0, "k4_shoal_big_tiles"

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->specs(Lcom/android/systemui/qs/QSHost;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->bigSpecs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static dropFromKeys(Landroid/content/Context;Ljava/util/Collection;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 267
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 268
    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 269
    const-string v1, "k4_shoal_big_tiles"

    invoke-static {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "k4_shoal_quick_tiles"

    invoke-static {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 270
    const/4 v5, 0x1

    invoke-static {v2, p1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->dropFrom(Ljava/lang/String;Ljava/util/Collection;Z)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v4, p1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->dropFrom(Ljava/lang/String;Ljava/util/Collection;Z)Ljava/lang/String;

    move-result-object v7

    .line 271
    const-string v8, "k4_shoal_junctions"

    invoke-static {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 272
    invoke-static {v9, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->freeJunctions(Ljava/lang/String;Ljava/util/Collection;)Ljava/lang/String;

    move-result-object v10

    .line 273
    invoke-static {v9, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_34

    invoke-static {v0, v8, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->put(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    :cond_34
    invoke-static {v2, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3d

    invoke-static {v0, v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->put(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    :cond_3d
    invoke-static {v4, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_46

    invoke-static {v0, v3, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->put(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    :cond_46
    const-string v1, "k4_shoal_quick_only_tiles"

    invoke-static {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->dropFrom(Ljava/lang/String;Ljava/util/Collection;Z)Ljava/lang/String;

    move-result-object p1

    .line 277
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_59

    invoke-static {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->put(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    :cond_59
    return-void
.end method

.method static editorSpecs(Lcom/android/systemui/qs/QSHost;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/qs/QSHost;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 80
    invoke-interface {p0}, Lcom/android/systemui/qs/QSHost;->getSpecs()Ljava/util/List;

    move-result-object p0

    .line 81
    if-eqz p0, :cond_43

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_43

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 83
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_42

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 84
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_3a

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3a

    .line 87
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_39

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 88
    :cond_39
    goto :goto_15

    .line 85
    :cond_3a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Invalid tile spec"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 89
    :cond_42
    return-object v0

    .line 81
    :cond_43
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Tile list unavailable"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static expandedSpecs(Landroid/content/ContentResolver;ILjava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ContentResolver;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 94
    const-string v0, "k4_shoal_quick_only_tiles"

    invoke-static {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 95
    const-string v1, "k4_shoal_quick_tiles"

    invoke-static {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 94
    invoke-static {p2, v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->expandedSpecs(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static junctionSlots(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/systemui/qs/QSHost;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 141
    const-string v0, "k4_shoal_junctions"

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->specs(Lcom/android/systemui/qs/QSHost;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->junctionSlots(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static pickedQuickSpecs(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 152
    const-string v0, "k4_shoal_quick_tiles"

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->pickedQuick(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static put(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 185
    :try_start_0
    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 188
    goto :goto_1d

    .line 186
    :catchall_4
    move-exception p0

    .line 187
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "store: write "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ShoalQs"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 189
    :goto_1d
    return-void
.end method

.method static quickCapacity(Landroid/content/Context;)I
    .registers 2

    .line 178
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->quickColumns(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->quickRows(Landroid/content/Context;)I

    move-result p0

    mul-int/2addr v0, p0

    return v0
.end method

.method static quickColumns(Landroid/content/Context;)I
    .registers 4

    .line 156
    nop

    .line 158
    const/4 v0, 0x7

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "k4_shoal_quick_columns"

    const/4 v2, -0x1

    invoke-static {p0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    .line 159
    if-eq p0, v2, :cond_1b

    const/16 v1, 0x8

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v1, 0x3

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0
    :try_end_1a
    .catchall {:try_start_2 .. :try_end_1a} :catchall_1c

    move v0, p0

    .line 162
    :cond_1b
    goto :goto_24

    .line 160
    :catchall_1c
    move-exception p0

    .line 161
    const-string v1, "ShoalQs"

    const-string v2, "store: columns"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 163
    :goto_24
    return v0
.end method

.method static quickRows(Landroid/content/Context;)I
    .registers 4

    .line 167
    nop

    .line 169
    const/4 v0, 0x1

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "qqs_tiles_rows"

    const/4 v2, -0x1

    invoke-static {p0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    .line 170
    if-eq p0, v2, :cond_19

    const/4 v1, 0x5

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0
    :try_end_18
    .catchall {:try_start_2 .. :try_end_18} :catchall_1a

    move v0, p0

    .line 173
    :cond_19
    goto :goto_22

    .line 171
    :catchall_1a
    move-exception p0

    .line 172
    const-string v1, "ShoalQs"

    const-string v2, "store: rows"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 174
    :goto_22
    return v0
.end method

.method static quickSpecs(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/systemui/qs/QSHost;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 146
    const-string v0, "k4_shoal_quick_tiles"

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->specs(Lcom/android/systemui/qs/QSHost;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->quickCapacity(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->quickSpecs(Ljava/lang/String;Ljava/util/List;I)Ljava/util/List;

    move-result-object p1

    .line 147
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->quickCapacity(Landroid/content/Context;)I

    move-result v1

    if-le v0, v1, :cond_2b

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->quickCapacity(Landroid/content/Context;)I

    move-result p0

    invoke-interface {p1, v1, p0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object p1, v0

    :cond_2b
    return-object p1
.end method

.method static read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 100
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object p0

    .line 101
    :catchall_9
    move-exception p0

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "store: read "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ShoalQs"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 103
    const/4 p0, 0x0

    return-object p0
.end method

.method static readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 110
    if-ltz p1, :cond_b2

    .line 111
    const-string v0, "Tile settings unavailable: "

    const-string v1, "value"

    if-eqz p1, :cond_60

    .line 114
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 115
    const-string v3, "_user"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 116
    sget-object p1, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;

    const-string v3, "GET_secure"

    invoke-virtual {p0, p1, v3, p2, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    .line 117
    if-eqz p0, :cond_49

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_49

    .line 120
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 121
    if-eqz p0, :cond_46

    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_2d

    goto :goto_46

    .line 122
    :cond_2d
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid tile setting: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 124
    :cond_46
    :goto_46
    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 118
    :cond_49
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 126
    :cond_60
    invoke-static {p0, p2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 127
    if-eqz p1, :cond_67

    return-object p1

    .line 128
    :cond_67
    invoke-static {p2}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 129
    if-eqz p0, :cond_8f

    .line 130
    :try_start_79
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_85

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_84
    .catchall {:try_start_79 .. :try_end_84} :catchall_8c

    goto :goto_86

    :cond_85
    const/4 p1, 0x0

    .line 131
    :goto_86
    if-eqz p0, :cond_8b

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 130
    :cond_8b
    return-object p1

    .line 128
    :catchall_8c
    move-exception v0

    move-object p1, v0

    goto :goto_a6

    .line 129
    :cond_8f
    :try_start_8f
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_a6
    .catchall {:try_start_8f .. :try_end_a6} :catchall_8c

    .line 128
    :goto_a6
    if-eqz p0, :cond_b1

    :try_start_a8
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_ab
    .catchall {:try_start_a8 .. :try_end_ab} :catchall_ac

    goto :goto_b1

    :catchall_ac
    move-exception v0

    move-object p0, v0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b1
    :goto_b1
    throw p1

    .line 110
    :cond_b2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Unknown tile user"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static reset(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;Ljava/util/List;)Z
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/systemui/qs/QSHost;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 306
    const-string v1, "ShoalQs"

    const/4 v2, 0x0

    :try_start_3
    invoke-interface/range {p1 .. p1}, Lcom/android/systemui/qs/QSHost;->getDefaultTileList()Ljava/util/List;

    move-result-object v0

    .line 307
    const-string v3, "k4_shoal_big_tiles"

    const-string v4, "k4_shoal_junctions"

    const-string v5, "k4_shoal_quick_tiles"

    const-string v6, "k4_shoal_quick_only_tiles"

    const-string v7, "k4_shoal_quick_columns"

    filled-new-array {v3, v4, v5, v6, v7}, [Ljava/lang/String;

    move-result-object v13

    .line 308
    if-eqz v0, :cond_19

    :goto_17
    move-object v11, v0

    goto :goto_1f

    :cond_19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_17

    :goto_1f
    const/4 v0, 0x5

    new-array v14, v0, [Ljava/lang/String;

    const/4 v12, 0x1

    move-object v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    invoke-static/range {v8 .. v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->apply(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;Ljava/util/List;Ljava/util/List;Z[Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_37

    if-nez p0, :cond_2f

    .line 309
    return v2

    .line 313
    :cond_2f
    nop

    .line 314
    const-string p0, "store: reset to defaults"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    const/4 p0, 0x1

    return p0

    .line 310
    :catchall_37
    move-exception v0

    move-object p0, v0

    .line 311
    const-string v0, "store: reset failed"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 312
    return v2
.end method

.method static setQuickColumns(Landroid/content/Context;I)V
    .registers 4

    .line 282
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "k4_shoal_quick_columns"

    .line 283
    const/16 v1, 0x8

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x3

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 282
    invoke-static {p0, v0, p1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    .line 286
    goto :goto_1d

    .line 284
    :catchall_15
    move-exception p0

    .line 285
    const-string p1, "ShoalQs"

    const-string v0, "store: columns"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 287
    :goto_1d
    return-void
.end method

.method static setQuickRows(Landroid/content/Context;I)V
    .registers 4

    .line 291
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "qqs_tiles_rows"

    .line 292
    const/4 v1, 0x5

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 291
    invoke-static {p0, v0, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    .line 295
    goto :goto_1c

    .line 293
    :catchall_14
    move-exception p0

    .line 294
    const-string p1, "ShoalQs"

    const-string v0, "store: rows"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 296
    :goto_1c
    return-void
.end method

.method static specs(Lcom/android/systemui/qs/QSHost;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/qs/QSHost;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 70
    :try_start_5
    invoke-interface {p0}, Lcom/android/systemui/qs/QSHost;->getSpecs()Ljava/util/List;

    move-result-object p0

    .line 71
    if-eqz p0, :cond_29

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_f
    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_f

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_2a

    goto :goto_f

    .line 74
    :cond_29
    goto :goto_32

    .line 72
    :catchall_2a
    move-exception p0

    .line 73
    const-string v1, "ShoalQs"

    const-string v2, "store: getSpecs failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 75
    :goto_32
    return-object v0
.end method

.method static write(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;Ljava/util/Collection;Ljava/util/List;)Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/systemui/qs/QSHost;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 248
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 249
    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 250
    invoke-virtual {p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->encode(Ljava/util/Collection;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;

    move-result-object p2

    .line 251
    iget-object v3, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;->tiles:Ljava/util/List;

    .line 253
    const-string p3, "k4_shoal_quick_tiles"

    const-string v0, "k4_shoal_quick_only_tiles"

    const-string v1, "k4_shoal_big_tiles"

    const-string v2, "k4_shoal_junctions"

    filled-new-array {v1, v2, p3, v0}, [Ljava/lang/String;

    move-result-object v5

    iget-object p3, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;->big:Ljava/lang/String;

    iget-object v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;->junctions:Ljava/lang/String;

    iget-object v1, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;->quick:Ljava/lang/String;

    iget-object v2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;->quickOnly:Ljava/lang/String;

    filled-new-array {p3, v0, v1, v2}, [Ljava/lang/String;

    move-result-object v6

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p4

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->apply(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;Ljava/util/List;Ljava/util/List;Z[Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_32

    .line 255
    const/4 p0, 0x0

    return-object p0

    .line 256
    :cond_32
    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->removed(Ljava/util/List;Ljava/util/List;)Ljava/util/Set;

    move-result-object p0

    .line 257
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iget-object p3, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;->big:Ljava/lang/String;

    iget-object p4, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;->junctions:Ljava/lang/String;

    iget-object v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;->quick:Ljava/lang/String;

    iget-object p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;->quickOnly:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "store: tiles="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " big="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " slots="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " quick="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " quickOnly="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " removed="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ShoalQs"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    return-object v3
.end method
