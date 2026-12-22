.class public final Lcom/android/systemui/volume/oneui/OneUiExpandState;
.super Ljava/lang/Object;
.source "OneUiExpandState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;
    }
.end annotation


# static fields
.field private static sExpanded:Z

.field private static sKeyguardLocked:Z

.field private static final sListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sListeners:Ljava/util/ArrayList;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static canExpand()Z
    .registers 1

    .line 36
    sget-boolean v0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sKeyguardLocked:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static collapse()V
    .registers 1

    .line 49
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->set(Z)V

    .line 50
    return-void
.end method

.method public static expanded()Z
    .registers 1

    .line 27
    sget-boolean v0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sExpanded:Z

    return v0
.end method

.method static synthetic lambda$observe$0(Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;)V
    .registers 2

    .line 69
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic lambda$observeChanges$0(Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;)V
    .registers 2

    .line 75
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method private static notifyListeners()V
    .registers 3

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sListeners:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;

    sget-boolean v2, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sExpanded:Z

    invoke-interface {v1, v2}, Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;->onExpandedChanged(Z)V

    goto :goto_b

    .line 60
    :cond_1d
    return-void
.end method

.method public static observe(Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;)Ljava/lang/Runnable;
    .registers 2

    .line 67
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    sget-boolean v0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sExpanded:Z

    invoke-interface {p0, v0}, Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;->onExpandedChanged(Z)V

    .line 69
    new-instance v0, Lcom/android/systemui/volume/oneui/OneUiExpandState$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/volume/oneui/OneUiExpandState$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;)V

    return-object v0
.end method

.method public static observeChanges(Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;)Ljava/lang/Runnable;
    .registers 2

    .line 74
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 75
    new-instance v0, Lcom/android/systemui/volume/oneui/OneUiExpandState$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/systemui/volume/oneui/OneUiExpandState$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;)V

    return-object v0
.end method

.method static resetForTest()V
    .registers 1

    .line 80
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sExpanded:Z

    .line 81
    sput-boolean v0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sKeyguardLocked:Z

    .line 82
    sget-object v0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 83
    return-void
.end method

.method private static set(Z)V
    .registers 2

    .line 53
    sget-boolean v0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sExpanded:Z

    if-ne v0, p0, :cond_5

    return-void

    .line 54
    :cond_5
    sput-boolean p0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sExpanded:Z

    .line 55
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->notifyListeners()V

    .line 56
    return-void
.end method

.method static setKeyguardLocked(Z)V
    .registers 2

    .line 40
    sget-boolean v0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sKeyguardLocked:Z

    if-ne v0, p0, :cond_5

    return-void

    .line 41
    :cond_5
    sput-boolean p0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sKeyguardLocked:Z

    .line 43
    if-eqz p0, :cond_c

    const/4 p0, 0x0

    sput-boolean p0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sExpanded:Z

    .line 44
    :cond_c
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->notifyListeners()V

    .line 45
    return-void
.end method

.method public static toggle()V
    .registers 1

    .line 32
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->canExpand()Z

    move-result v0

    if-eqz v0, :cond_d

    sget-boolean v0, Lcom/android/systemui/volume/oneui/OneUiExpandState;->sExpanded:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->set(Z)V

    .line 33
    :cond_d
    return-void
.end method
