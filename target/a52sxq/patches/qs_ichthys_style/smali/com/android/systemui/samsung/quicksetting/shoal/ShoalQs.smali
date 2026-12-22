.class public final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;
.super Ljava/lang/Object;
.source "ShoalQs.java"


# static fields
.field static final PROP_STYLE:Ljava/lang/String; = "persist.sys.qs_panel_style"

.field static final PROP_TOP:Ljava/lang/String; = "persist.sys.qs_panel_top"

.field static final PROP_WIDE:Ljava/lang/String; = "persist.sys.qs_panel_wide"

.field static final RESTART_KEY:Ljava/lang/String; = "k4_qs_style_restart"

.field static final STYLE_OFF:Ljava/lang/String; = "off"

.field static final STYLE_ON:Ljava/lang/String; = "shoal"

.field static final TAG:Ljava/lang/String; = "ShoalQs"

.field static liveAdapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

.field static liveHost:Lcom/android/systemui/qs/QSHost;

.field static livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field static liveScope:Lkotlinx/coroutines/CoroutineScope;

.field private static shoalAtStart:Ljava/lang/Boolean;


# direct methods
.method static bridge synthetic -$$Nest$sfgetshoalAtStart()Ljava/lang/Boolean;
    .registers 1

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->shoalAtStart:Ljava/lang/Boolean;

    return-object v0
.end method

.method private constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static application()Landroid/content/Context;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 44
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "currentApplication"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 45
    instance-of v1, v0, Landroid/content/Context;

    if-eqz v1, :cond_1d

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    :cond_1d
    return-object v2
.end method

.method public static attach(Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;)Z
    .registers 5

    .line 105
    const-string v0, "ShoalQs"

    .line 107
    const/4 v1, 0x0

    :try_start_3
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->application()Landroid/content/Context;

    move-result-object v2
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_8

    .line 110
    goto :goto_f

    .line 108
    :catchall_8
    move-exception v2

    .line 109
    :try_start_9
    const-string v3, "no application context: no style switch watch, no crash guard"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v2, 0x0

    .line 111
    :goto_f
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->wanted(Landroid/content/Context;)Z

    move-result v3

    .line 112
    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->watchStyle(Landroid/content/Context;Z)V

    .line 113
    if-eqz v3, :cond_1f

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->attachPanel(Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;)Z

    move-result p0
    :try_end_1c
    .catchall {:try_start_9 .. :try_end_1c} :catchall_20

    if-eqz p0, :cond_1f

    const/4 v1, 0x1

    :cond_1f
    return v1

    .line 114
    :catchall_20
    move-exception p0

    .line 116
    :try_start_21
    const-string v2, "attach failed, Samsung panel stays"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_26
    .catchall {:try_start_21 .. :try_end_26} :catchall_27

    .line 118
    goto :goto_28

    .line 117
    :catchall_27
    move-exception p0

    .line 119
    :goto_28
    return v1
.end method

