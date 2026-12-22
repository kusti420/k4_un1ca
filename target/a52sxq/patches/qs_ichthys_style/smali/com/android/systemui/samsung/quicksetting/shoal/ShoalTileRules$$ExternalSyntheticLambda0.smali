.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 0
    check-cast p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$Categorized;

    check-cast p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$Categorized;

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->lambda$groupAndSort$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$Categorized;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$Categorized;)I

    move-result p1

    return p1
.end method
