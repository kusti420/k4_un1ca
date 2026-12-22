.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda2;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda2;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda2;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$$ExternalSyntheticLambda2;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    check-cast p1, Landroid/app/appsearch/AppSearchResult;

    invoke-virtual {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->lambda$start$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeaderWeather(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Landroid/app/appsearch/AppSearchResult;)V

    return-void
.end method
