.class final Lcom/samsung/android/settings/extended/ui/K4Wake;
.super Ljava/lang/Object;
.source "K4Wake.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;
    }
.end annotation


# static fields
.field private static final ABORT_CALLBACK:Ljava/util/regex/Pattern;

.field private static final ABORT_DEVICE:Ljava/util/regex/Pattern;

.field private static final IDS:I = 0x400

.field private static final IRQS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final IRQ_LINE:Ljava/util/regex/Pattern;

.field private static final KEEP:I = 0x5

.field private static final LONG:I = 0x708

.field private static final NA:Ljava/lang/String; = "unavailable"

.field private static final NEWEST:I = 0x2

.field private static final SOURCES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TOP:I = 0x5


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 42
    const-string v0, "CNSS_FW_RECOVERY~IPA_WS~RMNET_SHS~SAPA~SEB_wake_lock~alarmtimer~ap_ecsa_wakelock~autosleep~bss_color_change_wakelock~charger-aicl~charger-pogo-det~charger-vbatreg_autodown~ese_wake_lock~et7xx_wake_lock~eventpoll~fuel_alerted~full-soc~fw_download_wakelock~grip_wake_lock~hall_ic_wlock~lsm-client~madera-jack-detection~mgmt_txrx tx_cmp~monitor_mode_wakelock~muic_wake~nfc_clk_wake_lock~nfc_wake_lock~pca9468-charger-monitor~peer_set_key~pkt_capture_mode~pmo_wow_wl~policy_engine_wake~qcom-battery~qcom-chargepump~qcom-step-chg~qcom_rx_wakelock~qcom_sap_wakelock~qrtr_ws~rtpm_tput_policy_lock~sap_dfs_wakelock~scan_wake_lock~sec-battery-cable~sec-battery-dev-init~sec-battery-ept-timeout~sec-battery-ext_event~sec-battery-input~sec-battery-misc-event~sec-battery-monitor~sec-battery-parse_mode_dt~sec-battery-siop_level~sec-battery-tx-event~sec-battery-update-data~sec-battery-usb-thm-check~sec-battery-vbus~sec-battery-wc20-current~sec-battery-wcp-tx~sec-battery-wpc_tx_en~secdp_ws~sm5714_mfd~sm5714_typec~smp2p~smp2p-sleepstate~spcom_wakeup~spkr-prot~tsp~usf~vdev_delete~vdev_start~vdev_stop~wlan~wlan_ap_assoc_lost_wl~wlan_assoc_req_wl~wlan_auth_req_wl~wlan_auto_shutdown_wl~wlan_cfr~wlan_deauth_rec_wl~wlan_disassoc_rec_wl~wlan_extscan_wl~wlan_fw_rsp_wakelock~wlan_go_d3_wow_wake_lock~wlan_ipa~wlan_pno_wl~wlan_probe_req_wps_wl~wlan_roam_ho_wl~wlan_roam_preauth_wl~wlan_sap_d3_wow_wake_lock~wlan_tdls~wlan_wow_wl~0.etspi,et7xx~0.gw9558~3700000.remoteproc-adsp~4080000.remoteproc-mss~a300000.remoteproc-cdsp~a600000.ssusb~ac~adsprpc-smd~adsprpc-smd-secure~battery~c440000.qcom,spmi:qcom,pm8150@0:qcom,pm8150_rtc~c440000.qcom,spmi:qcom,pm8150@0:qcom,power-on@800~c440000.qcom,spmi:qcom,pm8150l@4:qcom,power-on@800~c440000.qcom,spmi:qcom,pmk8350@0:pon@1300:pwrkey~c440000.qcom,spmi:qcom,pmk8350@0:pon@1300:resin~c440000.qcom,spmi:qcom,pmk8350@0:pon_hlos@1300~c440000.qcom,spmi:qcom,pmk8350@0:pon_pbs@800~c440000.qcom,spmi:qcom,pmk8350@0:rtc@6100~c440000.qcom,spmi:qcom,pmxprairie@8:qcom,power-on@800~diag~gpio_keys~hl7132-charger~max77705-charger~max77705-fuelgauge~mfc-charger~muic-manager~otg~pca9468-charger~pogo~rx_swr_ctrl~s2mu106-charger~s2mu106-fuelgauge~s2mu106-otg~s2mu106_pmeter~s2mu106-powermeter~s2mu106-usbpd~samsung_mobile_device:battery~samsung_mobile_device:etspi-spi@0~samsung_mobile_device:hall_ic~samsung_mobile_device:sec-direct-charger~sec-direct-charger~sm5440-charger~sm5451-charger~sm5714-charger~sm5714-fuelgauge~sm5714-otg~soc:battery~soc:gpio_keys~soc:hall_keys~soc:remoteproc-wpss@8a00000~spi0.0~spi1.0~spi1.1~spi4.0~tx_swr_ctrl~usb~usbpd-manager~wireless~99c000.qcom,qup_uart~17a10040.qcom,wcn6750~ApmAudio~ApmOutput~IPA_CLIENT_APPS_LAN_CONS~IPA_CLIENT_APPS_WAN_COAL_CONS~IPA_CLIENT_APPS_WAN_LOW_LAT_CONS~PowerManager.SuspendLockout~PowerManagerService.Broadcasts~PowerManagerService.Display~PowerManagerService.WakeLocks~SensorService_wakelock~SensorsHAL_WAKEUP~SuspendControl.FailedSuspendDelay~SuspendControl.NormalSuspendDelay~SuspendControl.TotalSuspendDelay~adsprpc-secure~bluetooth_timer~hal_bluetooth_lock~nfc_write_wakelock~radio-interface~rmnet_ctl~rmnet_ipa~rpmb_access_wakelock~sscrpcd~userspace-abort~wakelock-emservice~[timerfd]"

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->set(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Wake;->SOURCES:Ljava/util/Set;

    .line 84
    const-string v0, "glink-native-adsp~glink-native-cdsp~glink-native-modem~hs_uart_wakeup~ipa~pm8xxx_rtc_alarm~pmic_pwrkey~pon_kpdpwr_status~smp2p~stm_ts~sx9360_irq~sec-nfc~sec-nfc_clk~volume_up~flip"

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->set(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Wake;->IRQS:Ljava/util/Set;

    .line 151
    const-string v0, "[0-9]{1,5} (.+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Wake;->IRQ_LINE:Ljava/util/regex/Pattern;

    .line 152
    const-string v0, "Device (\\S+) failed to suspend: error (-?[0-9]{1,5})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Wake;->ABORT_DEVICE:Ljava/util/regex/Pattern;

    .line 153
    const-string v0, "Callback failed on (\\S+) in .*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Wake;->ABORT_CALLBACK:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static boot(Landroid/content/Context;)I
    .registers 3

    .line 202
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "boot_count"

    const/4 v1, -0x1

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 101
    const-string v0, "[^A-Za-z0-9_.@-]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized clear(Landroid/content/Context;)V
    .registers 6

    const-class v0, Lcom/samsung/android/settings/extended/ui/K4Wake;

    monitor-enter v0

    .line 333
    :try_start_3
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->directory(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 334
    const-string v1, "off"

    const-string v2, "intervals"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_10
    const/4 v3, 0x2

    if-ge v2, v3, :cond_20

    aget-object v3, v1, v2

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_22

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 335
    :cond_20
    monitor-exit v0

    return-void

    .line 332
    :catchall_22
    move-exception p0

    :try_start_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw p0
.end method

.method private static counter(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 146
    const-string v0, "u"

    :try_start_2
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sys/power/suspend_stats/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 p0, 0x20

    invoke-static {v1, p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->text(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0

    .line 147
    const-string p1, "0|[1-9][0-9]{0,8}"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_26} :catch_2a
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_26} :catch_2a

    if-eqz p1, :cond_29

    move-object v0, p0

    :cond_29
    return-object v0

    .line 148
    :catch_2a
    move-exception p0

    return-object v0
.end method

.method private static decode(Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;
    .registers 15

    .line 295
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 296
    const/4 v0, 0x0

    aget-object v1, p0, v0

    const-string v2, "\t"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 297
    new-instance v3, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;-><init>(Lcom/samsung/android/settings/extended/ui/K4Wake-IA;)V

    .line 298
    aget-object v4, v1, v0

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->boot:I

    .line 299
    const/4 v4, 0x1

    aget-object v5, v1, v4

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, v3, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->at:J

    .line 300
    const/4 v5, 0x2

    aget-object v6, v1, v5

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v3, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->elapsed:J

    .line 301
    const/4 v6, 0x3

    aget-object v7, v1, v6

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v3, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->uptime:J

    .line 302
    const/4 v7, 0x4

    aget-object v7, v1, v7

    iput-object v7, v3, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->ok:Ljava/lang/String;

    .line 303
    const/4 v7, 0x5

    aget-object v7, v1, v7

    iput-object v7, v3, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->fail:Ljava/lang/String;

    .line 304
    const/4 v7, 0x6

    aget-object v1, v1, v7

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v3, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->readable:I

    .line 305
    move v1, v4

    :goto_4c
    array-length v7, p0

    if-ge v1, v7, :cond_88

    .line 306
    aget-object v7, p0, v1

    invoke-virtual {v7, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 307
    iget-object v8, v3, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->sources:Ljava/util/Map;

    aget-object v9, v7, v0

    aget-object v10, v7, v4

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    aget-object v10, v7, v5

    invoke-static {v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    aget-object v7, v7, v6

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    new-array v7, v5, [J

    aput-wide v10, v7, v0

    aput-wide v12, v7, v4

    invoke-interface {v8, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    add-int/lit8 v1, v1, 0x1

    goto :goto_4c

    .line 309
    :cond_88
    return-object v3
.end method

.method private static delta(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 265
    const-string v0, "u"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_24

    .line 266
    :cond_f
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0

    sub-long/2addr v1, p0

    .line 267
    const-wide/16 p0, 0x0

    cmp-long p0, v1, p0

    if-gez p0, :cond_1f

    goto :goto_23

    :cond_1f
    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    :goto_23
    return-object v0

    .line 265
    :cond_24
    :goto_24
    return-object v0
.end method

.method private static directory(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 198
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "k4wake"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static encode(Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;)Ljava/lang/String;
    .registers 9

    .line 287
    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/CharSequence;

    iget v2, p0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->boot:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-wide v4, p0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->at:J

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    iget-wide v5, p0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->elapsed:J

    .line 288
    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x2

    aput-object v2, v1, v5

    iget-wide v5, p0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->uptime:J

    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x3

    aput-object v2, v1, v5

    const/4 v2, 0x4

    iget-object v5, p0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->ok:Ljava/lang/String;

    aput-object v5, v1, v2

    const/4 v2, 0x5

    iget-object v5, p0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->fail:Ljava/lang/String;

    aput-object v5, v1, v2

    iget v2, p0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->readable:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x6

    aput-object v2, v1, v5

    .line 287
    const-string v2, "\t"

    invoke-static {v2, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 289
    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->sources:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 290
    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v5, 0x9

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [J

    aget-wide v6, v6, v3

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    aget-wide v5, v1, v4

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    goto :goto_4f

    .line 291
    :cond_8d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static interval(Ljava/io/File;ILcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;)Ljava/lang/String;
    .registers 20

    .line 245
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 246
    iget-object v3, v1, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->sources:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/16 v5, 0x9

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_7e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 247
    iget-object v8, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->sources:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [J

    .line 248
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [J

    aget-wide v9, v9, v6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [J

    aget-wide v11, v11, v7

    .line 250
    if-eqz v8, :cond_53

    aget-wide v13, v8, v6

    cmp-long v13, v13, v9

    if-gtz v13, :cond_53

    aget-wide v13, v8, v7

    cmp-long v13, v13, v11

    if-gtz v13, :cond_53

    aget-wide v13, v8, v6

    sub-long/2addr v9, v13

    aget-wide v13, v8, v7

    sub-long/2addr v11, v13

    .line 251
    :cond_53
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    add-int/2addr v4, v7

    invoke-virtual {v8, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/samsung/android/settings/extended/ui/K4Wake$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcom/samsung/android/settings/extended/ui/K4Wake$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [J

    .line 252
    aget-wide v13, v4, v6

    add-long/2addr v13, v9

    aput-wide v13, v4, v6

    .line 253
    aget-wide v5, v4, v7

    add-long/2addr v5, v11

    aput-wide v5, v4, v7

    .line 254
    goto :goto_13

    .line 255
    :cond_7e
    iget-wide v3, v1, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->elapsed:J

    iget-wide v8, v1, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->uptime:J

    sub-long/2addr v3, v8

    iget-wide v8, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->elapsed:J

    iget-wide v10, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->uptime:J

    sub-long/2addr v8, v10

    sub-long/2addr v3, v8

    .line 256
    iget v8, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->readable:I

    if-lez v8, :cond_93

    iget v8, v1, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->readable:I

    if-lez v8, :cond_93

    move v8, v7

    goto :goto_94

    :cond_93
    move v8, v6

    .line 257
    :goto_94
    const/16 v9, 0xc

    new-array v9, v9, [Ljava/lang/CharSequence;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v6

    iget-wide v10, v1, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->elapsed:J

    const-wide/16 v12, 0x3e8

    div-long/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v7

    iget-wide v10, v1, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->elapsed:J

    iget-wide v14, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->elapsed:J

    sub-long/2addr v10, v14

    div-long/2addr v10, v12

    .line 258
    invoke-static {v10, v11}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x2

    aput-object v10, v9, v11

    const-wide/16 v10, 0x0

    invoke-static {v10, v11, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    div-long/2addr v3, v12

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x3

    aput-object v3, v9, v4

    iget-object v3, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->ok:Ljava/lang/String;

    iget-object v4, v1, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->ok:Ljava/lang/String;

    .line 259
    invoke-static {v3, v4}, Lcom/samsung/android/settings/extended/ui/K4Wake;->delta(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    aput-object v3, v9, v4

    iget-object v3, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->fail:Ljava/lang/String;

    iget-object v4, v1, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->fail:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/samsung/android/settings/extended/ui/K4Wake;->delta(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x5

    aput-object v3, v9, v4

    iget-wide v3, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->elapsed:J

    iget-wide v12, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->at:J

    sub-long/2addr v3, v12

    invoke-static {v10, v11, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x6

    aput-object v0, v9, v3

    iget v0, v1, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->readable:I

    .line 260
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x7

    aput-object v0, v9, v3

    iget v0, v1, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->closed:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x8

    aput-object v0, v9, v1

    invoke-static/range {p0 .. p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->resume(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v9, v5

    .line 261
    const-string v0, "unavailable"

    if-eqz v8, :cond_10c

    invoke-static {v2, v6}, Lcom/samsung/android/settings/extended/ui/K4Wake;->top(Ljava/util/Map;I)Ljava/lang/String;

    move-result-object v1

    goto :goto_10d

    :cond_10c
    move-object v1, v0

    :goto_10d
    const/16 v3, 0xa

    aput-object v1, v9, v3

    if-eqz v8, :cond_117

    invoke-static {v2, v7}, Lcom/samsung/android/settings/extended/ui/K4Wake;->top(Ljava/util/Map;I)Ljava/lang/String;

    move-result-object v0

    :cond_117
    const/16 v1, 0xb

    aput-object v0, v9, v1

    .line 257
    const-string v0, "\t"

    invoke-static {v0, v9}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static intervals(Ljava/io/File;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 324
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 325
    new-instance v1, Ljava/io/File;

    const-string v2, "intervals"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 326
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_13

    return-object v0

    .line 327
    :cond_13
    const p0, 0x8000

    invoke-static {v1, p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->text(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_22
    if-ge v2, v1, :cond_38

    aget-object v3, p0, v2

    .line 328
    const-string v4, "\t"

    const/4 v5, -0x1

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    array-length v4, v4

    const/16 v5, 0xc

    if-ne v4, v5, :cond_35

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 327
    :cond_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    .line 329
    :cond_38
    return-object v0
.end method

.method private static irq(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 97
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Wake;->IRQS:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    const-string v0, "WLAN_CE_[0-9]{1,2}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_14

    :cond_11
    const-string p0, "other"

    goto :goto_18

    :cond_14
    :goto_14
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_18
    return-object p0
.end method

.method static synthetic lambda$interval$0(Ljava/lang/String;)[J
    .registers 1

    .line 251
    const/4 p0, 0x2

    new-array p0, p0, [J

    return-object p0
.end method

.method static synthetic lambda$top$0(ILjava/util/Map$Entry;)Z
    .registers 4

    .line 273
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    aget-wide p0, p1, p0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-gtz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method static synthetic lambda$top$1(ILjava/util/Map$Entry;Ljava/util/Map$Entry;)I
    .registers 7

    .line 275
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    aget-wide v0, v0, p0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [J

    aget-wide v2, v2, p0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    .line 276
    if-eqz p0, :cond_17

    goto :goto_27

    :cond_17
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    :goto_27
    return p0
.end method

.method private static names(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 181
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, " +"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 182
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 183
    const/4 v1, 0x0

    :goto_10
    array-length v2, p0

    if-ge v1, v2, :cond_70

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v2

    const/4 v3, 0x4

    if-ge v2, v3, :cond_70

    .line 184
    add-int/lit8 v2, v1, 0x1

    array-length v3, p0

    if-ge v2, v3, :cond_64

    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4Wake;->SOURCES:Ljava/util/Set;

    aget-object v4, p0, v1

    aget-object v5, p0, v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_64

    .line 185
    aget-object v1, p0, v1

    aget-object v3, p0, v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4Wake;->source(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 186
    move v1, v2

    goto :goto_6d

    .line 187
    :cond_64
    aget-object v2, p0, v1

    invoke-static {v2}, Lcom/samsung/android/settings/extended/ui/K4Wake;->source(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 183
    :goto_6d
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 189
    :cond_70
    const-string p0, ","

    invoke-static {p0, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static oldest(Ljava/util/List;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 238
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    const/4 v1, 0x2

    if-lt v0, v1, :cond_26

    .line 239
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "\t"

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    aget-object v1, v2, v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v3, 0x708

    cmp-long v1, v1, v3

    if-gez v1, :cond_23

    return v0

    .line 238
    :cond_23
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    .line 240
    :cond_26
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method static reason(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 157
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "none"

    return-object p0

    .line 158
    :cond_9
    const-string v0, "-1 "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string p0, "abnormal"

    return-object p0

    .line 159
    :cond_14
    const-string v0, "Abort: "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_cf

    .line 160
    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 161
    const-string v0, "Pending Wakeup Sources: "

    const-string v3, "abort_pending:"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v0

    const-string v3, "Last active Wakeup Source: "

    const-string v4, "abort_last_active:"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v3}, [[Ljava/lang/String;

    move-result-object v0

    move v3, v1

    :goto_3c
    const/4 v4, 0x2

    if-ge v3, v4, :cond_6e

    aget-object v4, v0, v3

    .line 163
    aget-object v5, v4, v1

    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6b

    aget-object v0, v4, v2

    aget-object v1, v4, v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->names(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 161
    :cond_6b
    add-int/lit8 v3, v3, 0x1

    goto :goto_3c

    .line 165
    :cond_6e
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Wake;->ABORT_DEVICE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 166
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_a4

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->source(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "abort_device:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 167
    :cond_a4
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Wake;->ABORT_CALLBACK:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 168
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_cc

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->source(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "abort_callback:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 169
    :cond_cc
    const-string p0, "abort_other"

    return-object p0

    .line 171
    :cond_cf
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 172
    const-string v3, "\n"

    invoke-virtual {p0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v3, p0

    :goto_db
    if-ge v1, v3, :cond_104

    aget-object v4, p0, v1

    .line 173
    sget-object v5, Lcom/samsung/android/settings/extended/ui/K4Wake;->IRQ_LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 174
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-eqz v5, :cond_101

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v5

    const/4 v6, 0x4

    if-ge v5, v6, :cond_101

    invoke-virtual {v4, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/samsung/android/settings/extended/ui/K4Wake;->irq(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 172
    :cond_101
    add-int/lit8 v1, v1, 0x1

    goto :goto_db

    .line 176
    :cond_104
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_10d

    const-string p0, "other"

    goto :goto_126

    :cond_10d
    const-string p0, ","

    invoke-static {p0, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "irq:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_126
    return-object p0
.end method

.method private static resume(Ljava/io/File;)Ljava/lang/String;
    .registers 3

    .line 193
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "sys/kernel/wakeup_reasons/last_resume_reason"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 p0, 0x400

    invoke-static {v0, p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->text(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->reason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_11} :catch_12
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_11} :catch_12

    return-object p0

    .line 194
    :catch_12
    move-exception p0

    const-string p0, "unavailable"

    return-object p0
.end method

.method static declared-synchronized screen(Landroid/content/Context;ZJ)V
    .registers 12

    const-class v1, Lcom/samsung/android/settings/extended/ui/K4Wake;

    monitor-enter v1

    .line 206
    :try_start_3
    new-instance v2, Ljava/io/File;

    const-string v0, "/"

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->directory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->boot(Landroid/content/Context;)I

    move-result v4

    move v5, p1

    move-wide v6, p2

    invoke-static/range {v2 .. v7}, Lcom/samsung/android/settings/extended/ui/K4Wake;->screen(Ljava/io/File;Ljava/io/File;IZJ)V
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_19

    .line 207
    monitor-exit v1

    return-void

    .line 205
    :catchall_19
    move-exception v0

    move-object p0, v0

    :try_start_1b
    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_19

    throw p0
.end method

.method static declared-synchronized screen(Ljava/io/File;Ljava/io/File;IZJ)V
    .registers 11

    const-class v0, Lcom/samsung/android/settings/extended/ui/K4Wake;

    monitor-enter v0

    .line 211
    :try_start_3
    new-instance v1, Ljava/io/File;

    const-string v2, "off"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_91

    .line 213
    :try_start_a
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->take(Ljava/io/File;)Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;

    move-result-object v2

    .line 214
    if-nez p3, :cond_1d

    .line 215
    iput p2, v2, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->boot:I

    .line 216
    iput-wide p4, v2, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->at:J

    .line 217
    invoke-static {v2}, Lcom/samsung/android/settings/extended/ui/K4Wake;->encode(Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->write(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_1b} :catch_8b
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_1b} :catch_8b
    .catchall {:try_start_a .. :try_end_1b} :catchall_91

    .line 218
    monitor-exit v0

    return-void

    .line 220
    :cond_1d
    :try_start_1d
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p3
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_21} :catch_8b
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_21} :catch_8b
    .catchall {:try_start_1d .. :try_end_21} :catchall_91

    if-nez p3, :cond_25

    monitor-exit v0

    return-void

    .line 221
    :cond_25
    const/high16 p3, 0x20000

    :try_start_27
    invoke-static {v1, p3}, Lcom/samsung/android/settings/extended/ui/K4Wake;->text(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/samsung/android/settings/extended/ui/K4Wake;->decode(Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;

    move-result-object p3

    .line 222
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p4

    invoke-static {p4}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    .line 223
    iget p4, p3, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->boot:I

    if-ne p4, p2, :cond_89

    iget-wide p4, p3, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->elapsed:J

    iget-wide v3, v2, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->elapsed:J

    cmp-long p4, p4, v3

    if-lez p4, :cond_43

    goto :goto_89

    .line 224
    :cond_43
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    .line 225
    invoke-static {p0, p2, p3, v2}, Lcom/samsung/android/settings/extended/ui/K4Wake;->interval(Ljava/io/File;ILcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p4, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 226
    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/K4Wake;->intervals(Ljava/io/File;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p4, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 227
    :goto_56
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p0

    const/4 p2, 0x5

    if-le p0, p2, :cond_65

    invoke-static {p4}, Lcom/samsung/android/settings/extended/ui/K4Wake;->oldest(Ljava/util/List;)I

    move-result p0

    invoke-interface {p4, p0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_56

    .line 228
    :cond_65
    new-instance p0, Ljava/io/File;

    const-string p2, "intervals"

    invoke-direct {p0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p1, "\n"

    invoke-static {p1, p4}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Wake;->write(Ljava/io/File;Ljava/lang/String;)V
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_88} :catch_8b
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_88} :catch_8b
    .catchall {:try_start_27 .. :try_end_88} :catchall_91

    .line 232
    goto :goto_8f

    .line 223
    :cond_89
    :goto_89
    monitor-exit v0

    return-void

    .line 229
    :catch_8b
    move-exception p0

    .line 231
    :try_start_8c
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_8f
    .catchall {:try_start_8c .. :try_end_8f} :catchall_91

    .line 233
    :goto_8f
    monitor-exit v0

    return-void

    .line 210
    :catchall_91
    move-exception p0

    :try_start_92
    monitor-exit v0
    :try_end_93
    .catchall {:try_start_92 .. :try_end_93} :catchall_91

    throw p0
.end method

.method private static set(Ljava/lang/String;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 37
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "~"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method static source(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 89
    const-string v0, "^(SensorsHAL_WAKEUP|radio-interface|wakelock-emservice)\\.[0-9]+$"

    const-string v1, "$1"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 90
    const-string v0, "^sscrpcd:[0-9]+$"

    const-string v1, "sscrpcd"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 91
    const-string v0, "^rmnet_ipa(-?[0-9]+|%d)$"

    const-string v1, "rmnet_ipa"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 92
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Wake;->SOURCES:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    const-string v0, "(event|input|rtc)[0-9]{1,2}|alarmtimer\\.[0-9]\\.auto"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    goto :goto_2c

    .line 93
    :cond_29
    const-string p0, "other"

    goto :goto_30

    :cond_2c
    :goto_2c
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 92
    :goto_30
    return-object p0
.end method

.method static declared-synchronized summary(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    const-class v0, Lcom/samsung/android/settings/extended/ui/K4Wake;

    monitor-enter v0

    .line 338
    :try_start_3
    new-instance v1, Ljava/io/File;

    const-string v2, "/"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->directory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->boot(Landroid/content/Context;)I

    move-result p0

    invoke-static {v1, v2, p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->summary(Ljava/io/File;Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_16} :catch_1a
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_16} :catch_1a
    .catchall {:try_start_3 .. :try_end_16} :catchall_18

    monitor-exit v0

    return-object p0

    .line 337
    :catchall_18
    move-exception p0

    goto :goto_1f

    .line 339
    :catch_1a
    move-exception p0

    :try_start_1b
    const-string p0, "wake_sources=unavailable\n"
    :try_end_1d
    .catchall {:try_start_1b .. :try_end_1d} :catchall_18

    monitor-exit v0

    return-object p0

    .line 337
    :goto_1f
    :try_start_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_18

    throw p0
.end method

.method static summary(Ljava/io/File;Ljava/io/File;I)Ljava/lang/String;
    .registers 14

    .line 344
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->take(Ljava/io/File;)Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;

    move-result-object p0

    .line 345
    nop

    .line 346
    :try_start_5
    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/K4Wake;->intervals(Ljava/io/File;)Ljava/util/List;

    move-result-object p1
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_9} :catch_a

    .line 347
    goto :goto_c

    :catch_a
    move-exception p1

    const/4 p1, 0x0

    .line 348
    :goto_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "wake_sources="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->readable:I

    if-lez p0, :cond_1c

    if-eqz p1, :cond_1c

    const-string p0, "available"

    goto :goto_1e

    :cond_1c
    const-string p0, "unavailable"

    :goto_1e
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 349
    if-nez p1, :cond_2f

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 350
    :cond_2f
    nop

    .line 351
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    move v2, v1

    :goto_36
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 352
    const/4 v4, 0x1

    add-int/2addr v2, v4

    const/4 v5, 0x5

    if-le v2, v5, :cond_49

    goto/16 :goto_10a

    .line 353
    :cond_49
    const-string v6, "\t"

    const/4 v7, -0x1

    invoke-virtual {v3, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 354
    aget-object v6, v3, v1

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    sub-int v6, p2, v6

    .line 356
    const-string v7, "wake_"

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "_span="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/4 v9, 0x7

    new-array v10, v9, [Ljava/lang/CharSequence;

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v10, v1

    aget-object v6, v3, v4

    aput-object v6, v10, v4

    const/4 v4, 0x2

    aget-object v6, v3, v4

    aput-object v6, v10, v4

    const/4 v4, 0x3

    aget-object v6, v3, v4

    aput-object v6, v10, v4

    const/4 v4, 0x4

    aget-object v6, v3, v4

    aput-object v6, v10, v4

    aget-object v4, v3, v5

    aput-object v4, v10, v5

    const/4 v4, 0x6

    aget-object v5, v3, v4

    aput-object v5, v10, v4

    const-string v4, ":"

    invoke-static {v4, v10}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 357
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 358
    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_read="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v5, v3, v9

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x3a

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x8

    aget-object v5, v3, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 359
    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_reason="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x9

    aget-object v5, v3, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 360
    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_count="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v5, v3, v0

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 361
    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_time="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xb

    aget-object v3, v3, v5

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 362
    goto/16 :goto_36

    .line 363
    :cond_10a
    :goto_10a
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static take(Ljava/io/File;)Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;
    .registers 13

    .line 121
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;-><init>(Lcom/samsung/android/settings/extended/ui/K4Wake-IA;)V

    .line 122
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->elapsed:J

    .line 123
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->uptime:J

    .line 124
    const-string v1, "success"

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Wake;->counter(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->ok:Ljava/lang/String;

    .line 125
    const-string v1, "fail"

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Wake;->counter(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->fail:Ljava/lang/String;

    .line 126
    new-instance v1, Ljava/io/File;

    const-string v2, "sys/class/wakeup"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 127
    const/4 p0, 0x0

    move v2, p0

    :goto_2b
    const/16 v3, 0x400

    if-ge v2, v3, :cond_d7

    .line 128
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "wakeup"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 129
    invoke-virtual {v3}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v4

    sget-object v5, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v5}, [Ljava/nio/file/LinkOption;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v4

    if-nez v4, :cond_59

    goto/16 :goto_d3

    .line 132
    :cond_59
    const/4 v4, 0x1

    :try_start_5a
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/os/SELinux;->getFileContext(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 133
    if-eqz v5, :cond_c7

    const-string v6, "u:object_r:sysfs_wakeup:"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_6d

    goto :goto_c7

    .line 134
    :cond_6d
    new-instance v5, Ljava/io/File;

    const-string v6, "name"

    invoke-direct {v5, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v6, 0x80

    invoke-static {v5, v6}, Lcom/samsung/android/settings/extended/ui/K4Wake;->text(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v5

    .line 135
    new-instance v6, Ljava/io/File;

    const-string v7, "active_count"

    invoke-direct {v6, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v7, 0x18

    invoke-static {v6, v7}, Lcom/samsung/android/settings/extended/ui/K4Wake;->text(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 136
    new-instance v6, Ljava/io/File;

    const-string v10, "total_time_ms"

    invoke-direct {v6, v3, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v6, v7}, Lcom/samsung/android/settings/extended/ui/K4Wake;->text(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    .line 137
    iget-object v3, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->sources:Ljava/util/Map;

    invoke-static {v5}, Lcom/samsung/android/settings/extended/ui/K4Wake;->source(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "\t"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v10, 0x2

    new-array v10, v10, [J

    aput-wide v8, v10, p0

    aput-wide v6, v10, v4

    invoke-interface {v3, v5, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    iget v3, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->readable:I

    add-int/2addr v3, v4

    iput v3, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->readable:I

    .line 139
    goto :goto_d3

    .line 133
    :cond_c7
    :goto_c7
    iget v3, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->closed:I

    add-int/2addr v3, v4

    iput v3, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->closed:I
    :try_end_cc
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_cc} :catch_cd
    .catch Ljava/lang/RuntimeException; {:try_start_5a .. :try_end_cc} :catch_cd
    .catch Ljava/lang/LinkageError; {:try_start_5a .. :try_end_cc} :catch_cd

    goto :goto_d3

    .line 139
    :catch_cd
    move-exception v3

    iget v3, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->closed:I

    add-int/2addr v3, v4

    iput v3, v0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->closed:I

    .line 127
    :goto_d3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_2b

    .line 141
    :cond_d7
    return-object v0
.end method

.method private static text(Ljava/io/File;I)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 105
    :try_start_5
    new-array p0, p1, [B

    .line 106
    const/4 v1, 0x0

    move v2, v1

    .line 107
    :goto_9
    if-ge v2, p1, :cond_15

    sub-int v3, p1, v2

    invoke-virtual {v0, p0, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3

    if-lez v3, :cond_15

    add-int/2addr v2, v3

    goto :goto_9

    .line 108
    :cond_15
    new-instance p1, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p0, v1, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_24

    .line 109
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 108
    return-object p0

    .line 104
    :catchall_24
    move-exception p0

    :try_start_25
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_2d

    :catchall_29
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2d
    throw p0
.end method

.method private static top(Ljava/util/Map;I)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 272
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 273
    new-instance p0, Lcom/samsung/android/settings/extended/ui/K4Wake$$ExternalSyntheticLambda1;

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Wake$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-interface {v0, p0}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 274
    new-instance p0, Lcom/samsung/android/settings/extended/ui/K4Wake$$ExternalSyntheticLambda2;

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Wake$$ExternalSyntheticLambda2;-><init>(I)V

    invoke-interface {v0, p0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 278
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 279
    const/4 p1, 0x5

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_30
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_74

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 280
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_47

    const/16 v2, 0x2b

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 281
    :cond_47
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [J

    const/4 v5, 0x1

    aget-wide v4, v4, v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    aget-wide v3, v0, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 282
    goto :goto_30

    .line 283
    :cond_74
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_7d

    const-string p0, "none"

    goto :goto_81

    :cond_7d
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_81
    return-object p0
.end method

.method private static write(Ljava/io/File;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 313
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 314
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_19

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_19

    :cond_11
    new-instance p0, Ljava/io/IOException;

    const-string p1, "k4wake"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 315
    :cond_19
    :goto_19
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".part"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 316
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 317
    :try_start_3a
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_43
    .catchall {:try_start_3a .. :try_end_43} :catchall_5a

    .line 318
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 319
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/nio/file/CopyOption;

    const/4 v1, 0x0

    sget-object v2, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v2, v0, v1

    invoke-static {p1, p0, v0}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    .line 320
    return-void

    .line 316
    :catchall_5a
    move-exception p0

    :try_start_5b
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_5f

    goto :goto_63

    :catchall_5f
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_63
    throw p0
.end method
