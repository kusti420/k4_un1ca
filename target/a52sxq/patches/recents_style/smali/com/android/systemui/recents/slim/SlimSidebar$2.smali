.class Lcom/android/systemui/recents/slim/SlimSidebar$2;
.super Ljava/lang/Object;
.source "SlimSidebar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 142
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimSidebar$2;->val$e:Lcom/android/systemui/recents/slim/SlimSidebar$Entry;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$2;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 146
    :try_start_0
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$2;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-virtual {p1}, Lcom/android/systemui/recents/slim/SlimSidebar;->cancelQueued()V

    .line 147
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$2;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar$2;->val$e:Lcom/android/systemui/recents/slim/SlimSidebar$Entry;

    invoke-static {p1, v0}, Lcom/android/systemui/recents/slim/SlimSidebar;->-$$Nest$mlaunch(Lcom/android/systemui/recents/slim/SlimSidebar;Lcom/android/systemui/recents/slim/SlimSidebar$Entry;)V

    .line 148
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$2;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimSidebar;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimSidebar;)Lcom/android/systemui/recents/slim/SlimSidebar$Host;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/systemui/recents/slim/SlimSidebar$Host;->exit()V
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    .line 151
    goto :goto_20

    .line 149
    :catchall_16
    move-exception p1

    .line 150
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar$2;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimSidebar;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimSidebar;)Lcom/android/systemui/recents/slim/SlimSidebar$Host;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/android/systemui/recents/slim/SlimSidebar$Host;->fail(Ljava/lang/Throwable;)V

    .line 152
    :goto_20
    return-void
.end method
