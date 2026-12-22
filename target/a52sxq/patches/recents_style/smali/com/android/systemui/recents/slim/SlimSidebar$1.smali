.class Lcom/android/systemui/recents/slim/SlimSidebar$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "SlimSidebar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimSidebar;-><init>(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimSidebar$Host;IFZII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimSidebar;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimSidebar;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 80
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$1;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 5

    .line 83
    if-eqz p1, :cond_22

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p4

    sub-float/2addr p3, p4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    sub-float/2addr p1, p2

    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimSidebar$1;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-static {p2}, Lcom/android/systemui/recents/slim/SlimSidebar;->-$$Nest$fgetmIconSize(Lcom/android/systemui/recents/slim/SlimSidebar;)I

    move-result p2

    invoke-static {p3, p1, p2}, Lcom/android/systemui/recents/slim/SlimLogic;->sidebarFling(FFI)Z

    move-result p1

    if-eqz p1, :cond_22

    const/4 p1, 0x1

    goto :goto_23

    :cond_22
    const/4 p1, 0x0

    :goto_23
    return p1
.end method
