.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;
.super Ljava/lang/Object;
.source "ShoalColorDialogs.java"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->showNightLight(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private initial:I

.field final synthetic val$cr:Landroid/content/ContentResolver;

.field final synthetic val$from:Landroid/view/View;

.field final synthetic val$preview:[Z

.field final synthetic val$scoped:Landroid/content/Context;

.field final synthetic val$slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

.field final synthetic val$tile:Lcom/android/systemui/plugins/qs/QSTile;

.field final synthetic val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/ContentResolver;[ZLandroid/view/View;Landroid/content/Context;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 539
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$tile:Lcom/android/systemui/plugins/qs/QSTile;

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$preview:[Z

    iput-object p6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$from:Landroid/view/View;

    iput-object p7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$scoped:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$finished$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;I)V
    .registers 5

    .line 616
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p1

    if-eqz p1, :cond_15

    .line 617
    const-string p1, "blue_light_filter_opacity"

    invoke-static {p2, p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->setValue(I)V

    .line 619
    :cond_15
    return-void
.end method


# virtual methods
.method public changed(I)V
    .registers 19

    .line 557
    move-object/from16 v1, p0

    move/from16 v2, p1

    const-string v3, "blue_light_filter_adaptive_mode"

    const-string v4, "ShoalQs"

    :try_start_8
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v5, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->eyeReady(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    .line 558
    :cond_13
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    iget-object v5, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-static {v0, v5, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smreadForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v0
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_54b

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v0, v6, :cond_21

    move v7, v6

    goto :goto_22

    :cond_21
    move v7, v5

    .line 559
    :goto_22
    const-string v8, "blue_light_filter_opacity"

    const/4 v9, -0x1

    if-eqz v7, :cond_31

    :try_start_27
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    iget-object v10, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-static {v0, v10, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smreadForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v0

    move v10, v0

    goto :goto_32

    :cond_31
    move v10, v9

    .line 560
    :goto_32
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0
    :try_end_38
    .catchall {:try_start_27 .. :try_end_38} :catchall_54b

    if-nez v0, :cond_3b

    return-void

    .line 561
    :cond_3b
    const-string v11, "blue_light_filter_scheduled"

    if-eqz v7, :cond_48

    :try_start_3f
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    iget-object v12, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-static {v0, v12, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smreadForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v0

    goto :goto_49

    :cond_48
    move v0, v6

    .line 562
    :goto_49
    iget-object v12, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v12
    :try_end_4f
    .catchall {:try_start_3f .. :try_end_4f} :catchall_54b

    if-eqz v12, :cond_54a

    if-eqz v0, :cond_57

    if-eq v0, v6, :cond_57

    goto/16 :goto_54a

    .line 563
    :cond_57
    if-nez v0, :cond_5b

    move v12, v6

    goto :goto_5c

    :cond_5b
    move v12, v5

    .line 564
    :goto_5c
    nop

    .line 568
    const-string v13, "night light adaptive restore rejected"

    const-string v14, "eye comfort custom handoff rejected"

    const-string v15, "eye comfort custom rollback rejected"

    if-eqz v12, :cond_165

    :try_start_65
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v11, v6}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_7d

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 569
    invoke-static {v0, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v6, :cond_7d

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0
    :try_end_7b
    .catchall {:try_start_65 .. :try_end_7b} :catchall_459

    if-nez v0, :cond_165

    .line 584
    :cond_7d
    if-eqz v7, :cond_10e

    :try_start_7f
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v0

    if-eqz v0, :cond_10e

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 585
    invoke-static {v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smreadForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_10e

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 586
    invoke-static {v0, v2, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smreadForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v0

    if-ne v0, v10, :cond_10e

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v0

    if-eqz v0, :cond_10e

    .line 587
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v3, v6}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_b3

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 588
    invoke-static {v0, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v6, :cond_10e

    .line 589
    :cond_b3
    invoke-static {v4, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b6
    .catchall {:try_start_7f .. :try_end_b6} :catchall_b7

    goto :goto_10e

    .line 593
    :catchall_b7
    move-exception v0

    if-eqz v12, :cond_10d

    :try_start_ba
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v6, :cond_10d

    .line 594
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 595
    if-ne v2, v6, :cond_ee

    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v3

    if-eqz v3, :cond_ee

    .line 596
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v11, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_ea

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 597
    invoke-static {v1, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_10d

    .line 598
    :cond_ea
    invoke-static {v4, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_10d

    .line 599
    :cond_ee
    if-nez v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortOn(Landroid/content/ContentResolver;)Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$scoped:Landroid/content/Context;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 600
    invoke-static {v2, v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smdispatchEye(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result v1

    if-nez v1, :cond_10d

    .line 601
    invoke-static {v4, v14}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    :cond_10d
    :goto_10d
    throw v0

    .line 593
    :cond_10e
    :goto_10e
    if-eqz v12, :cond_164

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v0

    if-eqz v0, :cond_164

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v6, :cond_164

    .line 594
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 595
    if-ne v0, v6, :cond_144

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v2

    if-eqz v2, :cond_144

    .line 596
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v11, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_140

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 597
    invoke-static {v0, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_163

    .line 598
    :cond_140
    invoke-static {v4, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_163

    .line 599
    :cond_144
    if-nez v0, :cond_163

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-eqz v0, :cond_163

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortOn(Landroid/content/ContentResolver;)Z

    move-result v0

    if-eqz v0, :cond_163

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$scoped:Landroid/content/Context;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 600
    invoke-static {v0, v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smdispatchEye(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result v0

    if-nez v0, :cond_163

    .line 601
    invoke-static {v4, v14}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_163
    .catchall {:try_start_ba .. :try_end_163} :catchall_54b

    .line 603
    :cond_163
    :goto_163
    nop

    .line 569
    :cond_164
    return-void

    .line 571
    :cond_165
    :try_start_165
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v3, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_36a

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_177

    goto/16 :goto_36a

    .line 575
    :cond_177
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0
    :try_end_17d
    .catchall {:try_start_165 .. :try_end_17d} :catchall_459

    if-nez v0, :cond_269

    .line 584
    if-eqz v7, :cond_212

    :try_start_181
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v0

    if-eqz v0, :cond_212

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 585
    invoke-static {v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smreadForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_212

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 586
    invoke-static {v0, v2, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smreadForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v0

    if-ne v0, v10, :cond_212

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v0

    if-eqz v0, :cond_212

    .line 587
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v3, v6}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1b5

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 588
    invoke-static {v0, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v6, :cond_212

    .line 589
    :cond_1b5
    invoke-static {v4, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1b8
    .catchall {:try_start_181 .. :try_end_1b8} :catchall_1b9

    goto :goto_212

    .line 593
    :catchall_1b9
    move-exception v0

    if-eqz v12, :cond_10d

    :try_start_1bc
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v6, :cond_10d

    .line 594
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 595
    if-ne v2, v6, :cond_1f1

    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v3

    if-eqz v3, :cond_1f1

    .line 596
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v11, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_1ec

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 597
    invoke-static {v1, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_10d

    .line 598
    :cond_1ec
    invoke-static {v4, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_10d

    .line 599
    :cond_1f1
    if-nez v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortOn(Landroid/content/ContentResolver;)Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$scoped:Landroid/content/Context;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 600
    invoke-static {v2, v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smdispatchEye(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result v1

    if-nez v1, :cond_10d

    .line 601
    invoke-static {v4, v14}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_10d

    .line 593
    :cond_212
    :goto_212
    if-eqz v12, :cond_268

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v0

    if-eqz v0, :cond_268

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v6, :cond_268

    .line 594
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 595
    if-ne v0, v6, :cond_248

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v2

    if-eqz v2, :cond_248

    .line 596
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v11, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_244

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 597
    invoke-static {v0, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_267

    .line 598
    :cond_244
    invoke-static {v4, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_267

    .line 599
    :cond_248
    if-nez v0, :cond_267

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-eqz v0, :cond_267

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortOn(Landroid/content/ContentResolver;)Z

    move-result v0

    if-eqz v0, :cond_267

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$scoped:Landroid/content/Context;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 600
    invoke-static {v0, v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smdispatchEye(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result v0

    if-nez v0, :cond_267

    .line 601
    invoke-static {v4, v14}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_267
    .catchall {:try_start_1bc .. :try_end_267} :catchall_54b

    .line 603
    :cond_267
    :goto_267
    nop

    .line 575
    :cond_268
    return-void

    .line 576
    :cond_269
    nop

    .line 577
    :try_start_26a
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v8, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_277

    .line 578
    const-string v0, "night light strength rejected"

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_277
    .catchall {:try_start_26a .. :try_end_277} :catchall_365

    .line 584
    :cond_277
    if-eqz v7, :cond_30c

    if-eq v10, v2, :cond_30c

    :try_start_27b
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v0

    if-eqz v0, :cond_30c

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 585
    invoke-static {v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smreadForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_30c

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 586
    invoke-static {v0, v2, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smreadForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v0

    if-ne v0, v10, :cond_30c

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v0

    if-eqz v0, :cond_30c

    .line 587
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v3, v6}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_2af

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 588
    invoke-static {v0, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v6, :cond_30c

    .line 589
    :cond_2af
    invoke-static {v4, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2b2
    .catchall {:try_start_27b .. :try_end_2b2} :catchall_2b3

    goto :goto_30c

    .line 593
    :catchall_2b3
    move-exception v0

    if-eqz v12, :cond_10d

    :try_start_2b6
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v6, :cond_10d

    .line 594
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 595
    if-ne v2, v6, :cond_2eb

    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v3

    if-eqz v3, :cond_2eb

    .line 596
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v11, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_2e6

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 597
    invoke-static {v1, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_10d

    .line 598
    :cond_2e6
    invoke-static {v4, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_10d

    .line 599
    :cond_2eb
    if-nez v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortOn(Landroid/content/ContentResolver;)Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$scoped:Landroid/content/Context;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 600
    invoke-static {v2, v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smdispatchEye(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result v1

    if-nez v1, :cond_10d

    .line 601
    invoke-static {v4, v14}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_10d

    .line 593
    :cond_30c
    :goto_30c
    if-eqz v12, :cond_362

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v0

    if-eqz v0, :cond_362

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v6, :cond_362

    .line 594
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 595
    if-ne v0, v6, :cond_342

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v2

    if-eqz v2, :cond_342

    .line 596
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v11, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_33e

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 597
    invoke-static {v0, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_361

    .line 598
    :cond_33e
    invoke-static {v4, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_361

    .line 599
    :cond_342
    if-nez v0, :cond_361

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-eqz v0, :cond_361

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortOn(Landroid/content/ContentResolver;)Z

    move-result v0

    if-eqz v0, :cond_361

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$scoped:Landroid/content/Context;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 600
    invoke-static {v0, v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smdispatchEye(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result v0

    if-nez v0, :cond_361

    .line 601
    invoke-static {v4, v14}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_361
    .catchall {:try_start_2b6 .. :try_end_361} :catchall_54b

    .line 603
    :cond_361
    :goto_361
    nop

    .line 605
    :cond_362
    nop

    .line 608
    goto/16 :goto_551

    .line 581
    :catchall_365
    move-exception v0

    move/from16 v16, v6

    goto/16 :goto_45c

    .line 572
    :cond_36a
    :goto_36a
    :try_start_36a
    const-string v0, "night light manual mode rejected or unconfirmed"

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_36f
    .catchall {:try_start_36a .. :try_end_36f} :catchall_459

    .line 584
    if-eqz v7, :cond_402

    :try_start_371
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v0

    if-eqz v0, :cond_402

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 585
    invoke-static {v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smreadForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_402

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 586
    invoke-static {v0, v2, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smreadForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v0

    if-ne v0, v10, :cond_402

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v0

    if-eqz v0, :cond_402

    .line 587
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v3, v6}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_3a5

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 588
    invoke-static {v0, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v6, :cond_402

    .line 589
    :cond_3a5
    invoke-static {v4, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3a8
    .catchall {:try_start_371 .. :try_end_3a8} :catchall_3a9

    goto :goto_402

    .line 593
    :catchall_3a9
    move-exception v0

    if-eqz v12, :cond_10d

    :try_start_3ac
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v6, :cond_10d

    .line 594
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 595
    if-ne v2, v6, :cond_3e1

    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v3

    if-eqz v3, :cond_3e1

    .line 596
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v11, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_3dc

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 597
    invoke-static {v1, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_10d

    .line 598
    :cond_3dc
    invoke-static {v4, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_10d

    .line 599
    :cond_3e1
    if-nez v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortOn(Landroid/content/ContentResolver;)Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$scoped:Landroid/content/Context;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 600
    invoke-static {v2, v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smdispatchEye(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result v1

    if-nez v1, :cond_10d

    .line 601
    invoke-static {v4, v14}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_10d

    .line 593
    :cond_402
    :goto_402
    if-eqz v12, :cond_458

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v0

    if-eqz v0, :cond_458

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v6, :cond_458

    .line 594
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 595
    if-ne v0, v6, :cond_438

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v2

    if-eqz v2, :cond_438

    .line 596
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0, v11, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_434

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 597
    invoke-static {v0, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_457

    .line 598
    :cond_434
    invoke-static {v4, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_457

    .line 599
    :cond_438
    if-nez v0, :cond_457

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-eqz v0, :cond_457

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortOn(Landroid/content/ContentResolver;)Z

    move-result v0

    if-eqz v0, :cond_457

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$scoped:Landroid/content/Context;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 600
    invoke-static {v0, v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smdispatchEye(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result v0

    if-nez v0, :cond_457

    .line 601
    invoke-static {v4, v14}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_457
    .catchall {:try_start_3ac .. :try_end_457} :catchall_54b

    .line 603
    :cond_457
    :goto_457
    nop

    .line 573
    :cond_458
    return-void

    .line 581
    :catchall_459
    move-exception v0

    move/from16 v16, v5

    .line 584
    :goto_45c
    if-eqz v7, :cond_4f3

    if-eqz v16, :cond_462

    if-eq v10, v2, :cond_4f3

    :cond_462
    :try_start_462
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v2

    if-eqz v2, :cond_4f3

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    iget-object v7, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 585
    invoke-static {v2, v7, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smreadForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_4f3

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    iget-object v7, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 586
    invoke-static {v2, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smreadForEdit(Landroid/content/ContentResolver;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/String;)I

    move-result v2

    if-ne v2, v10, :cond_4f3

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v2

    if-eqz v2, :cond_4f3

    .line 587
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v3, v6}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_496

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 588
    invoke-static {v2, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-eq v2, v6, :cond_4f3

    .line 589
    :cond_496
    invoke-static {v4, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_499
    .catchall {:try_start_462 .. :try_end_499} :catchall_49a

    goto :goto_4f3

    .line 593
    :catchall_49a
    move-exception v0

    if-eqz v12, :cond_10d

    :try_start_49d
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v6, :cond_10d

    .line 594
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 595
    if-ne v2, v6, :cond_4d2

    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v3

    if-eqz v3, :cond_4d2

    .line 596
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v11, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_4cd

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 597
    invoke-static {v1, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_10d

    .line 598
    :cond_4cd
    invoke-static {v4, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_10d

    .line 599
    :cond_4d2
    if-nez v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortOn(Landroid/content/ContentResolver;)Z

    move-result v2

    if-eqz v2, :cond_10d

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$scoped:Landroid/content/Context;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 600
    invoke-static {v2, v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smdispatchEye(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result v1

    if-nez v1, :cond_10d

    .line 601
    invoke-static {v4, v14}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_10d

    .line 593
    :cond_4f3
    :goto_4f3
    if-eqz v12, :cond_549

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v2

    if-eqz v2, :cond_549

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v6, :cond_549

    .line 594
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v3, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 595
    if-ne v2, v6, :cond_529

    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v3

    if-eqz v3, :cond_529

    .line 596
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2, v11, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_525

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    .line 597
    invoke-static {v1, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsys(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_548

    .line 598
    :cond_525
    invoke-static {v4, v15}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_548

    .line 599
    :cond_529
    if-nez v2, :cond_548

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v2

    if-eqz v2, :cond_548

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortOn(Landroid/content/ContentResolver;)Z

    move-result v2

    if-eqz v2, :cond_548

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$scoped:Landroid/content/Context;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 600
    invoke-static {v2, v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smdispatchEye(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)Z

    move-result v1

    if-nez v1, :cond_548

    .line 601
    invoke-static {v4, v14}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 603
    :cond_548
    :goto_548
    nop

    .line 605
    :cond_549
    throw v0
    :try_end_54a
    .catchall {:try_start_49d .. :try_end_54a} :catchall_54b

    .line 562
    :cond_54a
    :goto_54a
    return-void

    .line 606
    :catchall_54b
    move-exception v0

    .line 607
    const-string v1, "night light strength"

    invoke-static {v4, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 609
    :goto_551
    return-void
.end method

.method public finished(I)V
    .registers 7

    .line 614
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->initial:I

    .line 615
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1, v2, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;I)V

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->post(Ljava/lang/Runnable;)Z

    .line 620
    return-void
.end method

.method public started()V
    .registers 11

    .line 544
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$slider:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;->value()I

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->initial:I

    .line 546
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->eyeReady(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v0

    if-eqz v0, :cond_3c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$cr:Landroid/content/ContentResolver;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortOn(Landroid/content/ContentResolver;)Z

    move-result v0

    if-nez v0, :cond_3c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$preview:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-nez v0, :cond_3c

    .line 547
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$preview:[Z

    const/4 v2, 0x1

    aput-boolean v2, v0, v1

    .line 548
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$from:Landroid/view/View;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$tile:Lcom/android/systemui/plugins/qs/QSTile;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$scoped:Landroid/content/Context;

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    const/4 v8, 0x1

    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$preview:[Z

    const/4 v5, 0x1

    invoke-static/range {v3 .. v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smeyeComfortSet(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ZLandroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z[Z)Z

    move-result v0

    if-nez v0, :cond_3c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$2;->val$preview:[Z

    aput-boolean v1, v0, v1

    .line 550
    :cond_3c
    return-void
.end method
