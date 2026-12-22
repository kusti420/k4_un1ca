.class final Lcom/android/systemui/k4/K4Events$Allowed;
.super Ljava/lang/Object;
.source "K4Events.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Events;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Allowed"
.end annotation


# static fields
.field static final COUNT:Ljava/util/regex/Pattern;

.field static final KEY:Ljava/util/regex/Pattern;

.field static final VALUE:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 156
    const-string v0, "standby_wifi|standby|display|wifi_fw|wifi_loss|data_loss|data_cause|sim[01]?_loss|elapsed_ms|uptime_ms|suspend_ms|airplane|subscriptions|wifi|wifi_network|data|sim[01]?|(radio|svc|ps|rej|pdn|rat|vrat)[01]|data_slot|data_on|screen|wake|call|battery|charging|thermal|font_scale|rotation|tuning|touch_sensitivity|property|default_home|default_dialer|doze|permission|abyss|dex|package_version|camera|hotspot|update|watch|status_icons"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/k4/K4Events$Allowed;->KEY:Ljava/util/regex/Pattern;

    .line 157
    const-string v0, "on|off|connected|disconnected|present|absent|interactive|active|idle|low|normal|same|changed|good|bad|begin|end|ok|recovering|stuck|in|out|emergency|suspended|unavailable|none|cause_[0-9]{1,6}|[2-5]g|wifi|unknown|[0-6]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/k4/K4Events$Allowed;->VALUE:Ljava/util/regex/Pattern;

    .line 158
    const-string v0, "[0-9]{1,10}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/k4/K4Events$Allowed;->COUNT:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
