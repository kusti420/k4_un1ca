.class public final synthetic Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemupdater/Ota$ProgressCb;


# instance fields
.field public final synthetic f$0:Lcom/android/systemupdater/DownloadService;

.field public final synthetic f$1:Lcom/android/systemupdater/Ota$Transfer;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda4;->f$0:Lcom/android/systemupdater/DownloadService;

    iput-object p2, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda4;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    return-void
.end method


# virtual methods
.method public final progress(JJ)V
    .registers 11

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda4;->f$0:Lcom/android/systemupdater/DownloadService;

    iget-object v1, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda4;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    move-wide v2, p1

    move-wide v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/android/systemupdater/DownloadService;->lambda$run$4$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;JJ)V

    return-void
.end method
