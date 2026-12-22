.class public final synthetic Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;

    check-cast p2, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;

    invoke-static {p1, p2}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->lambda$launchableApps$0(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;)I

    move-result p0

    return p0
.end method
