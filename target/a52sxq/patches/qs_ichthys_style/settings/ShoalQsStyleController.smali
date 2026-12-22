# K4_UN1CA Settings controller for the IchthysOS quick panel (generated from src/ by build.sh, do not edit).

.class public Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "ShoalQsStyleController.java"


# static fields
.field private static final FORCED_OFF:Ljava/lang/String; = "k4_shoal_forced_off"

.field static final OFF:Ljava/lang/String; = "off"

.field static final ON:Ljava/lang/String; = "shoal"

.field private static final PREV_SPLIT:Ljava/lang/String; = "k4_shoal_prev_split"

.field static final PROP:Ljava/lang/String; = "persist.sys.qs_panel_style"

.field private static final SEEDED:Ljava/lang/String; = "k4_shoal_seeded"

.field private static final SPLIT:Ljava/lang/String; = "split_quick_panel"

.field private static final TAG:Ljava/lang/String; = "ShoalQsStyle"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 45
    return-void
.end method

.method private canChangeStyle()Z
    .registers 3

    .line 50
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->mContext:Landroid/content/Context;

    const-class v1, Landroid/os/UserManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 51
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/os/UserManager;->isSystemUser()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method private static clearBackup(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 174
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x2

    if-ge v0, v1, :cond_34

    .line 175
    const-string v1, "split_quick_panel"

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    const-string v1, "k4_shoal_prev_split"

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d

    goto :goto_33

    .line 177
    :cond_1d
    const/4 v2, 0x0

    :try_start_1e
    invoke-static {p0, v1, v2}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_28} :catch_2c

    if-nez v1, :cond_2b

    return-void

    .line 180
    :cond_2b
    goto :goto_2f

    .line 178
    :catch_2c
    move-exception v1

    .line 179
    if-nez v0, :cond_32

    .line 174
    :goto_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 179
    :cond_32
    throw v1

    .line 175
    :cond_33
    :goto_33
    return-void

    .line 182
    :cond_34
    const-string p0, "ShoalQsStyle"

    const-string p1, "Shade backup cleanup pending"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    return-void
.end method

