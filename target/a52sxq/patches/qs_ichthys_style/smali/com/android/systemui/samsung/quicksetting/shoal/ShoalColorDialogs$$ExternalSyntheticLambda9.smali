.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider$Format;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final of(I)Ljava/lang/CharSequence;
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->percentText(I)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method
