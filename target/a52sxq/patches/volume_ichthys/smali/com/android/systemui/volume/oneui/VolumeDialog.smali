.class final Lcom/android/systemui/volume/oneui/VolumeDialog;
.super Landroid/app/Dialog;
.source "VolumeDialog.java"


# static fields
.field static final PANEL_ON_LEFT:Z = false


# instance fields
.field dismissedFromModel:Z

.field private root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

.field private scope:Lcom/android/systemui/volume/oneui/DialogScope;

.field private final visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;


# direct methods
.method static bridge synthetic -$$Nest$fgetroot(Lcom/android/systemui/volume/oneui/VolumeDialog;)Lcom/android/systemui/volume/oneui/VolumeDialogLayout;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialog;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscope(Lcom/android/systemui/volume/oneui/VolumeDialog;)Lcom/android/systemui/volume/oneui/DialogScope;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialog;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetvisibilityInteractor(Lcom/android/systemui/volume/oneui/VolumeDialog;)Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialog;->visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputscope(Lcom/android/systemui/volume/oneui/VolumeDialog;Lcom/android/systemui/volume/oneui/DialogScope;)V
    .registers 2

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialog;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    return-void
.end method

.method static bridge synthetic -$$Nest$mendScope(Lcom/android/systemui/volume/oneui/VolumeDialog;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->endScope()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;)V
    .registers 5

    .line 38
    invoke-static {p1}, Lcom/android/systemui/volume/oneui/VolumeDialog;->themeId(Landroid/content/Context;)I

    move-result v0

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 39
    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialog;->visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    .line 40
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 41
    const p2, 0x1040028

    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    .line 45
    invoke-static {p1}, Lcom/android/systemui/volume/oneui/Hidden;->addTrustedOverlayFlag(Landroid/view/Window;)V

    .line 46
    const/16 p2, 0x7e4

    invoke-virtual {p1, p2}, Landroid/view/Window;->setType(I)V

    .line 47
    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/view/Window;->setWindowAnimations(I)V

    .line 48
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 49
    const-string v1, "VolumeDialog"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 50
    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 51
    const/4 v0, -0x2

    invoke-virtual {p1, v0, p2}, Landroid/view/Window;->setLayout(II)V

    .line 53
    const p2, 0x800005

    invoke-virtual {p1, p2}, Landroid/view/Window;->setGravity(I)V

    .line 54
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialog;->setCancelable(Z)V

    .line 55
    invoke-virtual {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialog;->setCanceledOnTouchOutside(Z)V

    .line 56
    return-void
.end method

.method private endScope()V
    .registers 3

    .line 90
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialog;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    .line 91
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialog;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    .line 92
    if-nez v0, :cond_8

    return-void

    .line 94
    :cond_8
    :try_start_8
    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/DialogScope;->dispose()V
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_b} :catch_c
    .catch Ljava/lang/LinkageError; {:try_start_8 .. :try_end_b} :catch_c

    .line 97
    goto :goto_12

    .line 95
    :catch_c
    move-exception v0

    .line 96
    const-string v1, "dialog scope"

    invoke-static {v1, v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 98
    :goto_12
    return-void
.end method

.method private static themeId(Landroid/content/Context;)I
    .registers 4

    .line 59
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 60
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 59
    const-string v1, "Theme.SystemUI.Dialog.Volume"

    const-string v2, "style"

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 61
    if-eqz p0, :cond_13

    goto :goto_16

    :cond_13
    const p0, 0x1030130

    :goto_16
    return p0
.end method


# virtual methods
.method dismissFromModel()V
    .registers 2

    .line 33
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialog;->dismissedFromModel:Z

    .line 34
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->dismiss()V

    .line 35
    return-void
.end method

.method synthetic lambda$onTouchEvent$0$com-android-systemui-volume-oneui-VolumeDialog()V
    .registers 3

    .line 110
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialog;->visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->dismissDialog(I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 66
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 67
    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialog;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    .line 69
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialog;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, 0x5

    const/4 v3, -0x2

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialog;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialog$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/volume/oneui/VolumeDialog$1;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialog;)V

    invoke-virtual {p1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 86
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 107
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 108
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_17

    .line 109
    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialog$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialog$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialog;)V

    invoke-static {p1}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 111
    const/4 p1, 0x1

    return p1

    .line 114
    :cond_17
    const/4 p1, 0x0

    return p1
.end method
