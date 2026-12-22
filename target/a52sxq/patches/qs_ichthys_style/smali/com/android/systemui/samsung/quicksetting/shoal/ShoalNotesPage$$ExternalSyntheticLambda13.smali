.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

.field public final synthetic f$3:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Ljava/lang/String;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda13;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda13;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda13;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda13;->f$3:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda13;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(Z)V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda13;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda13;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda13;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda13;->f$3:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda13;->f$4:Ljava/lang/String;

    move v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lambda$remove$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Ljava/lang/String;Z)V

    return-void
.end method
