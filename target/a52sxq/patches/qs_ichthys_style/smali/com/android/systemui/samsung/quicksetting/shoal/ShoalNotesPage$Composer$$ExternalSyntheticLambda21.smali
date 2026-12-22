.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;


# direct methods
.method public synthetic constructor <init>(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda21;->f$0:Z

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda21;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda21;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda21;->f$0:Z

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda21;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda21;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    invoke-static {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->lambda$commit$4(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    return-void
.end method
