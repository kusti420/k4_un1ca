.class Lcom/android/systemui/k4/K4Watch$Session$1;
.super Landroid/database/ContentObserver;
.source "K4Watch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/k4/K4Watch$Session;->open()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/k4/K4Watch$Session;


# direct methods
.method constructor <init>(Lcom/android/systemui/k4/K4Watch$Session;Landroid/os/Handler;)V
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

    .line 336
    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session$1;->this$1:Lcom/android/systemui/k4/K4Watch$Session;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 338
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session$1;->this$1:Lcom/android/systemui/k4/K4Watch$Session;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Watch$Session;->ready()Z

    move-result p1

    if-eqz p1, :cond_12

    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session$1;->this$1:Lcom/android/systemui/k4/K4Watch$Session;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Watch$Session;->settings()V

    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session$1;->this$1:Lcom/android/systemui/k4/K4Watch$Session;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Watch$Session;->modes()V

    .line 339
    :cond_12
    return-void
.end method
