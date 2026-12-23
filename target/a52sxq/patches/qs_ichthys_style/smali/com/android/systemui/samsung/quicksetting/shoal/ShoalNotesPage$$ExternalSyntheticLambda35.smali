.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda35;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda35;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda35;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda35;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda35;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda35;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    invoke-virtual {v0, v1, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lambda$itemRow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;Landroid/view/View;)V

    return-void
.end method
