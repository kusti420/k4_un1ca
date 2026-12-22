.class public final Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;
.super Ljava/lang/Object;
.source "AbyssPowerMenuAction.java"

# Power menu "Abyss" (target/a52sxq/patches/abyss/power_menu.sh). One object is both the creation strategy
# (GlobalActionsFeatureFactory.createActionsCreationStrategies adds it to its list, the presenter calls onCreateActions
# every time the menu is built) and the action's view model. Nothing about Abyss itself lives here: onPress only starts
# the entry app's EnterCountdownActivity, which runs the same Enter.request as the app's own "Enter Abyss".
#
# The five quoted literals marked (*) are replaced by power_menu.sh; keep each exactly once in this file.
#
# Java equivalent:
#   onCreateActions(ga): if (!isAvailable()) return; icon = drawable k4_ic_do_abyss, by name;
#       info = new ActionInfo(name "abyss", label "Abyss", description, icon, CENTER_ICON_4P_VIEW); ga.addAction(this);
#   onPress(): if (confirm prop != "0" && !ga.isActionConfirming()) { ga.confirmAction(this); return; }   // as Restart
#       if (monkey) return; activityStarter.postStartActivityDismissingKeyguard(intent(), 0); ga.dismissDialog(true);

# interfaces
.implements Lcom/samsung/android/globalactions/presentation/strategies/ActionsCreationStrategy;
.implements Lcom/samsung/android/globalactions/presentation/viewmodel/ActionViewModel;


# instance fields
.field private final mConditionChecker:Lcom/samsung/android/globalactions/util/ConditionChecker;

.field private final mContext:Landroid/content/Context;

.field private mGlobalActions:Lcom/samsung/android/globalactions/presentation/SamsungGlobalActions;

.field private mInfo:Lcom/samsung/android/globalactions/presentation/viewmodel/ActionInfo;

.field private final mUtilFactory:Lcom/samsung/android/globalactions/util/UtilFactory;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/android/globalactions/util/ConditionChecker;Lcom/samsung/android/globalactions/util/UtilFactory;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->mConditionChecker:Lcom/samsung/android/globalactions/util/ConditionChecker;

    iput-object p3, p0, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->mUtilFactory:Lcom/samsung/android/globalactions/util/UtilFactory;

    return-void
.end method

# new Intent(ACTION).setPackage(PACKAGE).addFlags(FLAG_ACTIVITY_NEW_TASK)
.method private static intent()Landroid/content/Intent;
    .locals 2

    new-instance v0, Landroid/content/Intent;

    # (*) action
    const-string v1, "org.ichthys.abyss.action.ENTER_COUNTDOWN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    # (*) package
    const-string v1, "org.ichthys.abyss"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    return-object v0
.end method

