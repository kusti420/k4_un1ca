.class public final Lcom/samsung/android/settings/extended/EmptyGroups;
.super Ljava/lang/Object;
.source "EmptyGroups.java"


# Hand-written. Run from DashboardFragment.onResume (customize.sh) for the K4 pages: whoever is not the owner sees no
# group header without a row, and no page without a row. The owner's pages are not touched.

# direct methods
.method public static apply(Lcom/android/settings/dashboard/DashboardFragment;)V
    .registers 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.samsung.android.settings.extended."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :done

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :done

    invoke-static {v0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :done

    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;

    move-result-object v0

    if-eqz v0, :done

    invoke-virtual {v0}, Landroidx/preference/PreferenceGroup;->getPreferenceCount()I

    move-result v1

    # nothing on the page at all: not known to be empty, leave it
    if-eqz v1, :done

    invoke-static {v0}, Lcom/samsung/android/settings/extended/EmptyGroups;->hide(Landroidx/preference/PreferenceGroup;)Z

    move-result v0

    if-nez v0, :done

    # opened by search or a link, with no row for this user: close it instead of showing a blank page
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :done
    return-void
.end method

# Hides every group below p0 whose rows are all hidden. True when something below p0 stays visible.
.method private static hide(Landroidx/preference/PreferenceGroup;)Z
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0}, Landroidx/preference/PreferenceGroup;->getPreferenceCount()I

    move-result v2

    :loop
    if-eq v1, v2, :end

    invoke-virtual {p0, v1}, Landroidx/preference/PreferenceGroup;->getPreference(I)Landroidx/preference/Preference;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/preference/Preference;->isVisible()Z

    move-result v4

    if-eqz v4, :next

    instance-of v4, v3, Landroidx/preference/PreferenceGroup;

    if-eqz v4, :stays

    check-cast v3, Landroidx/preference/PreferenceGroup;

    invoke-virtual {v3}, Landroidx/preference/PreferenceGroup;->getPreferenceCount()I

    move-result v4

    if-eqz v4, :childless

    invoke-static {v3}, Lcom/samsung/android/settings/extended/EmptyGroups;->hide(Landroidx/preference/PreferenceGroup;)Z

    move-result v4

    if-nez v4, :stays

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroidx/preference/Preference;->setVisible(Z)V

    goto :next

    # no children: without a title it is only a gap; with one it may still be filled, so it counts
    :childless
    invoke-virtual {v3}, Landroidx/preference/Preference;->getTitle()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :next

    :stays
    const/4 v0, 0x1

    :next
    add-int/lit8 v1, v1, 0x1

    goto :loop

    :end
    return v0
.end method
