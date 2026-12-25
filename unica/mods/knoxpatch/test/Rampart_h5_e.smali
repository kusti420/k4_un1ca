.class public Lh5/e;
.super Ljava/lang/Object;

.method public static b()[B
    .locals 2

    sget-object v0, Lh5/e;->a:Lcom/samsung/android/service/vaultkeeper/VaultKeeperManager;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/samsung/android/service/vaultkeeper/VaultKeeperManager;->read(I)[B

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static c([B)Ljava/lang/Integer;
    .locals 2

    sget-object v0, Lh5/e;->a:Lcom/samsung/android/service/vaultkeeper/VaultKeeperManager;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p0}, Lcom/samsung/android/service/vaultkeeper/VaultKeeperManager;->write(I[B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method
