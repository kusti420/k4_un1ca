.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$EyeAction;


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:Lcom/android/systemui/plugins/qs/QSTile;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda23;->f$0:Landroid/view/View;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda23;->f$1:Lcom/android/systemui/plugins/qs/QSTile;

    return-void
.end method


# virtual methods
.method public final open(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda23;->f$0:Landroid/view/View;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda23;->f$1:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-static {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->lambda$nightLight$0(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z

    move-result p1

    return p1
.end method