.method private commitStyle(Landroid/content/ContentResolver;)Z
    .registers 7

    .line 151
    const-string v0, "persist.sys.qs_panel_style"

    const-string v1, "shoal"

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_13

    return v1

    .line 153
    :cond_13
    const-string v0, "k4_shoal_forced_off"

    invoke-static {p1, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "1"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x1

    if-nez v2, :cond_23

    return v4

    .line 154
    :cond_23
    const/4 v2, 0x0

    invoke-static {p1, v0, v2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 155
    invoke-static {p1, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_36

    move v1, v4

    goto :goto_37

    :cond_36
    nop

    .line 154
    :goto_37
    return v1
.end method

.method private enableShade()Z
    .registers 14

    .line 122
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 123
    const-string v0, "persist.sys.qs_panel_style"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 124
    const-string v0, "split_quick_panel"

    invoke-static {v2, v0}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 125
    const-string v1, "k4_shoal_prev_split"

    invoke-static {v2, v1}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 127
    if-nez v4, :cond_1d

    const-string v6, "default"

    goto :goto_1e

    :cond_1d
    move-object v6, v4

    .line 128
    :goto_1e
    const-string v7, "0"

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v5, :cond_35

    const-string v10, "1"

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_33

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_33

    goto :goto_35

    :cond_33
    move v5, v9

    goto :goto_36

    :cond_35
    :goto_35
    move v5, v8

    .line 129
    :goto_36
    nop

    .line 130
    nop

    .line 132
    const/4 v10, 0x0

    if-eqz v5, :cond_5e

    move-object v11, v6

    const/4 v6, 0x0

    :try_start_3d
    invoke-static {v2, v1, v11}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v12
    :try_end_41
    .catchall {:try_start_3d .. :try_end_41} :catchall_5b

    if-eqz v12, :cond_50

    .line 133
    :try_start_43
    invoke-static {v2, v1}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_4b
    .catchall {:try_start_43 .. :try_end_4b} :catchall_9a

    if-nez v1, :cond_4e

    goto :goto_50

    :cond_4e
    move-object v1, p0

    goto :goto_60

    :cond_50
    :goto_50
    nop

    .line 139
    if-eqz v5, :cond_55

    move-object v5, v11

    goto :goto_56

    :cond_55
    move-object v5, v10

    :goto_56
    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->rollbackShade(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 133
    return v9

    .line 139
    :catchall_5b
    move-exception v0

    move-object v1, p0

    goto :goto_9b

    .line 132
    :cond_5e
    move-object v1, p0

    move-object v11, v6

    .line 135
    :goto_60
    nop

    .line 136
    const/4 v6, 0x1

    :try_start_62
    invoke-static {v2, v0, v9}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v12

    if-eqz v12, :cond_91

    invoke-static {v2, v0}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_73

    goto :goto_91

    .line 137
    :cond_73
    invoke-direct {p0, v2}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->commitStyle(Landroid/content/ContentResolver;)Z

    move-result v0
    :try_end_77
    .catchall {:try_start_62 .. :try_end_77} :catchall_9a

    .line 139
    if-nez v0, :cond_81

    if-eqz v5, :cond_7d

    move-object v5, v11

    goto :goto_7e

    :cond_7d
    move-object v5, v10

    :goto_7e
    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->rollbackShade(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 141
    :cond_81
    if-nez v0, :cond_84

    return v9

    .line 143
    :cond_84
    :try_start_84
    invoke-direct {p0, v2}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->seedTiles(Landroid/content/ContentResolver;)V
    :try_end_87
    .catchall {:try_start_84 .. :try_end_87} :catchall_88

    .line 146
    goto :goto_90

    .line 144
    :catchall_88
    move-exception v0

    .line 145
    const-string v1, "ShoalQsStyle"

    const-string v2, "could not seed tiles"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 147
    :goto_90
    return v8

    .line 139
    :cond_91
    :goto_91
    if-eqz v5, :cond_95

    move-object v5, v11

    goto :goto_96

    :cond_95
    move-object v5, v10

    :goto_96
    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->rollbackShade(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 136
    return v9

    .line 139
    :catchall_9a
    move-exception v0

    :goto_9b
    if-eqz v5, :cond_9f

    move-object v5, v11

    goto :goto_a0

    :cond_9f
    move-object v5, v10

    :goto_a0
    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->rollbackShade(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 140
    throw v0
.end method

.method private forcedOff()Z
    .registers 4

    .line 69
    :try_start_0
    const-string v0, "1"

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "k4_shoal_forced_off"

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return v0

    .line 70
    :catchall_13
    move-exception v0

    .line 71
    const/4 v0, 0x0

    return v0
.end method

.method static isOn(Ljava/lang/String;)Z
    .registers 2

    .line 40
    const-string v0, "shoal"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 188
    invoke-static {p1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v0, "value"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 189
    if-eqz p0, :cond_35

    .line 190
    :try_start_14
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v0
    :try_end_18
    .catchall {:try_start_14 .. :try_end_18} :catchall_4e

    .line 191
    if-nez v0, :cond_21

    .line 195
    if-eqz p0, :cond_1f

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 191
    :cond_1f
    const/4 p0, 0x0

    return-object p0

    .line 192
    :cond_21
    const/4 v1, 0x1

    if-ne v0, v1, :cond_35

    :try_start_24
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_35

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_2f
    .catchall {:try_start_24 .. :try_end_2f} :catchall_4e

    .line 195
    if-eqz p0, :cond_34

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 192
    :cond_34
    return-object p1

    .line 194
    :cond_35
    :try_start_35
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not read "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4e
    .catchall {:try_start_35 .. :try_end_4e} :catchall_4e

    .line 188
    :catchall_4e
    move-exception v0

    move-object p1, v0

    if-eqz p0, :cond_5b

    :try_start_52
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_56

    goto :goto_5b

    :catchall_56
    move-exception v0

    move-object p0, v0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5b
    :goto_5b
    throw p1
.end method

.method private restoreShade()V
    .registers 6

    .line 260
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 261
    const-string v1, "k4_shoal_prev_split"

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 262
    if-nez v1, :cond_f

    return-void

    .line 263
    :cond_f
    const-string v2, "split_quick_panel"

    invoke-static {v0, v2}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 265
    const-string v4, "0"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2a

    const-string v4, "default"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    const-string v4, "1"

    goto :goto_2b

    :cond_28
    move-object v4, v1

    goto :goto_2b

    :cond_2a
    move-object v4, v3

    .line 266
    :goto_2b
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_38

    invoke-static {v0, v2, v4}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_38

    return-void

    .line 267
    :cond_38
    invoke-static {v0, v1, v4}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->clearBackup(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    return-void
.end method

.method private rollbackShade(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 12

    .line 160
    const-string v0, "Could not roll back shade mode"

    const-string v1, "ShoalQsStyle"

    const-string v2, "persist.sys.qs_panel_style"

    const-string v3, "split_quick_panel"

    const-string v4, "0"

    :try_start_a
    invoke-static {v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_17

    invoke-static {v2, p2}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_17
    .catchall {:try_start_a .. :try_end_17} :catchall_38

    .line 163
    :cond_17
    if-eqz p5, :cond_32

    invoke-virtual {v4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_32

    invoke-static {p1, v3}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_32

    .line 164
    invoke-static {p1, v3, p3}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_32

    .line 165
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    :cond_32
    if-eqz p4, :cond_37

    invoke-static {p1, p4, p3}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->clearBackup(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    :cond_37
    return-void

    .line 163
    :catchall_38
    move-exception p2

    if-eqz p5, :cond_54

    invoke-virtual {v4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_54

    invoke-static {p1, v3}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {v4, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_54

    .line 164
    invoke-static {p1, v3, p3}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p5

    if-nez p5, :cond_54

    .line 165
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    :cond_54
    if-eqz p4, :cond_59

    invoke-static {p1, p4, p3}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->clearBackup(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    :cond_59
    throw p2
.end method

.method private seedTiles(Landroid/content/ContentResolver;)V
    .registers 12

    .line 199
    const-string v0, "k4_shoal_seeded"

    invoke-static {p1, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_b2

    invoke-static {p1, v0}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_10

    goto/16 :goto_b2

    .line 200
    :cond_10
    const-string v1, "k4_shoal_big_tiles"

    const-string v2, "k4_shoal_junctions"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 201
    const-string v2, "Wifi,Bluetooth,MobileData,Flashlight"

    const-string v3, "RotationLock"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 202
    nop

    .line 203
    const/4 v3, 0x0

    aget-object v4, v1, v3

    invoke-static {p1, v4}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    aget-object v6, v1, v5

    invoke-static {p1, v6}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v4

    .line 206
    const-string v6, "k4_shoal_seed_pending"

    invoke-static {p1, v6}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "1"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 207
    aget-object v9, v4, v3

    if-nez v9, :cond_63

    aget-object v9, v4, v5

    if-nez v9, :cond_63

    if-nez v7, :cond_63

    .line 208
    invoke-static {p1, v6, v8}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5b

    invoke-static {p1, v6}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5b

    .line 210
    move v7, v5

    goto :goto_63

    .line 209
    :cond_5b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Could not start tile setup"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 212
    :cond_63
    :goto_63
    if-eqz v7, :cond_9a

    .line 213
    aget-object v7, v4, v3

    if-eqz v7, :cond_73

    aget-object v7, v2, v3

    aget-object v3, v4, v3

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_84

    :cond_73
    aget-object v3, v4, v5

    if-eqz v3, :cond_81

    aget-object v3, v2, v5

    aget-object v5, v4, v5

    .line 214
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_84

    .line 215
    :cond_81
    invoke-static {p1, v1, v2, v4, v6}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->writeDefaults(Landroid/content/ContentResolver;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    :cond_84
    const/4 v1, 0x0

    invoke-static {p1, v6, v1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_92

    invoke-static {p1, v6}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_92

    goto :goto_9a

    .line 217
    :cond_92
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Could not finish tile setup"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 220
    :cond_9a
    :goto_9a
    invoke-static {p1, v0, v8}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_aa

    invoke-static {p1, v0}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b1

    .line 221
    :cond_aa
    const-string p1, "ShoalQsStyle"

    const-string v0, "Could not mark tiles initialized"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    :cond_b1
    return-void

    .line 199
    :cond_b2
    :goto_b2
    return-void
.end method

.method static valueFor(Z)Ljava/lang/String;
    .registers 1

    .line 35
    if-eqz p0, :cond_5

    const-string p0, "shoal"

    goto :goto_7

    :cond_5
    const-string p0, "off"

    :goto_7
    return-object p0
.end method

.method private static writeDefaults(Landroid/content/ContentResolver;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .registers 15

    .line 226
    const-string v0, "Could not undo seed for "

    const-string v1, "Could not clear pending tile setup"

    .line 228
    const/4 v2, 0x0

    const/4 v3, -0x1

    move v4, v2

    :goto_7
    :try_start_7
    array-length v5, p1

    if-ge v4, v5, :cond_59

    .line 229
    aget-object v5, p3, v4

    if-eqz v5, :cond_f

    goto :goto_31

    .line 230
    :cond_f
    aget-object v5, p1, v4

    invoke-static {p0, v5}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_15} :catch_5b

    if-nez v5, :cond_51

    .line 231
    nop

    .line 232
    :try_start_18
    aget-object v3, p1, v4

    aget-object v5, p2, v4

    invoke-static {p0, v3, v5}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_34

    aget-object v3, p2, v4

    aget-object v5, p1, v4

    invoke-static {p0, v5}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_34

    move v3, v4

    .line 228
    :goto_31
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 233
    :cond_34
    new-instance v3, Ljava/lang/IllegalStateException;

    aget-object v5, p1, v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Could not seed "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_4f
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_4f} :catch_4f

    .line 235
    :catch_4f
    move-exception v3

    goto :goto_5f

    .line 230
    :cond_51
    :try_start_51
    new-instance v4, Ljava/lang/IllegalStateException;

    const-string v5, "Layout changed during setup"

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_59
    .catch Ljava/lang/RuntimeException; {:try_start_51 .. :try_end_59} :catch_5b

    .line 256
    :cond_59
    nop

    .line 257
    return-void

    .line 235
    :catch_5b
    move-exception v4

    move-object v9, v4

    move v4, v3

    move-object v3, v9

    .line 237
    :goto_5f
    nop

    :goto_60
    const/4 v5, 0x0

    const-string v6, "ShoalQsStyle"

    if-ltz v4, :cond_ba

    .line 238
    aget-object v7, p3, v4

    if-eqz v7, :cond_6a

    goto :goto_b7

    .line 240
    :cond_6a
    :try_start_6a
    aget-object v7, p2, v4

    aget-object v8, p1, v4

    invoke-static {p0, v8}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_79

    goto :goto_b7

    .line 241
    :cond_79
    aget-object v7, p1, v4

    invoke-static {p0, v7, v5}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_89

    aget-object v5, p1, v4

    invoke-static {p0, v5}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_9f

    .line 242
    :cond_89
    aget-object v5, p1, v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9f
    .catch Ljava/lang/RuntimeException; {:try_start_6a .. :try_end_9f} :catch_a0

    .line 245
    :cond_9f
    goto :goto_b7

    .line 243
    :catch_a0
    move-exception v5

    .line 244
    aget-object v7, p1, v4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 237
    :goto_b7
    add-int/lit8 v4, v4, -0x1

    goto :goto_60

    .line 249
    :cond_ba
    :try_start_ba
    aget-object p2, p1, v2

    invoke-static {p0, p2}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_da

    const/4 p2, 0x1

    aget-object p1, p1, p2

    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_da

    .line 250
    invoke-static {p0, p4, v5}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_d7

    invoke-static {p0, p4}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->readSecure(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_da

    .line 251
    :cond_d7
    invoke-static {v6, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_da
    .catch Ljava/lang/RuntimeException; {:try_start_ba .. :try_end_da} :catch_db

    .line 254
    :cond_da
    goto :goto_df

    .line 252
    :catch_db
    move-exception p0

    .line 253
    invoke-static {v6, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 255
    :goto_df
    throw v3
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .registers 2

    .line 56
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->canChangeStyle()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_9

    :cond_8
    const/4 v0, 0x4

    :goto_9
    return v0
.end method

.method public isChecked()Z
    .registers 2

    .line 61
    const-string v0, "persist.sys.qs_panel_style"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->isOn(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->forcedOff()Z

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method public setChecked(Z)Z
    .registers 7

    .line 77
    const-string v0, "off"

    const-string v1, "persist.sys.qs_panel_style"

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->canChangeStyle()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_c

    return v3

    .line 79
    :cond_c
    const-string v2, "ShoalQsStyle"

    if-eqz p1, :cond_19

    .line 80
    :try_start_10
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->enableShade()Z

    move-result v0

    if-nez v0, :cond_27

    return v3

    .line 86
    :catch_17
    move-exception p1

    goto :goto_6a

    .line 83
    :cond_19
    invoke-static {v1, v0}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    invoke-static {v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_24} :catch_17

    if-nez v0, :cond_27

    return v3

    .line 89
    :cond_27
    nop

    .line 90
    if-nez p1, :cond_46

    .line 92
    :try_start_2a
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->restoreShade()V

    .line 93
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->forcedOff()Z

    move-result p1

    if-eqz p1, :cond_3f

    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "k4_shoal_forced_off"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_3f
    .catch Ljava/lang/RuntimeException; {:try_start_2a .. :try_end_3f} :catch_40

    .line 97
    :cond_3f
    goto :goto_46

    .line 94
    :catch_40
    move-exception p1

    .line 96
    const-string v0, "could not finish restoring the shade"

    invoke-static {v2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 101
    :cond_46
    :goto_46
    :try_start_46
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "k4_qs_style_restart"

    .line 102
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    .line 101
    invoke-static {p1, v0, v1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_61

    .line 104
    const-string p1, "SystemUI restart signal unconfirmed"

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_61
    .catchall {:try_start_46 .. :try_end_61} :catchall_62

    .line 108
    :cond_61
    goto :goto_68

    .line 106
    :catchall_62
    move-exception p1

    .line 107
    const-string v0, "could not signal SystemUI; the panel switches on the next restart"

    invoke-static {v2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 109
    :goto_68
    const/4 p1, 0x1

    return p1

    .line 87
    :goto_6a
    const-string v0, "could not change the panel"

    invoke-static {v2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 88
    return v3
.end method
