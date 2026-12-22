.class public final Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment$1;
.super Ljava/lang/Object;
.source "HideMyApplistFragment.java"

# interfaces
.implements Landroidx/picker/widget/AppPickerState$OnStateChangeListener;


# instance fields
.field public final synthetic this$0:Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;


# direct methods
.method public constructor <init>(Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment$1;->this$0:Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;

    return-void
.end method


# virtual methods
.method public final onStateAllChanged(Z)V
    .locals 0

    return-void
.end method

.method public final onStateChanged(Landroidx/picker/model/AppInfo;Z)V
    .locals 5

    iget-object p1, p1, Landroidx/picker/model/AppInfo;->packageName:Ljava/lang/String;

    iget-object v0, p0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment$1;->this$0:Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;

    iget-boolean v1, v0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;->mSubmitting:Z
    if-nez v1, :done

    iget-object v4, v0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :done

    invoke-static {p1, p2}, Lcom/samsung/android/core/compat/HideAppListUtils;->updateSelection(Ljava/lang/String;Z)Z
    move-result v1
    if-nez v1, :done
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;->saveFailed()V
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;->reloadSelections()V

    :done
    return-void
.end method
