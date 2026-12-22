.class public final synthetic Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemupdater/DownloadService;

.field public final synthetic f$1:Lcom/android/systemupdater/Ota$Transfer;

.field public final synthetic f$2:Lcom/android/systemupdater/Ota$Meta;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda5;->f$0:Lcom/android/systemupdater/DownloadService;

    iput-object p2, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda5;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    iput-object p3, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda5;->f$2:Lcom/android/systemupdater/Ota$Meta;

    iput-object p4, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda5;->f$0:Lcom/android/systemupdater/DownloadService;

    iget-object v1, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda5;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    iget-object v2, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda5;->f$2:Lcom/android/systemupdater/Ota$Meta;

    iget-object p0, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p0}, Lcom/android/systemupdater/DownloadService;->lambda$run$5$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;)V

    return-void
.end method
