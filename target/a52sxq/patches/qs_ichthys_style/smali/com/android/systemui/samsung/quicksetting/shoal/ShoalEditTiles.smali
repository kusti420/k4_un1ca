.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;
.super Ljava/lang/Object;
.source "ShoalEditTiles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;
    }
.end annotation


# static fields
.field private static final META_CATEGORY:Ljava/lang/String; = "android.service.quicksettings.TILE_CATEGORY"

.field private static final META_DEX_ONLY:Ljava/lang/String; = "android.service.quicksettings.SEM_DEFAULT_TILE_DEXMODE_ONLY"

.field private static final META_USER_POLICY:Ljava/lang/String; = "android.service.quicksettings.SEM_DEFAULT_TILE_USER_POLICY"

.field private static final QS_TILE_ACTION:Ljava/lang/String; = "android.service.quicksettings.action.QS_TILE"

.field private static final READY_TIMEOUT_MS:J = 0x5dcL

.field private static final WFC_CLASS:Ljava/lang/String; = "com.sec.unifiedwfc.ux.quicksettings.WFCQSTileService"


# instance fields
.field private final collecting:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/android/systemui/plugins/qs/QSTile;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final customCategory:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final host:Lcom/android/systemui/qs/QSHost;

.field private final known:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;",
            ">;"
        }
    .end annotation
.end field

.field private loadGeneration:I

.field private final main:Landroid/os/Handler;

.field private released:Z

.field private final user:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;I)V
    .registers 6

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->main:Landroid/os/Handler;

    .line 89
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->known:Ljava/util/LinkedHashMap;

    .line 91
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->customCategory:Ljava/util/HashMap;

    .line 93
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->collecting:Ljava/util/LinkedHashMap;

    .line 98
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->user:I

    .line 99
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->context:Landroid/content/Context;

    .line 100
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->host:Lcom/android/systemui/qs/QSHost;

    .line 101
    return-void
.end method

