.class public Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;
.super Lcom/android/settings/SettingsPreferenceFragment;
.source "HideDeveloperStatusFragment.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

.field public mContext:Landroid/content/Context;

.field public final mHideDeveloperStatusUtils:Lcom/samsung/android/core/compat/HideDeveloperStatusUtils;

.field public mLoadingViewController:Lcom/android/settings/widget/LoadingViewController;

.field public mSwitchBar:Lcom/android/settings/widget/SettingsMainSwitchBar;

.field public mSubmitting:Z

.field public mCurrentLoad:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/android/settings/SettingsPreferenceFragment;-><init>()V

    new-instance v0, Lcom/samsung/android/core/compat/HideDeveloperStatusUtils;

    invoke-direct {v0}, Lcom/samsung/android/core/compat/HideDeveloperStatusUtils;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mHideDeveloperStatusUtils:Lcom/samsung/android/core/compat/HideDeveloperStatusUtils;

    return-void
.end method


# virtual methods
.method public final getMetricsCategory()I
    .locals 0

    const/16 p0, 0x2e8

    return p0
.end method

.method public final onAttach(Landroid/content/Context;)V
    .locals 3

    invoke-super {p0, p1}, Lcom/android/settings/SettingsPreferenceFragment;->onAttach(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :done

    const-string v0, "sec_ext_hide_dev_list"
    const/4 v1, 0x0
    const/4 v2, 0x0
    invoke-static {p1, v0, v1, v2}, Lcom/samsung/android/settings/extended/SelectionSave;->update(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z
    move-result v0
    if-nez v0, :done
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->saveFailed()V

    :done
    return-void
.end method

.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mContext:Landroid/content/Context;

    const-string p1, "sec_ext_hide_dev"

    invoke-static {p0, p1, p2}, Lcom/samsung/android/settings/extended/ProfileSwitch;->write(Landroid/content/Context;Ljava/lang/String;I)Z

    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/android/settings/SettingsPreferenceFragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object p1, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/settings/Utils;->getListHorizontalPadding(Landroid/content/Context;Landroidx/core/graphics/Insets;)I

    move-result p1

    iget-object p0, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p1, v0}, Landroid/view/ViewGroup;->setPadding(IIII)V

    :cond_0
    return-void
.end method

.method public final onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    invoke-super {p0, p1, p2, p3}, Lcom/android/settings/SettingsPreferenceFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p3

    const-string v0, "id"

    const-string v1, "recycler_view"

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/view/View;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/View;->setImportantForAccessibility(I)V

    const-string v0, "layout"

    const-string v1, "camera_flash_notification_app_picker"

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    const p2, 0x102003f

    invoke-virtual {p3, p2}, Landroid/view/View;->requireViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string p2, "id"

    const-string v0, "app_picker_view"

    invoke-static {p2, v0}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->requireViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/picker/widget/SeslAppPickerListView;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    # long app names wrap to a second line (PickerTitles)
    invoke-static {p2}, Lcom/samsung/android/settings/extended/picker/PickerTitles;->wrap(Landroidx/recyclerview/widget/RecyclerView;)V

    iget-object p2, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mContext:Landroid/content/Context;

    invoke-static {p2, v1}, Lcom/android/settings/Utils;->getListHorizontalPadding(Landroid/content/Context;Landroidx/core/graphics/Insets;)I

    move-result p2

    iget-object v0, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    invoke-virtual {v0, p2, v1, p2, v1}, Landroid/view/ViewGroup;->setPadding(IIII)V

    iget-object p2, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    invoke-virtual {p2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    iget-object p2, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroidx/picker/widget/SeslAppPickerView;->setAppListOrder(I)V

    iget-object p2, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    new-instance v0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment$1;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment$1;-><init>(Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;)V

    iput-object v0, p2, Landroidx/picker/widget/SeslAppPickerView;->mOnStateChangeListener:Landroidx/picker/widget/AppPickerState$OnStateChangeListener;

    const-string p2, "id"

    const-string v1, "loading_container"

    invoke-static {p2, v1}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p3, p2}, Landroid/view/View;->requireViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v1, Lcom/android/settings/widget/LoadingViewController;

    const/4 v0, 0x0

    invoke-direct {v1, p2, p1, v0}, Lcom/android/settings/widget/LoadingViewController;-><init>(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    iput-object v1, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mLoadingViewController:Lcom/android/settings/widget/LoadingViewController;

    # One UI 9: SettingsActivity has no switch bar any more; fragments with a main switch inflate
    # sec_settings_main_switch_bar themselves and insert it above the list (see ToggleBackupSettingFragment)
    iget-object p2, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const-string v0, "layout"

    const-string v1, "sec_settings_main_switch_bar"

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    move-object p2, p3

    check-cast p2, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/settings/widget/SettingsMainSwitchBar;

    invoke-virtual {p2, p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mSwitchBar:Lcom/android/settings/widget/SettingsMainSwitchBar;

    iget-object p2, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const-string v0, "sec_ext_hide_dev"

    const/4 v1, 0x1

    invoke-static {p2, v0, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p2

    const/4 v1, 0x0

    if-nez p2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    :goto_0
    invoke-virtual {p1, v1}, Lcom/android/settings/widget/SettingsMainSwitchBar;->setChecked(Z)V

    iget-object p1, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mSwitchBar:Lcom/android/settings/widget/SettingsMainSwitchBar;

    invoke-virtual {p1, p0}, Lcom/samsung/android/settings/widget/SecMainSwitchBar;->addOnSwitchChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iget-object p0, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mSwitchBar:Lcom/android/settings/widget/SettingsMainSwitchBar;

    invoke-virtual {p0}, Landroidx/appcompat/widget/SeslSwitchBar;->show()V

    return-object p3
.end method

.method public final onDestroyView()V
    .locals 1

    invoke-super {p0}, Landroidx/preference/PreferenceFragmentCompat;->onDestroyView()V

    iget-object p0, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mSwitchBar:Lcom/android/settings/widget/SettingsMainSwitchBar;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/appcompat/widget/SeslSwitchBar;->hide()V

    :cond_0
    return-void
.end method

.method public final onPause()V
    .locals 1

    const/4 v0, 0x0
    iput-object v0, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mCurrentLoad:Ljava/lang/Runnable;
    invoke-super {p0}, Lcom/android/settings/SettingsPreferenceFragment;->onPause()V
    return-void
.end method

.method public final onResume()V
    .locals 2

    invoke-super {p0}, Lcom/android/settings/SettingsPreferenceFragment;->onResume()V
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :sec_ext_owner

    invoke-virtual {p0}, Lcom/android/settings/SettingsPreferenceFragment;->finishFragment()V

    return-void

    :sec_ext_owner
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->reloadSelections()V
    return-void
.end method

.method public final saveFailed()V
    .locals 2

    iget-object p0, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mContext:Landroid/content/Context;
    # SecSettings ai_assistants_voice_registration_failed_msg ("Something went wrong. Try again.")
    const v0, 0x7f1503b1
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    return-void
.end method

.method public final reloadSelections()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mLoadingViewController:Lcom/android/settings/widget/LoadingViewController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1}, Lcom/android/settings/widget/LoadingViewController;->handleLoadingContainer(ZZZ)V

    new-instance v0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment$$ExternalSyntheticLambda0;-><init>(Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;)V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mCurrentLoad:Ljava/lang/Runnable;
    invoke-static {v0}, Lcom/android/settingslib/utils/ThreadUtils;->postOnBackgroundThread(Ljava/lang/Runnable;)Lcom/google/common/util/concurrent/ListenableFuture;

    return-void
.end method
