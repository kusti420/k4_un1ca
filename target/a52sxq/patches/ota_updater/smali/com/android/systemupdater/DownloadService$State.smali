.class final Lcom/android/systemupdater/DownloadService$State;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemupdater/DownloadService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "State"
.end annotation


# instance fields
.field volatile done:J

.field volatile error:Lcom/android/systemupdater/Ota$Reason;

.field offer:Lcom/android/systemupdater/Ota$Meta;

.field volatile phase:Ljava/lang/String;

.field volatile running:Z

.field volatile total:J


# direct methods
.method constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/android/systemupdater/DownloadService$State;->phase:Ljava/lang/String;

    return-void
.end method
