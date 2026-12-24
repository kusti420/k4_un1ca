.method public isTransient()Z
    .locals 2

    iget-object v0, p0, Lcom/android/providers/settings/SettingsState$Setting;->this$0:Lcom/android/providers/settings/SettingsState;

    iget-wide v0, v0, Lcom/android/providers/settings/SettingsState;->mKey:J

    invoke-static {v0, v1}, Lcom/android/providers/settings/SettingsState;->getTypeFromKey(J)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    sget-object v0, Landroid/provider/Settings$Global;->TRANSIENT_SETTINGS:[Ljava/lang/String;

    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsState$Setting;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
