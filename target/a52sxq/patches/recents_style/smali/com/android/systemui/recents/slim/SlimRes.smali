.class final Lcom/android/systemui/recents/slim/SlimRes;
.super Ljava/lang/Object;
.source "SlimRes.java"


# static fields
.field static final ANIM_ENTER:Ljava/lang/String; = "slim_recents_app_enter"

.field static final ANIM_EXIT:Ljava/lang/String; = "slim_recents_app_exit"

.field static final DELETE:Ljava/lang/String; = "slim_recents_delete"

.field static final DONE:Ljava/lang/String; = "slim_recents_done"

.field static final EMPTY:Ljava/lang/String; = "slim_recents_empty"

.field static final EXPAND:Ljava/lang/String; = "slim_recents_expand"

.field static final FAVORITE:Ljava/lang/String; = "slim_recents_favorite"

.field static final INFO:Ljava/lang/String; = "slim_recents_app_info"

.field static final KEYGUARD:Ljava/lang/String; = "slim_recents_keyguard"

.field static final KILL:Ljava/lang/String; = "slim_recents_kill_app"

.field static final OPTIONS:Ljava/lang/String; = "slim_recents_options"

.field static final PIN:Ljava/lang/String; = "slim_recents_pin"

.field static final SPLIT:Ljava/lang/String; = "slim_recents_multiwindow"

.field private static final TAG:Ljava/lang/String; = "SlimRecents"

.field static final WINDOW_LEFT:Ljava/lang/String; = "slim_recents_window_left"

.field static final WINDOW_RIGHT:Ljava/lang/String; = "slim_recents_window_right"

.field static final WINDOW_SCALE:Ljava/lang/String; = "slim_recents_window_scale"

.field private static sConfig:Landroid/content/res/Configuration;

.field private static final sIds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static sRes:Landroid/content/res/Resources;

.field private static final sStates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable$ConstantState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 34
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/systemui/recents/slim/SlimRes;->sIds:Ljava/util/Map;

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/systemui/recents/slim/SlimRes;->sStates:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static check(Landroid/content/Context;)V
    .registers 3

    .line 46
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 47
    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 48
    sget-object v1, Lcom/android/systemui/recents/slim/SlimRes;->sRes:Landroid/content/res/Resources;

    if-ne p0, v1, :cond_18

    sget-object v1, Lcom/android/systemui/recents/slim/SlimRes;->sConfig:Landroid/content/res/Configuration;

    if-eqz v1, :cond_18

    sget-object v1, Lcom/android/systemui/recents/slim/SlimRes;->sConfig:Landroid/content/res/Configuration;

    invoke-virtual {v1, v0}, Landroid/content/res/Configuration;->diff(Landroid/content/res/Configuration;)I

    move-result v1

    if-eqz v1, :cond_2b

    .line 49
    :cond_18
    sput-object p0, Lcom/android/systemui/recents/slim/SlimRes;->sRes:Landroid/content/res/Resources;

    .line 50
    new-instance p0, Landroid/content/res/Configuration;

    invoke-direct {p0, v0}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    sput-object p0, Lcom/android/systemui/recents/slim/SlimRes;->sConfig:Landroid/content/res/Configuration;

    .line 51
    sget-object p0, Lcom/android/systemui/recents/slim/SlimRes;->sIds:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 52
    sget-object p0, Lcom/android/systemui/recents/slim/SlimRes;->sStates:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 54
    :cond_2b
    return-void
.end method

.method static drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 100
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/android/systemui/recents/slim/SlimRes;->drawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static drawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    .registers 7

    .line 73
    const-string v0, "SlimRecents"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimRes;->check(Landroid/content/Context;)V

    .line 74
    sget-object v2, Lcom/android/systemui/recents/slim/SlimRes;->sStates:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable$ConstantState;

    .line 76
    if-eqz v2, :cond_1d

    .line 77
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v2, v3, p0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_4e

    .line 79
    :cond_1d
    const-string v2, "drawable"

    invoke-static {p0, p1, v2}, Lcom/android/systemui/recents/slim/SlimRes;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 80
    if-nez v2, :cond_3c

    .line 81
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "SystemUI drawable missing: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    return-object v1

    .line 84
    :cond_3c
    invoke-virtual {p0, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 85
    if-nez p0, :cond_43

    return-object v1

    .line 86
    :cond_43
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v2

    .line 87
    if-eqz v2, :cond_4e

    sget-object v3, Lcom/android/systemui/recents/slim/SlimRes;->sStates:Ljava/util/Map;

    invoke-interface {v3, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    :cond_4e
    :goto_4e
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 90
    if-eqz p2, :cond_57

    invoke-virtual {p0, p2}, Landroid/graphics/drawable/Drawable;->setTint(I)V
    :try_end_57
    .catchall {:try_start_3 .. :try_end_57} :catchall_58

    .line 91
    :cond_57
    return-object p0

    .line 92
    :catchall_58
    move-exception p0

    .line 93
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "drawable "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 94
    return-object v1
.end method

.method static id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .registers 5

    .line 57
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_17

    .line 58
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    .line 60
    :cond_17
    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimRes;->check(Landroid/content/Context;)V

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 62
    sget-object v1, Lcom/android/systemui/recents/slim/SlimRes;->sIds:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 63
    if-nez v1, :cond_50

    .line 64
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 65
    sget-object p0, Lcom/android/systemui/recents/slim/SlimRes;->sIds:Ljava/util/Map;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    :cond_50
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method
