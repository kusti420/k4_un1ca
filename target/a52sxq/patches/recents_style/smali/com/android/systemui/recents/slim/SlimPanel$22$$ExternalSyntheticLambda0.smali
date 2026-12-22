.class public final synthetic Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/recents/slim/SlimPanel$22;

.field public final synthetic f$1:Lcom/android/systemui/recents/slim/SlimPanel$Swipes;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/util/List;

.field public final synthetic f$5:J

.field public final synthetic f$6:Z

.field public final synthetic f$7:I

.field public final synthetic f$8:Lcom/android/systemui/recents/slim/SlimCardView;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel$22;Lcom/android/systemui/recents/slim/SlimPanel$Swipes;IILjava/util/List;JZILcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 11

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/recents/slim/SlimPanel$22;

    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/recents/slim/SlimPanel$Swipes;

    iput p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$2:I

    iput p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$3:I

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$4:Ljava/util/List;

    iput-wide p6, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$5:J

    iput-boolean p8, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$6:Z

    iput p9, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$7:I

    iput-object p10, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$8:Lcom/android/systemui/recents/slim/SlimCardView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 11

    .line 0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/recents/slim/SlimPanel$22;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/recents/slim/SlimPanel$Swipes;

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$2:I

    iget v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$3:I

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$4:Ljava/util/List;

    iget-wide v5, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$5:J

    iget-boolean v7, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$6:Z

    iget v8, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$7:I

    iget-object v9, p0, Lcom/android/systemui/recents/slim/SlimPanel$22$$ExternalSyntheticLambda0;->f$8:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-virtual/range {v0 .. v9}, Lcom/android/systemui/recents/slim/SlimPanel$22;->lambda$run$0$com-android-systemui-recents-slim-SlimPanel$22(Lcom/android/systemui/recents/slim/SlimPanel$Swipes;IILjava/util/List;JZILcom/android/systemui/recents/slim/SlimCardView;)V

    return-void
.end method
