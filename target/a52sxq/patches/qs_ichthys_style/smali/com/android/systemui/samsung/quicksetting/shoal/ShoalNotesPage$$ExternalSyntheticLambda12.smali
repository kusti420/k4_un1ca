.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Update;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda12;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    return-void
.end method


# virtual methods
.method public final apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda12;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lambda$itemRow$2(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    move-result-object p1

    return-object p1
.end method
