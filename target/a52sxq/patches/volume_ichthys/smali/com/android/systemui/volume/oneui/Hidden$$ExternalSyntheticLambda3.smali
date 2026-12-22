.class public final synthetic Lcom/android/systemui/volume/oneui/Hidden$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Consumer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/Hidden$$ExternalSyntheticLambda3;->f$0:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/Hidden$$ExternalSyntheticLambda3;->f$0:Ljava/util/function/Consumer;

    invoke-static {v0, p1, p2, p3}, Lcom/android/systemui/volume/oneui/Hidden;->lambda$listenToComputeInternalInsets$0(Ljava/util/function/Consumer;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
