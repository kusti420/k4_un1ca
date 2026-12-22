.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

.field public final synthetic f$3:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field public final synthetic f$4:[Z


# direct methods
.method public synthetic constructor <init>(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;[Z)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda19;->f$0:Z

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda19;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda19;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda19;->f$3:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda19;->f$4:[Z

    return-void
.end method


# virtual methods
.method public final apply(Ljava/util/List;)Ljava/util/List;
    .registers 8

    .line 0
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda19;->f$0:Z

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda19;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda19;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda19;->f$3:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda19;->f$4:[Z

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->lambda$commit$0(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;[ZLjava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
