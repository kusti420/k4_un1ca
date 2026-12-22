.class final Lcom/android/providers/settings/K4EyeComfort;
.super Ljava/lang/Object;
.source "K4EyeComfort.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static restoreOwnerLocked(Lcom/android/providers/settings/SettingsState;J)V
    .registers 11

    .line 16
    invoke-static {p1, p2}, Lcom/android/providers/settings/SettingsState;->isSystemSettingsKey(J)Z

    move-result v0

    if-eqz v0, :cond_71

    invoke-static {p1, p2}, Lcom/android/providers/settings/SettingsState;->getDeviceIdFromKey(J)I

    move-result p1

    if-eqz p1, :cond_d

    goto :goto_71

    .line 17
    :cond_d
    nop

    .line 18
    const-string p1, "blue_light_filter_adaptive_mode"

    invoke-static {p0, p1}, Lcom/android/providers/settings/K4EyeComfort;->value(Lcom/android/providers/settings/SettingsState;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "0"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_70

    .line 19
    const-string v1, "blue_light_filter_scheduled"

    invoke-static {p0, v1}, Lcom/android/providers/settings/K4EyeComfort;->value(Lcom/android/providers/settings/SettingsState;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    goto :goto_70

    .line 20
    :cond_29
    const-string p1, "blue_light_filter"

    invoke-static {p0, p1}, Lcom/android/providers/settings/K4EyeComfort;->value(Lcom/android/providers/settings/SettingsState;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 21
    const-string v0, "blue_light_filter_type"

    invoke-static {p0, v0}, Lcom/android/providers/settings/K4EyeComfort;->value(Lcom/android/providers/settings/SettingsState;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 22
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "1"

    if-nez v2, :cond_44

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_44

    return-void

    .line 23
    :cond_44
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_59

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_59

    const-string p1, "2"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_59

    return-void

    .line 28
    :cond_59
    const-string v6, "android"

    const/4 v7, 0x0

    const-string v2, "1"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Lcom/android/providers/settings/SettingsState;->insertSettingLocked(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_6f

    .line 29
    const-string p0, "SettingsProvider"

    const-string p1, "Could not restore Eye Comfort Shield custom mode"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    :cond_6f
    return-void

    .line 19
    :cond_70
    :goto_70
    return-void

    .line 16
    :cond_71
    :goto_71
    return-void
.end method

.method private static value(Lcom/android/providers/settings/SettingsState;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 11
    invoke-virtual {p0, p1}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object p0

    .line 12
    if-nez p0, :cond_8

    const/4 p0, 0x0

    goto :goto_c

    :cond_8
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object p0

    :goto_c
    return-object p0
.end method
