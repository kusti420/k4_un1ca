.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$DraftsLoaded;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda29;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda29;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    return-void
.end method


# virtual methods
.method public final loaded(Ljava/util/List;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda29;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda29;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    invoke-virtual {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lambda$loadDrafts$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Ljava/util/List;)V

    return-void
.end method
