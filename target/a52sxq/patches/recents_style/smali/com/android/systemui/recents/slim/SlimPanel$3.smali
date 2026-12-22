.class Lcom/android/systemui/recents/slim/SlimPanel$3;
.super Landroid/content/BroadcastReceiver;
.source "SlimPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;


# direct methods
.method public static synthetic $r8$lambda$yp9s0hv25zATO2Q55arEadApAeo(Lcom/android/systemui/recents/slim/SlimPanel$3;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel$3;->warmAfterUnlock()V

    return-void
.end method

.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 219
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private warmAfterUnlock()V
    .registers 4

    .line 252
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmShowing(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v0

    if-nez v0, :cond_2f

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLast(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLast(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2f

    :cond_1c
    const-string v0, "persist.sys.recents_style"

    const-string v1, ""

    .line 253
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimLogic;->enabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 254
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->warmUp()V
    :try_end_2f
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_2f} :catch_30

    .line 258
    :cond_2f
    goto :goto_38

    .line 256
    :catch_30
    move-exception v0

    .line 257
    const-string v1, "SlimRecents"

    const-string v2, "post-unlock task warm-up"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 259
    :goto_38
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 223
    :try_start_0
    const-string p1, "android.intent.action.MANAGED_PROFILE_UNLOCKED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    .line 224
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mprofileUnlocked(Lcom/android/systemui/recents/slim/SlimPanel;)V

    goto/16 :goto_c1

    .line 225
    :cond_13
    const-string p1, "android.intent.action.USER_UNLOCKED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_44

    .line 226
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mprofileUnlocked(Lcom/android/systemui/recents/slim/SlimPanel;)V

    .line 227
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmWarmAfterUnlock(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result p1

    if-eqz p1, :cond_c1

    .line 228
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmWarmAfterUnlock(Lcom/android/systemui/recents/slim/SlimPanel;Z)V

    .line 229
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/android/systemui/recents/slim/SlimPanel$3$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/systemui/recents/slim/SlimPanel$3$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$3;)V

    const-wide/16 v0, 0x4e20

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_c1

    .line 231
    :cond_44
    const-string p1, "android.intent.action.USER_SWITCHED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b2

    const-string p1, "android.intent.action.PROFILE_AVAILABLE"

    .line 232
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b2

    const-string p1, "android.intent.action.PROFILE_UNAVAILABLE"

    .line 233
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b2

    const-string p1, "android.intent.action.PROFILE_ADDED"

    .line 234
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b2

    const-string p1, "android.intent.action.PROFILE_REMOVED"

    .line 235
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_81

    goto :goto_b2

    .line 239
    :cond_81
    const-string p1, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_94

    .line 240
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mforgetLabels(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/lang/String;)V

    goto :goto_c1

    .line 241
    :cond_94
    const-string p1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a6

    .line 242
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {p1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    goto :goto_c1

    .line 244
    :cond_a6
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    const-string v0, "reason"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mcloseSystemDialogs(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/lang/String;)V

    goto :goto_c1

    .line 236
    :cond_b2
    :goto_b2
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mprofileChanged(Lcom/android/systemui/recents/slim/SlimPanel;)V

    .line 237
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mbindSettings(Lcom/android/systemui/recents/slim/SlimPanel;)V

    .line 238
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mwatchIconTheme(Lcom/android/systemui/recents/slim/SlimPanel;)V
    :try_end_c1
    .catchall {:try_start_0 .. :try_end_c1} :catchall_c2

    .line 248
    :cond_c1
    :goto_c1
    goto :goto_c8

    .line 246
    :catchall_c2
    move-exception p1

    .line 247
    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$3;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {p2, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 249
    :goto_c8
    return-void
.end method
