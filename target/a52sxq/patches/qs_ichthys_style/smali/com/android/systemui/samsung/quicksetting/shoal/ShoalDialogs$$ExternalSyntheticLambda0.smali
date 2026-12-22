.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;


# instance fields
.field public final synthetic f$0:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda0;->f$0:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final open()Z
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda0;->f$0:Landroid/view/View;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->lambda$longPress$0(Landroid/view/View;)Z

    move-result v0

    return v0
.end method
