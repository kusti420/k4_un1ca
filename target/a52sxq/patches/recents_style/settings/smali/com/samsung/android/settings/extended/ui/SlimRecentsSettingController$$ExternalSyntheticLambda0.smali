.class public final synthetic Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$$ExternalSyntheticLambda0;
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

    check-cast p1, [Ljava/lang/String;

    check-cast p2, [Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->lambda$iconPacks$0([Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method
