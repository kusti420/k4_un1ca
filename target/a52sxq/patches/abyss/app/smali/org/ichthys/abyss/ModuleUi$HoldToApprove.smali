.class final Lorg/ichthys/abyss/ModuleUi$HoldToApprove;
.super Landroid/widget/TextView;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/ModuleUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "HoldToApprove"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/ModuleUi$HoldToApprove$Done;
    }
.end annotation


# static fields
.field private static final HOLD_MS:J = 0x3e8L


# instance fields
.field private final mDone:Lorg/ichthys/abyss/ModuleUi$HoldToApprove$Done;

.field private final mFire:Ljava/lang/Runnable;

.field private mHolding:Z

.field private final mLabel:Ljava/lang/CharSequence;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDone(Lorg/ichthys/abyss/ModuleUi$HoldToApprove;)Lorg/ichthys/abyss/ModuleUi$HoldToApprove$Done;
    .registers 1

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->mDone:Lorg/ichthys/abyss/ModuleUi$HoldToApprove$Done;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHolding(Lorg/ichthys/abyss/ModuleUi$HoldToApprove;)Z
    .registers 1

    iget-boolean p0, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->mHolding:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLabel(Lorg/ichthys/abyss/ModuleUi$HoldToApprove;)Ljava/lang/CharSequence;
    .registers 1

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->mLabel:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmHolding(Lorg/ichthys/abyss/ModuleUi$HoldToApprove;Z)V
    .registers 2

    iput-boolean p1, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->mHolding:Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/CharSequence;Lorg/ichthys/abyss/ModuleUi$HoldToApprove$Done;)V
    .registers 7

    const/4 v0, 0x0

    const v1, 0x7f050002

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    new-instance v0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove$1;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove$1;-><init>(Lorg/ichthys/abyss/ModuleUi$HoldToApprove;)V

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->mFire:Ljava/lang/Runnable;

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->mLabel:Ljava/lang/CharSequence;

    iput-object p3, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->mDone:Lorg/ichthys/abyss/ModuleUi$HoldToApprove$Done;

    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setText(Ljava/lang/CharSequence;)V

    const/16 p3, 0x11

    invoke-virtual {p0, p3}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setGravity(I)V

    const p3, 0x7f030003

    invoke-virtual {p0, p3}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setBackgroundResource(I)V

    sget-object p3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p0, p3}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p3, 0x1

    invoke-virtual {p0, p3}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setFilterTouchesWhenObscured(Z)V

    invoke-virtual {p0, p3}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setClickable(Z)V

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const p3, 0x7f040064

    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ". "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private cancel()V
    .registers 3

    iget-boolean v0, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->mHolding:Z

    if-eqz v0, :cond_14

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->mHolding:Z

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->mFire:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setPressed(Z)V

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->mLabel:Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setText(Ljava/lang/CharSequence;)V

    :cond_14
    return-void
.end method

.method static realTouch(Landroid/view/MotionEvent;)Z
    .registers 6

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v1

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v2

    const/4 v3, 0x1

    if-eq v1, v3, :cond_f

    const/4 v4, 0x2

    if-ne v1, v4, :cond_20

    :cond_f
    const/16 v1, 0x1002

    invoke-virtual {p0, v1}, Landroid/view/MotionEvent;->isFromSource(I)Z

    move-result p0

    if-eqz p0, :cond_20

    if-eqz v2, :cond_20

    invoke-virtual {v2}, Landroid/view/InputDevice;->isVirtual()Z

    move-result p0

    if-nez p0, :cond_20

    return v3

    :cond_20
    return v0
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-eqz v0, :cond_55

    if-eq v0, v2, :cond_51

    const/4 v3, 0x2

    if-eq v0, v3, :cond_18

    if-eq v0, v1, :cond_51

    return v2

    :cond_18
    iget-boolean v0, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->mHolding:Z

    if-eqz v0, :cond_50

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_4d

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_4d

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_4d

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->getHeight()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_4d

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    if-le p1, v2, :cond_50

    :cond_4d
    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->cancel()V

    :cond_50
    return v2

    :cond_51
    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->cancel()V

    return v2

    :cond_55
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getFlags()I

    move-result v0

    and-int/2addr v0, v1

    if-eqz v0, :cond_63

    const p1, 0x7f040067

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setText(I)V

    return v2

    :cond_63
    invoke-static {p1}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->realTouch(Landroid/view/MotionEvent;)Z

    move-result p1

    if-nez p1, :cond_70

    const p1, 0x7f040063

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setText(I)V

    return v2

    :cond_70
    iput-boolean v2, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->mHolding:Z

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setPressed(Z)V

    const p1, 0x7f040066

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setText(I)V

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->mFire:Ljava/lang/Runnable;

    const-wide/16 v0, 0x3e8

    invoke-virtual {p0, p1, v0, v1}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->postDelayed(Ljava/lang/Runnable;J)Z

    return v2
.end method

.method public performClick()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method
