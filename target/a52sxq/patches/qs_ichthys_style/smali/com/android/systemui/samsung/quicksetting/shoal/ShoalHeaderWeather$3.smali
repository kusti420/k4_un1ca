.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;
.super Ljava/lang/Object;
.source "ShoalHeaderWeather.java"

# interfaces
.implements Landroid/app/appsearch/BatchResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->refresh(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/app/appsearch/BatchResultCallback<",
        "Ljava/lang/String;",
        "Landroid/app/appsearch/GenericDocument;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

.field final synthetic val$b:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

.field final synthetic val$id:J


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;J)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 314
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->val$b:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    iput-wide p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->val$id:J

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Landroid/app/appsearch/AppSearchBatchResult;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/appsearch/AppSearchBatchResult<",
            "Ljava/lang/String;",
            "Landroid/app/appsearch/GenericDocument;",
            ">;)V"
        }
    .end annotation

    .line 317
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$fgetbinding(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->val$b:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    if-ne v0, v1, :cond_39

    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->val$id:J

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$fgetrequest(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_17

    goto :goto_39

    .line 318
    :cond_17
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBatchResult;->getSuccesses()Ljava/util/Map;

    move-result-object p1

    const-string v0, "publish_weather_data_document_id_1"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/appsearch/GenericDocument;

    .line 319
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->val$b:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    if-eqz p1, :cond_34

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->val$b:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->context:Landroid/content/Context;

    invoke-static {v2, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$mread(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Landroid/content/Context;Landroid/app/appsearch/GenericDocument;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;

    move-result-object p1

    goto :goto_35

    :cond_34
    const/4 p1, 0x0

    :goto_35
    invoke-static {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$mpublish(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V

    .line 320
    return-void

    .line 317
    :cond_39
    :goto_39
    return-void
.end method

.method public onSystemError(Ljava/lang/Throwable;)V
    .registers 6

    .line 324
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$fgetbinding(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->val$b:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    if-ne v0, v1, :cond_27

    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->val$id:J

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$fgetrequest(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_17

    goto :goto_27

    .line 325
    :cond_17
    const-string v0, "ShoalQs"

    const-string v1, "weather: read"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 326
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$3;->val$b:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$mpublish(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;)V

    .line 327
    return-void

    .line 324
    :cond_27
    :goto_27
    return-void
.end method
