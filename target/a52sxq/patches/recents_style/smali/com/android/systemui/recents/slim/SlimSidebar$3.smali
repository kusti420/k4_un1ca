.class Lcom/android/systemui/recents/slim/SlimSidebar$3;
.super Ljava/lang/Object;
.source "SlimSidebar.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimSidebar;->setEntries(Ljava/util/List;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

.field final synthetic val$e:Lcom/android/systemui/recents/slim/SlimSidebar$Entry;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimSidebar;Lcom/android/systemui/recents/slim/SlimSidebar$Entry;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 154
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimSidebar$3;->val$e:Lcom/android/systemui/recents/slim/SlimSidebar$Entry;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$3;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 158
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar$3;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimSidebar;->-$$Nest$fgetmFling(Lcom/android/systemui/recents/slim/SlimSidebar;)Landroid/view/GestureDetector;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 159
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar$3;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$3;->val$e:Lcom/android/systemui/recents/slim/SlimSidebar$Entry;

    invoke-static {v0, p1, v1, p2}, Lcom/android/systemui/recents/slim/SlimSidebar;->-$$Nest$mfling(Lcom/android/systemui/recents/slim/SlimSidebar;Landroid/view/View;Lcom/android/systemui/recents/slim/SlimSidebar$Entry;Landroid/view/MotionEvent;)V
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_16

    .line 160
    const/4 p1, 0x1

    return p1

    .line 164
    :cond_15
    goto :goto_20

    .line 162
    :catchall_16
    move-exception p1

    .line 163
    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimSidebar$3;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-static {p2}, Lcom/android/systemui/recents/slim/SlimSidebar;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimSidebar;)Lcom/android/systemui/recents/slim/SlimSidebar$Host;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/android/systemui/recents/slim/SlimSidebar$Host;->fail(Ljava/lang/Throwable;)V

    .line 165
    :goto_20
    const/4 p1, 0x0

    return p1
.end method
