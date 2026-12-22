.class public final Lcom/samsung/android/settings/extended/ProfileSwitch;
.super Ljava/lang/Object;

# Match the fragments' app lists, which are shared across UserManager.getUsers().
.method public static write(Landroid/content/Context;Ljava/lang/String;I)Z
    .locals 4

    invoke-static {p0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :sec_ext_owner

    const/4 v0, 0x0

    return v0

    :sec_ext_owner


    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0

    const-class v1, Landroid/os/UserManager;
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/os/UserManager;
    invoke-virtual {v1}, Landroid/os/UserManager;->getUsers()Ljava/util/List;
    move-result-object v1
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1

    const/4 v3, 0x1
    :next
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :done
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/content/pm/UserInfo;
    iget v2, v2, Landroid/content/pm/UserInfo;->id:I
    invoke-static {v0, p1, p2, v2}, Landroid/provider/Settings$System;->putIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)Z
    move-result v2
    and-int/2addr v3, v2
    goto :next

    :done
    return v3
.end method
