.class synthetic Lcom/samsung/android/wallpaper/live/homeclock/EngineState$4;
.super Ljava/lang/Object;
.source "EngineState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/wallpaper/live/homeclock/EngineState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$samsung$android$wallpaper$live$homeclock$ReloadPolicy$Action:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 118
    invoke-static {}, Lcom/samsung/android/wallpaper/live/homeclock/ReloadPolicy$Action;->values()[Lcom/samsung/android/wallpaper/live/homeclock/ReloadPolicy$Action;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState$4;->$SwitchMap$com$samsung$android$wallpaper$live$homeclock$ReloadPolicy$Action:[I

    :try_start_9
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState$4;->$SwitchMap$com$samsung$android$wallpaper$live$homeclock$ReloadPolicy$Action:[I

    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/ReloadPolicy$Action;->NONE:Lcom/samsung/android/wallpaper/live/homeclock/ReloadPolicy$Action;

    invoke-virtual {v1}, Lcom/samsung/android/wallpaper/live/homeclock/ReloadPolicy$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_14} :catch_15

    goto :goto_16

    :catch_15
    move-exception v0

    :goto_16
    :try_start_16
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState$4;->$SwitchMap$com$samsung$android$wallpaper$live$homeclock$ReloadPolicy$Action:[I

    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/ReloadPolicy$Action;->KEEP:Lcom/samsung/android/wallpaper/live/homeclock/ReloadPolicy$Action;

    invoke-virtual {v1}, Lcom/samsung/android/wallpaper/live/homeclock/ReloadPolicy$Action;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_21} :catch_22

    goto :goto_23

    :catch_22
    move-exception v0

    :goto_23
    return-void
.end method
