.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$2;
.super Landroid/database/ContentObserver;
.source "ShoalBrightnessController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->register()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;Landroid/os/Handler;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 198
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetobserver(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Landroid/database/ContentObserver;

    move-result-object p1

    if-ne p0, p1, :cond_d

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$mrefreshWhileListening(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V

    .line 199
    :cond_d
    return-void
.end method
