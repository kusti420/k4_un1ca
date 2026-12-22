.class final Lorg/ichthys/abyss/SshSig$Signer;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/SshSig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Signer"
.end annotation


# instance fields
.field final fingerprint:Ljava/lang/String;

.field final keyType:Ljava/lang/String;

.field final publicKey:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/SshSig$Signer;->keyType:Ljava/lang/String;

    iput-object p2, p0, Lorg/ichthys/abyss/SshSig$Signer;->fingerprint:Ljava/lang/String;

    iput-object p3, p0, Lorg/ichthys/abyss/SshSig$Signer;->publicKey:Ljava/lang/String;

    return-void
.end method
