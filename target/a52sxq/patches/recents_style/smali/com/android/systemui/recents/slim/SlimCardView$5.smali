.class Lcom/android/systemui/recents/slim/SlimCardView$5;
.super Ljava/lang/Object;
.source "SlimCardView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimCardView;->showOptions()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimCardView;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 310
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$5;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 313
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView$5;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimCardView;)Lcom/android/systemui/recents/slim/SlimCardView$Host;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView$5;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-interface {v0, v1}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->info(Lcom/android/systemui/recents/slim/SlimCardView;)V

    .line 314
    return-void
.end method
