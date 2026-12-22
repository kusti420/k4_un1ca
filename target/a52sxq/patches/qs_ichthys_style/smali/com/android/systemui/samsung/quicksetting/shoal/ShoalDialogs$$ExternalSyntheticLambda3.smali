.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda3;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda3;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda3;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda3;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda3;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda3;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;

    invoke-static {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->lambda$gated$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;)V

    return-void
.end method
