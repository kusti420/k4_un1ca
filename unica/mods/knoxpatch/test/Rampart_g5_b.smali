.class public Lg5/b;
.super Ljava/lang/Object;

.method public static i(Lf5/e;)Z
    .locals 6

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lk7/j;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lg5/b;->f(Lf5/e;)Z

    move-result v0

    const-string v1, "rampart"

    const/4 v2, 0x4

    const-string v3, "msg"

    if-nez v0, :cond_2

    invoke-static {p0}, Lg5/b;->g(Lf5/e;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0}, Lg5/b;->j(Lf5/e;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lg5/b;->m(Lf5/e;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0}, Lg5/b;->h(Lf5/e;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0}, Lg5/b;->d(Lf5/e;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-interface {p0}, Lf5/e;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "context"

    invoke-static {p0, v0}, Lk7/j;->f(Ljava/lang/Object;Ljava/lang/String;)V

    sget-boolean v0, Ly5/c;->g:Z

    if-nez v0, :cond_0

    new-instance v0, Ly5/c;

    invoke-direct {v0, p0}, Ly5/c;-><init>(Landroid/content/Context;)V

    :cond_0
    sget-boolean p0, Ly5/c;->g:Z

    sget-boolean v0, Ly5/c;->h:Z

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "MiscWrapper: isMiscStorageReady: isSyncMiscStorage="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ", isSyncMiscSuccessfully="

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v3}, Lk7/j;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v1, p0}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    sget-boolean p0, Ly5/c;->h:Z

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "DeviceConfigUtil: isRampartNotSupported="

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lk7/j;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v1, v0}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public static j(Lf5/e;)Z
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lk7/j;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "ro.security.keystore.keytype"

    const-string v0, ""

    invoke-static {p0, v0}, Lm5/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "sak"

    invoke-static {p0, v0}, Laa/j;->h0(Ljava/lang/CharSequence;Ljava/lang/String;)Z

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DeviceConfigUtil: isSAKSupported="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "msg"

    invoke-static {v0, v1}, Lk7/j;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x4

    const-string v2, "rampart"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public static m(Lf5/e;)Z
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lk7/j;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "ro.boot.verifiedbootstate"

    const-string v0, ""

    invoke-static {p0, v0}, Lm5/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "orange"

    invoke-static {p0, v0}, Laa/j;->h0(Ljava/lang/CharSequence;Ljava/lang/String;)Z

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DeviceConfigUtil: isUnlockDevice="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "msg"

    invoke-static {v0, v1}, Lk7/j;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x4

    const-string v2, "rampart"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    return p0
.end method
