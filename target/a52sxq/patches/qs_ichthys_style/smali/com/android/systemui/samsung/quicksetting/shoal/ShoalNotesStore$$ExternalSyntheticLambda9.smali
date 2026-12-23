.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Update;


# direct methods
.method public synthetic constructor <init>(JLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Update;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda9;->f$0:J

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda9;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Update;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/util/List;)Ljava/util/List;
    .registers 5

    .line 0
    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda9;->f$0:J

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda9;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Update;

    invoke-static {v0, v1, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->lambda$update$0(JLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Update;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
