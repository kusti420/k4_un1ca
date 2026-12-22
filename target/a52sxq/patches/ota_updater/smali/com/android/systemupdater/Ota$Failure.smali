.class Lcom/android/systemupdater/Ota$Failure;
.super Ljava/io/IOException;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemupdater/Ota;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Failure"
.end annotation


# instance fields
.field final reason:Lcom/android/systemupdater/Ota$Reason;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V
    .registers 3

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/android/systemupdater/Ota$Failure;->reason:Lcom/android/systemupdater/Ota$Reason;

    return-void
.end method
