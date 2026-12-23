.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$DraftsLoaded;

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

.field public final synthetic f$3:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$DraftsLoaded;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda2;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda2;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$DraftsLoaded;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda2;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda2;->f$3:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda2;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda2;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$DraftsLoaded;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda2;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda2;->f$3:Ljava/util/List;

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->lambda$loadDrafts$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesStore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$DraftsLoaded;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;)V

    return-void
.end method
