.class public final synthetic Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemupdater/DownloadService;

.field public final synthetic f$1:Lcom/android/systemupdater/Ota$Transfer;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda8;->f$0:Lcom/android/systemupdater/DownloadService;

    iput-object p2, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda8;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    iput-boolean p3, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda8;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda8;->f$0:Lcom/android/systemupdater/DownloadService;

    iget-object v1, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda8;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    iget-boolean p0, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda8;->f$2:Z

    invoke-virtual {v0, v1, p0}, Lcom/android/systemupdater/DownloadService;->lambda$onStartCommand$0$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;Z)V

    return-void
.end method
