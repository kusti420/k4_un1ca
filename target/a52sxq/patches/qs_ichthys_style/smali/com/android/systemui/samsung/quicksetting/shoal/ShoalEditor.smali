.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;
.super Ljava/lang/Object;
.source "ShoalEditor.java"


# static fields
.field static final SHOW_EDIT:Ljava/lang/String; = "qs_footer_show_edit"

.field private static boundary:Landroid/content/BroadcastReceiver;

.field private static pending:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;",
            ">;"
        }
    .end annotation
.end field

.field private static sHost:Lcom/android/systemui/qs/QSHost;

.field private static sPanel:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetboundary()Landroid/content/BroadcastReceiver;
    .registers 1

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->boundary:Landroid/content/BroadcastReceiver;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPanel()Ljava/lang/ref/WeakReference;
    .registers 1

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sPanel:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputpending(Ljava/lang/ref/WeakReference;)V
    .registers 1

    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->pending:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 27
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sPanel:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static available(Landroid/content/Context;)Z
    .registers 3

    .line 87
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "qs_footer_show_edit"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_10

    if-eqz p0, :cond_e

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0

    .line 88
    :catchall_10
    move-exception p0

    .line 89
    return v0
.end method

.method static canEdit(Landroid/content/Context;I)Z
    .registers 4

    .line 143
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/KeyguardManager;

    .line 144
    if-ltz p1, :cond_29

    if-eqz v1, :cond_29

    invoke-virtual {v1}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v1

    if-nez v1, :cond_29

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sHost:Lcom/android/systemui/qs/QSHost;

    if-eqz v1, :cond_29

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sHost:Lcom/android/systemui/qs/QSHost;

    .line 145
    invoke-interface {v1}, Lcom/android/systemui/qs/QSHost;->getUserId()I

    move-result v1

    if-ne p1, v1, :cond_29

    sget-object p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sHost:Lcom/android/systemui/qs/QSHost;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->layoutContext(Lcom/android/systemui/qs/QSHost;)Landroid/content/Context;

    move-result-object p1
    :try_end_25
    .catchall {:try_start_1 .. :try_end_25} :catchall_2b

    if-ne p0, p1, :cond_29

    const/4 v0, 0x1

    goto :goto_2a

    :cond_29
    nop

    .line 144
    :goto_2a
    return v0

    .line 146
    :catchall_2b
    move-exception p0

    .line 147
    const-string p1, "ShoalQs"

    const-string v1, "editor: cannot verify active user"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 148
    return v0
.end method

