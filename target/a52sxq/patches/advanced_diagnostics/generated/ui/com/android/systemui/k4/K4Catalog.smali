.class final Lcom/android/systemui/k4/K4Catalog;
.super Ljava/lang/Object;
.source "K4Catalog.java"


# static fields
.field static final LAB:Z

.field static final OWNER:Z

.field static final ROWS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 40

    .line 4
    const-string v0, "false"

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/android/systemui/k4/K4Catalog;->LAB:Z

    .line 5
    const-string v0, "owner_default_off"

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/android/systemui/k4/K4Catalog;->OWNER:Z

    .line 6
    const-string v38, "wifi_rx_stall\talways\twifi_rx\tok\tobserved\t0\tairplane,abyss,hotspot\twarn\tadvanced_diagnostics"

    const-string v39, "active_discharge\talways\tdrain\tok\tobserved\t0\tnone\twarn\tadvanced_diagnostics"

    const-string v1, "rescueparty\talways\trescueparty\tok\tboot\t0\tnone\tcritical\tabyss"

    const-string v2, "samsung_bootchecker\talways\tsamsung_bootchecker\tok\tboot\t0\tnone\tcritical\tabyss"

    const-string v3, "unexpected_reboot\talways\tunexpected_reboot\tok\tboot\t0\tplanned\tcritical\ttethering"

    const-string v4, "server_restart\talways\tsystem_server\tsingle\tboot\t0\tplanned\tcritical\tabyss"

    const-string v5, "crash\talways\tcrash\tok\tobserved\t0\tnone\terror\tadvanced_diagnostics"

    const-string v6, "share_empty\talways\tshare\tnonempty\texport\t0\tnone\terror\tadvanced_diagnostics"

    const-string v7, "status_icons\talways\tstatus_icons\tok\tawake\t0\tnone\terror\tstatusbar_icon_measure_cache"

    const-string v8, "package_version\talways\tpackage_version\tgood\tobserved\t0\tupdate\terror\tcamera_store_guard"

    const-string v9, "wake_timeout\talways\tscreen\ton\twake_request\t2000\tcancelled\terror\tcamera_stability"

    const-string v10, "sleep_blocked\talways\tsuspend\tsleeping\tscreen_off\t60000\tcharging,call,hotspot\twarn\twifi_wowlan_suspend"

    const-string v11, "wifi_loss\talways\twifi_network\tconnected\twifi_on\t30000\tairplane,abyss,hotspot\twarn\twifi_watchdog"

    const-string v12, "mobile_loss\talways\tdata\tconnected\tafter_connected\t30000\tairplane,abyss,call\twarn\tlegacy_data_call_list"

    const-string v13, "ims_loss\talways\tims\tregistered\tafter_registered\t30000\tairplane,abyss\twarn\tlegacy_data_call_list"

    const-string v14, "sim_loss\talways\tsim\tpresent\tafter_present\t10000\tairplane,abyss\terror\tlegacy_data_call_list"

    const-string v15, "sim0_loss\talways\tsim0\tpresent\tafter_present\t10000\tairplane,abyss\terror\tlegacy_data_call_list"

    const-string v16, "sim1_loss\talways\tsim1\tpresent\tafter_present\t10000\tairplane,abyss\terror\tlegacy_data_call_list"

    const-string v17, "property_changed\tunchanged\tproperty\tsame\tobserved\t0\tuser,settings,samsung,patch\twarn\tadvanced_diagnostics"

    const-string v18, "permission_changed\tunchanged\tpermission\tsame\tobserved\t0\tuser,settings,samsung,patch\twarn\tadvanced_diagnostics"

    const-string v19, "doze_changed\tunchanged\tdoze\tsame\tobserved\t0\tuser,settings,samsung,patch\twarn\tadvanced_diagnostics"

    const-string v20, "rotation_changed\tunchanged\trotation\tsame\tobserved\t0\tuser,settings,samsung,patch\twarn\tadvanced_diagnostics"

    const-string v21, "tuning_changed\tunchanged\ttuning\tsame\tobserved\t0\tuser,settings,samsung,patch\twarn\tadvanced_diagnostics"

    const-string v22, "default_home_changed\tunchanged\tdefault_home\tsame\tobserved\t0\tuser,settings,samsung,patch\twarn\tadvanced_diagnostics"

    const-string v23, "default_dialer_changed\tunchanged\tdefault_dialer\tsame\tobserved\t0\tuser,settings,samsung,patch\twarn\tadvanced_diagnostics"

    const-string v24, "font_scale_changed\tunchanged\tfont_scale\tsame\tobserved\t0\tuser,settings,samsung,patch\twarn\tadvanced_diagnostics"

    const-string v25, "abyss_restore\trestore\tabyss\twifi,sim,data,airplane\texit\t30000\tuser,settings\terror\tabyss"

    const-string v26, "hotspot_restore\trestore\thotspot\twifi,sim,data,airplane\texit\t30000\tuser,settings\terror\ttethering"

    const-string v27, "call_restore\trestore\tcall\twifi,sim,data,airplane\texit\t30000\tuser,settings\terror\tlegacy_data_call_list"

    const-string v28, "camera_restore\trestore\tcamera\twifi,sim,data,airplane\texit\t30000\tuser,settings\terror\tcamera_stability"

    const-string v29, "dex_restore\trestore\tdex\twifi,sim,data,airplane\texit\t30000\tuser,settings\terror\twireless_dex"

    const-string v30, "reboot_restore\trestore\treboot\twifi,sim,data,airplane\texit\t30000\tuser,settings\terror\tadvanced_diagnostics"

    const-string v31, "update_restore\trestore\tupdate\twifi,sim,data,airplane\texit\t30000\tuser,settings\terror\tdevicecare_local_schedule"

    const-string v32, "standby_wifi_loss\talways\tstandby_wifi\tok\tawake\t0\tairplane,hotspot,abyss\twarn\twifi_watchdog"

    const-string v33, "standby_no_suspend\talways\tstandby\tok\tawake\t0\tcharging,call,hotspot\twarn\twifi_wowlan_suspend"

    const-string v34, "display_stuck_off\talways\tdisplay\ton\tawake\t0\tnone\terror\tcamera_stability"

    const-string v35, "wifi_fw_stuck\talways\twifi_fw\tok\tawake\t0\tnone\terror\twifi_watchdog"

    const-string v36, "sim_boot_readiness\talways\tsim_boot\tok\tscreen_on\t60000\tairplane,abyss\terror\tadvanced_diagnostics"

    const-string v37, "wifi_unexpected_off\talways\twifi_off\tok\tscreen_on\t30000\tairplane,abyss,hotspot\twarn\tadvanced_diagnostics"

    filled-new-array/range {v1 .. v39}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/k4/K4Catalog;->ROWS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
