.class public Lorg/ichthys/abyss/MarkTile;
.super Landroid/service/quicksettings/TileService;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/service/quicksettings/TileService;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick()V
    .registers 4

    const-string v0, "K4MARK"

    const-string v1, "mark"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->isOn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {p0}, Lorg/ichthys/abyss/NetLogService;->requestMark(Landroid/content/Context;)V

    return-void

    :cond_11
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lorg/ichthys/abyss/NetLogActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    const/high16 v2, 0x4000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/MarkTile;->startActivityAndCollapse(Landroid/app/PendingIntent;)V

    return-void
.end method

.method public onStartListening()V
    .registers 2

    invoke-virtual {p0}, Lorg/ichthys/abyss/MarkTile;->getQsTile()Landroid/service/quicksettings/Tile;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->isOn(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_f

    const/4 p0, 0x2

    goto :goto_10

    :cond_f
    const/4 p0, 0x1

    :goto_10
    invoke-virtual {v0, p0}, Landroid/service/quicksettings/Tile;->setState(I)V

    invoke-virtual {v0}, Landroid/service/quicksettings/Tile;->updateTile()V

    return-void
.end method
