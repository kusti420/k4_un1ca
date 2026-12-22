.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda4;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda4;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda4;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda4;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda4;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda4;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->lambda$publish$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeaderWeather(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V

    return-void
.end method
