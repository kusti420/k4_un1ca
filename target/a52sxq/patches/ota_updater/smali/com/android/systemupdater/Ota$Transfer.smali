.class final Lcom/android/systemupdater/Ota$Transfer;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemupdater/Ota;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Transfer"
.end annotation


# instance fields
.field final accepted:Ljava/lang/String;

.field availabilityPosted:Z

.field private connection:Ljava/net/HttpURLConnection;

.field deferredCheck:Z

.field volatile downloadSha:Ljava/lang/String;

.field notifiedBaseline:Ljava/lang/String;

.field private volatile paused:Z


# direct methods
.method constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemupdater/Ota$Transfer;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/Ota$Transfer;->accepted:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method check()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean p0, p0, Lcom/android/systemupdater/Ota$Transfer;->paused:Z

    if-nez p0, :cond_5

    return-void

    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Download paused."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method close(Ljava/net/HttpURLConnection;)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/android/systemupdater/Ota$Transfer;->connection:Ljava/net/HttpURLConnection;

    if-eq v0, p1, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemupdater/Ota$Transfer;->connection:Ljava/net/HttpURLConnection;

    monitor-exit p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_f

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-void

    :catchall_f
    move-exception p1

    :try_start_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw p1
.end method

.method open(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/android/systemupdater/Ota$Transfer;->open(Ljava/lang/String;Landroid/net/Network;)Ljava/net/HttpURLConnection;

    move-result-object p0

    return-object p0
.end method

.method open(Ljava/lang/String;Landroid/net/Network;)Ljava/net/HttpURLConnection;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    if-nez p2, :cond_c

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    goto :goto_10

    :cond_c
    invoke-virtual {p2, v0}, Landroid/net/Network;->openConnection(Ljava/net/URL;)Ljava/net/URLConnection;

    move-result-object p1

    :goto_10
    check-cast p1, Ljava/net/HttpURLConnection;

    monitor-enter p0

    :try_start_13
    invoke-virtual {p0}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    iput-object p1, p0, Lcom/android/systemupdater/Ota$Transfer;->connection:Ljava/net/HttpURLConnection;

    monitor-exit p0

    return-object p1

    :catchall_1a
    move-exception p1

    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_13 .. :try_end_1c} :catchall_1a

    throw p1
.end method

.method pause()V
    .registers 3

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lcom/android/systemupdater/Ota$Transfer;->paused:Z

    iget-object v0, p0, Lcom/android/systemupdater/Ota$Transfer;->connection:Ljava/net/HttpURLConnection;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemupdater/Ota$Transfer;->connection:Ljava/net/HttpURLConnection;

    monitor-exit p0
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_1f

    if-eqz v0, :cond_1e

    new-instance p0, Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/systemupdater/Ota$Transfer$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/android/systemupdater/Ota$Transfer$$ExternalSyntheticLambda0;-><init>(Ljava/net/HttpURLConnection;)V

    const-string v0, "ota-disconnect"

    invoke-direct {p0, v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    :cond_1e
    return-void

    :catchall_1f
    move-exception v0

    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    throw v0
.end method
