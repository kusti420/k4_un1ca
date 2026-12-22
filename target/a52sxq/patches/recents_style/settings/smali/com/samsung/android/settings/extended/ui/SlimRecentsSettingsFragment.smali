.class public Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingsFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "SlimRecentsSettingsFragment.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public getLogTag()Ljava/lang/String;
    .locals 0

    const-string p0, "SlimRecentsSettings"

    return-object p0
.end method

.method public getMetricsCategory()I
    .locals 0

    const/16 p0, 0x2e8

    return p0
.end method

.method public getPreferenceScreenResId()I
    .locals 1

    const-string p0, "xml"

    const-string v0, "sec_ext_slim_recents_settings"

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method
