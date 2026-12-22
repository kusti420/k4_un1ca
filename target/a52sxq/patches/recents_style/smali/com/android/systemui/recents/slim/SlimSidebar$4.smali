.class Lcom/android/systemui/recents/slim/SlimSidebar$4;
.super Ljava/lang/Object;
.source "SlimSidebar.java"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimSidebar;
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

    .line 232
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$4;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackInvoked()V
    .registers 3

    .line 236
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSidebar$4;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimSidebar;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimSidebar;)Lcom/android/systemui/recents/slim/SlimSidebar$Host;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/systemui/recents/slim/SlimSidebar$Host;->exit()V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 239
    goto :goto_14

    .line 237
    :catchall_a
    move-exception v0

    .line 238
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimSidebar$4;->this$0:Lcom/android/systemui/recents/slim/SlimSidebar;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimSidebar;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimSidebar;)Lcom/android/systemui/recents/slim/SlimSidebar$Host;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/android/systemui/recents/slim/SlimSidebar$Host;->fail(Ljava/lang/Throwable;)V

    .line 240
    :goto_14
    return-void
.end method
