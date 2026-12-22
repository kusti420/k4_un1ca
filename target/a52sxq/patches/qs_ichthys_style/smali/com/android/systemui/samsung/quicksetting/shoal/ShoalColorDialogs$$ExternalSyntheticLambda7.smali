.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

.field public final synthetic f$2:Landroid/content/ContentResolver;

.field public final synthetic f$3:Landroid/view/View;

.field public final synthetic f$4:Lcom/android/systemui/plugins/qs/QSTile;


# direct methods
.method public synthetic constructor <init>([ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda7;->f$0:[Z

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda7;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda7;->f$2:Landroid/content/ContentResolver;

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda7;->f$3:Landroid/view/View;

    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda7;->f$4:Lcom/android/systemui/plugins/qs/QSTile;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 10

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda7;->f$0:[Z

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda7;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda7;->f$2:Landroid/content/ContentResolver;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda7;->f$3:Landroid/view/View;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda7;->f$4:Lcom/android/systemui/plugins/qs/QSTile;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->lambda$extraDim$0([ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/ContentResolver;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
