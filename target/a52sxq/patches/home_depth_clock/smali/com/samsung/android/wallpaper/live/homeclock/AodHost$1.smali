.class Lcom/samsung/android/wallpaper/live/homeclock/AodHost$1;
.super Ljava/lang/Object;
.source "AodHost.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/wallpaper/live/homeclock/AodHost;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 54
    invoke-static {}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->-$$Nest$sfgetsHost()Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    move-result-object v0

    .line 55
    if-eqz v0, :cond_13

    invoke-static {v0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->-$$Nest$fgetrefs(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;)I

    move-result v1

    if-nez v1, :cond_13

    .line 56
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->-$$Nest$sfputsHost(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;)V

    .line 57
    invoke-static {v0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->-$$Nest$mdestroy(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;)V

    .line 59
    :cond_13
    return-void
.end method
