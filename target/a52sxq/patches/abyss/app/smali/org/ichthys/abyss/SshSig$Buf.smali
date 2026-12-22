.class final Lorg/ichthys/abyss/SshSig$Buf;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/SshSig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Buf"
.end annotation


# instance fields
.field private final b:Ljava/nio/ByteBuffer;


# direct methods
.method constructor <init>([B)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/ichthys/abyss/SshSig$Buf;->b:Ljava/nio/ByteBuffer;

    return-void
.end method


# virtual methods
.method raw(I)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/SshSig$BadSignature;
        }
    .end annotation

    iget-object v0, p0, Lorg/ichthys/abyss/SshSig$Buf;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-lt v0, p1, :cond_10

    new-array p1, p1, [B

    iget-object p0, p0, Lorg/ichthys/abyss/SshSig$Buf;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-object p1

    :cond_10
    new-instance p0, Lorg/ichthys/abyss/SshSig$BadSignature;

    const-string p1, "truncated signature"

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method string()[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/SshSig$BadSignature;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/ichthys/abyss/SshSig$Buf;->u32()J

    move-result-wide v0

    iget-object v2, p0, Lorg/ichthys/abyss/SshSig$Buf;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    int-to-long v2, v2

    cmp-long v2, v0, v2

    if-gtz v2, :cond_15

    long-to-int v0, v0

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/SshSig$Buf;->raw(I)[B

    move-result-object p0

    return-object p0

    :cond_15
    new-instance p0, Lorg/ichthys/abyss/SshSig$BadSignature;

    const-string v0, "truncated signature"

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/SshSig$BadSignature;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method u32()J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/SshSig$BadSignature;
        }
    .end annotation

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/SshSig$Buf;->raw(I)[B

    move-result-object p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method
