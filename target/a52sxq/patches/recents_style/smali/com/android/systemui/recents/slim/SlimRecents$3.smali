.class Lcom/android/systemui/recents/slim/SlimRecents$3;
.super Ljava/lang/Object;
.source "SlimRecents.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimRecents;->post(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$action:I

.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(ILandroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 164
    iput p1, p0, Lcom/android/systemui/recents/slim/SlimRecents$3;->val$action:I

    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimRecents$3;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 168
    const/4 v0, 0x0

    :try_start_1
    iget v1, p0, Lcom/android/systemui/recents/slim/SlimRecents$3;->val$action:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_53

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsBroken()Z

    move-result v1

    if-nez v1, :cond_53

    .line 169
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsPanel()Lcom/android/systemui/recents/slim/SlimPanel;

    move-result-object v1

    if-nez v1, :cond_20

    new-instance v1, Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimRecents$3;->val$c:Landroid/content/Context;

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsRecents()Ljava/lang/Object;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/android/systemui/recents/slim/SlimPanel;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfputsPanel(Lcom/android/systemui/recents/slim/SlimPanel;)V

    .line 170
    :cond_20
    iget v1, p0, Lcom/android/systemui/recents/slim/SlimRecents$3;->val$action:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_31

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsPanel()Lcom/android/systemui/recents/slim/SlimPanel;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->open(Ljava/lang/String;)V

    goto :goto_60

    .line 171
    :cond_31
    iget v1, p0, Lcom/android/systemui/recents/slim/SlimRecents$3;->val$action:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_4b

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsPanel()Lcom/android/systemui/recents/slim/SlimPanel;

    move-result-object v1

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_45

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsMessage()Ljava/lang/String;

    move-result-object v2

    goto :goto_47

    :cond_45
    const-string v2, "Unpin the screen to view recents"

    :goto_47
    invoke-virtual {v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->open(Ljava/lang/String;)V

    goto :goto_60

    .line 172
    :cond_4b
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsPanel()Lcom/android/systemui/recents/slim/SlimPanel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->previous()V

    goto :goto_60

    .line 173
    :cond_53
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsPanel()Lcom/android/systemui/recents/slim/SlimPanel;

    move-result-object v1

    if-eqz v1, :cond_60

    .line 174
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsPanel()Lcom/android/systemui/recents/slim/SlimPanel;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V
    :try_end_60
    .catchall {:try_start_1 .. :try_end_60} :catchall_61

    .line 183
    :cond_60
    :goto_60
    goto :goto_74

    .line 176
    :catchall_61
    move-exception v1

    .line 177
    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimRecents;->broken(Ljava/lang/Throwable;)V

    .line 179
    :try_start_65
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsPanel()Lcom/android/systemui/recents/slim/SlimPanel;

    move-result-object v1

    if-eqz v1, :cond_72

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimRecents;->-$$Nest$sfgetsPanel()Lcom/android/systemui/recents/slim/SlimPanel;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V
    :try_end_72
    .catchall {:try_start_65 .. :try_end_72} :catchall_73

    .line 182
    :cond_72
    goto :goto_74

    .line 180
    :catchall_73
    move-exception v0

    .line 184
    :goto_74
    return-void
.end method
