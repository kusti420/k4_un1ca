.class final Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;
.super Ljava/lang/Object;
.source "KeyboxHealth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/integrity/KeyboxHealth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Cert"
.end annotation


# instance fields
.field expired:Z

.field notAfter:Ljava/lang/String;

.field serial:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const-string v0, ""

    iput-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;->serial:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;->notAfter:Ljava/lang/String;

    return-void
.end method