.method static cancelUnlock(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 2

    .line 78
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sPanel:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_b

    const/4 p0, 0x0

    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->pending:Ljava/lang/ref/WeakReference;

    .line 79
    :cond_b
    return-void
.end method

.method static close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 3

    .line 208
    const-string v0, "ShoalQs"

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->cancelUnlock(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 210
    :try_start_5
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
    :try_end_7
    .catchall {:try_start_5 .. :try_end_7} :catchall_1c

    .line 211
    if-nez v1, :cond_a

    return-void

    .line 213
    :cond_a
    :try_start_a
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->release()V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_17

    .line 215
    :try_start_d
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->hideEditor()V

    .line 216
    nop

    .line 217
    const-string p0, "editor: closed"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    goto :goto_22

    .line 215
    :catchall_17
    move-exception v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->hideEditor()V

    .line 216
    throw v1
    :try_end_1c
    .catchall {:try_start_d .. :try_end_1c} :catchall_1c

    .line 218
    :catchall_1c
    move-exception p0

    .line 219
    const-string v1, "editor: close failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 221
    :goto_22
    return-void
.end method

.method private static currentUser()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 112
    const-class v0, Landroid/app/ActivityManager;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getCurrentUser"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method static falseTap()Z
    .registers 5

    .line 101
    const-string v0, "com.android.systemui.plugins.FalsingManager"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->dependency(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 102
    if-nez v2, :cond_a

    return v1

    .line 103
    :cond_a
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v3, "isFalseTap"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 104
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 105
    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_34

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_35

    if-eqz v0, :cond_34

    move v1, v3

    :cond_34
    return v1

    .line 106
    :catchall_35
    move-exception v0

    .line 107
    return v1
.end method

.method static synthetic lambda$open$0(Ljava/lang/ref/WeakReference;I)V
    .registers 4

    .line 171
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->pending:Ljava/lang/ref/WeakReference;

    if-eq v0, p0, :cond_5

    return-void

    .line 172
    :cond_5
    const/4 v0, 0x0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->pending:Ljava/lang/ref/WeakReference;

    .line 174
    :try_start_8
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 175
    if-eqz p0, :cond_41

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sPanel:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_41

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->expansion()F

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->leavesEditing(F)Z

    move-result v0

    if-eqz v0, :cond_23

    goto :goto_41

    .line 176
    :cond_23
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 177
    if-eqz v0, :cond_40

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-nez v0, :cond_40

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->currentUser()I

    move-result v0

    if-ne p1, v0, :cond_40

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->openNow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;I)V
    :try_end_40
    .catchall {:try_start_8 .. :try_end_40} :catchall_42

    .line 180
    :cond_40
    goto :goto_4a

    .line 175
    :cond_41
    :goto_41
    return-void

    .line 178
    :catchall_42
    move-exception p0

    .line 179
    const-string p1, "ShoalQs"

    const-string v0, "editor: open after unlock"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 181
    :goto_4a
    return-void
.end method

.method static layoutContext(Lcom/android/systemui/qs/QSHost;)Landroid/content/Context;
    .registers 4

    .line 122
    const/4 v0, 0x0

    :try_start_1
    invoke-interface {p0}, Lcom/android/systemui/qs/QSHost;->getUserId()I

    move-result v1

    .line 123
    invoke-interface {p0}, Lcom/android/systemui/qs/QSHost;->getUserContext()Landroid/content/Context;

    move-result-object p0

    .line 124
    if-ltz v1, :cond_1c

    if-eqz p0, :cond_1c

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->userOf(Landroid/content/Context;)I

    move-result v2

    if-eq v2, v1, :cond_14

    goto :goto_1c

    .line 125
    :cond_14
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->currentUser()I

    move-result v2
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_1d

    if-ne v2, v1, :cond_1b

    move-object v0, p0

    :cond_1b
    return-object v0

    .line 124
    :cond_1c
    :goto_1c
    return-object v0

    .line 126
    :catchall_1d
    move-exception p0

    .line 127
    const-string v1, "ShoalQs"

    const-string v2, "editor: cannot resolve tile user"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 128
    return-object v0
.end method

.method static leavesEditing(F)Z
    .registers 1

    .line 95
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditMotion;->leavesEditing(F)Z

    move-result p0

    return p0
.end method

.method static mayWrite(Lcom/android/systemui/qs/QSHost;Landroid/content/Context;)Z
    .registers 4

    .line 134
    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sHost:Lcom/android/systemui/qs/QSHost;

    if-ne p0, v1, :cond_10

    invoke-interface {p0}, Lcom/android/systemui/qs/QSHost;->getUserId()I

    move-result p0

    invoke-static {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->canEdit(Landroid/content/Context;I)Z

    move-result p0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_11

    if-eqz p0, :cond_10

    const/4 v0, 0x1

    :cond_10
    return v0

    .line 135
    :catchall_11
    move-exception p0

    .line 136
    return v0
.end method

.method static open(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 5

    .line 155
    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sPanel:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p0, :cond_5e

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sHost:Lcom/android/systemui/qs/QSHost;

    if-eqz v1, :cond_5e

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-nez v1, :cond_5e

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->expansion()F

    move-result v1

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->leavesEditing(F)Z

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_5e

    .line 156
    :cond_1c
    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->pending:Ljava/lang/ref/WeakReference;

    .line 157
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 158
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->watchBoundary(Landroid/content/Context;)V

    .line 159
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->currentUser()I

    move-result v2

    .line 160
    const-class v3, Landroid/app/KeyguardManager;

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/KeyguardManager;

    .line 161
    if-ltz v2, :cond_5d

    if-nez v1, :cond_36

    goto :goto_5d

    .line 162
    :cond_36
    invoke-virtual {v1}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v1

    if-nez v1, :cond_46

    .line 163
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->currentUser()I

    move-result v1

    if-ne v2, v1, :cond_45

    invoke-static {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->openNow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;I)V

    .line 164
    :cond_45
    return-void

    .line 166
    :cond_46
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->starter(Lcom/android/systemui/plugins/qs/QSTile;)Lcom/android/systemui/plugins/ActivityStarter;

    move-result-object v1

    .line 167
    if-nez v1, :cond_4d

    return-void

    .line 168
    :cond_4d
    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 169
    sput-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->pending:Ljava/lang/ref/WeakReference;

    .line 170
    new-instance p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor$$ExternalSyntheticLambda0;

    invoke-direct {p0, v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor$$ExternalSyntheticLambda0;-><init>(Ljava/lang/ref/WeakReference;I)V

    invoke-interface {v1, p0}, Lcom/android/systemui/plugins/ActivityStarter;->postQSRunnableDismissingKeyguard(Ljava/lang/Runnable;)V
    :try_end_5c
    .catchall {:try_start_1 .. :try_end_5c} :catchall_5f

    .line 185
    goto :goto_69

    .line 161
    :cond_5d
    :goto_5d
    return-void

    .line 155
    :cond_5e
    :goto_5e
    return-void

    .line 182
    :catchall_5f
    move-exception p0

    .line 183
    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->pending:Ljava/lang/ref/WeakReference;

    .line 184
    const-string v0, "ShoalQs"

    const-string v1, "editor: open failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 186
    :goto_69
    return-void
.end method

.method private static openNow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;I)V
    .registers 6

    .line 190
    const-string v0, "ShoalQs"

    :try_start_2
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sPanel:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p0, :cond_d

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sHost:Lcom/android/systemui/qs/QSHost;

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    .line 191
    :goto_e
    if-nez v1, :cond_16

    .line 192
    const-string p0, "editor: panel not started"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    return-void

    .line 195
    :cond_16
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->layoutContext(Lcom/android/systemui/qs/QSHost;)Landroid/content/Context;

    move-result-object v2

    .line 196
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-nez v3, :cond_38

    if-eqz v2, :cond_38

    invoke-static {v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->canEdit(Landroid/content/Context;I)Z

    move-result v3

    if-nez v3, :cond_27

    goto :goto_38

    .line 197
    :cond_27
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-direct {v3, v2, p0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;I)V

    .line 198
    invoke-virtual {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->showEditor(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    .line 199
    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->start()V

    .line 200
    const-string p0, "editor: opened"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_37
    .catchall {:try_start_2 .. :try_end_37} :catchall_39

    .line 203
    goto :goto_3f

    .line 196
    :cond_38
    :goto_38
    return-void

    .line 201
    :catchall_39
    move-exception p0

    .line 202
    const-string p1, "editor: open failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 204
    :goto_3f
    return-void
.end method

.method static register(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;)V
    .registers 3

    .line 34
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sPanel:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 35
    if-eqz v0, :cond_d

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->unregister(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 36
    :cond_d
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sPanel:Ljava/lang/ref/WeakReference;

    .line 37
    sput-object p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sHost:Lcom/android/systemui/qs/QSHost;

    .line 38
    return-void
.end method

.method static unregister(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 3

    .line 64
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sPanel:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_9

    return-void

    .line 65
    :cond_9
    const/4 v0, 0x0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->pending:Ljava/lang/ref/WeakReference;

    .line 66
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sPanel:Ljava/lang/ref/WeakReference;

    .line 67
    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->sHost:Lcom/android/systemui/qs/QSHost;

    .line 68
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->boundary:Landroid/content/BroadcastReceiver;

    .line 69
    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->boundary:Landroid/content/BroadcastReceiver;

    .line 71
    if-eqz v1, :cond_2c

    :try_start_1b
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_22
    .catchall {:try_start_1b .. :try_end_22} :catchall_23

    goto :goto_2c

    .line 72
    :catchall_23
    move-exception p0

    .line 73
    const-string v0, "ShoalQs"

    const-string v1, "editor: unregister lock receiver"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2d

    .line 74
    :cond_2c
    :goto_2c
    nop

    .line 75
    :goto_2d
    return-void
.end method

.method static userOf(Landroid/content/Context;)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 116
    const-class v0, Landroid/content/Context;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getUserId"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static watchBoundary(Landroid/content/Context;)V
    .registers 4

    .line 42
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->boundary:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 43
    :cond_5
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor$1;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor$1;-><init>()V

    .line 57
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.SCREEN_OFF"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 58
    const-string v2, "android.intent.action.USER_SWITCHED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 59
    const/4 v2, 0x4

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 60
    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->boundary:Landroid/content/BroadcastReceiver;

    .line 61
    return-void
.end method
