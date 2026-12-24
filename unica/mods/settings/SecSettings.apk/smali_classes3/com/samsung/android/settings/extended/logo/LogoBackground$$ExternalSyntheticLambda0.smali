.class public final synthetic Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/ImageView;

.field public final synthetic f$1:Ljava/lang/Integer;

.field public final synthetic f$2:Landroid/graphics/drawable/Drawable;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ImageView;Ljava/lang/Integer;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda0;->f$0:Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Integer;

    iput-object p3, p0, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda0;->f$2:Landroid/graphics/drawable/Drawable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda0;->f$0:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Integer;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/logo/LogoBackground$$ExternalSyntheticLambda0;->f$2:Landroid/graphics/drawable/Drawable;

    invoke-static {v0, v1, p0}, Lcom/samsung/android/settings/extended/logo/LogoBackground;->lambda$show$1(Landroid/widget/ImageView;Ljava/lang/Integer;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
