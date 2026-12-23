.class public final Lcom/android/systemui/k4/K4Watch;
.super Ljava/lang/Object;
.source "K4Watch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/k4/K4Watch$Session;,
        Lcom/android/systemui/k4/K4Watch$Read;,
        Lcom/android/systemui/k4/K4Watch$State;
    }
.end annotation


# static fields
.field private static final APK:[Ljava/lang/String;

.field private static final FONT:Ljava/lang/String; = "font_scale"

.field private static final HOTSPOT:Ljava/lang/String; = "android.net.wifi.WIFI_AP_STATE_CHANGED"

.field private static final PACKAGES:[Ljava/lang/String;

.field private static final PEAK:Ljava/lang/String; = "peak_refresh_rate"

.field private static final ROTATE:Ljava/lang/String; = "accelerometer_rotation"

.field private static final SWITCH:Ljava/lang/String; = "android.intent.action.USER_SWITCHED"

.field private static final TOUCH:Ljava/lang/String; = "auto_adjust_touch"

.field private static final UNKNOWN:Ljava/lang/String; = "unknown"


# instance fields
.field private final context:Landroid/content/Context;

.field private current:Lcom/android/systemui/k4/K4Watch$Session;

.field private final sink:Lcom/android/systemui/k4/K4Network$Sink;


# direct methods
.method static bridge synthetic -$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/k4/K4Watch;->context:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Watch$Session;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/k4/K4Watch;->current:Lcom/android/systemui/k4/K4Watch$Session;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsink(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Network$Sink;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/k4/K4Watch;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetAPK()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/android/systemui/k4/K4Watch;->APK:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetPACKAGES()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/android/systemui/k4/K4Watch;->PACKAGES:[Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 37
    const-string v0, "com.samsung.android.lool"

    const-string v1, "com.samsung.android.photoremasterservice"

    const-string v2, "com.sec.android.app.camera"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/k4/K4Watch;->PACKAGES:[Ljava/lang/String;

    .line 41
    const-string v0, "SmartManager_v5"

    const-string v1, "PhotoRemasterService"

    const-string v2, "SamsungCamera"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/k4/K4Watch;->APK:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Network$Sink;)V
    .registers 3

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch;->context:Landroid/content/Context;

    .line 56
    iput-object p2, p0, Lcom/android/systemui/k4/K4Watch;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    .line 57
    return-void
.end method


# virtual methods
.method public start()V
    .registers 3

    .line 60
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch;->current:Lcom/android/systemui/k4/K4Watch$Session;

    if-eqz v0, :cond_5

    return-void

    .line 61
    :cond_5
    new-instance v0, Lcom/android/systemui/k4/K4Watch$Session;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/systemui/k4/K4Watch$Session;-><init>(Lcom/android/systemui/k4/K4Watch;Lcom/android/systemui/k4/K4Watch-IA;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Watch;->current:Lcom/android/systemui/k4/K4Watch$Session;

    .line 62
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch;->current:Lcom/android/systemui/k4/K4Watch$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Watch$Session;->open()V

    .line 63
    return-void
.end method

.method public stop()V
    .registers 3

    .line 66
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch;->current:Lcom/android/systemui/k4/K4Watch$Session;

    .line 67
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/k4/K4Watch;->current:Lcom/android/systemui/k4/K4Watch$Session;

    .line 68
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Watch$Session;->close()V

    .line 69
    :cond_a
    return-void
.end method
