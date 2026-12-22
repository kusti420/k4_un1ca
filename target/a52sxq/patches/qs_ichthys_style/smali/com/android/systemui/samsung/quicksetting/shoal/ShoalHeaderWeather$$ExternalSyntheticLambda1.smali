.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda1;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda1;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->lambda$rebind$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeaderWeather(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V

    return-void
.end method
