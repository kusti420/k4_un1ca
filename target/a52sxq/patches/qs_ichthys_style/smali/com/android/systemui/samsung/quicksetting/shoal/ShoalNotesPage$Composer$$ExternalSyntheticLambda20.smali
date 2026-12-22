.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

.field public final synthetic f$5:Landroid/view/View;

.field public final synthetic f$6:Z

.field public final synthetic f$7:[Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Ljava/lang/String;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Landroid/view/View;Z[Z)V
    .registers 9

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$4:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iput-object p6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$5:Landroid/view/View;

    iput-boolean p7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$6:Z

    iput-object p8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$7:[Z

    return-void
.end method


# virtual methods
.method public final done(Z)V
    .registers 11

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$4:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$5:Landroid/view/View;

    iget-boolean v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$6:Z

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;->f$7:[Z

    move v8, p1

    invoke-virtual/range {v0 .. v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->lambda$commit$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Ljava/lang/String;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Landroid/view/View;Z[ZZ)V

    return-void
.end method
