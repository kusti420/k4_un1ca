
.method private consumeRecoveryChoice(Z)Z
    .locals 4

    const/4 v0, 0x0
    iget-object v1, p0, Lcom/android/settings/MainClearConfirm;->mContentView:Landroid/view/View;
    if-eqz v1, :done
    const-string v2, "k4_supported"
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :done
    check-cast v1, Landroid/widget/RadioButton;
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    check-cast v2, Landroid/widget/RadioGroup;
    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z
    move-result v3
    invoke-virtual {v2}, Landroid/widget/RadioGroup;->clearCheck()V
    if-eqz p1, :done
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isResumed()Z
    move-result p1
    if-eqz p1, :done
    if-eqz v3, :explain
    const/4 v0, 0x1
    return v0

    :explain
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    const/4 v3, 0x1
    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :done
    return v0
.end method
