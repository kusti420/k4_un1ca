.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$RecommendedTimeout;


# instance fields
.field public final synthetic f$0:Landroid/view/accessibility/AccessibilityManager;


# direct methods
.method public synthetic constructor <init>(Landroid/view/accessibility/AccessibilityManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda3;->f$0:Landroid/view/accessibility/AccessibilityManager;

    return-void
.end method


# virtual methods
.method public final get(II)I
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda3;->f$0:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v0, p1, p2}, Landroid/view/accessibility/AccessibilityManager;->getRecommendedTimeoutMillis(II)I

    move-result p1

    return p1
.end method
