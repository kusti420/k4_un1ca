.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;
.super Ljava/lang/Object;
.source "ShoalColorDialogs.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;
    }
.end annotation


# static fields
.field static final EC_ADAPTIVE:Ljava/lang/String; = "blue_light_filter_adaptive_mode"

.field static final EC_ON:Ljava/lang/String; = "blue_light_filter"

.field static final EC_OPACITY:Ljava/lang/String; = "blue_light_filter_opacity"

.field static final EC_OPACITY_DEFAULT:I = 0x5

.field static final EC_OPACITY_MAX:I = 0xa

.field static final EC_PACKAGE:Ljava/lang/String; = "com.samsung.android.bluelightfilter"

.field static final EC_SCHEDULED:Ljava/lang/String; = "blue_light_filter_scheduled"

.field static final EC_SERVICE:Ljava/lang/String; = "com.samsung.android.bluelightfilter.BlueLightFilterService"

.field static final EC_TYPE:Ljava/lang/String; = "blue_light_filter_type"

.field static final RBC_COMPONENT:Ljava/lang/String; = "com.android.server.accessibility/ReduceBrightColors"

.field static final RBC_LEVEL:Ljava/lang/String; = "reduce_bright_colors_level"

.field static final RBC_ON:Ljava/lang/String; = "reduce_bright_colors_activated"

.field static final RBC_PERSIST:Ljava/lang/String; = "reduce_bright_colors_persist_across_reboots"

.field static final SHORTCUT_TARGETS:Ljava/lang/String; = "accessibility_shortcut_target_service"

.field private static current:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

.field private static eyeRequest:Ljava/lang/Object;

