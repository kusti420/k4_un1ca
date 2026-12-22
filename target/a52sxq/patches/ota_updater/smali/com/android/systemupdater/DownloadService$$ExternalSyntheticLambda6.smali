.class public final synthetic Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemupdater/DownloadService;

.field public final synthetic f$1:Lcom/android/systemupdater/Ota$Transfer;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;ZZ)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;->f$0:Lcom/android/systemupdater/DownloadService;

    iput-object p2, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    iput-object p3, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;->f$3:Z

    iput-boolean p5, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;->f$0:Lcom/android/systemupdater/DownloadService;

    iget-object v1, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    iget-object v2, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;->f$3:Z

    iget-boolean p0, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;->f$4:Z

    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/android/systemupdater/DownloadService;->lambda$run$6$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;ZZ)V

    return-void
.end method
