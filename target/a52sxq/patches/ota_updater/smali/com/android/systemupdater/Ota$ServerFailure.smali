.class final Lcom/android/systemupdater/Ota$ServerFailure;
.super Lcom/android/systemupdater/Ota$Failure;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemupdater/Ota;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ServerFailure"
.end annotation


# direct methods
.method constructor <init>(I)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Server answered "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/android/systemupdater/Ota$Reason;->NETWORK:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {p0, p1, v0}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    return-void
.end method
