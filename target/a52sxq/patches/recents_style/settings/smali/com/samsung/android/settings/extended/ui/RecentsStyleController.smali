.class public Lcom/samsung/android/settings/extended/ui/RecentsStyleController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "RecentsStyleController.java"


# static fields
.field static final OFF:Ljava/lang/String; = "off"

.field static final ON:Ljava/lang/String; = "slim"

.field static final PROP:Ljava/lang/String; = "persist.sys.recents_style"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/RecentsStyleController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x4

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isChecked()Z
    .locals 1

    const-string p0, "persist.sys.recents_style"

    invoke-static {p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "slim"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public setChecked(Z)Z
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/RecentsStyleController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-eqz p1, :cond_1

    const-string p0, "slim"

    goto :goto_0

    :cond_1
    const-string p0, "off"

    :goto_0
    const-string p1, "persist.sys.recents_style"

    invoke-static {p1, p0}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method
