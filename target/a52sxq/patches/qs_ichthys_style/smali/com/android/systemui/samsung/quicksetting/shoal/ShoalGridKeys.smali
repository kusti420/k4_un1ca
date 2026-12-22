.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;
.super Ljava/lang/Object;
.source "ShoalGridKeys.java"


# static fields
.field static final BIG:Ljava/lang/String; = "k4_shoal_big_tiles"

.field static final JUNCTIONS:Ljava/lang/String; = "k4_shoal_junctions"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static arrange(Landroid/content/ContentResolver;ILjava/util/List;)Ljava/util/List;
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
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;",
            ">;"
        }
    .end annotation

    .line 30
    const/4 v0, 0x0

    if-nez p0, :cond_5

    move-object v1, v0

    goto :goto_b

    :cond_5
    const-string v1, "k4_shoal_big_tiles"

    invoke-static {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_b
    invoke-static {v1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->bigSpecs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 31
    if-nez p0, :cond_12

    goto :goto_18

    :cond_12
    const-string v0, "k4_shoal_junctions"

    invoke-static {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_18
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->decodeSlots(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 32
    invoke-static {p2, v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->arrange(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static specs(Ljava/util/List;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/android/systemui/plugins/qs/QSTile;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 72
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 73
    const/4 v2, 0x0

    :goto_f
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_44

    .line 74
    nop

    .line 76
    :try_start_16
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v3}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v3
    :try_end_20
    .catchall {:try_start_16 .. :try_end_20} :catchall_21

    .line 78
    goto :goto_23

    .line 77
    :catchall_21
    move-exception v3

    const/4 v3, 0x0

    .line 79
    :goto_23
    if-eqz v3, :cond_2b

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3e

    :cond_2b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0000tile"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 80
    :cond_3e
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 73
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 82
    :cond_44
    return-object v0
.end method

.method static unwatch(Landroid/content/ContentResolver;Landroid/database/ContentObserver;)V
    .registers 3

    .line 58
    if-nez p1, :cond_3

    return-void

    .line 60
    :cond_3
    :try_start_3
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    .line 63
    goto :goto_f

    .line 61
    :catchall_7
    move-exception p0

    .line 62
    const-string p1, "ShoalQs"

    const-string v0, "unwatch grid keys"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    :goto_f
    return-void
.end method

.method static watch(Landroid/content/ContentResolver;Ljava/lang/Runnable;)Landroid/database/ContentObserver;
    .registers 5

    .line 37
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys$1;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys$1;-><init>(Landroid/os/Handler;Ljava/lang/Runnable;)V

    .line 44
    :try_start_e
    const-string p1, "k4_shoal_big_tiles"

    invoke-static {p1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 45
    const-string p1, "k4_shoal_junctions"

    invoke-static {p1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1, v1, v0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 47
    const-string p1, "k4_shoal_quick_only_tiles"

    invoke-static {p1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1, v1, v0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 48
    const-string p1, "k4_shoal_quick_tiles"

    invoke-static {p1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1, v1, v0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_33
    .catchall {:try_start_e .. :try_end_33} :catchall_35

    .line 53
    nop

    .line 54
    return-object v0

    .line 49
    :catchall_35
    move-exception p1

    .line 50
    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->unwatch(Landroid/content/ContentResolver;Landroid/database/ContentObserver;)V

    .line 51
    const-string p0, "ShoalQs"

    const-string v0, "watch grid keys"

    invoke-static {p0, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 52
    const/4 p0, 0x0

    return-object p0
.end method
