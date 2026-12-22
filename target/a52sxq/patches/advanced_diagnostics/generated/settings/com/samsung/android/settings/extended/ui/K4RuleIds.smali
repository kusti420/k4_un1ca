.class final Lcom/samsung/android/settings/extended/ui/K4RuleIds;
.super Ljava/lang/Object;
.source "K4RuleIds.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static valid(Ljava/lang/String;)Z
    .registers 4

    .line 5
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 6
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    sparse-switch v1, :sswitch_data_1a8

    :cond_c
    goto/16 :goto_1a1

    :sswitch_e
    const-string v1, "rescueparty"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    move p0, v0

    goto/16 :goto_1a2

    :sswitch_19
    const-string v1, "wifi_loss"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0xa

    goto/16 :goto_1a2

    :sswitch_25
    const-string v1, "display_stuck_off"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x21

    goto/16 :goto_1a2

    :sswitch_31
    const-string v1, "default_home_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x15

    goto/16 :goto_1a2

    :sswitch_3d
    const-string v1, "unexpected_reboot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x2

    goto/16 :goto_1a2

    :sswitch_48
    const-string v1, "wifi_fw_stuck"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x22

    goto/16 :goto_1a2

    :sswitch_54
    const-string v1, "doze_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x12

    goto/16 :goto_1a2

    :sswitch_60
    const-string v1, "permission_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x11

    goto/16 :goto_1a2

    :sswitch_6c
    const-string v1, "package_version"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x7

    goto/16 :goto_1a2

    :sswitch_77
    const-string v1, "sim_loss"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0xd

    goto/16 :goto_1a2

    :sswitch_83
    const-string v1, "reboot_restore"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x1d

    goto/16 :goto_1a2

    :sswitch_8f
    const-string v1, "share_empty"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x5

    goto/16 :goto_1a2

    :sswitch_9a
    const-string v1, "sim1_loss"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0xf

    goto/16 :goto_1a2

    :sswitch_a6
    const-string v1, "sim0_loss"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0xe

    goto/16 :goto_1a2

    :sswitch_b2
    const-string v1, "default_dialer_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x16

    goto/16 :goto_1a2

    :sswitch_be
    const-string v1, "tuning_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x14

    goto/16 :goto_1a2

    :sswitch_ca
    const-string v1, "rotation_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x13

    goto/16 :goto_1a2

    :sswitch_d6
    const-string v1, "crash"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x4

    goto/16 :goto_1a2

    :sswitch_e1
    const-string v1, "hotspot_restore"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x19

    goto/16 :goto_1a2

    :sswitch_ed
    const-string v1, "standby_wifi_loss"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x1f

    goto/16 :goto_1a2

    :sswitch_f9
    const-string v1, "update_restore"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x1e

    goto/16 :goto_1a2

    :sswitch_105
    const-string v1, "samsung_bootchecker"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    move p0, v2

    goto/16 :goto_1a2

    :sswitch_110
    const-string v1, "sleep_blocked"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x9

    goto/16 :goto_1a2

    :sswitch_11c
    const-string v1, "ims_loss"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0xc

    goto/16 :goto_1a2

    :sswitch_128
    const-string v1, "dex_restore"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x1c

    goto/16 :goto_1a2

    :sswitch_134
    const-string v1, "abyss_restore"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x18

    goto/16 :goto_1a2

    :sswitch_140
    const-string v1, "wake_timeout"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x8

    goto :goto_1a2

    :sswitch_14b
    const-string v1, "server_restart"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x3

    goto :goto_1a2

    :sswitch_155
    const-string v1, "property_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x10

    goto :goto_1a2

    :sswitch_160
    const-string v1, "call_restore"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x1a

    goto :goto_1a2

    :sswitch_16b
    const-string v1, "standby_no_suspend"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x20

    goto :goto_1a2

    :sswitch_176
    const-string v1, "mobile_loss"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0xb

    goto :goto_1a2

    :sswitch_181
    const-string v1, "font_scale_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x17

    goto :goto_1a2

    :sswitch_18c
    const-string v1, "status_icons"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x6

    goto :goto_1a2

    :sswitch_196
    const-string v1, "camera_restore"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x1b

    goto :goto_1a2

    :goto_1a1
    const/4 p0, -0x1

    :goto_1a2
    packed-switch p0, :pswitch_data_236

    .line 43
    return v0

    .line 42
    :pswitch_1a6
    return v2

    nop

    :sswitch_data_1a8
    .sparse-switch
        -0x7e1ab88c -> :sswitch_196
        -0x6f52b773 -> :sswitch_18c
        -0x6f042f31 -> :sswitch_181
        -0x4e51fb60 -> :sswitch_176
        -0x44ea5770 -> :sswitch_16b
        -0x31d04a53 -> :sswitch_160
        -0x2ed3bdb6 -> :sswitch_155
        -0x2bb97eed -> :sswitch_14b
        -0x29d35e3a -> :sswitch_140
        -0x288a95d9 -> :sswitch_134
        -0x27a2099a -> :sswitch_128
        -0x14f28e6d -> :sswitch_11c
        -0x13c50f7c -> :sswitch_110
        -0x10c54842 -> :sswitch_105
        -0x20226e8 -> :sswitch_f9
        0x3e16efb -> :sswitch_ed
        0x55cd91e -> :sswitch_e1
        0x5a863a7 -> :sswitch_d6
        0x963baf3 -> :sswitch_ca
        0x1236032a -> :sswitch_be
        0x12b4c650 -> :sswitch_b2
        0x13769d69 -> :sswitch_a6
        0x152b7608 -> :sswitch_9a
        0x177a94ed -> :sswitch_8f
        0x1874fbf4 -> :sswitch_83
        0x1c03318b -> :sswitch_77
        0x2dac51df -> :sswitch_6c
        0x31819044 -> :sswitch_60
        0x3328d86b -> :sswitch_54
        0x34cd8698 -> :sswitch_48
        0x42a3fb53 -> :sswitch_3d
        0x477c3492 -> :sswitch_31
        0x4fb7450f -> :sswitch_25
        0x5380f60d -> :sswitch_19
        0x558e1933 -> :sswitch_e
    .end sparse-switch

    :pswitch_data_236
    .packed-switch 0x0
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
        :pswitch_1a6
    .end packed-switch
.end method
