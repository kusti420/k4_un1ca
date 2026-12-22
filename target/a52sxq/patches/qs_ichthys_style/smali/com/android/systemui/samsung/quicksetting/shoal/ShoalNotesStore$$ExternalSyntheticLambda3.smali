.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda3;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda3;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda3;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;

    return-void
.end method


# virtual methods
.method public final done(Z)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda3;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda3;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda3;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;

    invoke-virtual {v0, v1, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->lambda$edit$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesStore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;Z)V

    return-void
.end method
