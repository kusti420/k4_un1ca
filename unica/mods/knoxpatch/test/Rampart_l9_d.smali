.class public Ll9/d;
.super Ljava/lang/Object;

.method public static r(I)V
    .locals 2

    invoke-static {}, Lh5/e;->b()[B

    move-result-object v0

    if-eqz v0, :cond_0

    int-to-byte p0, p0

    const/4 v1, 0x0

    aput-byte p0, v0, v1

    :cond_0
    if-eqz v0, :cond_1

    invoke-static {v0}, Lh5/e;->c([B)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TrustStorageWrapper: setInt: result="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "msg"

    invoke-static {p0, v0}, Lk7/j;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x3

    const-string v1, "rampart"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method
