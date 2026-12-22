.class public final synthetic Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/Toolbar$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemupdater/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemupdater/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda11;->f$0:Lcom/android/systemupdater/MainActivity;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda11;->f$0:Lcom/android/systemupdater/MainActivity;

    invoke-virtual {p0, p1}, Lcom/android/systemupdater/MainActivity;->lambda$onCreate$1$com-android-systemupdater-MainActivity(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method
