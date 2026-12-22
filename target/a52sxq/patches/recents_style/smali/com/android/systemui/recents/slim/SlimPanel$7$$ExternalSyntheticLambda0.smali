.class public final synthetic Lcom/android/systemui/recents/slim/SlimPanel$7$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BooleanSupplier;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;

.field public final synthetic f$1:Landroid/content/ContentResolver;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;Landroid/content/ContentResolver;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$7$$ExternalSyntheticLambda0;->f$0:Ljava/util/Set;

    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$7$$ExternalSyntheticLambda0;->f$1:Landroid/content/ContentResolver;

    iput p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$7$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final getAsBoolean()Z
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$7$$ExternalSyntheticLambda0;->f$0:Ljava/util/Set;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$7$$ExternalSyntheticLambda0;->f$1:Landroid/content/ContentResolver;

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$7$$ExternalSyntheticLambda0;->f$2:I

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimPanel$7;->lambda$run$0(Ljava/util/Set;Landroid/content/ContentResolver;I)Z

    move-result v0

    return v0
.end method
