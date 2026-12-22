.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;
.super Ljava/lang/Object;
.source "ShoalTileRules.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$Categorized;
    }
.end annotation


# static fields
.field static final ACCESSIBILITY:I = 0x4

.field static final CATEGORY_COUNT:I = 0x8

.field static final CATEGORY_LABEL_EN:[Ljava/lang/String;

.field static final CATEGORY_LABEL_RES:[Ljava/lang/String;

.field static final CONNECTIVITY:I = 0x0

.field static final DEFAULT_BIG:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final DISPLAY:I = 0x2

.field static final EDITOR_SECURE_KEYS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final JUNCTION_FREE:Ljava/lang/String; = "-"

.field static final KEY_BIG:Ljava/lang/String; = "k4_shoal_big_tiles"

.field static final KEY_JUNCTIONS:Ljava/lang/String; = "k4_shoal_junctions"

.field static final KEY_QUICK:Ljava/lang/String; = "k4_shoal_quick_tiles"

.field static final KEY_QUICK_COLUMNS:Ljava/lang/String; = "k4_shoal_quick_columns"

.field static final KEY_QUICK_ONLY:Ljava/lang/String; = "k4_shoal_quick_only_tiles"

.field static final KEY_QUICK_ROWS:Ljava/lang/String; = "qqs_tiles_rows"

.field static final MIN_TILES:I = 0x6

.field static final PRIVACY:I = 0x3

.field static final PROVIDED_BY_APP:I = 0x6

.field static final PROVIDED_BY_SYSTEM_APP:I = 0x5

.field static final QUICK_CAPACITY:I = 0x7

.field static final QUICK_COLUMNS_DEFAULT:I = 0x7

.field static final QUICK_ROWS_DEFAULT:I = 0x1

.field private static final STOCK:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static final UNKNOWN:I = 0x7

.field static final UTILITIES:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .registers 15

    .line 28
    const-string v0, "Bluetooth"

    const-string v1, "MobileData"

    const-string v2, "Wifi"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->DEFAULT_BIG:Ljava/util/List;

    .line 58
    const-string v0, "k4_shoal_quick_columns"

    const-string v1, "k4_shoal_quick_only_tiles"

    const-string v2, "k4_shoal_big_tiles"

    const-string v3, "k4_shoal_junctions"

    const-string v4, "k4_shoal_quick_tiles"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->EDITOR_SECURE_KEYS:Ljava/util/List;

    .line 237
    const-string v7, "qs_edit_mode_category_providedByApps"

    const-string v8, "qs_edit_mode_category_unknown"

    const-string v1, "qs_edit_mode_category_connectivity"

    const-string v2, "qs_edit_mode_category_utilities"

    const-string v3, "qs_edit_mode_category_display"

    const-string v4, "qs_edit_mode_category_privacy"

    const-string v5, "qs_edit_mode_category_accessibility"

    const-string v6, "qs_edit_mode_category_providedBySystemApps"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->CATEGORY_LABEL_RES:[Ljava/lang/String;

    .line 242
    const-string v7, "From apps you installed"

    const-string v8, "Unknown"

    const-string v1, "Connectivity"

    const-string v2, "Utilities"

    const-string v3, "Display"

    const-string v4, "Privacy"

    const-string v5, "Accessibility"

    const-string v6, "From system apps"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->CATEGORY_LABEL_EN:[Ljava/lang/String;

    .line 253
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->STOCK:Ljava/util/Map;

    .line 256
    const-string v12, "Wifi"

    const-string v13, "wifi"

    const-string v1, "AirplaneMode"

    const-string v2, "airplane"

    const-string v3, "Bluetooth"

    const-string v4, "bt"

    const-string v5, "cast"

    const-string v6, "saver"

    const-string v7, "Hotspot"

    const-string v8, "hotspot"

    const-string v9, "internet"

    const-string v10, "MobileData"

    const-string v11, "cell"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v0

    .line 258
    const-string v11, "wallet"

    const-string v12, "record_issue"

    const-string v1, "alarm"

    const-string v2, "battery"

    const-string v3, "demo"

    const-string v4, "controls"

    const-string v5, "modes_dnd"

    const-string v6, "Flashlight"

    const-string v7, "flashlight"

    const-string v8, "dnd"

    const-string v9, "notes"

    const-string v10, "qr_code_scanner"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v1

    .line 260
    const-string v10, "dark"

    const-string v11, "UiModeNight"

    const-string v2, "BlueLightFilter"

    const-string v3, "font_scaling"

    const-string v4, "night"

    const-string v5, "reduce_brightness"

    const-string v6, "rotation"

    const-string v7, "RotationLock"

    const-string v8, "ScreenPrivacy"

    const-string v9, "screenrecord"

    filled-new-array/range {v2 .. v11}, [Ljava/lang/String;

    move-result-object v2

    .line 262
    const-string v10, "work"

    const-string v11, "WorkMode"

    const-string v3, "CameraToggle"

    const-string v4, "cameratoggle"

    const-string v5, "Location"

    const-string v6, "location"

    const-string v7, "MicrophoneToggle"

    const-string v8, "mictoggle"

    const-string v9, "Sync"

    filled-new-array/range {v3 .. v11}, [Ljava/lang/String;

    move-result-object v3

    .line 264
    const-string v13, "onehanded"

    const-string v14, "ReduceBrightColors"

    const-string v4, "ColorAdjustment"

    const-string v5, "color_correction"

    const-string v6, "ColorCorrection"

    const-string v7, "ColorInversion"

    const-string v8, "inversion"

    const-string v9, "ColorLens"

    const-string v10, "HearingAidSupport"

    const-string v11, "hearing_devices"

    const-string v12, "HighContrastFont"

    filled-new-array/range {v4 .. v14}, [Ljava/lang/String;

    move-result-object v4

    .line 267
    const/4 v5, 0x0

    move v6, v5

    :goto_e3
    const/16 v7, 0xd

    if-ge v6, v7, :cond_f5

    aget-object v7, v0, v6

    sget-object v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->STOCK:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v7, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    goto :goto_e3

    .line 268
    :cond_f5
    move v0, v5

    :goto_f6
    const/16 v6, 0xc

    if-ge v0, v6, :cond_109

    aget-object v6, v1, v0

    sget-object v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->STOCK:Ljava/util/Map;

    const/4 v8, 0x1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_f6

    .line 269
    :cond_109
    move v0, v5

    :goto_10a
    const/16 v1, 0xa

    if-ge v0, v1, :cond_11d

    aget-object v1, v2, v0

    sget-object v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->STOCK:Ljava/util/Map;

    const/4 v7, 0x2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_10a

    .line 270
    :cond_11d
    move v0, v5

    :goto_11e
    const/16 v1, 0x9

    if-ge v0, v1, :cond_131

    aget-object v1, v3, v0

    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->STOCK:Ljava/util/Map;

    const/4 v6, 0x3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_11e

    .line 271
    :cond_131
    nop

    :goto_132
    const/16 v0, 0xb

    if-ge v5, v0, :cond_145

    aget-object v0, v4, v5

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->STOCK:Ljava/util/Map;

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    goto :goto_132

    .line 272
    :cond_145
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bigSpecs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 108
    if-nez p0, :cond_2a

    .line 109
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_b
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->DEFAULT_BIG:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 110
    :cond_29
    return-object v0

    .line 112
    :cond_2a
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 113
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->decode(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_37
    :goto_37
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_37

    .line 114
    :cond_4d
    return-object v0
.end method

.method static categoryFor(Ljava/lang/String;)I
    .registers 8

    .line 282
    const/4 v0, -0x1

    if-nez p0, :cond_4

    return v0

    .line 283
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    sparse-switch v1, :sswitch_data_4e

    :cond_10
    goto :goto_43

    :sswitch_11
    const-string v1, "android.service.quicksettings.CATEGORY_ACCESSIBILITY"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    move p0, v2

    goto :goto_44

    :sswitch_1b
    const-string v1, "android.service.quicksettings.CATEGORY_PRIVACY"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    move p0, v3

    goto :goto_44

    :sswitch_25
    const-string v1, "android.service.quicksettings.CATEGORY_UTILITIES"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    move p0, v5

    goto :goto_44

    :sswitch_2f
    const-string v1, "android.service.quicksettings.CATEGORY_CONNECTIVITY"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    move p0, v6

    goto :goto_44

    :sswitch_39
    const-string v1, "android.service.quicksettings.CATEGORY_DISPLAY"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    move p0, v4

    goto :goto_44

    :goto_43
    move p0, v0

    :goto_44
    packed-switch p0, :pswitch_data_64

    .line 289
    return v0

    .line 288
    :pswitch_48
    return v2

    .line 287
    :pswitch_49
    return v3

    .line 286
    :pswitch_4a
    return v4

    .line 285
    :pswitch_4b
    return v5

    .line 284
    :pswitch_4c
    return v6

    nop

    :sswitch_data_4e
    .sparse-switch
        -0x67ee5dc9 -> :sswitch_39
        -0x508676be -> :sswitch_2f
        0x1176b33f -> :sswitch_25
        0x21adacfd -> :sswitch_1b
        0x51399303 -> :sswitch_11
    .end sparse-switch

    :pswitch_data_64
    .packed-switch 0x0
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
    .end packed-switch
.end method

.method static decode(Ljava/lang/String;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 83
    if-eqz p0, :cond_33

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_33

    .line 84
    :cond_e
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 85
    const-string v2, ","

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    :goto_1b
    if-ge v3, v2, :cond_2f

    aget-object v4, p0, v3

    .line 86
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 87
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2c

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 85
    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 89
    :cond_2f
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 90
    return-object v0

    .line 83
    :cond_33
    :goto_33
    return-object v0
.end method

.method static decodeJunctions(Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 179
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 180
    if-eqz p0, :cond_51

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_51

    .line 181
    :cond_e
    const-string v1, ","

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v1, :cond_34

    aget-object v3, p0, v2

    .line 182
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 183
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2d

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    :cond_2d
    const/4 v3, 0x0

    :cond_2e
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 181
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 185
    :cond_34
    :goto_34
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_50

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_50

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_34

    .line 186
    :cond_50
    return-object v0

    .line 180
    :cond_51
    :goto_51
    return-object v0
.end method

.method static dropFrom(Ljava/lang/String;Ljava/util/Collection;Z)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;Z)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 148
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 149
    :cond_4
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->decode(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 150
    invoke-interface {p0, p1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 151
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->encode(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    .line 152
    if-nez p0, :cond_16

    if-eqz p2, :cond_15

    const-string v0, ""

    :cond_15
    return-object v0

    .line 153
    :cond_16
    return-object p0
.end method

.method static encode(Ljava/util/List;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 95
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 96
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9
    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 97
    :cond_29
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_31

    const/4 p0, 0x0

    return-object p0

    .line 98
    :cond_31
    const-string p0, ","

    invoke-static {p0, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static encodeBig(Ljava/util/List;)Ljava/lang/String;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 165
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->encode(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    .line 166
    if-nez p0, :cond_8

    const-string p0, ""

    :cond_8
    return-object p0
.end method

.method static encodeJunctions(Ljava/util/List;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 194
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 195
    :goto_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_21

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_21

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_5

    .line 196
    :cond_21
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_29

    const/4 p0, 0x0

    return-object p0

    .line 197
    :cond_29
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 198
    const/4 v1, 0x0

    :goto_2f
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_51

    .line 199
    if-lez v1, :cond_3c

    const/16 v2, 0x2c

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 200
    :cond_3c
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_45

    const-string v2, "-"

    goto :goto_4b

    :cond_45
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    :goto_4b
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    .line 202
    :cond_51
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static expandedSpecs(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 71
    invoke-static {p1, p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->quickOnly(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 72
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 73
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_d
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 74
    :cond_23
    return-object p2
.end method

.method static freeJunctions(Ljava/lang/String;Ljava/util/Collection;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 219
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 220
    :cond_4
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 221
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->decodeJunctions(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_26

    invoke-interface {p1, v2}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    move-object v2, v0

    :cond_26
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    .line 222
    :cond_2a
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->encodeJunctions(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static groupAndSort(Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$Categorized;",
            ">(",
            "Ljava/util/List<",
            "TT;>;)",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "TT;>;>;"
        }
    .end annotation

    .line 305
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 306
    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_15

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 307
    :cond_15
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_19
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$Categorized;

    .line 308
    invoke-interface {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$Categorized;->category()I

    move-result v3

    .line 309
    if-ltz v3, :cond_2e

    if-ge v3, v1, :cond_2e

    goto :goto_2f

    :cond_2e
    const/4 v3, 0x7

    :goto_2f
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 310
    goto :goto_19

    .line 311
    :cond_39
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_52

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    goto :goto_3d

    .line 312
    :cond_52
    return-object v0
.end method

.method static junctionSlots(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 210
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 211
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 212
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->decodeJunctions(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_12
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_27

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    goto :goto_28

    :cond_27
    const/4 v1, 0x0

    :goto_28
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 213
    :cond_2c
    :goto_2c
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_48

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_48

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_2c

    .line 214
    :cond_48
    return-object p1
.end method

.method static synthetic lambda$groupAndSort$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$Categorized;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$Categorized;)I
    .registers 2

    .line 311
    invoke-interface {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$Categorized;->name()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$Categorized;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static pickedQuick(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 136
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 137
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 138
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->decode(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_12
    :goto_12
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 139
    :cond_28
    return-object v0
.end method

.method static quickOnly(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 63
    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->pickedQuick(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 64
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 65
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->decode(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_11
    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    .line 66
    :cond_2d
    return-object p2
.end method

.method static quickSpecs(Ljava/lang/String;Ljava/util/List;I)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 124
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->pickedQuick(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    .line 125
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    return-object p0

    .line 126
    :cond_b
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 127
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 128
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v1, p2, :cond_27

    goto :goto_31

    .line 129
    :cond_27
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_30

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 130
    :cond_30
    goto :goto_14

    .line 131
    :cond_31
    :goto_31
    return-object p0
.end method

.method static removed(Ljava/util/List;Ljava/util/List;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 158
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0, p0}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 159
    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->removeAll(Ljava/util/Collection;)Z

    .line 160
    return-object v0
.end method

.method static stockCategory(Ljava/lang/String;)I
    .registers 2

    .line 276
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->STOCK:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    .line 277
    if-eqz p0, :cond_f

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_10

    :cond_f
    const/4 p0, 0x7

    :goto_10
    return p0
.end method
