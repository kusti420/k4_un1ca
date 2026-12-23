.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$DraftsLoaded;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$DraftsLoaded;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda5;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda5;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda5;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$DraftsLoaded;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda5;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda5;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda5;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$DraftsLoaded;

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->lambda$loadDrafts$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesStore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$DraftsLoaded;)V

    return-void
.end method
