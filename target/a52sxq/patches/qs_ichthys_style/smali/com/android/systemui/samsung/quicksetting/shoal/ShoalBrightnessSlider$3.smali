.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$3;
.super Ljava/lang/Object;
.source "ShoalBrightnessSlider.java"

# interfaces
.implements Lcom/android/systemui/plugins/qs/QSTile$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 523
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onStateChanged$0$com-android-systemui-samsung-quicksetting-shoal-ShoalBrightnessSlider$3(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    .registers 3

    .line 533
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$mnightIcon(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;Lcom/android/systemui/plugins/qs/QSTile$State;)V

    return-void
.end method

.method public onStateChanged(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    .registers 5

    .line 526
    nop

    .line 528
    const/4 v0, 0x0

    if-eqz p1, :cond_13

    :try_start_4
    invoke-virtual {p1}, Lcom/android/systemui/plugins/qs/QSTile$State;->copy()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object p1
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_a

    move-object v0, p1

    goto :goto_13

    .line 529
    :catchall_a
    move-exception p1

    .line 530
    const-string v1, "ShoalQs"

    const-string v2, "brightness: night state"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_14

    .line 531
    :cond_13
    :goto_13
    nop

    .line 532
    :goto_14
    nop

    .line 533
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object p1

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$3$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$3$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider$3;Lcom/android/systemui/plugins/qs/QSTile$State;)V

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 534
    return-void
.end method
