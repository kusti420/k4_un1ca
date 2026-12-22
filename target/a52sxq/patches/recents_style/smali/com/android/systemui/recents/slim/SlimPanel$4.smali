.class Lcom/android/systemui/recents/slim/SlimPanel$4;
.super Landroid/database/ContentObserver;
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
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/os/Handler;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 314
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$4;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 3

    .line 317
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/recents/slim/SlimPanel$4;->onChange(ZLandroid/net/Uri;)V

    .line 318
    return-void
.end method

.method public onChange(ZLandroid/net/Uri;)V
    .registers 5

    .line 323
    :try_start_0
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$4;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmSettingsStale(Lcom/android/systemui/recents/slim/SlimPanel;Z)V

    .line 324
    const/4 p1, 0x0

    if-eqz p2, :cond_e

    invoke-virtual {p2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p2

    goto :goto_f

    :cond_e
    move-object p2, p1

    .line 325
    :goto_f
    if-eqz p2, :cond_19

    const-string v1, "recent_panel_favorites"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    :cond_19
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$4;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mrefreshFavorites(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    .line 326
    :cond_1e
    if-eqz p2, :cond_28

    const-string v1, "slim_recents_icon_pack"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    :cond_28
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$4;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mforgetLabels(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/lang/String;)V

    .line 327
    :cond_2d
    const-string p1, "slim_recents_blacklist_values"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_45

    const-string p1, "recents_max_apps"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_45

    const-string p1, "recent_panel_expanded_mode"

    .line 328
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4a

    :cond_45
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$4;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$minvalidateTaskSettings(Lcom/android/systemui/recents/slim/SlimPanel;)V

    .line 329
    :cond_4a
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$4;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmShowing(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result p1

    if-eqz p1, :cond_66

    invoke-static {p2}, Lcom/android/systemui/recents/slim/SlimLogic;->closesPanel(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_59

    goto :goto_66

    .line 330
    :cond_59
    const-string p1, "SlimRecents"

    const-string p2, "a Slim recents setting changed, panel closes"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 331
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$4;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {p1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V
    :try_end_65
    .catchall {:try_start_0 .. :try_end_65} :catchall_67

    .line 334
    goto :goto_6d

    .line 329
    :cond_66
    :goto_66
    return-void

    .line 332
    :catchall_67
    move-exception p1

    .line 333
    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$4;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {p2, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 335
    :goto_6d
    return-void
.end method
