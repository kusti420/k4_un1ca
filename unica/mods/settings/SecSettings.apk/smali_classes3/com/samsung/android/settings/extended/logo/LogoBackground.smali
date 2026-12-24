.class public final Lcom/samsung/android/settings/extended/logo/LogoBackground;
.super Ljava/lang/Object;
.source "LogoBackground.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "LogoBackground"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$show$0(Landroid/app/WallpaperManager;Landroid/widget/ImageView;Ljava/lang/Integer;)V
    .registers 6

    const/4 v0, 0x1

    .line 29
    :try_start_1
    invoke-virtual {p0, v0}, Landroid/app/WallpaperManager;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_5} :catch_b

    .line 30
    :try_start_5
    invoke-virtual {p0}, Landroid/app/WallpaperManager;->forgetLoadedWallpaper()V
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_8} :catch_9

    goto :goto_14

    :catch_9
    move-exception p0

    goto :goto_d

    :catch_b
    move-exception p0

    const/4 v0, 0x0

    .line 32
    :goto_d
    const-string v1, "LogoBackground"

    const-string v2, "wallpaper"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 35
    :goto_14
    new-instance p0, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda0;

    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda0;-><init>(Landroid/widget/ImageView;Ljava/lang/Integer;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$show$1(Landroid/widget/ImageView;Ljava/lang/Integer;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    .line 36
    invoke-virtual {p0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_7

    goto :goto_10

    .line 37
    :cond_7
    invoke-virtual {p0, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-nez p2, :cond_10

    const/4 p1, 0x0

    .line 38
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    :cond_10
    :goto_10
    return-void
.end method

.method public static show(Landroid/widget/ImageView;)V
    .registers 5

    .line 20
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object v0

    const/4 v1, 0x1

    .line 21
    invoke-virtual {v0, v1}, Landroid/app/WallpaperManager;->getWallpaperId(I)I

    move-result v1

    if-ltz v1, :cond_1e

    .line 23
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    return-void

    .line 24
    :cond_1e
    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, v1}, Ljava/lang/Integer;-><init>(I)V

    .line 25
    invoke-virtual {p0, v2}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 26
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0, p0, v2}, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda1;-><init>(Landroid/app/WallpaperManager;Landroid/widget/ImageView;Ljava/lang/Integer;)V

    const-string p0, "logo-background"

    invoke-direct {v1, v3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 40
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method
