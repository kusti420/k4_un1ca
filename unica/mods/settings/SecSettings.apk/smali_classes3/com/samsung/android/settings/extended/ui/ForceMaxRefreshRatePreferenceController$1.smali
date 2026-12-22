.class public final Lcom/samsung/android/settings/extended/ui/ForceMaxRefreshRatePreferenceController$1;
.super Landroid/database/ContentObserver;
.source "ForceMaxRefreshRatePreferenceController.java"


# instance fields
.field public final synthetic this$0:Lcom/samsung/android/settings/extended/ui/ForceMaxRefreshRatePreferenceController;


# direct methods
.method public constructor <init>(Lcom/samsung/android/settings/extended/ui/ForceMaxRefreshRatePreferenceController;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/ForceMaxRefreshRatePreferenceController$1;->this$0:Lcom/samsung/android/settings/extended/ui/ForceMaxRefreshRatePreferenceController;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public final onChange(Z)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/ForceMaxRefreshRatePreferenceController$1;->this$0:Lcom/samsung/android/settings/extended/ui/ForceMaxRefreshRatePreferenceController;

    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/ForceMaxRefreshRatePreferenceController;->mPreference:Landroidx/preference/SecSwitchPreference;

    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/extended/ui/ForceMaxRefreshRatePreferenceController;->updateState(Landroidx/preference/Preference;)V

    return-void
.end method
