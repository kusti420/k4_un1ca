.class public final synthetic Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemupdater/MainActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemupdater/MainActivity;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda12;->f$0:Lcom/android/systemupdater/MainActivity;

    iput p2, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda12;->f$1:I

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda12;->f$0:Lcom/android/systemupdater/MainActivity;

    iget p0, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda12;->f$1:I

    invoke-virtual {v0, p0, p1, p2}, Lcom/android/systemupdater/MainActivity;->lambda$onCreate$2$com-android-systemupdater-MainActivity(ILandroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method