.method private categoryOf(Ljava/lang/String;)I
    .registers 3

    .line 158
    const-string v0, "custom("

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 159
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->customCategory:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 160
    if-eqz p1, :cond_17

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_18

    :cond_17
    const/4 p1, 0x6

    :goto_18
    return p1

    .line 162
    :cond_19
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->stockCategory(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private collect(Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;Ljava/lang/Runnable;)V
    .registers 15

    .line 327
    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->loadGeneration:I

    .line 328
    const/4 v0, 0x1

    new-array v3, v0, [Z

    const/4 v10, 0x0

    aput-boolean v10, v3, v10

    .line 329
    nop

    .line 330
    new-array v5, v0, [Lcom/android/systemui/plugins/qs/QSTile$Callback;

    .line 331
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda1;

    move-object v6, p0

    move-object v2, p0

    move-object v4, p1

    move-object v8, p2

    move-object v9, p3

    invoke-direct/range {v1 .. v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;[ZLcom/android/systemui/plugins/qs/QSTile;[Lcom/android/systemui/plugins/qs/QSTile$Callback;Ljava/lang/Object;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;Ljava/lang/Runnable;)V

    .line 354
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0, v4, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;Lcom/android/systemui/plugins/qs/QSTile;Ljava/lang/Runnable;)V

    aput-object p1, v5, v10

    .line 361
    iget-object p1, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->collecting:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, v4, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    :try_start_21
    aget-object p1, v5, v10

    invoke-interface {v4, p1}, Lcom/android/systemui/plugins/qs/QSTile;->addCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    .line 364
    invoke-interface {v4, p0, v0}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V

    .line 365
    invoke-interface {v4}, Lcom/android/systemui/plugins/qs/QSTile;->refreshState()V
    :try_end_2c
    .catchall {:try_start_21 .. :try_end_2c} :catchall_2d

    .line 368
    goto :goto_49

    .line 366
    :catchall_2d
    move-exception v0

    move-object p1, v0

    .line 367
    iget-object p2, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "editor tiles: listen "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "ShoalQs"

    invoke-static {p3, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 369
    :goto_49
    iget-object p1, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->main:Landroid/os/Handler;

    const-wide/16 p2, 0x5dc

    invoke-virtual {p1, v1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 370
    return-void
.end method

.method private fill(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/plugins/qs/QSTile$State;)Z
    .registers 8

    .line 166
    nop

    .line 168
    const/4 v0, 0x0

    :try_start_2
    invoke-interface {p2}, Lcom/android/systemui/plugins/qs/QSTile;->getTileLabel()Ljava/lang/CharSequence;

    move-result-object p2
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_7

    .line 170
    goto :goto_9

    .line 169
    :catchall_7
    move-exception p2

    move-object p2, v0

    .line 171
    :goto_9
    if-eqz p2, :cond_11

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_15

    :cond_11
    if-eqz p3, :cond_15

    iget-object p2, p3, Lcom/android/systemui/plugins/qs/QSTile$State;->label:Ljava/lang/CharSequence;

    .line 172
    :cond_15
    if-eqz p2, :cond_23

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_23

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->oneLine(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    .line 173
    :cond_23
    const/4 v1, 0x0

    if-nez p3, :cond_27

    return v1

    .line 174
    :cond_27
    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;->is(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_49

    .line 175
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;

    iget p3, p3, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    const/4 v2, 0x2

    if-ne p3, v2, :cond_39

    move p3, v3

    goto :goto_3a

    :cond_39
    move p3, v1

    :goto_3a
    invoke-direct {v0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNightGlyph;-><init>(Z)V

    iput-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->icon:Landroid/graphics/drawable/Drawable;

    .line 176
    if-eqz p2, :cond_48

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_48

    move v1, v3

    :cond_48
    return v1

    .line 178
    :cond_49
    nop

    .line 180
    :try_start_4a
    iget-object v2, p3, Lcom/android/systemui/plugins/qs/QSTile$State;->iconSupplier:Ljava/util/function/Supplier;

    if-eqz v2, :cond_57

    iget-object v2, p3, Lcom/android/systemui/plugins/qs/QSTile$State;->iconSupplier:Ljava/util/function/Supplier;

    invoke-interface {v2}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/plugins/qs/QSTile$Icon;
    :try_end_56
    .catchall {:try_start_4a .. :try_end_56} :catchall_58

    move-object v0, v2

    .line 182
    :cond_57
    goto :goto_59

    .line 181
    :catchall_58
    move-exception v2

    .line 183
    :goto_59
    if-nez v0, :cond_5d

    iget-object v0, p3, Lcom/android/systemui/plugins/qs/QSTile$State;->icon:Lcom/android/systemui/plugins/qs/QSTile$Icon;

    .line 184
    :cond_5d
    if-eqz v0, :cond_9d

    .line 186
    :try_start_5f
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->context:Landroid/content/Context;

    invoke-virtual {v0, p3}, Lcom/android/systemui/plugins/qs/QSTile$Icon;->getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->own(Landroid/graphics/drawable/Drawable;Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    .line 187
    if-eqz p3, :cond_81

    .line 188
    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    iput-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->icon:Landroid/graphics/drawable/Drawable;

    .line 189
    if-eqz p2, :cond_80

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p1
    :try_end_7d
    .catchall {:try_start_5f .. :try_end_7d} :catchall_82

    if-lez p1, :cond_80

    move v1, v3

    :cond_80
    return v1

    .line 193
    :cond_81
    goto :goto_9d

    .line 191
    :catchall_82
    move-exception p2

    .line 192
    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "editor tiles: icon "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "ShoalQs"

    invoke-static {p3, p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 195
    :cond_9d
    :goto_9d
    return v1
.end method

.method static synthetic lambda$collect$2(Lcom/android/systemui/plugins/qs/QSTile;Ljava/lang/Runnable;)V
    .registers 2

    .line 356
    :try_start_0
    invoke-interface {p0}, Lcom/android/systemui/plugins/qs/QSTile;->isTileReady()Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 359
    :cond_9
    goto :goto_e

    .line 357
    :catchall_a
    move-exception p0

    .line 358
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 360
    :goto_e
    return-void
.end method

.method private loadStock(Ljava/util/List;Ljava/lang/Runnable;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 294
    const-string v0, "ShoalQs"

    :try_start_2
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->stockSpecs(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_86

    .line 298
    nop

    .line 299
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_82

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 300
    invoke-interface {p1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->known:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    goto :goto_d

    .line 303
    :cond_28
    :try_start_28
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v3, v2}, Lcom/android/systemui/qs/QSHost;->isUnsupportedTile(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_69

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v3, v2}, Lcom/android/systemui/qs/QSHost;->isAvailableCustomTile(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_69

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->host:Lcom/android/systemui/qs/QSHost;

    .line 304
    invoke-interface {v3, v2}, Lcom/android/systemui/qs/QSHost;->shouldBeHiddenByKnox(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_41

    goto :goto_69

    .line 307
    :cond_41
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v3, v2}, Lcom/android/systemui/qs/QSHost;->createTile(Ljava/lang/String;)Lcom/android/systemui/plugins/qs/QSTile;

    move-result-object v3

    .line 308
    if-nez v3, :cond_4a

    goto :goto_d

    .line 309
    :cond_4a
    invoke-interface {v3}, Lcom/android/systemui/plugins/qs/QSTile;->isAvailable()Z

    move-result v4

    if-nez v4, :cond_54

    .line 310
    invoke-interface {v3}, Lcom/android/systemui/plugins/qs/QSTile;->destroy()V
    :try_end_53
    .catchall {:try_start_28 .. :try_end_53} :catchall_6a

    .line 311
    goto :goto_d

    .line 316
    :cond_54
    nop

    .line 317
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    invoke-direct {v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;-><init>(Ljava/lang/String;)V

    .line 318
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->stockCategory(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->category:I

    .line 319
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->known:Ljava/util/LinkedHashMap;

    invoke-virtual {v5, v2, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    invoke-direct {p0, v3, v4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->collect(Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;Ljava/lang/Runnable;)V

    .line 321
    goto :goto_d

    .line 305
    :cond_69
    :goto_69
    goto :goto_d

    .line 313
    :catchall_6a
    move-exception v3

    .line 314
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "editor tiles: create "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 315
    goto :goto_d

    .line 322
    :cond_82
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 323
    return-void

    .line 295
    :catchall_86
    move-exception p1

    .line 296
    const-string p2, "editor tiles: stock list"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 297
    return-void
.end method

.method private queryCustom(Ljava/util/Map;Ljava/util/Map;)Z
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 229
    const-string v1, "ShoalQs"

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 230
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.service.quicksettings.action.QS_TILE"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v3, 0x80

    invoke-virtual {v2, v0, v3}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v3

    .line 231
    nop

    .line 233
    const/4 v4, 0x0

    const/4 v5, 0x1

    :try_start_18
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/util/DeviceState;->getVoWifiEnableState(Landroid/content/Context;)I

    move-result v0
    :try_end_1e
    .catchall {:try_start_18 .. :try_end_1e} :catchall_25

    if-eqz v0, :cond_22

    move v0, v5

    goto :goto_23

    :cond_22
    move v0, v4

    .line 235
    :goto_23
    move v6, v0

    goto :goto_27

    .line 234
    :catchall_25
    move-exception v0

    move v6, v5

    .line 236
    :goto_27
    nop

    .line 237
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v7, v5

    :goto_2d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_144

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 238
    iget-object v8, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 239
    if-nez v8, :cond_40

    move-object/from16 v8, p2

    goto :goto_2d

    .line 240
    :cond_40
    new-instance v0, Landroid/content/ComponentName;

    iget-object v9, v8, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v10, v8, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v0, v9, v10}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    iget-object v9, v8, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    .line 242
    if-eqz v9, :cond_6f

    .line 243
    const-string v10, "android.service.quicksettings.SEM_DEFAULT_TILE_USER_POLICY"

    const-string v11, ""

    invoke-virtual {v9, v10, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "OWNER"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_64

    iget v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->user:I

    if-eqz v10, :cond_64

    move-object/from16 v8, p2

    goto :goto_2d

    .line 244
    :cond_64
    const-string v10, "android.service.quicksettings.SEM_DEFAULT_TILE_DEXMODE_ONLY"

    invoke-virtual {v9, v10, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_6f

    move-object/from16 v8, p2

    goto :goto_2d

    .line 246
    :cond_6f
    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "custom("

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ")"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 248
    :try_start_8c
    iget-object v11, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v11, v10}, Lcom/android/systemui/qs/QSHost;->isUnsupportedTile(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_97

    move-object/from16 v8, p2

    goto :goto_2d

    .line 249
    :cond_97
    iget-object v11, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v11, v10}, Lcom/android/systemui/qs/QSHost;->isAvailableCustomTile(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_a2

    move-object/from16 v8, p2

    goto :goto_2d

    .line 250
    :cond_a2
    const-string v11, "com.sec.unifiedwfc.ux.quicksettings.WFCQSTileService"

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b4

    if-nez v6, :cond_b4

    move-object/from16 v8, p2

    goto/16 :goto_2d

    .line 251
    :cond_b4
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v0, v10}, Lcom/android/systemui/qs/QSHost;->shouldBeHiddenByKnox(Ljava/lang/String;)Z

    move-result v0
    :try_end_ba
    .catchall {:try_start_8c .. :try_end_ba} :catchall_127

    if-eqz v0, :cond_c0

    move-object/from16 v8, p2

    goto/16 :goto_2d

    .line 256
    :cond_c0
    nop

    .line 257
    new-instance v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    invoke-direct {v11, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;-><init>(Ljava/lang/String;)V

    .line 259
    :try_start_c6
    invoke-virtual {v8, v2}, Landroid/content/pm/ServiceInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 260
    if-eqz v0, :cond_d8

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v12

    if-lez v12, :cond_d8

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;->oneLine(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    .line 261
    :cond_d8
    invoke-virtual {v8, v2}, Landroid/content/pm/ServiceInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->icon:Landroid/graphics/drawable/Drawable;
    :try_end_de
    .catchall {:try_start_c6 .. :try_end_de} :catchall_df

    .line 264
    goto :goto_f6

    .line 262
    :catchall_df
    move-exception v0

    .line 263
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "editor tiles: label "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v1, v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 266
    :goto_f6
    if-eqz v9, :cond_ff

    const-string v0, "android.service.quicksettings.TILE_CATEGORY"

    invoke-virtual {v9, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_100

    :cond_ff
    const/4 v0, 0x0

    :goto_100
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->categoryFor(Ljava/lang/String;)I

    move-result v0

    .line 267
    if-gez v0, :cond_117

    .line 268
    iget-object v0, v8, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 269
    if-eqz v0, :cond_111

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v0, v5

    if-eqz v0, :cond_111

    move v0, v5

    goto :goto_112

    :cond_111
    move v0, v4

    .line 270
    :goto_112
    if-eqz v0, :cond_116

    const/4 v0, 0x5

    goto :goto_117

    :cond_116
    const/4 v0, 0x6

    .line 272
    :cond_117
    :goto_117
    iput v0, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->category:I

    .line 273
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v8, p2

    invoke-interface {v8, v10, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    invoke-interface {p1, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    goto/16 :goto_2d

    .line 252
    :catchall_127
    move-exception v0

    move-object/from16 v8, p2

    .line 253
    nop

    .line 254
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "editor tiles: filter "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 255
    move v7, v4

    goto/16 :goto_2d

    .line 276
    :cond_144
    return v7
.end method

.method private static stockSpecs(Landroid/content/Context;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 280
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 281
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "string"

    const-string v3, "com.android.systemui"

    const-string v4, "sec_quick_settings_tiles_stock"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 283
    if-nez v1, :cond_16

    return-object v0

    .line 284
    :cond_16
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_26
    if-ge v2, v1, :cond_48

    aget-object v3, p0, v2

    .line 285
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 286
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_45

    const-string v4, "custom("

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_45

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_45

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 284
    :cond_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    .line 288
    :cond_48
    return-object v0
.end method


# virtual methods
.method all()Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;",
            ">;"
        }
    .end annotation

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 110
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 112
    const/4 v2, 0x0

    :try_start_b
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v3}, Lcom/android/systemui/qs/QSHost;->getTiles()Ljava/util/Collection;

    move-result-object v3

    .line 113
    if-eqz v3, :cond_71

    .line 114
    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_17
    :goto_17
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_71

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 115
    instance-of v5, v4, Lcom/android/systemui/plugins/qs/QSTile;

    if-nez v5, :cond_26

    goto :goto_17

    .line 116
    :cond_26
    check-cast v4, Lcom/android/systemui/plugins/qs/QSTile;

    .line 117
    invoke-interface {v4}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v5

    .line 118
    if-eqz v5, :cond_17

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_35

    goto :goto_17

    .line 119
    :cond_35
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->known:Ljava/util/LinkedHashMap;

    invoke-virtual {v6, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    .line 120
    if-nez v6, :cond_49

    .line 121
    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    invoke-direct {v6, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;-><init>(Ljava/lang/String;)V

    .line 122
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->known:Ljava/util/LinkedHashMap;

    invoke-virtual {v7, v5, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    :cond_49
    iget-boolean v7, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->filledLive:Z

    const/4 v8, 0x1

    if-eqz v7, :cond_52

    iget-object v7, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->liveSource:Lcom/android/systemui/plugins/qs/QSTile;

    if-eq v7, v4, :cond_62

    .line 128
    :cond_52
    invoke-interface {v4}, Lcom/android/systemui/plugins/qs/QSTile;->getState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v7

    invoke-direct {p0, v6, v4, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->fill(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/plugins/qs/QSTile$State;)Z

    move-result v7

    if-eqz v7, :cond_5d

    goto :goto_5e

    :cond_5d
    move-object v4, v2

    :goto_5e
    iput-object v4, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->liveSource:Lcom/android/systemui/plugins/qs/QSTile;

    .line 129
    iput-boolean v8, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->filledLive:Z

    .line 131
    :cond_62
    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->categoryOf(Ljava/lang/String;)I

    move-result v4

    iput v4, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->category:I

    .line 132
    iput-boolean v8, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->current:Z

    .line 133
    invoke-virtual {v1, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_70
    .catchall {:try_start_b .. :try_end_70} :catchall_72

    .line 135
    goto :goto_17

    .line 139
    :cond_71
    goto :goto_7a

    .line 137
    :catchall_72
    move-exception v3

    .line 138
    const-string v4, "ShoalQs"

    const-string v5, "editor tiles: getTiles"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 140
    :goto_7a
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->known:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_84
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    .line 141
    iget-object v5, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_99

    goto :goto_84

    .line 142
    :cond_99
    const/4 v5, 0x0

    iput-boolean v5, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->current:Z

    .line 143
    iput-object v2, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->liveSource:Lcom/android/systemui/plugins/qs/QSTile;

    .line 144
    iget-object v5, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    const-string v6, "custom("

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b0

    iget-object v5, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->categoryOf(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->category:I

    .line 145
    :cond_b0
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 146
    goto :goto_84

    .line 147
    :cond_b4
    return-object v0
.end method

.method allowedSpecs()Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 152
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->host:Lcom/android/systemui/qs/QSHost;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->specs(Lcom/android/systemui/qs/QSHost;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 153
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->known:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_15
    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    .line 154
    :cond_2b
    return-object v0
.end method

.method synthetic lambda$collect$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditTiles([ZLcom/android/systemui/plugins/qs/QSTile;[Lcom/android/systemui/plugins/qs/QSTile$Callback;Ljava/lang/Object;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;Ljava/lang/Runnable;)V
    .registers 11

    .line 332
    const-string v0, "ShoalQs"

    const/4 v1, 0x0

    aget-boolean v2, p1, v1

    if-eqz v2, :cond_8

    return-void

    .line 333
    :cond_8
    const/4 v2, 0x1

    aput-boolean v2, p1, v1

    .line 334
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->collecting:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, p2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 336
    :try_start_10
    aget-object p1, p3, v1

    invoke-interface {p2, p1}, Lcom/android/systemui/plugins/qs/QSTile;->removeCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    .line 337
    invoke-interface {p2, p4, v1}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V

    .line 340
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->released:Z

    if-nez p1, :cond_3d

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->loadGeneration:I

    if-ne p5, p1, :cond_3d

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->known:Ljava/util/LinkedHashMap;

    iget-object p3, p6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p6, :cond_3d

    iget-boolean p1, p6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->filledLive:Z

    if-nez p1, :cond_3d

    .line 341
    invoke-interface {p2}, Lcom/android/systemui/plugins/qs/QSTile;->getState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object p1

    .line 342
    if-eqz p1, :cond_39

    invoke-virtual {p1}, Lcom/android/systemui/plugins/qs/QSTile$State;->copy()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object p1

    goto :goto_3a

    :cond_39
    const/4 p1, 0x0

    :goto_3a
    invoke-direct {p0, p6, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->fill(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/plugins/qs/QSTile$State;)Z
    :try_end_3d
    .catchall {:try_start_10 .. :try_end_3d} :catchall_3e

    .line 346
    :cond_3d
    goto :goto_57

    .line 344
    :catchall_3e
    move-exception p1

    .line 345
    iget-object p3, p6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "editor tiles: state "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 348
    :goto_57
    :try_start_57
    invoke-interface {p2}, Lcom/android/systemui/plugins/qs/QSTile;->destroy()V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_5b

    .line 351
    goto :goto_74

    .line 349
    :catchall_5b
    move-exception p1

    .line 350
    iget-object p2, p6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "editor tiles: destroy "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 352
    :goto_74
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->released:Z

    if-nez p1, :cond_7b

    invoke-interface {p7}, Ljava/lang/Runnable;->run()V

    .line 353
    :cond_7b
    return-void
.end method

.method synthetic lambda$collect$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditTiles(Lcom/android/systemui/plugins/qs/QSTile;Ljava/lang/Runnable;Lcom/android/systemui/plugins/qs/QSTile$State;)V
    .registers 5

    .line 354
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->main:Landroid/os/Handler;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/plugins/qs/QSTile;Ljava/lang/Runnable;)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$load$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditTiles(ILjava/lang/Runnable;)V
    .registers 11

    .line 206
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 207
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 208
    nop

    .line 210
    :try_start_b
    invoke-direct {p0, v5, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->queryCustom(Ljava/util/Map;Ljava/util/Map;)Z

    move-result v0
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_11

    .line 213
    move v3, v0

    goto :goto_1b

    .line 211
    :catchall_11
    move-exception v0

    .line 212
    const-string v1, "ShoalQs"

    const-string v2, "editor tiles: custom query"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    move v3, v0

    .line 214
    :goto_1b
    nop

    .line 215
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->main:Landroid/os/Handler;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda4;

    move-object v1, p0

    move v2, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;IZLjava/util/HashMap;Ljava/util/LinkedHashMap;Ljava/lang/Runnable;)V

    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 225
    return-void
.end method

.method synthetic lambda$load$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditTiles(IZLjava/util/HashMap;Ljava/util/LinkedHashMap;Ljava/lang/Runnable;)V
    .registers 7

    .line 216
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->released:Z

    if-nez v0, :cond_48

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->loadGeneration:I

    if-eq p1, v0, :cond_9

    goto :goto_48

    .line 218
    :cond_9
    if-eqz p2, :cond_10

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->customCategory:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 219
    :cond_10
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->customCategory:Ljava/util/HashMap;

    invoke-virtual {p1, p3}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 220
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->host:Lcom/android/systemui/qs/QSHost;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->specs(Lcom/android/systemui/qs/QSHost;)Ljava/util/List;

    move-result-object p1

    .line 221
    invoke-virtual {p4}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_23
    :goto_23
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_41

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->known:Ljava/util/LinkedHashMap;

    iget-object v0, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    invoke-virtual {p4, v0}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_23

    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->known:Ljava/util/LinkedHashMap;

    iget-object v0, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    invoke-virtual {p4, v0, p3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_23

    .line 222
    :cond_41
    invoke-interface {p5}, Ljava/lang/Runnable;->run()V

    .line 223
    invoke-direct {p0, p1, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->loadStock(Ljava/util/List;Ljava/lang/Runnable;)V

    .line 224
    return-void

    .line 216
    :cond_48
    :goto_48
    return-void
.end method

.method load(Ljava/lang/Runnable;)V
    .registers 5

    .line 204
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->loadGeneration:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->loadGeneration:I

    .line 205
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;ILjava/lang/Runnable;)V

    const-string p1, "ShoalEditTiles"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 225
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 226
    return-void
.end method

.method relabel()V
    .registers 4

    .line 378
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->known:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 379
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    .line 380
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    .line 381
    iget-boolean v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->current:Z

    if-eqz v2, :cond_24

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->filledLive:Z

    goto :goto_27

    .line 382
    :cond_24
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 383
    :goto_27
    goto :goto_a

    .line 384
    :cond_28
    return-void
.end method

.method release()V
    .registers 3

    .line 388
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->released:Z

    .line 389
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->collecting:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_12

    .line 390
    :cond_22
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->collecting:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 391
    return-void
.end method
