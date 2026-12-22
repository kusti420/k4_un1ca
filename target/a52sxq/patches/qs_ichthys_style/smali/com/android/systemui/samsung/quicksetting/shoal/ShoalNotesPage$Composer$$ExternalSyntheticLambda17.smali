.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda17;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda17;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda17;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda17;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->lambda$commit$2$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V

    return-void
.end method
