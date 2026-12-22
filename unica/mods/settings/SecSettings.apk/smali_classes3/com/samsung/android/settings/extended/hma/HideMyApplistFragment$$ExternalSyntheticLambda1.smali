.class public final synthetic Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;

.field public final synthetic f$1:Ljava/util/List;


.field public final mLoadToken:Ljava/lang/Runnable;

# direct methods
.method public synthetic constructor <init>(Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;Ljava/util/List;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment$$ExternalSyntheticLambda1;->f$0:Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;
    iput-object p3, p0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment$$ExternalSyntheticLambda1;->mLoadToken:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment$$ExternalSyntheticLambda1;->f$0:Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;

    iget-object v1, v0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;->mCurrentLoad:Ljava/lang/Runnable;
    iget-object v2, p0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment$$ExternalSyntheticLambda1;->mLoadToken:Ljava/lang/Runnable;
    if-ne v1, v2, :stale

    const/4 v1, 0x0
    iput-object v1, v0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;->mCurrentLoad:Ljava/lang/Runnable;
    iget-object p0, p0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;
    if-nez p0, :loaded
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;->saveFailed()V
    invoke-virtual {v0}, Lcom/android/settings/SettingsPreferenceFragment;->finishFragment()V

    :stale
    return-void

    :loaded

    iget-object v1, v0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;

    const/4 v2, 0x1
    iput-boolean v2, v0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;->mSubmitting:Z
    invoke-virtual {v1, p0}, Landroidx/picker/widget/SeslAppPickerView;->submitList(Ljava/util/List;)V
    const/4 v2, 0x0
    iput-boolean v2, v0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;->mSubmitting:Z

    iget-object p0, v0, Lcom/samsung/android/settings/extended/hma/HideMyApplistFragment;->mLoadingViewController:Lcom/android/settings/widget/LoadingViewController;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/settings/widget/LoadingViewController;->showContent(Z)V

    return-void
.end method
