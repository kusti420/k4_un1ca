.class Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "SlimPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;-><init>(Lcom/android/systemui/recents/slim/SlimPanel;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2004
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .registers 5

    .line 2012
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->-$$Nest$fgetmCanceled(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 2013
    :cond_a
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    invoke-static {v2}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->-$$Nest$fgetmScale(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    invoke-static {v2, p1}, Lcom/android/systemui/recents/slim/SlimLogic;->pinchScale(FF)F

    move-result p1

    invoke-static {v0, p1}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->-$$Nest$fputmScale(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;F)V

    .line 2014
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->-$$Nest$fgetmScale(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;)F

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimLogic;->pinchArmed(F)Z

    move-result v0

    invoke-static {p1, v0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->-$$Nest$fputmArmed(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;Z)V

    .line 2015
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmContent(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/widget/LinearLayout;

    move-result-object p1

    if-eqz p1, :cond_4b

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmContent(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->-$$Nest$fgetmScale(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;)F

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimLogic;->pinchAlpha(F)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2016
    :cond_4b
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmWarning(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6b

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmWarning(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->-$$Nest$fgetmArmed(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;)Z

    move-result v0

    if-eqz v0, :cond_66

    goto :goto_68

    :cond_66
    const/16 v1, 0x8

    :goto_68
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2017
    :cond_6b
    const/4 p1, 0x1

    return p1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .registers 2

    .line 2007
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->-$$Nest$fgetmCanceled(Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;)Z

    move-result p1

    if-nez p1, :cond_14

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;

    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimPanel$ListScroll;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mhasClearable(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result p1

    if-eqz p1, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    return p1
.end method
