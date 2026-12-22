.class Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView$1;
.super Ljava/lang/Object;
.source "SlimSidebar.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 281
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView$1;->this$1:Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 284
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView$1;->this$1:Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimSidebar;->-$$Nest$fgetmItemHeight(Lcom/android/systemui/recents/slim/SlimSidebar;)I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_22

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView$1;->this$1:Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView$1;->this$1:Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;

    invoke-virtual {v2}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->getScrollY()I

    move-result v2

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView$1;->this$1:Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;

    iget-object v3, v3, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-static {v3}, Lcom/android/systemui/recents/slim/SlimSidebar;->-$$Nest$fgetmItemHeight(Lcom/android/systemui/recents/slim/SlimSidebar;)I

    move-result v3

    invoke-static {v2, v3}, Lcom/android/systemui/recents/slim/SlimLogic;->snap(II)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->smoothScrollTo(II)V

    .line 285
    :cond_22
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView$1;->this$1:Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;->-$$Nest$fputmSnap(Lcom/android/systemui/recents/slim/SlimSidebar$SnapScrollView;Z)V

    .line 286
    return-void
.end method
