.class public final Lcom/samsung/android/settings/extended/ExtendedSettingsFragment$1;
.super Ljava/lang/Object;
.source "ExtendedSettingsFragment.java"

# interfaces
.implements Landroidx/appcompat/widget/PopupMenu$OnMenuItemClickListener;


# instance fields
.field public final synthetic this$0:Lcom/samsung/android/settings/extended/ExtendedSettingsFragment;


# direct methods
.method public constructor <init>(Lcom/samsung/android/settings/extended/ExtendedSettingsFragment;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ExtendedSettingsFragment$1;->this$0:Lcom/samsung/android/settings/extended/ExtendedSettingsFragment;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ExtendedSettingsFragment$1;->this$0:Lcom/samsung/android/settings/extended/ExtendedSettingsFragment;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :sec_ext_owner

    const/4 v0, 0x0

    return v0

    :sec_ext_owner

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ExtendedSettingsFragment$1;->this$0:Lcom/samsung/android/settings/extended/ExtendedSettingsFragment;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "power"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const-string p1, "download"

    goto :goto_0

    :cond_1
    const-string p1, "fastboot"

    goto :goto_0

    :cond_2
    const-string p1, "recovery"

    :goto_0
    invoke-virtual {p0, p1}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0
.end method
