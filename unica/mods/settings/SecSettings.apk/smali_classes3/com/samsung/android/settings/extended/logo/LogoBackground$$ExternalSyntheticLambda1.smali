.class public final synthetic Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/WallpaperManager;

.field public final synthetic f$1:Landroid/widget/ImageView;

.field public final synthetic f$2:Ljava/lang/Integer;


# direct methods
.method public synthetic constructor <init>(Landroid/app/WallpaperManager;Landroid/widget/ImageView;Ljava/lang/Integer;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda1;->f$0:Landroid/app/WallpaperManager;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda1;->f$1:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda1;->f$0:Landroid/app/WallpaperManager;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda1;->f$1:Landroid/widget/ImageView;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Integer;

    invoke-static {v0, v1, p0}, Lcom/samsung/android/settings/extended/logo/LogoBackground;->lambda$show$0(Landroid/app/WallpaperManager;Landroid/widget/ImageView;Ljava/lang/Integer;)V

    return-void
.end method
