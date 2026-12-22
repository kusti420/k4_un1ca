.class final Lcom/android/systemui/recents/slim/SlimPanel$Root;
.super Landroid/widget/FrameLayout;
.source "SlimPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Root"
.end annotation


# instance fields
.field private final mBack:Landroid/window/OnBackInvokedCallback;

.field private mDispatcher:Landroid/window/OnBackInvokedDispatcher;

.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/content/Context;)V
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

    .line 2196
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    .line 2197
    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2184
    new-instance p1, Lcom/android/systemui/recents/slim/SlimPanel$Root$1;

    invoke-direct {p1, p0}, Lcom/android/systemui/recents/slim/SlimPanel$Root$1;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$Root;)V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->mBack:Landroid/window/OnBackInvokedCallback;

    .line 2198
    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 4

    .line 2217
    :try_start_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 2218
    const/4 v1, 0x4

    if-eq v0, v1, :cond_11

    const/16 v1, 0x6f

    if-ne v0, v1, :cond_c

    goto :goto_11

    .line 2222
    :cond_c
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 2219
    :cond_11
    :goto_11
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1d

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {p1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V
    :try_end_1d
    .catchall {:try_start_0 .. :try_end_1d} :catchall_1e

    .line 2220
    :cond_1d
    return v0

    .line 2223
    :catchall_1e
    move-exception p1

    .line 2224
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 2225
    const/4 p1, 0x0

    return p1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 2203
    :try_start_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_e

    .line 2204
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->hide(Z)V

    .line 2205
    return v0

    .line 2207
    :cond_e
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return p1

    .line 2208
    :catchall_13
    move-exception p1

    .line 2209
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 2210
    const/4 p1, 0x0

    return p1
.end method

.method protected onAttachedToWindow()V
    .registers 4

    .line 2262
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 2264
    :try_start_3
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimPanel$Root;->findOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->mDispatcher:Landroid/window/OnBackInvokedDispatcher;

    .line 2265
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->mDispatcher:Landroid/window/OnBackInvokedDispatcher;

    if-eqz v0, :cond_15

    .line 2266
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->mDispatcher:Landroid/window/OnBackInvokedDispatcher;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->mBack:Landroid/window/OnBackInvokedCallback;

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_16

    .line 2270
    :cond_15
    goto :goto_1e

    .line 2268
    :catchall_16
    move-exception v0

    .line 2269
    const-string v1, "SlimRecents"

    const-string v2, "back callback"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2271
    :goto_1e
    return-void
.end method

.method public onCloseSystemDialogs(Ljava/lang/String;)V
    .registers 3

    .line 2232
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mcloseSystemDialogs(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 2235
    goto :goto_c

    .line 2233
    :catchall_6
    move-exception p1

    .line 2234
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 2236
    :goto_c
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 2241
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 2243
    :try_start_3
    iget p1, p1, Landroid/content/res/Configuration;->densityDpi:I

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmDensityDpi(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    if-ne p1, v0, :cond_e

    return-void

    .line 2244
    :cond_e
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mforgetLabels(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/lang/String;)V

    .line 2245
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel$Root$2;

    invoke-direct {v0, p0}, Lcom/android/systemui/recents/slim/SlimPanel$Root$2;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$Root;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_23

    .line 2257
    goto :goto_29

    .line 2255
    :catchall_23
    move-exception p1

    .line 2256
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 2258
    :goto_29
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 4

    .line 2276
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->mDispatcher:Landroid/window/OnBackInvokedDispatcher;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->mDispatcher:Landroid/window/OnBackInvokedDispatcher;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->mBack:Landroid/window/OnBackInvokedCallback;

    invoke-interface {v0, v1}, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    .line 2279
    :cond_b
    goto :goto_14

    .line 2277
    :catchall_c
    move-exception v0

    .line 2278
    const-string v1, "SlimRecents"

    const-string v2, "back callback"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2280
    :goto_14
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Root;->mDispatcher:Landroid/window/OnBackInvokedDispatcher;

    .line 2281
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 2282
    return-void
.end method
