.class public final synthetic Lcom/android/systemui/recents/slim/SlimPanel$19$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntPredicate;


# instance fields
.field public final synthetic f$0:Landroid/content/ContentResolver;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Landroid/content/ContentResolver;ILjava/util/Map;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$19$$ExternalSyntheticLambda0;->f$0:Landroid/content/ContentResolver;

    iput p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$19$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$19$$ExternalSyntheticLambda0;->f$2:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final test(I)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$19$$ExternalSyntheticLambda0;->f$0:Landroid/content/ContentResolver;

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$19$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$19$$ExternalSyntheticLambda0;->f$2:Ljava/util/Map;

    invoke-static {v0, v1, v2, p1}, Lcom/android/systemui/recents/slim/SlimPanel$19;->lambda$run$0(Landroid/content/ContentResolver;ILjava/util/Map;I)Z

    move-result p1

    return p1
.end method
