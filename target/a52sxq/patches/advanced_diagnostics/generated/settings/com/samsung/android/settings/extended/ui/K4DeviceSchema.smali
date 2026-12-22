.class final Lcom/samsung/android/settings/extended/ui/K4DeviceSchema;
.super Ljava/lang/Object;
.source "K4DeviceSchema.java"


# static fields
.field static final KEYS:[Ljava/lang/String;

.field static final RULES:[Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 43

    .line 8
    const-string v41, "storage_vendor"

    const-string v42, "param_byte0"

    const-string v1, "board_revision"

    const-string v2, "model"

    const-string v3, "bootloader"

    const-string v4, "bit"

    const-string v5, "firmware_family"

    const-string v6, "baseband"

    const-string v7, "baseband_expected"

    const-string v8, "csc"

    const-string v9, "omc"

    const-string v10, "country"

    const-string v11, "carrier_id"

    const-string v12, "sim_mode"

    const-string v13, "modem_slots"

    const-string v14, "framework_slots"

    const-string v15, "sim_model_gate"

    const-string v16, "kernel_running"

    const-string v17, "kernel_variant"

    const-string v18, "kernel_selected"

    const-string v19, "kernel_pending"

    const-string v20, "wlan_fw"

    const-string v21, "modem_fw"

    const-string v22, "tee_fw"

    const-string v23, "fingerprint_fw"

    const-string v24, "early_board_gate"

    const-string v25, "install_type"

    const-string v26, "update_from"

    const-string v27, "previous_boot_release"

    const-string v28, "root_manager"

    const-string v29, "module_count"

    const-string v30, "data_state"

    const-string v31, "language"

    const-string v32, "font_scale"

    const-string v33, "dark_mode"

    const-string v34, "navigation"

    const-string v35, "panel"

    const-string v36, "touch"

    const-string v37, "camera_rear"

    const-string v38, "camera_front"

    const-string v39, "camera_rear2"

    const-string v40, "battery_vendor"

    filled-new-array/range {v1 .. v42}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4DeviceSchema;->KEYS:[Ljava/lang/String;

    .line 52
    nop

    .line 53
    const-string v0, "[0-9]{1,2}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 54
    const-string v0, "SM-A528[BN]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 55
    const-string v0, "A528(?:BXX|BZT|NKS)[US][0-9A-Z][A-Z]{3}[0-9A-Z]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    .line 56
    const-string v4, "[0-9A-Z]"

    invoke-static {v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    .line 57
    const-string v5, "BXX|BZT|NKS"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    .line 58
    const-string v6, "A528(?:BXX|BZT|NKS)[US][0-9A-Z][A-Z]{3}[0-9A-Z](?:,A528(?:BXX|BZT|NKS)[US][0-9A-Z][A-Z]{3}[0-9A-Z])?"

    invoke-static {v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v6

    .line 59
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v7

    .line 60
    const-string v0, "[A-Z][A-Z0-9]{2}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v8

    .line 61
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v9

    .line 62
    const-string v10, "[A-Z]{2}"

    invoke-static {v10}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v10

    .line 63
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v11

    .line 64
    const-string v0, "ss|dsds|dsda"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v12

    .line 65
    const-string v0, "[12]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v13

    .line 66
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v14

    .line 67
    const-string v0, "1"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v15

    .line 68
    const-string v0, "[0-9]{1,2}[.][0-9]{1,3}[.][0-9]{1,4}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v16

    .line 69
    const-string v0, "6[.]12(-susfs)?|5[.]4(-rootfree)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v17

    .line 70
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v18

    .line 71
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v19

    .line 72
    const-string v0, "a528[bn]/rev([1-9]|1[01])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v20

    .line 73
    const-string v21, "modem"

    invoke-static/range {v21 .. v21}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v21

    .line 74
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v22

    .line 75
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v23

    .line 76
    const-string v0, "board54|legacy|own|rootfree"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v24

    .line 77
    const-string v0, "update"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v25

    .line 78
    const-string v0, "[0-9]{1,3}[.][0-9]{1,3}[.][0-9]{1,5}(?:-degoogled)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v26

    .line 79
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v27

    .line 80
    const-string v0, "resukisu|kernelsu|magisk|apatch|multiple"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v28

    .line 81
    const-string v0, "0|[1-9][0-9]{0,2}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v29

    .line 82
    const-string v0, "locked|unlocked"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v30

    .line 83
    const-string v0, "[a-z]{2,3}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v31

    .line 84
    const-string v0, "[0-4][.][0-9]{1,6}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v32

    .line 85
    const-string v0, "on|off"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v33

    .line 86
    const-string v0, "buttons|two_button|gestures"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v34

    .line 87
    const-string v0, "SDC_(?!000000|FFFFFF)[0-9A-F]{6}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v35

    .line 88
    const-string v0, "STM_TS|FTS5CU56A"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v36

    .line 89
    const-string v0, "SONY_IMX682|SLSI_S5KGW1P"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v37

    .line 90
    const-string v0, "SONY_IMX616|SLSI_S5KGD2"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v38

    .line 91
    const-string v0, "SLSI_S5K3L6"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v39

    .line 92
    const-string v0, "SDI|SAMSUNG|SAMSUNG SDI|ATL|BYD|LG|LGC|SCUD|SUNWODA|COSMX"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v40

    .line 93
    const-string v0, "SAMSUNG|SKHYNIX|SK HYNIX|HYNIX|MICRON|TOSHIBA|KIOXIA|WDC|SANDISK"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v41

    .line 94
    const-string v0, "[0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v42

    filled-new-array/range {v1 .. v42}, [Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4DeviceSchema;->RULES:[Ljava/util/regex/Pattern;

    .line 52
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
