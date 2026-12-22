.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;
.super Ljava/lang/Object;
.source "ShoalEditHistory.java"


# static fields
.field static final MAX:I = 0xa


# instance fields
.field pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

.field private final snapshots:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;",
            ">;"
        }
    .end annotation
.end field

.field stored:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;


# direct methods
.method constructor <init>()V
    .registers 6

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->stored:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    .line 27
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->snapshots:Ljava/util/ArrayDeque;

    return-void
.end method


# virtual methods
.method canUndo()Z
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->snapshots:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method commit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)Z
    .registers 4

    .line 52
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v0

    .line 53
    if-eqz p1, :cond_32

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_32

    .line 54
    :cond_d
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->snapshots:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peekLast()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->snapshots:Ljava/util/ArrayDeque;

    invoke-virtual {v1, v0}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 55
    :cond_1e
    :goto_1e
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->snapshots:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/16 v1, 0xa

    if-le v0, v1, :cond_2e

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->snapshots:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_1e

    .line 56
    :cond_2e
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    .line 57
    const/4 p1, 0x1

    return p1

    .line 53
    :cond_32
    :goto_32
    const/4 p1, 0x0

    return p1
.end method

.method committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 2

    .line 31
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    goto :goto_9

    :cond_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->stored:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    :goto_9
    return-object v0
.end method

.method depth()I
    .registers 2

    .line 44
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->snapshots:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    return v0
.end method

.method peekUndo()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 2

    .line 40
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->snapshots:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peekLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    return-object v0
.end method

.method reset()V
    .registers 2

    .line 72
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->snapshots:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 73
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    .line 74
    return-void
.end method

.method stored(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)Z
    .registers 3

    .line 81
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->stored:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    .line 82
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    if-eqz p1, :cond_13

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->stored:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    .line 83
    :cond_13
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    if-eqz p1, :cond_19

    const/4 p1, 0x1

    goto :goto_1a

    :cond_19
    const/4 p1, 0x0

    :goto_1a
    return p1
.end method

.method timedOut()V
    .registers 2

    .line 88
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    .line 89
    return-void
.end method

.method undo()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 3

    .line 65
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->snapshots:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    .line 66
    if-eqz v0, :cond_14

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->stored:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    move-object v1, v0

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    .line 67
    return-object v0
.end method
