# K4_UN1CA Settings controller for the IchthysOS quick panel (generated from src/ by build.sh, do not edit).

.class public Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "ShoalQsOptionController.java"


# static fields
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

    .line 38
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

    .line 57
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 58
    invoke-static {p2}, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->rowOf(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    .line 59
    return-void
.end method

.method static checked([Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 90
    if-eqz p1, :cond_3

    goto :goto_6

    :cond_3
    const/4 p1, 0x3

    aget-object p1, p0, p1

    .line 92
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

    .line 93
    :cond_18
    const-string p0, "0"

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method private read()Ljava/lang/String;
    .registers 6

    .line 76
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 77
    const/4 v3, 0x2

    if-ne v1, v3, :cond_20

    .line 78
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v1, v1, v3

    invoke-static {v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 79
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

    .line 81
    :cond_20
    iget-object v4, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 82
    if-ne v1, v2, :cond_31

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v1, v1, v3

    invoke-static {v4, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_39

    .line 83
    :cond_31
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v1, v1, v3

    invoke-static {v4, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_39
    .catchall {:try_start_1 .. :try_end_39} :catchall_3a

    .line 82
    :goto_39
    return-object v0

    .line 84
    :catchall_3a
    move-exception v1

    .line 85
    return-object v0
.end method

.method static rowOf(Ljava/lang/String;)[Ljava/lang/String;
    .registers 7

    .line 62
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

    .line 63
    :cond_15
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .registers 3

    .line 68
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x3

    return v0

    .line 70
    :cond_6
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1c

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1c

    const/4 v0, 0x4

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    return v0
.end method

.method public isChecked()Z
    .registers 3

    .line 98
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

    .line 103
    const-string v0, "ShoalQsOption"

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_8

    return v2

    .line 104
    :cond_8
    if-eqz p1, :cond_10

    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    const/4 v1, 0x4

    aget-object p1, p1, v1

    goto :goto_15

    :cond_10
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    const/4 v1, 0x5

    aget-object p1, p1, v1

    .line 106
    :goto_15
    const/4 v1, 0x2

    :try_start_16
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 107
    if-eq v3, v4, :cond_6a

    if-nez v3, :cond_24

    goto :goto_6a

    .line 115
    :cond_24
    if-eq v3, v1, :cond_27

    return v2

    .line 116
    :cond_27
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_30

    return v2

    .line 117
    :cond_30
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-static {v3, p1}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-static {v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_43
    .catchall {:try_start_16 .. :try_end_43} :catchall_91

    if-nez p1, :cond_46

    return v2

    .line 123
    :cond_46
    nop

    .line 127
    :try_start_47
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v1, "k4_qs_style_restart"

    .line 128
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    .line 127
    invoke-static {p1, v1, v2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_62

    .line 129
    const-string p1, "SystemUI restart signal rejected"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_62
    .catchall {:try_start_47 .. :try_end_62} :catchall_63

    .line 133
    :cond_62
    goto :goto_69

    .line 131
    :catchall_63
    move-exception p1

    .line 132
    const-string v1, "could not signal SystemUI"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 134
    :goto_69
    return v4

    .line 108
    :cond_6a
    :goto_6a
    :try_start_6a
    iget-object v5, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    .line 109
    if-ne v3, v4, :cond_7b

    .line 110
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-static {v5, v3, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    goto :goto_83

    .line 111
    :cond_7b
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->row:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-static {v5, v3, p1}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    .line 113
    :goto_83
    if-eqz v3, :cond_90

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/ShoalQsOptionController;->read()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_8d
    .catchall {:try_start_6a .. :try_end_8d} :catchall_91

    if-eqz p1, :cond_90

    move v2, v4

    :cond_90
    return v2

    .line 120
    :catchall_91
    move-exception p1

    .line 121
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

    .line 122
    return v2
.end method
