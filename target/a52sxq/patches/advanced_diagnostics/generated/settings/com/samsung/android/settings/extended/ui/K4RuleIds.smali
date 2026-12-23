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

    sparse-switch v1, :sswitch_data_1d8

    :cond_c
    goto/16 :goto_1d1

    :sswitch_e
    const-string v1, "rescueparty"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    move p0, v0

    goto/16 :goto_1d2

    :sswitch_19
    const-string v1, "wifi_loss"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0xa

    goto/16 :goto_1d2

    :sswitch_25
    const-string v1, "display_stuck_off"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x21

    goto/16 :goto_1d2

    :sswitch_31
    const-string v1, "active_discharge"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x26

    goto/16 :goto_1d2

    :sswitch_3d
    const-string v1, "wifi_rx_stall"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x25

    goto/16 :goto_1d2

    :sswitch_49
    const-string v1, "default_home_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x15

    goto/16 :goto_1d2

    :sswitch_55
    const-string v1, "unexpected_reboot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x2

    goto/16 :goto_1d2

    :sswitch_60
    const-string v1, "wifi_fw_stuck"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x22

    goto/16 :goto_1d2

    :sswitch_6c
    const-string v1, "doze_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x12

    goto/16 :goto_1d2

    :sswitch_78
    const-string v1, "permission_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x11

    goto/16 :goto_1d2

    :sswitch_84
    const-string v1, "package_version"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x7

    goto/16 :goto_1d2

    :sswitch_8f
    const-string v1, "sim_loss"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0xd

    goto/16 :goto_1d2

    :sswitch_9b
    const-string v1, "reboot_restore"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x1d

    goto/16 :goto_1d2

    :sswitch_a7
    const-string v1, "share_empty"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x5

    goto/16 :goto_1d2

    :sswitch_b2
    const-string v1, "sim1_loss"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0xf

    goto/16 :goto_1d2

    :sswitch_be
    const-string v1, "sim0_loss"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0xe

    goto/16 :goto_1d2

    :sswitch_ca
    const-string v1, "default_dialer_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x16

    goto/16 :goto_1d2

    :sswitch_d6
    const-string v1, "tuning_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x14

    goto/16 :goto_1d2

    :sswitch_e2
    const-string v1, "rotation_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x13

    goto/16 :goto_1d2

    :sswitch_ee
    const-string v1, "crash"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x4

    goto/16 :goto_1d2

    :sswitch_f9
    const-string v1, "hotspot_restore"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x19

    goto/16 :goto_1d2

    :sswitch_105
    const-string v1, "standby_wifi_loss"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x1f

    goto/16 :goto_1d2

    :sswitch_111
    const-string v1, "update_restore"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x1e

    goto/16 :goto_1d2

    :sswitch_11d
    const-string v1, "wifi_unexpected_off"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x24

    goto/16 :goto_1d2

    :sswitch_129
    const-string v1, "samsung_bootchecker"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    move p0, v2

    goto/16 :goto_1d2

    :sswitch_134
    const-string v1, "sleep_blocked"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x9

    goto/16 :goto_1d2

    :sswitch_140
    const-string v1, "ims_loss"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0xc

    goto/16 :goto_1d2

    :sswitch_14c
    const-string v1, "sim_boot_readiness"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x23

    goto/16 :goto_1d2

    :sswitch_158
    const-string v1, "dex_restore"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x1c

    goto/16 :goto_1d2

    :sswitch_164
    const-string v1, "abyss_restore"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x18

    goto/16 :goto_1d2

    :sswitch_170
    const-string v1, "wake_timeout"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x8

    goto :goto_1d2

    :sswitch_17b
    const-string v1, "server_restart"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x3

    goto :goto_1d2

    :sswitch_185
    const-string v1, "property_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x10

    goto :goto_1d2

    :sswitch_190
    const-string v1, "call_restore"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x1a

    goto :goto_1d2

    :sswitch_19b
    const-string v1, "standby_no_suspend"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x20

    goto :goto_1d2

    :sswitch_1a6
    const-string v1, "mobile_loss"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0xb

    goto :goto_1d2

    :sswitch_1b1
    const-string v1, "font_scale_changed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x17

    goto :goto_1d2

    :sswitch_1bc
    const-string v1, "status_icons"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x6

    goto :goto_1d2

    :sswitch_1c6
    const-string v1, "camera_restore"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/16 p0, 0x1b

    goto :goto_1d2

    :goto_1d1
    const/4 p0, -0x1

    :goto_1d2
    packed-switch p0, :pswitch_data_276

    .line 47
    return v0

    .line 46
    :pswitch_1d6
    return v2

    nop

    :sswitch_data_1d8
    .sparse-switch
        -0x7e1ab88c -> :sswitch_1c6
        -0x6f52b773 -> :sswitch_1bc
        -0x6f042f31 -> :sswitch_1b1
        -0x4e51fb60 -> :sswitch_1a6
        -0x44ea5770 -> :sswitch_19b
        -0x31d04a53 -> :sswitch_190
        -0x2ed3bdb6 -> :sswitch_185
        -0x2bb97eed -> :sswitch_17b
        -0x29d35e3a -> :sswitch_170
        -0x288a95d9 -> :sswitch_164
        -0x27a2099a -> :sswitch_158
        -0x2477663b -> :sswitch_14c
        -0x14f28e6d -> :sswitch_140
        -0x13c50f7c -> :sswitch_134
        -0x10c54842 -> :sswitch_129
        -0x483f515 -> :sswitch_11d
        -0x20226e8 -> :sswitch_111
        0x3e16efb -> :sswitch_105
        0x55cd91e -> :sswitch_f9
        0x5a863a7 -> :sswitch_ee
        0x963baf3 -> :sswitch_e2
        0x1236032a -> :sswitch_d6
        0x12b4c650 -> :sswitch_ca
        0x13769d69 -> :sswitch_be
        0x152b7608 -> :sswitch_b2
        0x177a94ed -> :sswitch_a7
        0x1874fbf4 -> :sswitch_9b
        0x1c03318b -> :sswitch_8f
        0x2dac51df -> :sswitch_84
        0x31819044 -> :sswitch_78
        0x3328d86b -> :sswitch_6c
        0x34cd8698 -> :sswitch_60
        0x42a3fb53 -> :sswitch_55
        0x477c3492 -> :sswitch_49
        0x48419251 -> :sswitch_3d
        0x4e146ec9 -> :sswitch_31
        0x4fb7450f -> :sswitch_25
        0x5380f60d -> :sswitch_19
        0x558e1933 -> :sswitch_e
    .end sparse-switch

    :pswitch_data_276
    .packed-switch 0x0
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
        :pswitch_1d6
    .end packed-switch
.end method
