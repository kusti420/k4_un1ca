.class public final synthetic Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemupdater/DownloadService;

.field public final synthetic f$1:Lcom/android/systemupdater/Ota$Transfer;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda10;->f$0:Lcom/android/systemupdater/DownloadService;

    iput-object p2, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda10;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda10;->f$0:Lcom/android/systemupdater/DownloadService;

    iget-object p0, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda10;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    invoke-virtual {v0, p0}, Lcom/android/systemupdater/DownloadService;->lambda$resumeUnmetered$0$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;)V

    return-void
.end method
