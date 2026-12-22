.class public final synthetic Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemupdater/DownloadService;

.field public final synthetic f$1:Lcom/android/systemupdater/Ota$Transfer;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:J

.field public final synthetic f$4:J


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;JJ)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;->f$0:Lcom/android/systemupdater/DownloadService;

    iput-object p2, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    iput-object p3, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;->f$2:Ljava/lang/String;

    iput-wide p4, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;->f$3:J

    iput-wide p6, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;->f$4:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;->f$0:Lcom/android/systemupdater/DownloadService;

    iget-object v1, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    iget-object v2, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;->f$2:Ljava/lang/String;

    iget-wide v3, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;->f$3:J

    iget-wide v5, p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;->f$4:J

    invoke-virtual/range {v0 .. v6}, Lcom/android/systemupdater/DownloadService;->lambda$progress$0$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;JJ)V

    return-void
.end method
