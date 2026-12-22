.class public final synthetic Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemupdater/MainActivity;

.field public final synthetic f$1:Lcom/android/systemupdater/Ota$Meta;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemupdater/MainActivity;Lcom/android/systemupdater/Ota$Meta;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda4;->f$0:Lcom/android/systemupdater/MainActivity;

    iput-object p2, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda4;->f$1:Lcom/android/systemupdater/Ota$Meta;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda4;->f$0:Lcom/android/systemupdater/MainActivity;

    iget-object p0, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda4;->f$1:Lcom/android/systemupdater/Ota$Meta;

    invoke-virtual {v0, p0, p1, p2}, Lcom/android/systemupdater/MainActivity;->lambda$confirmDownload$0$com-android-systemupdater-MainActivity(Lcom/android/systemupdater/Ota$Meta;Landroid/content/DialogInterface;I)V

    return-void
.end method
