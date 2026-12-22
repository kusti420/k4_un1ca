.class public final synthetic Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemupdater/MainActivity;

.field public final synthetic f$1:Lcom/android/systemupdater/Ota$Meta;

.field public final synthetic f$2:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemupdater/MainActivity;Lcom/android/systemupdater/Ota$Meta;Landroid/app/AlertDialog;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda8;->f$0:Lcom/android/systemupdater/MainActivity;

    iput-object p2, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda8;->f$1:Lcom/android/systemupdater/Ota$Meta;

    iput-object p3, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda8;->f$2:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda8;->f$0:Lcom/android/systemupdater/MainActivity;

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda8;->f$1:Lcom/android/systemupdater/Ota$Meta;

    iget-object p0, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda8;->f$2:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1, p0}, Lcom/android/systemupdater/MainActivity;->lambda$install$0$com-android-systemupdater-MainActivity(Lcom/android/systemupdater/Ota$Meta;Landroid/app/AlertDialog;)V

    return-void
.end method
