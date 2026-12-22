.class final Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter$InPlace;
.super Li3/j;
.source "HomeClockPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "InPlace"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter;


# direct methods
.method constructor <init>(Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 151
    iput-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter$InPlace;->this$0:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter;

    .line 152
    const-string p1, "ClockInPlace"

    invoke-direct {p0, p2, p1}, Li3/j;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 153
    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Canvas;)V
    .registers 4

    .line 157
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter$InPlace;->this$0:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter;

    invoke-static {v0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->postDimInstalled(Lh3/a;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 158
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter$InPlace;->this$0:Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter;->drawAbove(Landroid/graphics/Canvas;F)V

    .line 160
    :cond_e
    return-void
.end method
