.class Lcom/android/systemui/recents/slim/SlimCardView$4;
.super Ljava/lang/Object;
.source "SlimCardView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimCardView;-><init>(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimTasks$Item;Lcom/android/systemui/recents/slim/SlimTheme;ZIIZLcom/android/systemui/recents/slim/SlimCardView$Host;)V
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

    .line 194
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$4;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 3

    .line 198
    :try_start_0
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$4;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$mshowOptions(Lcom/android/systemui/recents/slim/SlimCardView;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 201
    goto :goto_10

    .line 199
    :catchall_6
    move-exception p1

    .line 200
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView$4;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimCardView;)Lcom/android/systemui/recents/slim/SlimCardView$Host;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->fail(Ljava/lang/Throwable;)V

    .line 202
    :goto_10
    const/4 p1, 0x1

    return p1
.end method
