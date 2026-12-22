.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field public final synthetic f$3:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3$$ExternalSyntheticLambda0;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3$$ExternalSyntheticLambda0;->f$3:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3$$ExternalSyntheticLambda0;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3$$ExternalSyntheticLambda0;->f$3:Landroid/view/View;

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;->lambda$onClick$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$3(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V

    return-void
.end method
