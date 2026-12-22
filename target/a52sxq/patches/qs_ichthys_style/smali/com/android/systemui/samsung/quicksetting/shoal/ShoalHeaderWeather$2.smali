.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$2;
.super Ljava/lang/Object;
.source "ShoalHeaderWeather.java"

# interfaces
.implements Landroid/app/appsearch/observer/ObserverCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->start(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

.field final synthetic val$b:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 264
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$2;->val$b:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDocumentChanged(Landroid/app/appsearch/observer/DocumentChangeInfo;)V
    .registers 3

    .line 272
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$2;->val$b:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$mrefresh(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V

    .line 273
    return-void
.end method

.method public onSchemaChanged(Landroid/app/appsearch/observer/SchemaChangeInfo;)V
    .registers 3

    .line 267
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$2;->val$b:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$mrefresh(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;)V

    .line 268
    return-void
.end method
