.class final Lcom/samsung/android/settings/extended/ui/K4Exits;
.super Ljava/lang/Object;
.source "K4Exits.java"


# static fields
.field private static final HELPERS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 10
    const-string v10, "cocktailsettings"

    const-string v11, "QrTileService"

    const-string v0, "appclips.screenshot"

    const-string v1, "edgelighting"

    const-string v2, "fgservices"

    const-string v3, "multiwindowui"

    const-string v4, "screenshot"

    const-string v5, "sweetsweetdesserts"

    const-string v6, "tuner"

    const-string v7, "QuickSettingsTile"

    const-string v8, "remote"

    const-string v9, "ui"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Exits;->HELPERS:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static helper(Landroid/app/ApplicationExitInfo;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 18
    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getProcessName()Ljava/lang/String;

    move-result-object p0

    .line 19
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 20
    :cond_c
    if-eqz p0, :cond_3a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 21
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 22
    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4Exits;->HELPERS:Ljava/util/List;

    invoke-interface {p1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3a

    return-object p0

    .line 24
    :cond_3a
    const-string p0, "other"

    return-object p0
.end method
