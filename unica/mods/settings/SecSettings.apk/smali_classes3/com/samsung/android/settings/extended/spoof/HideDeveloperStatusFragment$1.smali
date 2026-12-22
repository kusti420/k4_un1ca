.class public final Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment$1;
.super Ljava/lang/Object;
.source "HideDeveloperStatusFragment.java"

# interfaces
.implements Landroidx/picker/widget/AppPickerState$OnStateChangeListener;


# instance fields
.field public final synthetic this$0:Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;


# direct methods
.method public constructor <init>(Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment$1;->this$0:Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;

    return-void
.end method


# virtual methods
.method public final onStateAllChanged(Z)V
    .locals 0

    return-void
.end method

.method public final onStateChanged(Landroidx/picker/model/AppInfo;Z)V
    .locals 4

    iget-object p1, p1, Landroidx/picker/model/AppInfo;->packageName:Ljava/lang/String;

    iget-object v0, p0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment$1;->this$0:Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;

    iget-boolean v1, v0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mSubmitting:Z
    if-nez v1, :done

    iget-object v1, v0, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->mContext:Landroid/content/Context;
    const-string v2, "sec_ext_hide_dev_list"
    invoke-static {v1, v2, p1, p2}, Lcom/samsung/android/settings/extended/SelectionSave;->update(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z
    move-result v1
    if-nez v1, :done
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->saveFailed()V
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/spoof/HideDeveloperStatusFragment;->reloadSelections()V

    :done
    return-void
.end method
