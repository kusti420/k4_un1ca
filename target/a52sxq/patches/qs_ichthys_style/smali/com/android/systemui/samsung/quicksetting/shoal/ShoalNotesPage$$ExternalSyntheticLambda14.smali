.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda14;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda14;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lambda$keep$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    move-result-object v0

    return-object v0
.end method
