# K4_UN1CA Settings controller for the IchthysOS quick panel (generated from src/ by build.sh, do not edit).

.class public Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "ShoalQsOptionController.java"


# static fields
.field private static final FLOOR_ROW:Ljava/lang/String; = "sec_ext_shoal_floor"

.field static final PROP:I = 0x2

.field static final ROWS:[[Ljava/lang/String;

.field static final SECURE:I = 0x1

.field static final SYSTEM:I = 0x0

.field private static final TAG:Ljava/lang/String; = "ShoalQsOption"


# instance fields
.field private final row:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 19

    .line 39
    const-string v4, "1"

    const-string v5, "0"

    const-string v0, "sec_ext_shoal_accent"

    const-string v1, "1"

    const-string v2, "k4_shoal_accent"

    const-string v3, "1"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v6

    const-string v4, "1"

    const-string v5, "0"

    const-string v0, "sec_ext_shoal_tile_haptic"

    const-string v1, "0"

    const-string v2, "qs_tile_haptic"

    const-string v3, "1"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v7

    const-string v4, "1"

    const-string v5, "0"

    const-string v0, "sec_ext_shoal_slider_haptic"

    const-string v1, "0"

    const-string v2, "qs_brightness_slider_haptic"

    const-string v3, "1"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v8

    const-string v4, "1"

    const-string v5, "0"

    const-string v0, "sec_ext_shoal_slider"

    const-string v1, "1"

    const-string v2, "qs_show_brightness_slider"

    const-string v3, "1"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v9

    const-string v4, "1"

    const-string v5, "0"

    const-string v0, "sec_ext_shoal_slider_bottom"

    const-string v1, "1"

    const-string v2, "qs_brightness_slider_position"

    const-string v3, "0"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v10

    const-string v4, "1"

    const-string v5, "0"

    const-string v0, "sec_ext_shoal_auto_pills"

    const-string v1, "1"

    const-string v2, "qs_show_auto_brightness"

    const-string v3, "1"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v11

    const-string v4, "1"

    const-string v5, "0"

    const-string v0, "sec_ext_shoal_floor"

    const-string v1, "0"

    const-string v2, "auto_brightness_min_floor_enabled"

    const-string v3, "0"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v12

    const-string v4, "1"

    const-string v5, "0"

    const-string v0, "sec_ext_shoal_weather"

    const-string v1, "1"

    const-string v2, "ichthys_qs_header_weather"

    const-string v3, "1"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v13

    const-string v4, "1"

    const-string v5, "0"

    const-string v0, "sec_ext_shoal_dock_reserve"

    const-string v1, "1"

    const-string v2, "ichthys_qs_media_dock_reserve"

    const-string v3, "0"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v14

    const-string v4, "1"

    const-string v5, "0"

    const-string v0, "sec_ext_shoal_dock_custom"

    const-string v1, "1"

    const-string v2, "ichthys_qs_media_dock_custom_action"

    const-string v3, "0"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v15

    const-string v4, "1"

    const-string v5, "0"

    const-string v0, "sec_ext_shoal_show_edit"

    const-string v1, "0"

    const-string v2, "qs_footer_show_edit"

    const-string v3, "1"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v16

    const-string v4, "1"

    const-string v5, "0"

    const-string v0, "sec_ext_shoal_notes"

    const-string v1, "0"

    const-string v2, "qs_notes_page"

    const-string v3, "1"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v17

    const-string v4, "1"

    const-string v5, "0"

    const-string v0, "sec_ext_shoal_clock"

    const-string v1, "2"

    const-string v2, "persist.sys.qs_panel_clock"

    const-string v3, "0"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v18

    filled-new-array/range {v6 .. v18}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->ROWS:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 59
    invoke-static {p2}, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->rowOf(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    .line 60
    return-void
.end method

.method static checked([Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 107
    if-eqz p1, :cond_3

    goto :goto_6

    :cond_3
    const/4 p1, 0x3

    aget-object p1, p0, p1

    .line 109
    :goto_6
    const/4 v0, 0x1

    aget-object v1, p0, v0

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_18

    const/4 v0, 0x4

    aget-object p0, p0, v0

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 110
    :cond_18
    const-string p0, "0"

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method private floorUsable()Z
    .registers 5

    .line 80
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 81
    const-string v2, "shoal"

    const-string v3, "persist.sys.qs_panel_style"

    invoke-static {v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37

    const-string v2, "1"

    const-string v3, "k4_shoal_forced_off"

    .line 82
    invoke-static {v1, v3}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_24

    goto :goto_37

    .line 83
    :cond_24
    const-string v2, "auto_brightness_min_floor"

    invoke-static {v1, v2}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 84
    if-eqz v1, :cond_36

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_38

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_36

    const/4 v0, 0x1

    :cond_36
    return v0

    .line 82
    :cond_37
    :goto_37
    return v0

    .line 85
    :catchall_38
    move-exception v1

    .line 86
    return v0
.end method

.method private read()Ljava/lang/String;
    .registers 6

    .line 93
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 94
    const/4 v3, 0x2

    if-ne v1, v3, :cond_20

    .line 95
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v1, v1, v3

    invoke-static {v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 96
    if-eqz v1, :cond_1f

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1e

    goto :goto_1f

    :cond_1e
    move-object v0, v1

    :cond_1f
    :goto_1f
    return-object v0

    .line 98
    :cond_20
    iget-object v4, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 99
    if-ne v1, v2, :cond_31

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v1, v1, v3

    invoke-static {v4, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_39

    .line 100
    :cond_31
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v1, v1, v3

    invoke-static {v4, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_39
    .catchall {:try_start_1 .. :try_end_39} :catchall_3a

    .line 99
    :goto_39
    return-object v0

    .line 101
    :catchall_3a
    move-exception v1

    .line 102
    return-object v0
.end method

.method static rowOf(Ljava/lang/String;)[Ljava/lang/String;
    .registers 7

    .line 63
    sget-object v0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->ROWS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_15

    aget-object v4, v0, v3

    aget-object v5, v4, v2

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    return-object v4

    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 64
    :cond_15
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .registers 5

    .line 69
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x3

    return v0

    .line 70
    :cond_6
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const-string v2, "sec_ext_shoal_floor"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_1b

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->floorUsable()Z

    move-result v0

    if-nez v0, :cond_1b

    return v2

    .line 72
    :cond_1b
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    const/4 v3, 0x1

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v2, :cond_2f

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2f

    const/4 v1, 0x4

    :cond_2f
    return v1
.end method

.method public isChecked()Z
    .registers 3

    .line 115
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->read()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->checked([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method public setChecked(Z)Z
    .registers 8

    .line 120
    const-string v0, "ShoalQsOption"

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_8

    return v2

    .line 122
    :cond_8
    if-eqz p1, :cond_1d

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v1, v1, v2

    const-string v3, "sec_ext_shoal_floor"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->floorUsable()Z

    move-result v1

    if-nez v1, :cond_1d

    return v2

    .line 123
    :cond_1d
    if-eqz p1, :cond_25

    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    const/4 v1, 0x4

    aget-object p1, p1, v1

    goto :goto_2a

    :cond_25
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    const/4 v1, 0x5

    aget-object p1, p1, v1

    .line 125
    :goto_2a
    const/4 v1, 0x2

    :try_start_2b
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 126
    if-eq v3, v4, :cond_7f

    if-nez v3, :cond_39

    goto :goto_7f

    .line 134
    :cond_39
    if-eq v3, v1, :cond_3c

    return v2

    .line 135
    :cond_3c
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_45

    return v2

    .line 136
    :cond_45
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-static {v3, p1}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-static {v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_58
    .catchall {:try_start_2b .. :try_end_58} :catchall_a6

    if-nez p1, :cond_5b

    return v2

    .line 142
    :cond_5b
    nop

    .line 146
    :try_start_5c
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v1, "k4_qs_style_restart"

    .line 147
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    .line 146
    invoke-static {p1, v1, v2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_77

    .line 148
    const-string p1, "SystemUI restart signal rejected"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_77
    .catchall {:try_start_5c .. :try_end_77} :catchall_78

    .line 152
    :cond_77
    goto :goto_7e

    .line 150
    :catchall_78
    move-exception p1

    .line 151
    const-string v1, "could not signal SystemUI"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 153
    :goto_7e
    return v4

    .line 127
    :cond_7f
    :goto_7f
    :try_start_7f
    iget-object v5, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    .line 128
    if-ne v3, v4, :cond_90

    .line 129
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-static {v5, v3, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    goto :goto_98

    .line 130
    :cond_90
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-static {v5, v3, p1}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    .line 132
    :goto_98
    if-eqz v3, :cond_a5

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->read()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_a2
    .catchall {:try_start_7f .. :try_end_a2} :catchall_a6

    if-eqz p1, :cond_a5

    move v2, v4

    :cond_a5
    return v2

    .line 139
    :catchall_a6
    move-exception p1

    .line 140
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v1, v3, v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "could not write "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 141
    return v2
.end method
