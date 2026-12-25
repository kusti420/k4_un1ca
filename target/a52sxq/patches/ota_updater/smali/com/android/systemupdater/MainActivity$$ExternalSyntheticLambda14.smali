.class public final synthetic Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemupdater/MainActivity;

.field public final synthetic f$1:Lcom/android/systemupdater/Ota$Reason;

.field public final synthetic f$2:Lcom/android/systemupdater/DownloadService$State;

.field public final synthetic f$3:Lcom/android/systemupdater/Ota$Meta;

.field public final synthetic f$4:Lcom/android/systemupdater/Ota$Meta;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemupdater/MainActivity;Lcom/android/systemupdater/Ota$Reason;Lcom/android/systemupdater/DownloadService$State;Lcom/android/systemupdater/Ota$Meta;Lcom/android/systemupdater/Ota$Meta;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda14;->f$0:Lcom/android/systemupdater/MainActivity;

    iput-object p2, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda14;->f$1:Lcom/android/systemupdater/Ota$Reason;

    iput-object p3, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda14;->f$2:Lcom/android/systemupdater/DownloadService$State;

    iput-object p4, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda14;->f$3:Lcom/android/systemupdater/Ota$Meta;

    iput-object p5, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda14;->f$4:Lcom/android/systemupdater/Ota$Meta;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda14;->f$0:Lcom/android/systemupdater/MainActivity;

    iget-object v1, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda14;->f$1:Lcom/android/systemupdater/Ota$Reason;

    iget-object v2, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda14;->f$2:Lcom/android/systemupdater/DownloadService$State;

    iget-object v3, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda14;->f$3:Lcom/android/systemupdater/Ota$Meta;

    iget-object p0, p0, Lcom/android/systemupdater/MainActivity$$ExternalSyntheticLambda14;->f$4:Lcom/android/systemupdater/Ota$Meta;

    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/android/systemupdater/MainActivity;->lambda$check$1$com-android-systemupdater-MainActivity(Lcom/android/systemupdater/Ota$Reason;Lcom/android/systemupdater/DownloadService$State;Lcom/android/systemupdater/Ota$Meta;Lcom/android/systemupdater/Ota$Meta;)V

    return-void
.end method
