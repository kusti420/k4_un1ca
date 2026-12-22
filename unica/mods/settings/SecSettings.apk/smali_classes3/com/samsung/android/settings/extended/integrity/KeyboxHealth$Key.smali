.class final Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Key;
.super Ljava/lang/Object;
.source "KeyboxHealth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/integrity/KeyboxHealth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Key"
.end annotation


# instance fields
.field algorithm:Ljava/lang/String;

.field final certs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;",
            ">;"
        }
    .end annotation
.end field

.field rootKind:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const-string v0, ""

    iput-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Key;->algorithm:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Key;->rootKind:Ljava/lang/String;

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Key;->certs:Ljava/util/List;

    return-void
.end method
