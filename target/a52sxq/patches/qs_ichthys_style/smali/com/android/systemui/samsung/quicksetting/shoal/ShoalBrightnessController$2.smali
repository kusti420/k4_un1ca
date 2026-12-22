.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$2;
.super Ljava/lang/Object;
.source "ShoalBrightnessController.java"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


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
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisplayAdded(I)V
    .registers 2

    .line 197
    return-void
.end method

.method public onDisplayChanged(I)V
    .registers 3

    .line 204
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetdisplayId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)I

    move-result v0

    if-ne p1, v0, :cond_15

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetdisplayListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Landroid/hardware/display/DisplayManager$DisplayListener;

    move-result-object p1

    if-ne p0, p1, :cond_15

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$mrefreshWhileListening(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V

    .line 205
    :cond_15
    return-void
.end method

.method public onDisplayRemoved(I)V
    .registers 2

    .line 200
    return-void
.end method
