.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$1;
.super Landroid/content/BroadcastReceiver;
.source "ShoalNotesStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 119
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->reload()V

    .line 120
    return-void
.end method
