.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;
.super Landroid/database/ContentObserver;
.source "ShoalHeaderWeather.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Binding"
.end annotation


# instance fields
.field final context:Landroid/content/Context;

.field final owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Landroid/content/Context;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 159
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    .line 160
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$fgetmain(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)Landroid/os/Handler;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 161
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    .line 162
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->context:Landroid/content/Context;

    .line 163
    return-void
.end method


# virtual methods
.method current()Z
    .registers 3

    .line 166
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$fgetbinding(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    move-result-object v0

    if-ne v0, p0, :cond_1c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    return v0
.end method

.method public onChange(Z)V
    .registers 2

    .line 170
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$fgetbinding(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;

    move-result-object p1

    if-ne p1, p0, :cond_d

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$Binding;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;->-$$Nest$mrebind(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;)V

    .line 171
    :cond_d
    return-void
.end method