.method private is(Lcom/samsung/android/globalactions/util/SystemConditions;)Z
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->mConditionChecker:Lcom/samsung/android/globalactions/util/ConditionChecker;

    invoke-interface {v0, p1}, Lcom/samsung/android/globalactions/util/ConditionChecker;->isEnabled(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

# Shown when: Abyss is turned on (persist.abyss.enabled is "1"); the switch property is not "0"; the owner (user 0) is in front and unlocked; not on a locked secure
# lock screen (IS_SECURE_KEYGUARD = isDeviceSecure && keyguard locked, Samsung's own rule in LockdownModeStrategy /
# DataModeActionViewModel); none of the states in which SideKeyStrategy hides its settings button; not in safe mode;
# the entry app is on the system image and enabled (MATCH_SYSTEM_ONLY: a user-installed app reusing the package name
# never gets the button) and SystemUI really holds the app's signature permission.
.method private isAvailable()Z
    .locals 5

    const-string v4, "AbyssPowerMenu"

    :try_start_0
    # master switch (abyss.rc "DORMANT BY DEFAULT"; abyss_config_prop, readable here through sepolicy/abyss.cil).
    # Anything but "1" (unset, 0, or a denied read, which returns the default): no item.
    const-string v0, "persist.abyss.enabled"

    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_no

    # (*) switch property
    const-string v0, "persist.sys.abyss_power_menu"

    const-string v1, "1"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_no

    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v0

    if-nez v0, :cond_no

    sget-object v0, Lcom/samsung/android/globalactions/util/SystemConditions;->IS_USER_UNLOCKED:Lcom/samsung/android/globalactions/util/SystemConditions;

    invoke-direct {p0, v0}, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->is(Lcom/samsung/android/globalactions/util/SystemConditions;)Z

    move-result v0

    if-eqz v0, :cond_no

    sget-object v0, Lcom/samsung/android/globalactions/util/SystemConditions;->IS_SECURE_KEYGUARD:Lcom/samsung/android/globalactions/util/SystemConditions;

    invoke-direct {p0, v0}, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->is(Lcom/samsung/android/globalactions/util/SystemConditions;)Z

    move-result v0

    if-nez v0, :cond_no

    sget-object v0, Lcom/samsung/android/globalactions/util/SystemConditions;->IS_FMM_LOCKED:Lcom/samsung/android/globalactions/util/SystemConditions;

    invoke-direct {p0, v0}, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->is(Lcom/samsung/android/globalactions/util/SystemConditions;)Z

    move-result v0

    if-nez v0, :cond_no

    sget-object v0, Lcom/samsung/android/globalactions/util/SystemConditions;->IS_KNOXGUARD_LOCKED:Lcom/samsung/android/globalactions/util/SystemConditions;

    invoke-direct {p0, v0}, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->is(Lcom/samsung/android/globalactions/util/SystemConditions;)Z

    move-result v0

    if-nez v0, :cond_no

    sget-object v0, Lcom/samsung/android/globalactions/util/SystemConditions;->IS_EMERGENCY_MODE:Lcom/samsung/android/globalactions/util/SystemConditions;

    invoke-direct {p0, v0}, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->is(Lcom/samsung/android/globalactions/util/SystemConditions;)Z

    move-result v0

    if-nez v0, :cond_no

    sget-object v0, Lcom/samsung/android/globalactions/util/SystemConditions;->IS_IN_LOCK_TASK_MODE:Lcom/samsung/android/globalactions/util/SystemConditions;

    invoke-direct {p0, v0}, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->is(Lcom/samsung/android/globalactions/util/SystemConditions;)Z

    move-result v0

    if-nez v0, :cond_no

    sget-object v0, Lcom/samsung/android/globalactions/util/SystemConditions;->IS_REPAIR_MODE:Lcom/samsung/android/globalactions/util/SystemConditions;

    invoke-direct {p0, v0}, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->is(Lcom/samsung/android/globalactions/util/SystemConditions;)Z

    move-result v0

    if-nez v0, :cond_no

    sget-object v0, Lcom/samsung/android/globalactions/util/SystemConditions;->IS_SECURE_LOCK_DEVICE_ENABLED:Lcom/samsung/android/globalactions/util/SystemConditions;

    invoke-direct {p0, v0}, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->is(Lcom/samsung/android/globalactions/util/SystemConditions;)Z

    move-result v0

    if-nez v0, :cond_no

    iget-object v0, p0, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/PackageManager;->isSafeMode()Z

    move-result v2

    if-nez v2, :cond_no

    invoke-static {}, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->intent()Landroid/content/Intent;

    move-result-object v2

    # PackageManager.MATCH_SYSTEM_ONLY
    const/high16 v3, 0x100000

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    if-eqz v1, :cond_no

    # (*) permission
    const-string v1, "org.ichthys.abyss.permission.ENTER"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_yes

    const-string v0, "the entry app is installed but SystemUI does not hold its ENTER permission, no Abyss button"

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_no
    const/4 v0, 0x0

    return v0

    :cond_yes
    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    const-string v1, "Abyss lookup failed"

    invoke-static {v4, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return v0
.end method


# The confirm line in the phone's language: SystemUI string added by power_menu.sh, English if it is missing.
.method private confirmText()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "k4_abyss_power_menu_confirm"

    const-string v3, "string"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_found

    const-string v0, "Tap again to enter Abyss"

    return-object v0

    :cond_found
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getActionInfo()Lcom/samsung/android/globalactions/presentation/viewmodel/ActionInfo;
    .locals 1

    iget-object v0, p0, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->mInfo:Lcom/samsung/android/globalactions/presentation/viewmodel/ActionInfo;

    return-object v0
.end method

# ActionsCreationStrategy. The strategies run before createDefaultActions and getValidActions sorts (stable) by view
# type: Power off is 1P, Restart 3P, Emergency call / Emergency mode 4P. 4P added first = right after Restart.
.method public onCreateActions(Lcom/samsung/android/globalactions/presentation/SamsungGlobalActions;)V
    .locals 4

    invoke-direct {p0}, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "k4_ic_do_abyss"

    const-string v3, "drawable"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "AbyssPowerMenu"

    const-string v1, "drawable k4_ic_do_abyss is missing, no Abyss button"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    new-instance v1, Lcom/samsung/android/globalactions/presentation/viewmodel/ActionInfo;

    invoke-direct {v1}, Lcom/samsung/android/globalactions/presentation/viewmodel/ActionInfo;-><init>()V

    const-string v2, "abyss"

    invoke-virtual {v1, v2}, Lcom/samsung/android/globalactions/presentation/viewmodel/ActionInfo;->setName(Ljava/lang/String;)V

    const-string v2, "Abyss"

    invoke-virtual {v1, v2}, Lcom/samsung/android/globalactions/presentation/viewmodel/ActionInfo;->setLabel(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->confirmText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/globalactions/presentation/viewmodel/ActionInfo;->setDescription(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lcom/samsung/android/globalactions/presentation/viewmodel/ActionInfo;->setIcon(I)V

    sget-object v0, Lcom/samsung/android/globalactions/presentation/viewmodel/ViewType;->CENTER_ICON_4P_VIEW:Lcom/samsung/android/globalactions/presentation/viewmodel/ViewType;

    invoke-virtual {v1, v0}, Lcom/samsung/android/globalactions/presentation/viewmodel/ActionInfo;->setViewType(Lcom/samsung/android/globalactions/presentation/viewmodel/ViewType;)V

    iput-object v1, p0, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->mInfo:Lcom/samsung/android/globalactions/presentation/viewmodel/ActionInfo;

    iput-object p1, p0, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->mGlobalActions:Lcom/samsung/android/globalactions/presentation/SamsungGlobalActions;

    invoke-interface {p1, p0}, Lcom/samsung/android/globalactions/presentation/SamsungGlobalActions;->addAction(Lcom/samsung/android/globalactions/presentation/viewmodel/ActionViewModel;)V

    return-void
.end method

# First tap: Samsung's confirm view (RestartActionViewModel.onPress does the same isActionConfirming/confirmAction
# pair), unless the confirm property is "0". Second tap: start the countdown screen the way SideKeyActionViewModel
# starts its settings (a non-secure lock screen is dismissed first), then close the menu.
.method public onPress()V
    .locals 4

    iget-object v0, p0, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->mGlobalActions:Lcom/samsung/android/globalactions/presentation/SamsungGlobalActions;

    if-nez v0, :cond_0

    return-void

    :cond_0
    # (*) confirm property
    const-string v1, "persist.sys.abyss_power_menu_confirm"

    const-string v2, "1"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "0"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {v0}, Lcom/samsung/android/globalactions/presentation/SamsungGlobalActions;->isActionConfirming()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {v0, p0}, Lcom/samsung/android/globalactions/presentation/SamsungGlobalActions;->confirmAction(Lcom/samsung/android/globalactions/presentation/viewmodel/ActionViewModel;)V

    return-void

    :cond_1
    invoke-static {}, Landroid/app/ActivityManager;->isUserAMonkey()Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    :cond_2
    invoke-static {}, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->intent()Landroid/content/Intent;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->mUtilFactory:Lcom/samsung/android/globalactions/util/UtilFactory;

    const-class v3, Lcom/android/systemui/globalactions/util/ActivityStarterWrapper;

    invoke-interface {v2, v3}, Lcom/samsung/android/globalactions/util/UtilFactory;->get(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/globalactions/util/ActivityStarterWrapper;

    iget-object v2, v2, Lcom/android/systemui/globalactions/util/ActivityStarterWrapper;->mActivityStarter:Lcom/android/systemui/plugins/ActivityStarter;

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/content/Intent;I)V

    const-string v1, "AbyssPowerMenu"

    const-string v2, "starting the Abyss enter countdown"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/samsung/android/globalactions/presentation/SamsungGlobalActions;->dismissDialog(Z)V

    return-void
.end method

.method public setActionInfo(Lcom/samsung/android/globalactions/presentation/viewmodel/ActionInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/globalactions/features/AbyssPowerMenuAction;->mInfo:Lcom/samsung/android/globalactions/presentation/viewmodel/ActionInfo;

    return-void
.end method
