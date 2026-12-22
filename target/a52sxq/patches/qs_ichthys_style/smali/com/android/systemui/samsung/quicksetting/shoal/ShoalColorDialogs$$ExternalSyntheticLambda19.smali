.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

.field public final synthetic f$2:Landroid/view/View;

.field public final synthetic f$3:Lcom/android/systemui/plugins/qs/QSTile;

.field public final synthetic f$4:Landroid/content/Context;

.field public final synthetic f$5:Landroid/content/ContentResolver;


# direct methods
.method public synthetic constructor <init>([ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Context;Landroid/content/ContentResolver;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;->f$0:[Z

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;->f$2:Landroid/view/View;

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;->f$3:Lcom/android/systemui/plugins/qs/QSTile;

    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;->f$4:Landroid/content/Context;

    iput-object p6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;->f$5:Landroid/content/ContentResolver;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;->f$0:[Z

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;->f$2:Landroid/view/View;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;->f$3:Lcom/android/systemui/plugins/qs/QSTile;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;->f$4:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda19;->f$5:Landroid/content/ContentResolver;

    invoke-static/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->lambda$showNightLight$6([ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Context;Landroid/content/ContentResolver;)V

    return-void
.end method
