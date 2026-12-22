.class final Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;
.super Landroid/database/ContentObserver;
.source "SlimPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "IconThemeWatch"
.end annotation


# instance fields
.field final resolver:Landroid/content/ContentResolver;

.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/content/ContentResolver;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 281
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    .line 282
    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 283
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;->resolver:Landroid/content/ContentResolver;

    .line 284
    return-void
.end method


# virtual methods
.method synthetic lambda$register$0$com-android-systemui-recents-slim-SlimPanel$IconThemeWatch()V
    .registers 3

    .line 293
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmIconTheme(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;

    move-result-object v0

    if-ne v0, p0, :cond_e

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmIconTheme(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;)V

    .line 294
    :cond_e
    return-void
.end method

.method public onChange(Z)V
    .registers 3

    .line 308
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmIconTheme(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;

    move-result-object p1

    if-ne p1, p0, :cond_e

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mforgetLabels(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/lang/String;)V

    .line 309
    :cond_e
    return-void
.end method

.method register()V
    .registers 4

    .line 288
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;->resolver:Landroid/content/ContentResolver;

    const-string v1, "current_sec_appicon_theme_package"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_c} :catch_d

    .line 295
    goto :goto_23

    .line 290
    :catch_d
    move-exception v0

    .line 291
    const-string v1, "SlimRecents"

    const-string v2, "Cannot observe icon theme"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 292
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 296
    :goto_23
    return-void
.end method

.method unregister()V
    .registers 4

    .line 300
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$IconThemeWatch;->resolver:Landroid/content/ContentResolver;

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_5} :catch_6

    .line 303
    goto :goto_e

    .line 301
    :catch_6
    move-exception v0

    .line 302
    const-string v1, "SlimRecents"

    const-string v2, "Cannot release icon theme observer"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 304
    :goto_e
    return-void
.end method
