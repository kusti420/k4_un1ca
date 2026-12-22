.class public Lcom/samsung/android/settings/extended/ui/ShoalPageEntryController;
.super Lcom/samsung/android/settings/extended/ui/UISettingsPreferenceController;
.source "ShoalPageEntryController.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/ui/UISettingsPreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getSummary()Ljava/lang/CharSequence;
    .locals 3

    new-instance v0, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/ShoalPageEntryController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/ShoalPageEntryController;->getPreferenceKey()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/ui/ShoalQsStyleController;->isChecked()Z

    move-result v0

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/ShoalPageEntryController;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    const-string v0, "switch_on_text"

    goto :goto_0

    :cond_0
    const-string v0, "switch_off_text"

    :goto_0
    const-string v1, "string"

    invoke-static {v1, v0}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method
