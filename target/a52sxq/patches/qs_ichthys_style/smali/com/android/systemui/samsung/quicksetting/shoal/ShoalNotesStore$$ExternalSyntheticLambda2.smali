.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;


# instance fields
.field public final synthetic f$0:J


# direct methods
.method public synthetic constructor <init>(J)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda2;->f$0:J

    return-void
.end method


# virtual methods
.method public final apply(Ljava/util/List;)Ljava/util/List;
    .registers 4

    .line 0
    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda2;->f$0:J

    invoke-static {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->lambda$remove$0(JLjava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
