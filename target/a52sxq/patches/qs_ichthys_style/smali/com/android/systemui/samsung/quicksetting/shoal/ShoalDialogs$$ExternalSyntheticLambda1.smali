.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:Lcom/android/systemui/plugins/qs/QSTile;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda1;->f$0:Landroid/view/View;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda1;->f$1:Lcom/android/systemui/plugins/qs/QSTile;

    return-void
.end method


# virtual methods
.method public final open()Z
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda1;->f$0:Landroid/view/View;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda1;->f$1:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->lambda$longPress$1(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v0

    return v0
.end method
