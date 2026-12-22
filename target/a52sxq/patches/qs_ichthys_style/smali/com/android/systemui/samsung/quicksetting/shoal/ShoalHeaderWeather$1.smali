.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$1;
.super Landroid/content/BroadcastReceiver;
.source "ShoalHeaderWeather.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->setWatching(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 178
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 180
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$fgetuserReceiver(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)Landroid/content/BroadcastReceiver;

    move-result-object p1

    if-ne p1, p0, :cond_d

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$mrebind(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)V

    .line 181
    :cond_d
    return-void
.end method
