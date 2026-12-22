.class public final synthetic Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemupdater/DownloadService;

.field public final synthetic f$1:Lcom/android/systemupdater/Ota$Transfer;

.field public final synthetic f$2:Lcom/android/systemupdater/Ota$Meta;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemupdater/DownloadService;

    iput-object p2, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda1;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    iput-object p3, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda1;->f$2:Lcom/android/systemupdater/Ota$Meta;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemupdater/DownloadService;

    iget-object v1, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda1;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    iget-object p0, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda1;->f$2:Lcom/android/systemupdater/Ota$Meta;

    invoke-virtual {v0, v1, p0}, Lcom/android/systemupdater/DownloadService;->lambda$run$0$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    return-void
.end method
