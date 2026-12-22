.class final Lcom/android/systemupdater/Ota$LowBatteryException;
.super Ljava/io/IOException;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemupdater/Ota;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LowBatteryException"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 2

    const-string v0, "Low battery"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method