.field private static pendingClick:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetpendingClick()Ljava/lang/ref/WeakReference;
    .registers 1

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->pendingClick:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputpendingClick(Ljava/lang/ref/WeakReference;)V
    .registers 1

    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->pendingClick:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static bridge synthetic -$$Nest$smdispatchEye(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->dispatchEye(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smeyeComfortSet(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ZLandroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z[Z)Z
    .registers 7

    invoke-static/range {p0 .. p6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortSet(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ZLandroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z[Z)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smreadForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->readForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smsec(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sec(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smsetVolumeShortcut(Landroid/content/Context;ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->setVolumeShortcut(Landroid/content/Context;ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smvolumeShortcut(Landroid/content/ContentResolver;Z)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->volumeShortcut(Landroid/content/ContentResolver;Z)Z

    move-result p0

    return p0
.end method

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static column(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .registers 5

    .line 412
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 413
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 414
    const/high16 v1, 0x41c00000    # 24.0f

    invoke-static {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 415
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v0, v1, v2, v1, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 416
    return-object v0
.end method

.method private static dispatchEye(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z
    .registers 9

    .line 187
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 188
    :cond_8
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.samsung.android.bluelightfilter"

    const-string v4, "com.samsung.android.bluelightfilter.BlueLightFilterService"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    .line 189
    if-eqz p2, :cond_1f

    const/16 p2, 0x15

    goto :goto_21

    :cond_1f
    const/16 p2, 0x16

    :goto_21
    const-string v2, "BLUE_LIGHT_FILTER_SERVICE_TYPE"

    invoke-virtual {v0, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p2

    .line 191
    const/4 v0, 0x1

    :try_start_28
    const-class v2, Landroid/content/Context;

    const-string v3, "startServiceAsUser"

    const-class v4, Landroid/content/Intent;

    const-class v5, Landroid/os/UserHandle;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iget-object v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->handle:Landroid/os/UserHandle;

    filled-new-array {p2, v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 192
    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_42
    .catchall {:try_start_28 .. :try_end_42} :catchall_46

    if-eqz p0, :cond_45

    move v1, v0

    .line 191
    :cond_45
    return v1

    .line 193
    :catchall_46
    move-exception v2

    .line 194
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p1

    if-eqz p1, :cond_54

    invoke-virtual {p0, p2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object p0

    if-eqz p0, :cond_54

    move v1, v0

    :cond_54
    return v1
.end method

.method static extraDim(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z
    .registers 29

    .line 648
    move-object/from16 v5, p1

    const-string v6, "reduce_bright_colors_persist_across_reboots"

    const-string v7, "reduce_bright_colors_activated"

    const-string v8, "extra dim dialog"

    const-string v9, "ShoalQs"

    const/4 v10, 0x0

    :try_start_b
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 650
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->capture(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    move-result-object v2

    .line 651
    if-nez v2, :cond_16

    return v10

    .line 652
    :cond_16
    iget-object v1, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    .line 653
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 654
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->newDialog(Landroid/content/Context;)Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    move-result-object v13

    .line 655
    invoke-virtual {v13}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->getContext()Landroid/content/Context;

    move-result-object v15

    .line 656
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->theme(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v11

    .line 657
    const-string v0, "reduce_bright_colors_feature_name"

    const-string v1, "sec_reduce_bright_colors_feature_name"

    const-string v4, "Extra dim"

    .line 658
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v15, v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 657
    invoke-static {v15, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v12

    .line 659
    invoke-virtual {v13, v12}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 660
    invoke-static {v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v14

    .line 661
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda7;

    move-object/from16 v4, p0

    invoke-direct {v0, v13, v2, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/statusbar/phone/SystemUIDialog;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V

    invoke-static {v14, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->onScreenChange(Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    .line 664
    const/4 v0, 0x1

    new-array v1, v0, [Z

    aput-boolean v10, v1, v10

    .line 665
    invoke-static {v3, v7, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sec(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v16

    if-eqz v16, :cond_5b

    move v10, v0

    :cond_5b
    move/from16 v16, v0

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda8;

    move/from16 v25, v16

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda8;-><init>([ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V

    move-object/from16 v26, v1

    move-object v1, v0

    move-object/from16 v0, v26

    invoke-static {v14, v11, v12, v10, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->switchRow(Landroid/widget/LinearLayout;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;Ljava/lang/CharSequence;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v10

    .line 669
    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v14, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->gap(Landroid/widget/LinearLayout;F)V

    .line 670
    new-instance v20, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    const-string v4, "Intensity"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    new-instance v21, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda9;

    invoke-direct/range {v21 .. v21}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda9;-><init>()V

    const-string v4, "Dimmer"

    .line 671
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    const-string v4, "Brighter"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    const/16 v18, 0x0

    const/16 v19, 0x64

    move-object v4, v14

    move-object/from16 v14, v20

    const/16 v20, 0x1

    move-object/from16 v16, v11

    invoke-direct/range {v14 .. v23}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;Ljava/lang/CharSequence;IIILcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Format;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 672
    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 673
    invoke-static {v4, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->gap(Landroid/widget/LinearLayout;F)V

    .line 674
    const-string v1, "Keep on after restart"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 675
    move-object/from16 v21, v7

    const/4 v7, 0x0

    invoke-static {v3, v6, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sec(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v16

    if-eqz v16, :cond_b1

    move/from16 v7, v25

    goto :goto_b2

    :cond_b1
    const/4 v7, 0x0

    :goto_b2
    move-object/from16 v22, v6

    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda10;

    invoke-direct {v6, v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda10;-><init>([ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;)V

    invoke-static {v4, v11, v1, v7, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->switchRow(Landroid/widget/LinearLayout;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;Ljava/lang/CharSequence;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v6

    .line 696
    const-string v7, "Hold volume keys to toggle"

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 697
    move-object/from16 v20, v14

    new-instance v14, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;

    invoke-direct {v14, v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;[Z)V

    .line 698
    move-object/from16 v16, v0

    invoke-static {v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->-$$Nest$fgetsaved(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;)Z

    move-result v0

    invoke-static {v14}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v17, v3

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda11;

    invoke-direct {v3, v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;)V

    invoke-static {v4, v11, v7, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->switchRow(Landroid/widget/LinearLayout;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;Ljava/lang/CharSequence;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v0

    .line 699
    invoke-virtual {v10, v12}, Landroid/widget/Switch;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 700
    invoke-virtual {v6, v1}, Landroid/widget/Switch;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 701
    invoke-virtual {v0, v7}, Landroid/widget/Switch;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 702
    const-string v1, "Extra dim settings"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda12;

    invoke-direct {v3, v2, v5, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/statusbar/phone/SystemUIDialog;)V

    invoke-static {v4, v11, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->link(Landroid/widget/LinearLayout;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    .line 706
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->scroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v1

    invoke-virtual {v13, v1}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->setView(Landroid/view/View;)V

    .line 707
    const-string v1, "quick_settings_done"

    const-string v3, "Done"

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v15, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda13;

    invoke-direct {v3, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda13;-><init>(Lcom/android/systemui/statusbar/phone/SystemUIDialog;)V

    const/4 v4, -0x1

    invoke-virtual {v13, v4, v1, v3}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 709
    move-object/from16 v19, v0

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;

    move-object/from16 v4, p0

    move-object/from16 v3, v17

    move-object/from16 v1, v20

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V

    iput-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    .line 741
    new-instance v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda14;

    move-object/from16 v20, v1

    move-object v12, v2

    move-object/from16 v17, v6

    move-object v15, v10

    move-object/from16 v18, v14

    move-object/from16 v14, v16

    move-object/from16 v16, v3

    invoke-direct/range {v11 .. v20}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda14;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/statusbar/phone/SystemUIDialog;[ZLandroid/widget/Switch;Landroid/content/ContentResolver;Landroid/widget/Switch;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;Landroid/widget/Switch;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)V

    .line 753
    invoke-static/range {v21 .. v21}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "reduce_bright_colors_level"

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 754
    invoke-static/range {v22 .. v22}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v4, "accessibility_shortcut_target_service"

    invoke-static {v4}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    filled-new-array {v0, v1, v2, v4}, [Landroid/net/Uri;

    move-result-object v0

    .line 753
    const/4 v1, 0x0

    invoke-static {v13, v3, v11, v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->follow(Lcom/android/systemui/statusbar/phone/SystemUIDialog;Landroid/content/ContentResolver;Ljava/lang/Runnable;Ljava/lang/Runnable;[Landroid/net/Uri;)V

    .line 755
    invoke-virtual {v13}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->show()V

    .line 756
    invoke-static {v9, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_153
    .catchall {:try_start_b .. :try_end_153} :catchall_154

    .line 757
    return v25

    .line 758
    :catchall_154
    move-exception v0

    .line 759
    invoke-static {v9, v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 760
    const/16 v24, 0x0

    return v24
.end method

.method static eyeComfortAvailable(Landroid/content/Context;)Z
    .registers 3

    .line 70
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v1, "com.samsung.android.bluelightfilter"

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_c

    .line 71
    const/4 p0, 0x1

    return p0

    .line 72
    :catchall_c
    move-exception p0

    .line 73
    return v0
.end method

.method static eyeComfortMode(Landroid/content/ContentResolver;)I
    .registers 5

    .line 83
    const-string v0, "blue_light_filter_type"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 84
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortOn(Landroid/content/ContentResolver;)Z

    move-result v2

    .line 85
    const-string v3, "blue_light_filter_scheduled"

    invoke-static {p0, v3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v3, 0x1

    if-ne p0, v3, :cond_1a

    if-eq v0, v3, :cond_19

    const/4 p0, 0x2

    if-ne v0, p0, :cond_1a

    :cond_19
    move v1, v3

    .line 84
    :cond_1a
    invoke-static {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSteps;->nightMode(ZZ)I

    move-result p0

    return p0
.end method

.method static eyeComfortOn(Landroid/content/ContentResolver;)Z
    .registers 3

    .line 78
    const-string v0, "blue_light_filter"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_a

    const/4 v1, 0x1

    :cond_a
    return v1
.end method

.method private static eyeComfortSet(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ZLandroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z
    .registers 15

    .line 95
    nop

    .line 96
    if-eqz p5, :cond_e

    if-eqz p2, :cond_e

    if-eqz p1, :cond_e

    const/4 v0, 0x1

    new-array v1, v0, [Z

    const/4 v2, 0x0

    aput-boolean v0, v1, v2

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    move-object v8, v1

    .line 95
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    invoke-static/range {v2 .. v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortSet(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ZLandroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z[Z)Z

    move-result p0

    return p0
.end method

.method private static eyeComfortSet(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ZLandroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z[Z)Z
    .registers 18

    .line 101
    const-string v1, "eye comfort restore unconfirmed"

    const-string v2, "ShoalQs"

    const-string v3, "blue_light_filter"

    move-object v4, v2

    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 102
    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    const/4 v5, 0x0

    if-nez v0, :cond_13

    return v5

    .line 103
    :cond_13
    invoke-static {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->pendingFor(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;

    move-result-object v6

    .line 104
    const/4 v7, 0x1

    if-eqz p5, :cond_30

    if-eqz v6, :cond_30

    .line 105
    if-nez p2, :cond_2f

    iget-object p2, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->preview:[Z

    if-nez p2, :cond_23

    goto :goto_2f

    .line 107
    :cond_23
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda24;

    move-object v4, p0

    move-object v3, p1

    move-object v5, p3

    move-object v1, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda24;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;Lcom/android/systemui/plugins/qs/QSTile;Landroid/view/View;Landroid/content/Context;)V

    iput-object v0, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->completion:Ljava/lang/Runnable;

    .line 116
    return v7

    .line 105
    :cond_2f
    :goto_2f
    return v5

    .line 104
    :cond_30
    move-object v6, v2

    .line 119
    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortOn(Landroid/content/ContentResolver;)Z

    move-result v0

    if-ne v0, p2, :cond_3d

    if-eqz p5, :cond_3b

    if-nez p2, :cond_3c

    :cond_3b
    move v5, v7

    :cond_3c
    return v5

    .line 120
    :cond_3d
    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-nez v0, :cond_44

    return v5

    .line 121
    :cond_44
    if-eqz p1, :cond_56

    .line 122
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda25;

    move-object/from16 v4, p6

    invoke-direct {v5, v4, p4, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda25;-><init>([ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;)V

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move-object v2, p4

    invoke-static/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->queueEye(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z[ZLjava/lang/Runnable;)Z

    move-result p0

    return p0

    .line 130
    :cond_56
    nop

    .line 131
    nop

    .line 132
    nop

    .line 134
    const/4 p1, -0x1

    :try_start_5a
    invoke-static {v6, v3, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    .line 135
    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v8
    :try_end_62
    .catchall {:try_start_5a .. :try_end_62} :catchall_105

    .line 136
    xor-int/lit8 v9, v8, 0x1

    if-eqz v0, :cond_f1

    if-eqz v8, :cond_f1

    :try_start_68
    invoke-static {v6, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eq v0, p2, :cond_70

    goto/16 :goto_f1

    .line 137
    :cond_70
    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0
    :try_end_74
    .catchall {:try_start_68 .. :try_end_74} :catchall_ed

    .line 138
    xor-int/lit8 v9, v0, 0x1

    if-nez v0, :cond_8c

    .line 147
    if-eqz p5, :cond_8a

    if-eqz p2, :cond_8a

    .line 148
    if-eqz v0, :cond_85

    :try_start_7e
    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-eqz p0, :cond_85

    goto :goto_86

    :cond_85
    move v7, v5

    :goto_86
    invoke-static {v6, p4, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->undoPreview(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V
    :try_end_89
    .catchall {:try_start_7e .. :try_end_89} :catchall_144

    goto :goto_8b

    .line 149
    :cond_8a
    nop

    .line 138
    :goto_8b
    return v5

    .line 139
    :cond_8c
    nop

    .line 140
    :try_start_8d
    invoke-static {p3, p4, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->dispatchEye(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result v8
    :try_end_91
    .catchall {:try_start_8d .. :try_end_91} :catchall_e9

    .line 141
    if-nez v8, :cond_98

    :try_start_93
    const-string v10, "eye comfort service did not start"

    invoke-static {v4, v10}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    :cond_98
    if-eqz v0, :cond_a5

    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0
    :try_end_9e
    .catchall {:try_start_93 .. :try_end_9e} :catchall_a3

    if-nez v0, :cond_a1

    goto :goto_a5

    :cond_a1
    move v0, v5

    goto :goto_a6

    .line 147
    :catchall_a3
    move-exception v0

    goto :goto_eb

    .line 142
    :cond_a5
    :goto_a5
    move v0, v7

    .line 143
    :goto_a6
    if-eqz v8, :cond_ac

    if-nez v0, :cond_ac

    move v9, v7

    goto :goto_ad

    :cond_ac
    move v9, v5

    .line 144
    :goto_ad
    nop

    .line 147
    if-eqz p5, :cond_c2

    if-eqz p2, :cond_c2

    if-nez v9, :cond_c2

    .line 148
    if-nez v0, :cond_bd

    :try_start_b6
    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-eqz p0, :cond_bd

    goto :goto_be

    :cond_bd
    move v7, v5

    :goto_be
    invoke-static {v6, p4, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->undoPreview(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V

    goto :goto_e8

    .line 149
    :cond_c2
    if-nez v8, :cond_e8

    if-nez p5, :cond_e8

    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-eqz v0, :cond_e8

    .line 150
    invoke-static {v6, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, p2, :cond_e8

    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-eqz v0, :cond_e8

    .line 151
    sub-int/2addr v7, p2

    .line 152
    invoke-static {v6, v3, v7}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_e5

    invoke-static {v6, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-eq p0, v7, :cond_e8

    .line 153
    :cond_e5
    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    :cond_e8
    :goto_e8
    return v9

    .line 147
    :catchall_e9
    move-exception v0

    move v8, v5

    :goto_eb
    move v10, v7

    goto :goto_109

    :catchall_ed
    move-exception v0

    move v8, v5

    move v10, v8

    goto :goto_109

    :cond_f1
    :goto_f1
    if-eqz p5, :cond_103

    if-eqz p2, :cond_103

    .line 148
    if-eqz v8, :cond_fe

    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-eqz p0, :cond_fe

    goto :goto_ff

    :cond_fe
    move v7, v5

    :goto_ff
    invoke-static {v6, p4, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->undoPreview(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V

    goto :goto_104

    .line 149
    :cond_103
    nop

    .line 136
    :goto_104
    return v5

    .line 147
    :catchall_105
    move-exception v0

    move v8, v5

    move v9, v8

    move v10, v9

    :goto_109
    if-eqz p5, :cond_11b

    if-eqz p2, :cond_11b

    .line 148
    if-nez v9, :cond_116

    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-eqz p0, :cond_116

    goto :goto_117

    :cond_116
    move v7, v5

    :goto_117
    invoke-static {v6, p4, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->undoPreview(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V

    goto :goto_143

    .line 149
    :cond_11b
    if-eqz v10, :cond_143

    if-nez v8, :cond_143

    if-nez p5, :cond_143

    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v8

    if-eqz v8, :cond_143

    .line 150
    invoke-static {v6, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v8

    if-ne v8, p2, :cond_143

    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v2

    if-eqz v2, :cond_143

    .line 151
    sub-int/2addr v7, p2

    .line 152
    invoke-static {v6, v3, v7}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_140

    invoke-static {v6, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-eq p0, v7, :cond_143

    .line 153
    :cond_140
    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    :cond_143
    :goto_143
    throw v0
    :try_end_144
    .catchall {:try_start_b6 .. :try_end_144} :catchall_144

    .line 157
    :catchall_144
    move-exception v0

    move-object p0, v0

    .line 158
    const-string p1, "eye comfort on/off"

    invoke-static {v4, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 159
    return v5
.end method

.method static eyeComfortSetMode(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;I)V
    .registers 5

    .line 311
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->capture(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortSetMode(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/Runnable;)V

    .line 312
    return-void
.end method

.method static eyeComfortSetMode(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/Runnable;)V
    .registers 14

    .line 315
    if-eqz p3, :cond_43

    invoke-virtual {p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_43

    .line 316
    :cond_9
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sput-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeRequest:Ljava/lang/Object;

    .line 319
    :try_start_10
    iget-object v0, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 320
    const/4 v1, -0x1

    if-nez p2, :cond_21

    const-string v3, "blue_light_filter_scheduled"

    invoke-static {v0, p3, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->readForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v3

    move v7, v3

    goto :goto_22

    :cond_21
    move v7, v1

    .line 321
    :goto_22
    if-nez p2, :cond_2a

    const-string v1, "blue_light_filter"

    invoke-static {v0, p3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->readForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v1
    :try_end_2a
    .catchall {:try_start_10 .. :try_end_2a} :catchall_39

    :cond_2a
    move v8, v1

    .line 325
    nop

    .line 326
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda28;

    move-object v5, p0

    move-object v4, p1

    move v3, p2

    move-object v6, p4

    invoke-direct/range {v1 .. v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda28;-><init>(Ljava/lang/Object;ILcom/android/systemui/plugins/qs/QSTile;Landroid/view/View;Ljava/lang/Runnable;II)V

    invoke-static {p3, v4, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->requestEyeChange(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$EyeAction;)Z

    .line 388
    return-void

    .line 322
    :catchall_39
    move-exception v0

    move-object p0, v0

    .line 323
    const-string p1, "ShoalQs"

    const-string p2, "eye comfort snapshot"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 324
    return-void

    .line 315
    :cond_43
    :goto_43
    return-void
.end method

.method private static finishOff(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;ILjava/lang/Runnable;)Z
    .registers 7

    .line 292
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeRequest:Ljava/lang/Object;

    const/4 v1, 0x0

    if-eq p0, v0, :cond_6

    return v1

    .line 293
    :cond_6
    const/4 p0, 0x0

    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeRequest:Ljava/lang/Object;

    .line 295
    :try_start_9
    iget-object p0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 296
    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->eyeReady(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result p2

    if-eqz p2, :cond_33

    const-string p2, "blue_light_filter"

    .line 297
    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->readForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result p2

    if-gtz p2, :cond_33

    const-string p2, "blue_light_filter_scheduled"

    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->readForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result p0

    if-ne p0, p3, :cond_33

    .line 298
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-nez p0, :cond_2c

    goto :goto_33

    .line 301
    :cond_2c
    if-eqz p4, :cond_31

    invoke-interface {p4}, Ljava/lang/Runnable;->run()V
    :try_end_31
    .catchall {:try_start_9 .. :try_end_31} :catchall_34

    .line 302
    :cond_31
    const/4 p0, 0x1

    return p0

    .line 298
    :cond_33
    :goto_33
    return v1

    .line 303
    :catchall_34
    move-exception p0

    .line 304
    const-string p1, "ShoalQs"

    const-string p2, "eye comfort off"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 305
    return v1
.end method

.method private static finishOn(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Ljava/lang/Runnable;)V
    .registers 5

    .line 283
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeRequest:Ljava/lang/Object;

    if-eq p0, v0, :cond_5

    return-void

    .line 284
    :cond_5
    const/4 p0, 0x0

    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeRequest:Ljava/lang/Object;

    .line 285
    iget-object p0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 286
    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->eyeReady(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result p2

    if-eqz p2, :cond_29

    const-string p2, "blue_light_filter"

    const/4 v0, -0x1

    invoke-static {p0, p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 p2, 0x1

    if-ne p0, p2, :cond_29

    .line 287
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-eqz p0, :cond_29

    if-eqz p3, :cond_29

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 288
    :cond_29
    return-void
.end method

.method private static varargs follow(Lcom/android/systemui/statusbar/phone/SystemUIDialog;Landroid/content/ContentResolver;Ljava/lang/Runnable;Ljava/lang/Runnable;[Landroid/net/Uri;)V
    .registers 8

    .line 446
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$1;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, v1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$1;-><init>(Landroid/os/Handler;Ljava/lang/Runnable;)V

    .line 456
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;

    invoke-direct {v1, p4, p1, v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;-><init>([Landroid/net/Uri;Landroid/content/ContentResolver;Landroid/database/ContentObserver;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v1}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 464
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda27;

    invoke-direct {p2, p1, v0, p3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda27;-><init>(Landroid/content/ContentResolver;Landroid/database/ContentObserver;Ljava/lang/Runnable;Lcom/android/systemui/statusbar/phone/SystemUIDialog;)V

    invoke-virtual {p0, p2}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 478
    return-void
.end method

.method static synthetic lambda$extraDim$0(Lcom/android/systemui/statusbar/phone/SystemUIDialog;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V
    .registers 5

    .line 662
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->current:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    if-ne v0, p0, :cond_13

    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_13

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-eqz p0, :cond_13

    invoke-static {p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->extraDim(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    .line 663
    :cond_13
    return-void
.end method

.method static synthetic lambda$extraDim$1([ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Landroid/widget/CompoundButton;Z)V
    .registers 7

    .line 666
    const/4 p5, 0x0

    aget-boolean p0, p0, p5

    if-nez p0, :cond_1b

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-nez p0, :cond_c

    goto :goto_1b

    .line 667
    :cond_c
    const-string p0, "reduce_bright_colors_activated"

    invoke-static {p2, p0, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sec(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_15

    const/4 p5, 0x1

    :cond_15
    if-eq p5, p6, :cond_1a

    invoke-static {p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->click(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V

    .line 668
    :cond_1a
    return-void

    .line 666
    :cond_1b
    :goto_1b
    return-void
.end method

.method static synthetic lambda$extraDim$2([ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;Landroid/widget/CompoundButton;Z)V
    .registers 11

    .line 677
    const-string v0, "ShoalQs"

    const-string v1, "reduce_bright_colors_persist_across_reboots"

    const/4 v2, 0x0

    aget-boolean v3, p0, v2

    if-nez v3, :cond_4a

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v3

    if-nez v3, :cond_10

    goto :goto_4a

    .line 679
    :cond_10
    const/4 v3, 0x1

    if-eqz p4, :cond_15

    move v4, v3

    goto :goto_16

    :cond_15
    move v4, v2

    :goto_16
    :try_start_16
    invoke-static {p2, v1, v4}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v4

    if-nez v4, :cond_21

    .line 680
    const-string v4, "extra dim keep on rejected"

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_21
    .catchall {:try_start_16 .. :try_end_21} :catchall_22

    .line 684
    :cond_21
    goto :goto_28

    .line 682
    :catchall_22
    move-exception v4

    .line 683
    const-string v5, "extra dim keep on"

    invoke-static {v0, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 686
    :goto_28
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p1

    if-nez p1, :cond_2f

    return-void

    .line 687
    :cond_2f
    xor-int/lit8 p1, p4, 0x1

    invoke-static {p2, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sec(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_39

    move p1, v3

    goto :goto_3a

    :cond_39
    move p1, v2

    .line 688
    :goto_3a
    if-ne p1, p4, :cond_3d

    return-void

    .line 689
    :cond_3d
    aput-boolean v3, p0, v2

    .line 691
    :try_start_3f
    invoke-virtual {p3, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_46

    .line 693
    aput-boolean v2, p0, v2

    .line 694
    nop

    .line 695
    return-void

    .line 693
    :catchall_46
    move-exception p1

    aput-boolean v2, p0, v2

    .line 694
    throw p1

    .line 677
    :cond_4a
    :goto_4a
    return-void
.end method

.method static synthetic lambda$extraDim$3(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/statusbar/phone/SystemUIDialog;Landroid/view/View;)V
    .registers 4

    .line 703
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-eqz p0, :cond_10

    new-instance p0, Landroid/content/Intent;

    const-string p3, "android.settings.REDUCE_BRIGHT_COLORS_SETTINGS"

    invoke-direct {p0, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->start(Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Intent;)V

    .line 704
    :cond_10
    invoke-virtual {p2}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->dismiss()V

    .line 705
    return-void
.end method

.method static synthetic lambda$extraDim$4(Lcom/android/systemui/statusbar/phone/SystemUIDialog;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 708
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$extraDim$5(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/statusbar/phone/SystemUIDialog;[ZLandroid/widget/Switch;Landroid/content/ContentResolver;Landroid/widget/Switch;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;Landroid/widget/Switch;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)V
    .registers 10

    .line 742
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-nez p0, :cond_a

    .line 743
    invoke-virtual {p1}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->dismiss()V

    .line 744
    return-void

    .line 746
    :cond_a
    const/4 p0, 0x0

    const/4 p1, 0x1

    aput-boolean p1, p2, p0

    .line 747
    const-string v0, "reduce_bright_colors_activated"

    invoke-static {p4, v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sec(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_18

    move v0, p1

    goto :goto_19

    :cond_18
    move v0, p0

    :goto_19
    invoke-virtual {p3, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 748
    const-string p3, "reduce_bright_colors_persist_across_reboots"

    invoke-static {p4, p3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sec(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p3

    if-eqz p3, :cond_25

    goto :goto_26

    :cond_25
    move p1, p0

    :goto_26
    invoke-virtual {p5, p1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 749
    invoke-virtual {p6, p7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->sync(Landroid/widget/CompoundButton;)V

    .line 750
    aput-boolean p0, p2, p0

    .line 751
    const-string p1, "reduce_bright_colors_level"

    invoke-static {p4, p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sec(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSteps;->dimPercent(I)I

    move-result p0

    invoke-virtual {p8, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->setValue(I)V

    .line 752
    return-void
.end method

.method static synthetic lambda$eyeComfortSet$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;Lcom/android/systemui/plugins/qs/QSTile;Landroid/view/View;Landroid/content/Context;)V
    .registers 11

    .line 108
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-nez v0, :cond_b

    .line 109
    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->undoPreview(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V

    goto :goto_2e

    .line 110
    :cond_b
    invoke-static {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->eyeReady(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result p2

    if-eqz p2, :cond_2e

    const-string p2, "blue_light_filter"

    const/4 v0, -0x1

    invoke-static {p1, p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_2e

    .line 111
    const/4 v2, 0x0

    const/4 v5, 0x1

    const/4 v1, 0x0

    move-object v4, p0

    move-object v0, p3

    move-object v3, p4

    invoke-static/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortSet(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ZLandroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result p0

    if-nez p0, :cond_2e

    .line 112
    const-string p0, "ShoalQs"

    const-string p1, "eye comfort preview stop unconfirmed"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    :cond_2e
    :goto_2e
    return-void
.end method

.method static synthetic lambda$eyeComfortSet$1([ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;)V
    .registers 4

    .line 125
    if-eqz p0, :cond_15

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result p1

    if-eqz p1, :cond_12

    const-string p1, "blue_light_filter"

    const/4 v0, -0x1

    invoke-static {p2, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_15

    :cond_12
    const/4 p1, 0x0

    aput-boolean p1, p0, p1

    .line 126
    :cond_15
    return-void
.end method

.method static synthetic lambda$eyeComfortSetMode$0(Ljava/lang/Object;ILcom/android/systemui/plugins/qs/QSTile;Landroid/view/View;Ljava/lang/Runnable;IILcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z
    .registers 22

    .line 328
    move-object/from16 v1, p2

    move/from16 v0, p6

    move-object/from16 v2, p7

    const/4 v9, 0x0

    :try_start_7
    iget-object v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    .line 329
    move/from16 v5, p5

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 330
    sget-object v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeRequest:Ljava/lang/Object;

    if-ne p0, v6, :cond_125

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v6

    if-nez v6, :cond_1b

    goto/16 :goto_125

    .line 331
    :cond_1b
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->pendingFor(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;

    move-result-object v10
    :try_end_1f
    .catchall {:try_start_7 .. :try_end_1f} :catchall_126

    .line 332
    const/4 v6, 0x2

    const-string v8, "blue_light_filter_scheduled"

    const/4 v11, 0x1

    if-ne p1, v6, :cond_51

    .line 333
    :try_start_25
    const-string v12, "blue_light_filter_type"

    invoke-static {v4, v12, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v12

    .line 334
    invoke-static {v4, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v13

    if-ne v13, v11, :cond_35

    if-eq v12, v11, :cond_51

    if-eq v12, v6, :cond_51

    .line 335
    :cond_35
    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-eqz p0, :cond_50

    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    new-instance v0, Landroid/content/ComponentName;

    const-string v2, "com.android.settings"

    const-string v3, "com.android.settings.Settings$EyeComfortSettingsActivity"

    invoke-direct {v0, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->start(Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Intent;)V

    .line 337
    :cond_50
    return v11

    .line 340
    :cond_51
    if-eqz v10, :cond_72

    iget-boolean v6, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->on:Z

    if-eqz p1, :cond_59

    move v12, v11

    goto :goto_5a

    :cond_59
    move v12, v9

    :goto_5a
    if-eq v6, v12, :cond_72

    .line 342
    invoke-static {v4, v2, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->readForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v5

    .line 343
    invoke-virtual {v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->takeOver()V

    .line 344
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda2;

    move v7, p1

    move-object/from16 v6, p3

    move-object/from16 v8, p4

    move-object v3, v1

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/ContentResolver;ILandroid/view/View;ILjava/lang/Runnable;)V

    iput-object v0, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->completion:Ljava/lang/Runnable;
    :try_end_71
    .catchall {:try_start_25 .. :try_end_71} :catchall_126

    .line 350
    return v11

    .line 352
    :cond_72
    const-string v1, "blue_light_filter"

    if-nez p1, :cond_da

    .line 353
    :try_start_76
    invoke-static {v4, v2, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->readForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v6

    if-ne v6, v5, :cond_d9

    .line 354
    invoke-static {v4, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->readForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v1

    if-ne v1, v0, :cond_d9

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v1

    if-nez v1, :cond_89

    goto :goto_d9

    .line 355
    :cond_89
    if-eqz v10, :cond_99

    .line 356
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda3;

    move-object v1, p0

    move-object/from16 v3, p2

    move v4, v5

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;ILjava/lang/Runnable;)V

    iput-object v0, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->completion:Ljava/lang/Runnable;

    .line 357
    return v11

    .line 359
    :cond_99
    move-object v6, v3

    move v4, v5

    move-object/from16 v3, p2

    move-object/from16 v5, p4

    if-gtz v0, :cond_a6

    invoke-static {p0, v2, v3, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->finishOff(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;ILjava/lang/Runnable;)Z

    move-result p0

    return p0

    .line 360
    :cond_a6
    if-eqz v3, :cond_bc

    .line 361
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda4;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;ILjava/lang/Runnable;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p2

    move-object/from16 v2, p7

    move-object v5, v0

    move-object/from16 v0, p3

    invoke-static/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->queueEye(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z[ZLjava/lang/Runnable;)Z

    move-result p0

    return p0

    .line 364
    :cond_bc
    move v10, v4

    move-object v8, v5

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object/from16 v1, p2

    move-object/from16 v0, p3

    move-object/from16 v4, p7

    move-object v3, v6

    invoke-static/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortSet(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ZLandroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result v0

    move-object v3, v1

    move-object v2, v4

    if-eqz v0, :cond_d7

    .line 365
    invoke-static {p0, v2, v3, v10, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->finishOff(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;ILjava/lang/Runnable;)Z

    move-result p0

    if-eqz p0, :cond_d7

    move v9, v11

    goto :goto_d8

    :cond_d7
    nop

    .line 364
    :goto_d8
    return v9

    .line 354
    :cond_d9
    :goto_d9
    return v9

    .line 367
    :cond_da
    move-object/from16 v8, p4

    move-object v6, v3

    move-object/from16 v3, p2

    if-eqz v10, :cond_ec

    .line 368
    invoke-virtual {v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->takeOver()V

    .line 369
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, v2, v3, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Ljava/lang/Runnable;)V

    iput-object v0, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->completion:Ljava/lang/Runnable;

    .line 370
    return v11

    .line 371
    :cond_ec
    if-eqz v3, :cond_10f

    .line 372
    invoke-static {v4, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->readForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v0

    if-ne v0, v11, :cond_f8

    .line 373
    invoke-static {p0, v2, v3, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->finishOn(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Ljava/lang/Runnable;)V

    .line 374
    return v11

    .line 376
    :cond_f8
    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-nez v0, :cond_ff

    return v9

    .line 377
    :cond_ff
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda6;

    invoke-direct {v5, p0, v2, v3, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda6;-><init>(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Ljava/lang/Runnable;)V

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object/from16 v1, p2

    move-object/from16 v0, p3

    invoke-static/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->queueEye(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z[ZLjava/lang/Runnable;)Z

    move-result p0

    return p0

    .line 378
    :cond_10f
    const/4 v2, 0x1

    const/4 v5, 0x0

    move-object/from16 v1, p2

    move-object/from16 v0, p3

    move-object/from16 v4, p7

    move-object v3, v6

    invoke-static/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortSet(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ZLandroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result p0

    if-nez p0, :cond_11f

    .line 379
    return v9

    .line 381
    :cond_11f
    if-eqz v8, :cond_124

    invoke-interface {v8}, Ljava/lang/Runnable;->run()V
    :try_end_124
    .catchall {:try_start_76 .. :try_end_124} :catchall_126

    .line 382
    :cond_124
    return v11

    .line 330
    :cond_125
    :goto_125
    return v9

    .line 383
    :catchall_126
    move-exception v0

    move-object p0, v0

    .line 384
    const-string v0, "ShoalQs"

    const-string v1, "eye comfort mode"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 385
    return v9
.end method

.method static synthetic lambda$eyeComfortSetMode$1(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/ContentResolver;ILandroid/view/View;ILjava/lang/Runnable;)V
    .registers 9

    .line 345
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeRequest:Ljava/lang/Object;

    if-ne p0, v0, :cond_15

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->eyeReady(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result p0

    if-eqz p0, :cond_15

    .line 346
    const-string p0, "blue_light_filter_scheduled"

    invoke-static {p3, p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->readForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result p0

    if-ne p0, p4, :cond_15

    .line 347
    invoke-static {p5, p2, p6, p1, p7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortSetMode(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/Runnable;)V

    .line 349
    :cond_15
    return-void
.end method

.method static synthetic lambda$eyeComfortSetMode$2(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;ILjava/lang/Runnable;)V
    .registers 5

    .line 356
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->finishOff(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;ILjava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$eyeComfortSetMode$3(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;ILjava/lang/Runnable;)V
    .registers 5

    .line 362
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->finishOff(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;ILjava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$eyeComfortSetMode$4(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Ljava/lang/Runnable;)V
    .registers 4

    .line 369
    invoke-static {p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->finishOn(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$eyeComfortSetMode$5(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Ljava/lang/Runnable;)V
    .registers 4

    .line 377
    invoke-static {p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->finishOn(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$follow$0([Landroid/net/Uri;Landroid/content/ContentResolver;Landroid/database/ContentObserver;Ljava/lang/Runnable;Landroid/content/DialogInterface;)V
    .registers 8

    .line 458
    :try_start_0
    array-length p4, p0

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    if-ge v1, p4, :cond_d

    aget-object v2, p0, v1

    invoke-virtual {p1, v2, v0, p2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_e

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 461
    :cond_d
    goto :goto_16

    .line 459
    :catchall_e
    move-exception p0

    .line 460
    const-string p1, "ShoalQs"

    const-string p2, "dialog observe"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 462
    :goto_16
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 463
    return-void
.end method

.method static synthetic lambda$follow$1(Landroid/content/ContentResolver;Landroid/database/ContentObserver;Ljava/lang/Runnable;Lcom/android/systemui/statusbar/phone/SystemUIDialog;Landroid/content/DialogInterface;)V
    .registers 5

    .line 466
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 468
    goto :goto_5

    .line 467
    :catchall_4
    move-exception p0

    .line 469
    :goto_5
    if-eqz p2, :cond_13

    .line 471
    :try_start_7
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    .line 474
    goto :goto_13

    .line 472
    :catchall_b
    move-exception p0

    .line 473
    const-string p1, "ShoalQs"

    const-string p2, "dialog stop"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 476
    :cond_13
    :goto_13
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->current:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    if-ne p0, p3, :cond_1a

    const/4 p0, 0x0

    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->current:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    .line 477
    :cond_1a
    return-void
.end method

.method static synthetic lambda$nightLight$0(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z
    .registers 3

    .line 484
    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->showNightLight(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$queueEye$0(Landroid/os/Handler;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;Lcom/android/systemui/plugins/qs/QSTile$State;)V
    .registers 3

    .line 263
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda0;

    invoke-direct {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;)V

    invoke-virtual {p0, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$showNightLight$0(Lcom/android/systemui/statusbar/phone/SystemUIDialog;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V
    .registers 5

    .line 500
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->current:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    if-ne v0, p0, :cond_13

    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_13

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-eqz p0, :cond_13

    invoke-static {p2, p3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->showNightLight(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z

    .line 501
    :cond_13
    return-void
.end method

.method static synthetic lambda$showNightLight$1(I)Ljava/lang/CharSequence;
    .registers 1

    .line 509
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$showNightLight$2(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/statusbar/phone/SystemUIDialog;Landroid/view/View;)V
    .registers 6

    .line 513
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-eqz p0, :cond_1b

    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    new-instance p3, Landroid/content/ComponentName;

    const-string v0, "com.android.settings"

    const-string v1, "com.android.settings.Settings$EyeComfortSettingsActivity"

    invoke-direct {p3, v0, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->start(Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Intent;)V

    .line 515
    :cond_1b
    invoke-virtual {p2}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->dismiss()V

    .line 516
    return-void
.end method

.method static synthetic lambda$showNightLight$3(Lcom/android/systemui/statusbar/phone/SystemUIDialog;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 519
    invoke-virtual {p0}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$showNightLight$4(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/statusbar/phone/SystemUIDialog;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;[ZLandroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)V
    .registers 6

    .line 523
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-nez p0, :cond_a

    .line 524
    invoke-virtual {p1}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->dismiss()V

    .line 525
    return-void

    .line 528
    :cond_a
    const/4 p0, 0x0

    aget-boolean p1, p3, p0

    if-eqz p1, :cond_10

    goto :goto_14

    :cond_10
    invoke-static {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortMode(Landroid/content/ContentResolver;)I

    move-result p0

    :goto_14
    invoke-virtual {p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->setSelected(I)V

    .line 529
    const-string p0, "blue_light_filter_opacity"

    const/4 p1, 0x5

    invoke-static {p4, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {p5, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->setValue(I)V

    .line 530
    return-void
.end method

.method static synthetic lambda$showNightLight$5(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;[ZLjava/lang/Runnable;I)V
    .registers 7

    .line 533
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 534
    :cond_7
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda15;

    invoke-direct {v0, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda15;-><init>([ZLjava/lang/Runnable;)V

    invoke-static {p1, p2, p5, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortSetMode(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/Runnable;)V

    .line 538
    return-void
.end method

.method static synthetic lambda$showNightLight$6([ZLjava/lang/Runnable;)V
    .registers 3

    .line 535
    const/4 v0, 0x0

    aput-boolean v0, p0, v0

    .line 536
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 537
    return-void
.end method

.method static synthetic lambda$showNightLight$7([ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Context;Landroid/content/ContentResolver;)V
    .registers 13

    .line 624
    const/4 v0, 0x0

    aget-boolean v1, p0, v0

    if-nez v1, :cond_6

    return-void

    .line 625
    :cond_6
    aput-boolean v0, p0, v0

    .line 626
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-eqz p0, :cond_18

    .line 627
    const/4 v3, 0x0

    const/4 v6, 0x1

    move-object v5, p1

    move-object v1, p2

    move-object v2, p3

    move-object v4, p4

    invoke-static/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortSet(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ZLandroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    goto :goto_1c

    .line 630
    :cond_18
    move-object v5, p1

    invoke-static {p5, v5, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->undoPreview(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V

    .line 632
    :goto_1c
    return-void
.end method

.method private static newDialog(Landroid/content/Context;)Lcom/android/systemui/statusbar/phone/SystemUIDialog;
    .registers 5

    .line 391
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->current:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    if-eqz v0, :cond_b

    .line 393
    :try_start_4
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->current:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->dismiss()V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_a

    .line 395
    goto :goto_b

    .line 394
    :catchall_a
    move-exception v0

    .line 397
    :cond_b
    :goto_b
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "style"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Theme.SystemUI.Dialog"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 398
    new-instance v1, Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v0, v2}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;-><init>(Landroid/content/Context;IZ)V

    .line 399
    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->current:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    .line 400
    return-object v1
.end method

.method static nightLight(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z
    .registers 4

    .line 483
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->capture(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda23;-><init>(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V

    invoke-static {v0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->requestEyeChange(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$EyeAction;)Z

    move-result p0

    return p0
.end method

.method private static pendingFor(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;
    .registers 7

    .line 254
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->pendingClick:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move-object v0, v1

    goto :goto_f

    :cond_7
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->pendingClick:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;

    .line 255
    :goto_f
    if-eqz v0, :cond_20

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->id:I

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->id:I

    if-ne v2, v3, :cond_20

    iget-wide v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->serial:J

    iget-wide v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->serial:J

    cmp-long p0, v2, v4

    if-nez p0, :cond_20

    move-object v1, v0

    :cond_20
    return-object v1
.end method

.method private static queueEye(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z[ZLjava/lang/Runnable;)Z
    .registers 8

    .line 261
    const-string v0, "ShoalQs"

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;

    invoke-direct {v1, p2, p3, p4, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z[ZLjava/lang/Runnable;)V

    .line 262
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 263
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda1;

    invoke-direct {p3, p2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda1;-><init>(Landroid/os/Handler;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;)V

    .line 264
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->pendingClick:Ljava/lang/ref/WeakReference;

    .line 266
    :try_start_1c
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->refreshState()V

    .line 267
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->click(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V

    .line 268
    invoke-interface {p1, p3}, Lcom/android/systemui/plugins/qs/QSTile;->addCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V
    :try_end_25
    .catchall {:try_start_1c .. :try_end_25} :catchall_32

    .line 273
    nop

    .line 275
    :try_start_26
    invoke-interface {p1, p3}, Lcom/android/systemui/plugins/qs/QSTile;->removeCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    .line 278
    goto :goto_30

    .line 276
    :catchall_2a
    move-exception p0

    .line 277
    const-string p1, "eye comfort callback"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 279
    :goto_30
    const/4 p0, 0x1

    return p0

    .line 269
    :catchall_32
    move-exception p0

    .line 270
    const/4 p1, 0x0

    sput-object p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->pendingClick:Ljava/lang/ref/WeakReference;

    .line 271
    const-string p1, "eye comfort queue"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 272
    const/4 p0, 0x0

    return p0
.end method

.method private static readForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I
    .registers 6

    .line 199
    const/4 v0, -0x1

    invoke-static {p0, p2, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 200
    if-eq v1, v0, :cond_8

    return v1

    .line 201
    :cond_8
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 202
    const-string v2, "_user"

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->id:I

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 203
    sget-object p1, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    const-string v2, "GET_system"

    invoke-virtual {p0, p1, v2, p2, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    .line 204
    if-eqz p0, :cond_34

    const-string p1, "value"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 207
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 208
    if-nez p0, :cond_2f

    goto :goto_33

    :cond_2f
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :goto_33
    return v0

    .line 205
    :cond_34
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cannot read "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static scroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;
    .registers 5

    .line 405
    new-instance v0, Landroid/widget/ScrollView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 406
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 408
    return-object v0
.end method

.method private static sec(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    .registers 3

    .line 429
    :try_start_0
    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return p0

    .line 430
    :catchall_5
    move-exception p0

    .line 431
    return p2
.end method

.method private static setVolumeShortcut(Landroid/content/Context;ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z
    .registers 10

    .line 869
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "accessibility"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 870
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "enableShortcutsForTargets"

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v5, Ljava/util/Set;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 872
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 873
    const-string v3, "com.android.server.accessibility/ReduceBrightColors"

    invoke-static {v3}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_2f
    .catchall {:try_start_1 .. :try_end_2f} :catchall_62

    .line 875
    nop

    .line 877
    :try_start_30
    const-string v3, "com.android.internal.accessibility.common.ShortcutConstants$UserShortcutType"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 878
    const-string v4, "HARDWARE"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3
    :try_end_41
    .catchall {:try_start_30 .. :try_end_41} :catchall_42

    .line 880
    goto :goto_44

    .line 879
    :catchall_42
    move-exception v3

    const/4 v3, 0x2

    .line 881
    :goto_44
    :try_start_44
    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v4

    if-nez v4, :cond_4b

    return v0

    .line 882
    :cond_4b
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->id:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, v3, v2, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_60
    .catchall {:try_start_44 .. :try_end_60} :catchall_62

    .line 883
    const/4 p0, 0x1

    return p0

    .line 884
    :catchall_62
    move-exception p0

    .line 885
    const-string p1, "ShoalQs"

    const-string p2, "extra dim volume shortcut"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 886
    return v0
.end method

.method private static showNightLight(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z
    .registers 29

    .line 489
    move-object/from16 v3, p1

    move-object/from16 v2, p2

    const-string v11, "night light dialog"

    const-string v12, "ShoalQs"

    const/4 v13, 0x0

    :try_start_9
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 490
    iget-object v14, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    .line 491
    invoke-virtual {v14}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 492
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->newDialog(Landroid/content/Context;)Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    move-result-object v6

    .line 493
    invoke-virtual {v6}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 494
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->theme(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v0

    .line 495
    if-eqz v3, :cond_26

    invoke-interface {v3}, Lcom/android/systemui/plugins/qs/QSTile;->getTileLabel()Ljava/lang/CharSequence;

    move-result-object v5

    goto :goto_27

    :cond_26
    const/4 v5, 0x0

    .line 496
    :goto_27
    if-eqz v5, :cond_2a

    :goto_29
    goto :goto_37

    :cond_2a
    const-string v5, "quick_settings_eyecomfortshield_detail_title"

    const-string v7, "Eye comfort shield"

    .line 497
    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 496
    invoke-static {v1, v5, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v5

    goto :goto_29

    :goto_37
    invoke-virtual {v6, v5}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 498
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 499
    new-instance v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda16;

    move-object/from16 v8, p0

    invoke-direct {v7, v6, v2, v8, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda16;-><init>(Lcom/android/systemui/statusbar/phone/SystemUIDialog;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V

    invoke-static {v5, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->onScreenChange(Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    .line 502
    new-instance v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;

    const/4 v9, 0x3

    new-array v9, v9, [Ljava/lang/CharSequence;

    const-string v10, "Off"

    .line 503
    invoke-static {v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v13

    const-string v10, "On"

    invoke-static {v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/4 v15, 0x1

    aput-object v10, v9, v15

    const-string v10, "Scheduled"

    invoke-static {v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/16 v16, 0x2

    aput-object v10, v9, v16

    invoke-direct {v7, v1, v0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;[Ljava/lang/CharSequence;)V

    .line 504
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;
    :try_end_6d
    .catchall {:try_start_9 .. :try_end_6d} :catchall_13e

    const/4 v10, -0x2

    move/from16 v25, v13

    const/4 v13, -0x1

    :try_start_71
    invoke-direct {v9, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 506
    const/high16 v9, 0x41a00000    # 20.0f

    invoke-static {v5, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->gap(Landroid/widget/LinearLayout;F)V

    .line 507
    new-instance v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    const-string v9, "bluelightfilter_detail_seekbar"

    const-string v16, "Color temperature"

    .line 508
    invoke-static/range {v16 .. v16}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v1, v9, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v18

    new-instance v22, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda17;

    invoke-direct/range {v22 .. v22}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda17;-><init>()V

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v19, 0x0

    const/16 v20, 0xa

    const/16 v21, 0x1

    move-object/from16 v17, v0

    move-object/from16 v16, v1

    move-object v15, v10

    const/4 v0, 0x1

    invoke-direct/range {v15 .. v24}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;Ljava/lang/CharSequence;IIILcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Format;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    move-object/from16 v9, v17

    .line 510
    invoke-virtual {v5, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 511
    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v5, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->gap(Landroid/widget/LinearLayout;F)V

    .line 512
    const-string v10, "Schedule settings"

    invoke-static {v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda18;

    invoke-direct {v0, v2, v3, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda18;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/statusbar/phone/SystemUIDialog;)V

    invoke-static {v5, v9, v10, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->link(Landroid/widget/LinearLayout;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    .line 517
    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->scroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v0

    invoke-virtual {v6, v0}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->setView(Landroid/view/View;)V

    .line 518
    const-string v0, "quick_settings_done"

    const-string v5, "Done"

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;

    invoke-direct {v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;-><init>(Lcom/android/systemui/statusbar/phone/SystemUIDialog;)V

    invoke-virtual {v6, v13, v0, v1}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 521
    const/4 v0, 0x1

    new-array v1, v0, [Z

    aput-boolean v25, v1, v25

    .line 522
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda20;

    move-object v8, v1

    move-object v9, v4

    move-object v4, v5

    move-object v10, v15

    move-object v5, v2

    invoke-direct/range {v4 .. v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda20;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/statusbar/phone/SystemUIDialog;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;[ZLandroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;)V

    move-object v8, v6

    move-object v6, v9

    .line 532
    move/from16 v17, v0

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda21;

    move-object/from16 v2, p0

    move-object v5, v4

    move-object v4, v1

    move-object/from16 v1, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda21;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;[ZLjava/lang/Runnable;)V

    move-object v1, v4

    move-object v9, v5

    iput-object v0, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->onSelect:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$OnSelect;

    .line 539
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;

    move-object/from16 v3, p1

    move-object/from16 v2, p2

    move-object v5, v1

    move-object v4, v6

    move-object v7, v14

    move-object v1, v15

    move-object/from16 v6, p0

    invoke-direct/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/ContentResolver;[ZLandroid/view/View;Landroid/content/Context;)V

    move-object v6, v4

    move-object v1, v5

    move-object v5, v7

    iput-object v0, v15, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;

    .line 623
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda22;

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda22;-><init>([ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Context;Landroid/content/ContentResolver;)V

    .line 633
    const-string v1, "blue_light_filter"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "blue_light_filter_scheduled"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "blue_light_filter_type"

    .line 634
    invoke-static {v3}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const-string v4, "blue_light_filter_opacity"

    invoke-static {v4}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    filled-new-array {v1, v2, v3, v4}, [Landroid/net/Uri;

    move-result-object v1

    .line 633
    invoke-static {v8, v6, v9, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->follow(Lcom/android/systemui/statusbar/phone/SystemUIDialog;Landroid/content/ContentResolver;Ljava/lang/Runnable;Ljava/lang/Runnable;[Landroid/net/Uri;)V

    .line 635
    invoke-virtual {v8}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->show()V

    .line 636
    invoke-static {v12, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_13b
    .catchall {:try_start_71 .. :try_end_13b} :catchall_13c

    .line 637
    return v17

    .line 638
    :catchall_13c
    move-exception v0

    goto :goto_141

    :catchall_13e
    move-exception v0

    move/from16 v25, v13

    .line 639
    :goto_141
    invoke-static {v12, v11, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 640
    return v25
.end method

.method private static start(Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Intent;)V
    .registers 3

    .line 437
    :try_start_0
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->starter(Lcom/android/systemui/plugins/qs/QSTile;)Lcom/android/systemui/plugins/ActivityStarter;

    move-result-object p0

    .line 438
    if-eqz p0, :cond_10

    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/content/Intent;I)V
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    .line 441
    :cond_10
    goto :goto_19

    .line 439
    :catchall_11
    move-exception p0

    .line 440
    const-string p1, "ShoalQs"

    const-string v0, "dialog link"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 442
    :goto_19
    return-void
.end method

.method private static sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    .registers 3

    .line 421
    :try_start_0
    invoke-static {p0, p1, p2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return p0

    .line 422
    :catchall_5
    move-exception p0

    .line 423
    return p2
.end method

.method private static undoPreview(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V
    .registers 11

    .line 165
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x2

    const-string v3, "ShoalQs"

    const/4 v4, -0x1

    const-string v5, "blue_light_filter"

    if-ge v1, v2, :cond_55

    .line 166
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v2

    if-nez v2, :cond_11

    return-void

    .line 167
    :cond_11
    invoke-static {p0, v5, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 168
    if-nez v2, :cond_18

    return-void

    .line 169
    :cond_18
    const/4 v6, 0x1

    if-eq v2, v6, :cond_1c

    goto :goto_55

    .line 171
    :cond_1c
    :try_start_1c
    const-class v2, Landroid/app/ActivityManager;

    const-string v6, "getCurrentUser"

    new-array v7, v0, [Ljava/lang/Class;

    invoke-virtual {v2, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v6, v0, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-virtual {v2, v7, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 172
    if-gez v2, :cond_36

    goto :goto_55

    .line 173
    :cond_36
    iget v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->id:I

    if-eq v2, v4, :cond_3b

    move p2, v0

    .line 174
    :cond_3b
    iget v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->id:I

    if-ne v2, v4, :cond_41

    if-eqz p2, :cond_47

    :cond_41
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v2

    if-nez v2, :cond_48

    :cond_47
    return-void

    .line 176
    :cond_48
    invoke-static {p0, v5, v0}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_4b
    .catchall {:try_start_1c .. :try_end_4b} :catchall_4c

    .line 179
    goto :goto_52

    .line 177
    :catchall_4c
    move-exception v2

    .line 178
    const-string v4, "eye comfort preview cleanup"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 165
    :goto_52
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 181
    :cond_55
    :goto_55
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result p1

    if-eqz p1, :cond_66

    invoke-static {p0, v5, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->sys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_66

    .line 182
    const-string p0, "eye comfort preview cleanup unconfirmed"

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    :cond_66
    return-void
.end method

.method private static volumeShortcut(Landroid/content/ContentResolver;Z)Z
    .registers 9

    .line 767
    :try_start_0
    const-string v0, "accessibility_shortcut_target_service"

    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 768
    const/4 v0, 0x0

    if-nez p0, :cond_a

    return v0

    .line 769
    :cond_a
    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    move v2, v0

    :goto_12
    if-ge v2, v1, :cond_34

    aget-object v3, p0, v2

    .line 770
    invoke-static {v3}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v4
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_36

    .line 771
    const-string v5, "com.android.server.accessibility/ReduceBrightColors"

    const/4 v6, 0x1

    if-eqz v4, :cond_2a

    :try_start_1f
    invoke-virtual {v4}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2a

    return v6

    .line 772
    :cond_2a
    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_2e
    .catchall {:try_start_1f .. :try_end_2e} :catchall_36

    if-eqz v3, :cond_31

    return v6

    .line 769
    :cond_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 777
    :cond_34
    nop

    .line 778
    return v0

    .line 774
    :catchall_36
    move-exception p0

    .line 775
    const-string v0, "ShoalQs"

    const-string v1, "extra dim read volume shortcut"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 776
    return p1
.end method
