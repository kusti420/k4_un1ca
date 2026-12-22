.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda10;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda10;->f$1:Landroid/view/View;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda10;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iput p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda10;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda10;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda10;->f$1:Landroid/view/View;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda10;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda10;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lambda$actionsRow$2$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;I)V

    return-void
.end method
