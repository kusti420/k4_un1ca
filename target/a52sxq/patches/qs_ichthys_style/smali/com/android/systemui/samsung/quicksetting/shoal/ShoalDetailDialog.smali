.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;
.super Ljava/lang/Object;
.source "ShoalDetailDialog.java"

# interfaces
.implements Lcom/android/systemui/plugins/qs/QSTile$Callback;


# static fields
.field private static current:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;


# instance fields
.field private final adapter:Lcom/android/systemui/plugins/qs/DetailAdapter;

.field private final dialog:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

.field private final main:Landroid/os/Handler;

.field private syncing:Z

.field private final tile:Lcom/android/systemui/plugins/qs/QSTile;

.field private final toggle:Landroid/widget/Switch;

.field private final toggleLabel:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$PjzgfxQUd4TAHHFnmMOmOw8tl_U(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->sync()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetdialog(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;)Lcom/android/systemui/statusbar/phone/SystemUIDialog;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dialog:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    return-object p0
.end method

.method private constructor <init>(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/plugins/qs/DetailAdapter;)V
    .registers 12

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->main:Landroid/os/Handler;

    .line 70
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 71
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    .line 72
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->adapter:Lcom/android/systemui/plugins/qs/DetailAdapter;

    .line 73
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "style"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Theme.SystemUI.Dialog"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 74
    new-instance v2, Landroid/content/res/Configuration;

    invoke-direct {v2}, Landroid/content/res/Configuration;-><init>()V

    .line 75
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v3, v3, -0x31

    or-int/lit8 v3, v3, 0x20

    iput v3, v2, Landroid/content/res/Configuration;->uiMode:I

    .line 77
    new-instance v3, Landroid/view/ContextThemeWrapper;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v4}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 78
    invoke-virtual {v3, v2}, Landroid/view/ContextThemeWrapper;->applyOverrideConfiguration(Landroid/content/res/Configuration;)V

    .line 79
    new-instance v0, Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    const/4 v2, 0x1

    invoke-direct {v0, v3, v1, v2}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;-><init>(Landroid/content/Context;IZ)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dialog:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    .line 80
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dialog:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 81
    invoke-interface {p3}, Lcom/android/systemui/plugins/qs/DetailAdapter;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    .line 82
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dialog:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    if-eqz v1, :cond_5c

    move-object v5, v1

    goto :goto_60

    :cond_5c
    invoke-interface {p2}, Lcom/android/systemui/plugins/qs/QSTile;->getTileLabel()Ljava/lang/CharSequence;

    move-result-object v5

    :goto_60
    invoke-virtual {v3, v5}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 84
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 85
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$1;

    invoke-direct {v5, p0, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;Landroid/content/Context;Landroid/widget/LinearLayout;)V

    .line 96
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 97
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V

    invoke-static {v5, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->onScreenChange(Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    .line 102
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 103
    const/16 p1, 0x10

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 104
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->toggleLabel:Landroid/widget/TextView;

    .line 105
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->toggleLabel:Landroid/widget/TextView;

    const/4 v2, 0x2

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {p1, v2, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 106
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->toggleLabel:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {v2, v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    new-instance p1, Landroid/widget/Switch;

    invoke-direct {p1, v0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->toggle:Landroid/widget/Switch;

    .line 109
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->toggle:Landroid/widget/Switch;

    if-eqz v1, :cond_a8

    goto :goto_ac

    :cond_a8
    invoke-interface {p2}, Lcom/android/systemui/plugins/qs/QSTile;->getTileLabel()Ljava/lang/CharSequence;

    move-result-object v1

    :goto_ac
    invoke-virtual {p1, v1}, Landroid/widget/Switch;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 110
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->toggle:Landroid/widget/Switch;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;)V

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p1, v1, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->toggle:Landroid/widget/Switch;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;Lcom/android/systemui/plugins/qs/DetailAdapter;)V

    invoke-virtual {p1, v2}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 126
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 127
    const/4 v2, 0x0

    invoke-interface {p3, v0, v2, p1}, Lcom/android/systemui/plugins/qs/DetailAdapter;->createDetailView(Landroid/content/Context;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 128
    if-eqz v2, :cond_f9

    .line 129
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-nez v3, :cond_e9

    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 130
    :cond_e9
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$2;

    invoke-direct {v2, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;Landroid/content/Context;)V

    .line 149
    invoke-virtual {v2, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 150
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v1, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    :cond_f9
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dialog:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    invoke-virtual {p1, v5}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->setView(Landroid/view/View;)V

    .line 155
    invoke-interface {p3}, Lcom/android/systemui/plugins/qs/DetailAdapter;->getSettingsIntent()Landroid/content/Intent;

    move-result-object p1

    .line 156
    if-eqz p1, :cond_11b

    .line 158
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dialog:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    invoke-interface {p3}, Lcom/android/systemui/plugins/qs/DetailAdapter;->getSettingsText()I

    move-result v3

    const-string v4, "notification_more_settings"

    const-string v5, "Settings"

    invoke-static {v0, v3, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->text(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v3

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;Landroid/content/Intent;)V

    const/4 p1, -0x3

    invoke-virtual {v2, p1, v3, v4}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 161
    :cond_11b
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dialog:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    invoke-interface {p3}, Lcom/android/systemui/plugins/qs/DetailAdapter;->getDoneText()I

    move-result p3

    const-string v2, "quick_settings_done"

    const-string v3, "Done"

    invoke-static {v0, p3, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->text(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p3

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;)V

    invoke-virtual {p1, v1, p3, v0}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 163
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dialog:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda5;

    invoke-direct {p3, p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;Lcom/android/systemui/plugins/qs/QSTile;)V

    invoke-virtual {p1, p3}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 172
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dialog:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda6;

    invoke-direct {p3, p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;Lcom/android/systemui/plugins/qs/QSTile;)V

    invoke-virtual {p1, p3}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 181
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->sync()V

    .line 182
    return-void
.end method

.method private dismiss()V
    .registers 2

    .line 240
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dialog:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->dismiss()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 242
    goto :goto_7

    .line 241
    :catchall_6
    move-exception v0

    .line 243
    :goto_7
    return-void
.end method

.method private label(Z)V
    .registers 6

    .line 208
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dialog:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 209
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->toggleLabel:Landroid/widget/TextView;

    if-eqz p1, :cond_d

    const-string v2, "switch_bar_on"

    goto :goto_f

    :cond_d
    const-string v2, "switch_bar_off"

    :goto_f
    if-eqz p1, :cond_14

    const-string p1, "On"

    goto :goto_16

    :cond_14
    const-string p1, "Off"

    :goto_16
    const/4 v3, 0x0

    invoke-static {v0, v3, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->text(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 210
    return-void
.end method

.method private openSettings(Landroid/content/Intent;)V
    .registers 4

    .line 198
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->starter(Lcom/android/systemui/plugins/qs/QSTile;)Lcom/android/systemui/plugins/ActivityStarter;

    move-result-object v0

    .line 200
    if-eqz v0, :cond_16

    const/4 v1, 0x0

    :try_start_9
    invoke-interface {v0, p1, v1}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/content/Intent;I)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_d

    goto :goto_16

    .line 201
    :catchall_d
    move-exception p1

    .line 202
    const-string v0, "ShoalQs"

    const-string v1, "detail dialog: settings"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_17

    .line 203
    :cond_16
    :goto_16
    nop

    .line 204
    :goto_17
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dismiss()V

    .line 205
    return-void
.end method

.method static show(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z
    .registers 8

    .line 50
    const-string v0, "detail dialog "

    const-string v1, "ShoalQs"

    const/4 v2, 0x0

    :try_start_5
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->getDetailAdapter()Lcom/android/systemui/plugins/qs/DetailAdapter;

    move-result-object v3

    .line 51
    if-nez v3, :cond_c

    return v2

    .line 52
    :cond_c
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->isDetailAvailable()Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_17

    .line 54
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->doDetailUnavailableAction()V

    .line 55
    return v5

    .line 57
    :cond_17
    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->current:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    if-eqz v4, :cond_20

    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->current:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    invoke-direct {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dismiss()V

    .line 58
    :cond_20
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    invoke-direct {v4, p0, p1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;-><init>(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/plugins/qs/DetailAdapter;)V

    .line 59
    sput-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->current:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    .line 60
    iget-object p0, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dialog:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->show()V

    .line 61
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_44
    .catchall {:try_start_5 .. :try_end_44} :catchall_45

    .line 62
    return v5

    .line 63
    :catchall_45
    move-exception p0

    .line 64
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 65
    return v2
.end method

.method private sync()V
    .registers 5

    .line 215
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->adapter:Lcom/android/systemui/plugins/qs/DetailAdapter;

    invoke-interface {v1}, Lcom/android/systemui/plugins/qs/DetailAdapter;->getToggleState()Ljava/lang/Boolean;

    move-result-object v1

    .line 216
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->toggle:Landroid/widget/Switch;

    invoke-virtual {v2}, Landroid/widget/Switch;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 217
    if-nez v1, :cond_17

    .line 218
    const/16 v1, 0x8

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 219
    return-void

    .line 221
    :cond_17
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 222
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->syncing:Z

    .line 223
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->toggle:Landroid/widget/Switch;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 224
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->toggle:Landroid/widget/Switch;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->adapter:Lcom/android/systemui/plugins/qs/DetailAdapter;

    invoke-interface {v3}, Lcom/android/systemui/plugins/qs/DetailAdapter;->getToggleEnabled()Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/Switch;->setEnabled(Z)V

    .line 225
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->syncing:Z

    .line 226
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->label(Z)V
    :try_end_3a
    .catchall {:try_start_1 .. :try_end_3a} :catchall_3b

    .line 230
    goto :goto_45

    .line 227
    :catchall_3b
    move-exception v1

    .line 228
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->syncing:Z

    .line 229
    const-string v0, "ShoalQs"

    const-string v2, "detail dialog: sync"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 231
    :goto_45
    return-void
.end method

.method private static text(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 6

    .line 186
    if-eqz p1, :cond_9

    :try_start_2
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_7

    return-object p0

    .line 187
    :catchall_7
    move-exception p1

    goto :goto_a

    .line 188
    :cond_9
    nop

    .line 190
    :goto_a
    :try_start_a
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, p2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 191
    if-eqz p1, :cond_1f

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_1e
    .catchall {:try_start_a .. :try_end_1e} :catchall_20

    return-object p0

    .line 193
    :cond_1f
    goto :goto_21

    .line 192
    :catchall_20
    move-exception p0

    .line 194
    :goto_21
    return-object p3
.end method


# virtual methods
.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalDetailDialog(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V
    .registers 4

    .line 98
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->current:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    if-ne v0, p0, :cond_f

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dialog:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->show(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    .line 99
    :cond_f
    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalDetailDialog(Landroid/view/View;)V
    .registers 2

    .line 112
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->toggle:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/Switch;->toggle()V

    return-void
.end method

.method synthetic lambda$new$2$com-android-systemui-samsung-quicksetting-shoal-ShoalDetailDialog(Lcom/android/systemui/plugins/qs/DetailAdapter;Landroid/widget/CompoundButton;Z)V
    .registers 5

    .line 116
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->syncing:Z

    if-eqz p2, :cond_5

    return-void

    .line 118
    :cond_5
    :try_start_5
    invoke-interface {p1, p3}, Lcom/android/systemui/plugins/qs/DetailAdapter;->setToggleState(Z)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 121
    goto :goto_11

    .line 119
    :catchall_9
    move-exception p1

    .line 120
    const-string p2, "ShoalQs"

    const-string v0, "detail dialog: toggle"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 122
    :goto_11
    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->label(Z)V

    .line 123
    return-void
.end method

.method synthetic lambda$new$3$com-android-systemui-samsung-quicksetting-shoal-ShoalDetailDialog(Landroid/content/Intent;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 159
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->openSettings(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$new$4$com-android-systemui-samsung-quicksetting-shoal-ShoalDetailDialog(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 162
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->dismiss()V

    return-void
.end method

.method synthetic lambda$new$5$com-android-systemui-samsung-quicksetting-shoal-ShoalDetailDialog(Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/DialogInterface;)V
    .registers 4

    .line 165
    const/4 p2, 0x1

    :try_start_1
    invoke-interface {p1, p2}, Lcom/android/systemui/plugins/qs/QSTile;->setDetailListening(Z)V

    .line 166
    invoke-interface {p1, p0}, Lcom/android/systemui/plugins/qs/QSTile;->addCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_8

    .line 169
    goto :goto_10

    .line 167
    :catchall_8
    move-exception p1

    .line 168
    const-string p2, "ShoalQs"

    const-string v0, "detail dialog: listen"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 170
    :goto_10
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->sync()V

    .line 171
    return-void
.end method

.method synthetic lambda$new$6$com-android-systemui-samsung-quicksetting-shoal-ShoalDetailDialog(Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/DialogInterface;)V
    .registers 4

    .line 174
    :try_start_0
    invoke-interface {p1, p0}, Lcom/android/systemui/plugins/qs/QSTile;->removeCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    .line 175
    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lcom/android/systemui/plugins/qs/QSTile;->setDetailListening(Z)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    .line 178
    goto :goto_10

    .line 176
    :catchall_8
    move-exception p1

    .line 177
    const-string p2, "ShoalQs"

    const-string v0, "detail dialog: stop listening"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 179
    :goto_10
    sget-object p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->current:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    if-ne p1, p0, :cond_17

    const/4 p1, 0x0

    sput-object p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->current:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;

    .line 180
    :cond_17
    return-void
.end method

.method public onStateChanged(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    .registers 3

    .line 235
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->main:Landroid/os/Handler;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 236
    return-void
.end method
