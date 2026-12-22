.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->lambda$insert$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