.method private static attachPanel(Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;)Z
    .registers 10

    .line 124
    const-string v0, "ShoalQs"

    .line 125
    nop

    .line 127
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;->view:Lcom/android/systemui/samsung/quicksetting/view/SecQSPanelComposeRoot;
    :try_end_7
    .catchall {:try_start_5 .. :try_end_7} :catchall_7a

    .line 128
    if-eqz v3, :cond_74

    :try_start_9
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;->composeAdapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    if-eqz v4, :cond_74

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;->scope:Lkotlinx/coroutines/CoroutineScope;

    if-nez v4, :cond_12

    goto :goto_74

    .line 132
    :cond_12
    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->removePanels(Lcom/android/systemui/samsung/quicksetting/view/SecQSPanelComposeRoot;)V

    .line 133
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->findHost(Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;)Lcom/android/systemui/qs/QSHost;

    move-result-object v4

    .line 134
    if-nez v4, :cond_21

    .line 135
    const-string p0, "attach: no QSHost, Samsung panel stays"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    return v1

    .line 138
    :cond_21
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/view/SecQSPanelComposeRoot;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;->composeAdapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v5, v6, v4, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;-><init>(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;Lkotlinx/coroutines/CoroutineScope;)V
    :try_end_2e
    .catchall {:try_start_9 .. :try_end_2e} :catchall_72

    .line 139
    :try_start_2e
    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->start()V

    .line 140
    invoke-virtual {v3, v1}, Lcom/android/systemui/samsung/quicksetting/view/SecQSPanelComposeRoot;->setVisibility(I)V

    .line 141
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v2, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v2}, Lcom/android/systemui/samsung/quicksetting/view/SecQSPanelComposeRoot;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    invoke-static {v5, v4, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->setLive(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;)V

    .line 144
    nop

    .line 145
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "attached to root "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " host="

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6d
    .catchall {:try_start_2e .. :try_end_6d} :catchall_6f

    .line 146
    const/4 p0, 0x1

    return p0

    .line 147
    :catchall_6f
    move-exception p0

    move-object v2, v5

    goto :goto_7c

    :catchall_72
    move-exception p0

    goto :goto_7c

    .line 129
    :cond_74
    :goto_74
    :try_start_74
    const-string p0, "attach: controller not ready, Samsung panel stays"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_79
    .catchall {:try_start_74 .. :try_end_79} :catchall_72

    .line 130
    return v1

    .line 147
    :catchall_7a
    move-exception p0

    move-object v3, v2

    .line 148
    :goto_7c
    const-string v4, "attach failed, Samsung panel stays"

    invoke-static {v0, v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 150
    if-eqz v2, :cond_89

    :try_start_83
    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->release()V

    goto :goto_89

    .line 152
    :catchall_87
    move-exception p0

    goto :goto_8f

    .line 151
    :cond_89
    :goto_89
    if-eqz v3, :cond_8e

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->removePanels(Lcom/android/systemui/samsung/quicksetting/view/SecQSPanelComposeRoot;)V
    :try_end_8e
    .catchall {:try_start_83 .. :try_end_8e} :catchall_87

    .line 153
    :cond_8e
    nop

    .line 154
    :goto_8f
    return v1
.end method

.method public static detach(Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;)V
    .registers 3

    .line 161
    :try_start_0
    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;->view:Lcom/android/systemui/samsung/quicksetting/view/SecQSPanelComposeRoot;

    .line 162
    if-eqz p0, :cond_7

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->removePanels(Lcom/android/systemui/samsung/quicksetting/view/SecQSPanelComposeRoot;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    .line 165
    :cond_7
    goto :goto_10

    .line 163
    :catchall_8
    move-exception p0

    .line 164
    const-string v0, "ShoalQs"

    const-string v1, "detach failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 166
    :goto_10
    return-void
.end method

.method private static findHost(Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;)Lcom/android/systemui/qs/QSHost;
    .registers 7

    .line 212
    const-string v0, "ShoalQs"

    const/4 v1, 0x0

    :try_start_3
    sget-object v2, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 213
    if-eqz v2, :cond_e

    const-class v3, Lcom/android/systemui/statusbar/phone/CentralSurfaces;

    invoke-virtual {v2, v3}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_f

    :cond_e
    move-object v2, v1

    .line 214
    :goto_f
    instance-of v3, v2, Lcom/android/systemui/statusbar/phone/CentralSurfacesImpl;

    if-eqz v3, :cond_30

    .line 215
    move-object v3, v2

    check-cast v3, Lcom/android/systemui/statusbar/phone/CentralSurfacesImpl;

    .line 216
    iget-object v4, v3, Lcom/android/systemui/statusbar/phone/CentralSurfacesImpl;->mCommandQueueCallbacks:Lcom/android/systemui/statusbar/phone/CentralSurfacesCommandQueueCallbacks;

    .line 217
    if-nez v4, :cond_27

    iget-object v5, v3, Lcom/android/systemui/statusbar/phone/CentralSurfacesImpl;->mCommandQueueCallbacksLazy:Ldagger/Lazy;

    if-eqz v5, :cond_27

    .line 218
    iget-object v3, v3, Lcom/android/systemui/statusbar/phone/CentralSurfacesImpl;->mCommandQueueCallbacksLazy:Ldagger/Lazy;

    invoke-interface {v3}, Ldagger/Lazy;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/android/systemui/statusbar/phone/CentralSurfacesCommandQueueCallbacks;

    .line 220
    :cond_27
    if-eqz v4, :cond_30

    iget-object v3, v4, Lcom/android/systemui/statusbar/phone/CentralSurfacesCommandQueueCallbacks;->mQSHost:Lcom/android/systemui/qs/QSHost;

    if-eqz v3, :cond_30

    iget-object p0, v4, Lcom/android/systemui/statusbar/phone/CentralSurfacesCommandQueueCallbacks;->mQSHost:Lcom/android/systemui/qs/QSHost;

    return-object p0

    .line 222
    :cond_30
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "no QSHost through CentralSurfaces ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_50
    .catchall {:try_start_3 .. :try_end_50} :catchall_51

    .line 225
    goto :goto_57

    .line 223
    :catchall_51
    move-exception v2

    .line 224
    const-string v3, "QSHost through CentralSurfaces failed"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 227
    :goto_57
    :try_start_57
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;->qsSceneProvider:Ljavax/inject/Provider;

    if-eqz v2, :cond_62

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;->qsSceneProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    goto :goto_63

    :cond_62
    move-object p0, v1

    .line 228
    :goto_63
    instance-of v2, p0, Lcom/android/systemui/samsung/quicksetting/ui/SecQuickSettingScene;

    if-eqz v2, :cond_7a

    move-object v2, p0

    check-cast v2, Lcom/android/systemui/samsung/quicksetting/ui/SecQuickSettingScene;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/ui/SecQuickSettingScene;->viewModel:Lcom/android/systemui/samsung/quicksetting/ui/panel/QuickSettingSceneViewModel;

    if-eqz v2, :cond_7a

    .line 229
    const-string v2, "QSHost from the scene view model (heavy fallback)"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    check-cast p0, Lcom/android/systemui/samsung/quicksetting/ui/SecQuickSettingScene;

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/ui/SecQuickSettingScene;->viewModel:Lcom/android/systemui/samsung/quicksetting/ui/panel/QuickSettingSceneViewModel;

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/ui/panel/QuickSettingSceneViewModel;->qsHost:Lcom/android/systemui/qs/QSHost;
    :try_end_79
    .catchall {:try_start_57 .. :try_end_79} :catchall_7b

    return-object p0

    .line 234
    :cond_7a
    goto :goto_81

    .line 232
    :catchall_7b
    move-exception p0

    .line 233
    const-string v2, "QSHost through the scene failed"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 235
    :goto_81
    return-object v1
.end method

.method private static removePanels(Lcom/android/systemui/samsung/quicksetting/view/SecQSPanelComposeRoot;)V
    .registers 4

    .line 169
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/view/SecQSPanelComposeRoot;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-ltz v0, :cond_23

    .line 170
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/view/SecQSPanelComposeRoot;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 171
    instance-of v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    if-eqz v2, :cond_20

    .line 172
    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    if-ne v1, v2, :cond_18

    const/4 v2, 0x0

    invoke-static {v2, v2, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->setLive(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;)V

    .line 173
    :cond_18
    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->release()V

    .line 174
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/view/SecQSPanelComposeRoot;->removeViewAt(I)V

    .line 169
    :cond_20
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    .line 177
    :cond_23
    return-void
.end method

.method private static setLive(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;)V
    .registers 4

    .line 188
    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 189
    sput-object p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->liveHost:Lcom/android/systemui/qs/QSHost;

    .line 190
    const/4 p1, 0x0

    if-eqz p2, :cond_a

    iget-object v0, p2, Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;->composeAdapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    goto :goto_b

    :cond_a
    move-object v0, p1

    :goto_b
    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->liveAdapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    .line 191
    if-eqz p2, :cond_11

    iget-object p1, p2, Lcom/android/systemui/samsung/quicksetting/SecQSPanelCompose;->scope:Lkotlinx/coroutines/CoroutineScope;

    :cond_11
    sput-object p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->liveScope:Lkotlinx/coroutines/CoroutineScope;

    .line 193
    const-string p1, "ShoalQs"

    if-eqz p0, :cond_1f

    :try_start_17
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->start(Landroid/content/Context;)V

    goto :goto_22

    :cond_1f
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->stop()V
    :try_end_22
    .catchall {:try_start_17 .. :try_end_22} :catchall_23

    .line 196
    :goto_22
    goto :goto_29

    .line 194
    :catchall_23
    move-exception p0

    .line 195
    const-string p2, "shade mode keeper"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 198
    :goto_29
    :try_start_29
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->onPanelChanged()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    .line 201
    goto :goto_33

    .line 199
    :catchall_2d
    move-exception p0

    .line 200
    const-string p2, "collapsed panel change"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 202
    :goto_33
    return-void
.end method

.method private static wanted(Landroid/content/Context;)Z
    .registers 3

    .line 53
    const-string v0, "persist.sys.qs_panel_style"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "shoal"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_12

    return v1

    .line 54
    :cond_12
    if-eqz p0, :cond_1a

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->begin(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1b

    :cond_1a
    const/4 v1, 0x1

    :cond_1b
    return v1
.end method

.method private static declared-synchronized watchStyle(Landroid/content/Context;Z)V
    .registers 7

    const-class v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;

    monitor-enter v0

    .line 66
    :try_start_3
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->shoalAtStart:Ljava/lang/Boolean;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_41

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 67
    :cond_9
    :try_start_9
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->shoalAtStart:Ljava/lang/Boolean;

    .line 69
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->enabled()Z

    move-result v1
    :try_end_13
    .catchall {:try_start_9 .. :try_end_13} :catchall_41

    .line 70
    if-nez p0, :cond_17

    monitor-exit v0

    return-void

    .line 71
    :cond_17
    :try_start_17
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->watchUsers(Landroid/content/Context;Z)V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_41

    .line 73
    :try_start_1a
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 74
    const-string p1, "k4_qs_style_restart"

    invoke-static {p1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs$1;

    new-instance v3, Landroid/os/Handler;

    .line 75
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v2, v3, p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs$1;-><init>(Landroid/os/Handler;Landroid/content/ContentResolver;Z)V

    .line 74
    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_36
    .catchall {:try_start_1a .. :try_end_36} :catchall_37

    .line 95
    goto :goto_3f

    .line 93
    :catchall_37
    move-exception p0

    .line 94
    :try_start_38
    const-string p1, "ShoalQs"

    const-string v1, "could not watch the style switch"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3f
    .catchall {:try_start_38 .. :try_end_3f} :catchall_41

    .line 96
    :goto_3f
    monitor-exit v0

    return-void

    .line 65
    :catchall_41
    move-exception p0

    :try_start_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_41

    throw p0
.end method
