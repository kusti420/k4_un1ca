.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;
.super Ljava/lang/Object;
.source "ShoalColorDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VolumeShortcut"
.end annotation


# static fields
.field private static final SHOWN:Ljava/lang/String; = "accessibility_shortcut_dialog_shown"


# instance fields
.field private final cr:Landroid/content/ContentResolver;

.field private final handler:Landroid/os/Handler;

.field private pending:Landroid/widget/CompoundButton;

.field private requested:Z

.field private saved:Z

.field private final syncing:[Z

.field private final user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;


# direct methods
.method static bridge synthetic -$$Nest$fgetsaved(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->saved:Z

    return p0
.end method

.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;[Z)V
    .registers 5

    .line 787
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 782
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->handler:Landroid/os/Handler;

    .line 788
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 789
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->syncing:[Z

    .line 790
    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->cr:Landroid/content/ContentResolver;

    .line 791
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->cr:Landroid/content/ContentResolver;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smvolumeShortcut(Landroid/content/ContentResolver;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->saved:Z

    .line 792
    return-void
.end method

.method private clear()V
    .registers 2

    .line 809
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 810
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->pending:Landroid/widget/CompoundButton;

    .line 811
    return-void
.end method


# virtual methods
.method change(Landroid/widget/CompoundButton;Z)V
    .registers 5

    .line 795
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->syncing:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-nez v0, :cond_35

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_35

    .line 796
    :cond_10
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->clear()V

    .line 797
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-static {v0, p2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsetVolumeShortcut(Landroid/content/Context;ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 798
    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->requested:Z

    .line 799
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->pending:Landroid/widget/CompoundButton;

    .line 800
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->handler:Landroid/os/Handler;

    const-wide/16 v0, 0x5dc

    invoke-virtual {p2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p2

    if-nez p2, :cond_31

    .line 801
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->run()V

    .line 802
    return-void

    .line 805
    :cond_31
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->sync(Landroid/widget/CompoundButton;)V

    .line 806
    return-void

    .line 795
    :cond_35
    :goto_35
    return-void
.end method

.method public run()V
    .registers 3

    .line 848
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->pending:Landroid/widget/CompoundButton;

    if-nez v0, :cond_5

    return-void

    .line 849
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->pending:Landroid/widget/CompoundButton;

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->sync(Landroid/widget/CompoundButton;)V

    .line 850
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->pending:Landroid/widget/CompoundButton;

    if-eqz v0, :cond_18

    .line 851
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->clear()V

    .line 852
    const-string v0, "ShoalQs"

    const-string v1, "extra dim volume shortcut not confirmed"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 854
    :cond_18
    return-void
.end method

.method sync(Landroid/widget/CompoundButton;)V
    .registers 8

    .line 814
    const-string v0, "ShoalQs"

    const-string v1, "accessibility_shortcut_dialog_shown"

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v2

    if-nez v2, :cond_10

    .line 815
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->clear()V

    .line 816
    return-void

    .line 819
    :cond_10
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->cr:Landroid/content/ContentResolver;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->pending:Landroid/widget/CompoundButton;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_1b

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->saved:Z

    goto :goto_22

    :cond_1b
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->requested:Z

    if-nez v3, :cond_21

    move v3, v4

    goto :goto_22

    :cond_21
    move v3, v5

    :goto_22
    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smvolumeShortcut(Landroid/content/ContentResolver;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->saved:Z

    .line 820
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v2

    if-nez v2, :cond_34

    .line 821
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->clear()V

    .line 822
    return-void

    .line 824
    :cond_34
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->pending:Landroid/widget/CompoundButton;

    if-eqz v2, :cond_61

    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->saved:Z

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->requested:Z

    if-ne v2, v3, :cond_61

    .line 825
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->clear()V

    .line 826
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->saved:Z

    if-eqz v2, :cond_61

    .line 828
    :try_start_45
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->cr:Landroid/content/ContentResolver;

    invoke-static {v2, v1, v4}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_55

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->cr:Landroid/content/ContentResolver;

    invoke-static {v2, v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$smsec(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eq v1, v4, :cond_5a

    .line 829
    :cond_55
    const-string v1, "extra dim shortcut confirmation rejected"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5a
    .catchall {:try_start_45 .. :try_end_5a} :catchall_5b

    .line 833
    :cond_5a
    goto :goto_61

    .line 831
    :catchall_5b
    move-exception v1

    .line 832
    const-string v2, "extra dim shortcut confirmation"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 836
    :cond_61
    :goto_61
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_68

    return-void

    .line 837
    :cond_68
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->syncing:[Z

    aget-boolean v0, v0, v5

    .line 838
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->syncing:[Z

    aput-boolean v4, v1, v5

    .line 840
    :try_start_70
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->saved:Z

    invoke-virtual {p1, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V
    :try_end_75
    .catchall {:try_start_70 .. :try_end_75} :catchall_7b

    .line 842
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->syncing:[Z

    aput-boolean v0, p1, v5

    .line 843
    nop

    .line 844
    return-void

    .line 842
    :catchall_7b
    move-exception p1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->syncing:[Z

    aput-boolean v0, v1, v5

    .line 843
    throw p1
.end method
