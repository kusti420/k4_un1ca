.class public final Lcom/android/systemui/k4/K4Trace;
.super Ljava/lang/Object;
.source "K4Trace.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/k4/K4Trace$Measurement;
    }
.end annotation


# static fields
.field private static current:Lcom/android/systemui/k4/K4Trace;

.field private static volatile enabled:Z

.field private static final history:Lcom/android/systemui/k4/History;

.field private static final main:Landroid/os/Handler;

.field private static final rows:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/ViewGroup;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile session:J


# instance fields
.field private bucket:J

.field private final confirmations:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/ViewGroup;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final geometry:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/ViewGroup;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final measures:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Lcom/android/systemui/k4/K4Trace$Measurement;",
            ">;"
        }
    .end annotation
.end field

.field private final members:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private pending:Z

.field private final scan:Ljava/lang/Runnable;

.field private final since:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/ViewGroup;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final suspects:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/ViewGroup;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private writes:I


# direct methods
.method public static synthetic $r8$lambda$FroDwvAtXAQJh-sG-GPJ4N8ZHH0(Lcom/android/systemui/k4/K4Trace;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Trace;->scanRows()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 19
    new-instance v0, Lcom/android/systemui/k4/History;

    invoke-direct {v0}, Lcom/android/systemui/k4/History;-><init>()V

    sput-object v0, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    .line 20
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/android/systemui/k4/K4Trace;->rows:Ljava/util/WeakHashMap;

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/android/systemui/k4/K4Trace;->main:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Trace;->geometry:Ljava/util/WeakHashMap;

    .line 32
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Trace;->suspects:Ljava/util/WeakHashMap;

    .line 33
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Trace;->since:Ljava/util/WeakHashMap;

    .line 44
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Trace;->measures:Ljava/util/WeakHashMap;

    .line 45
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Trace;->members:Ljava/util/WeakHashMap;

    .line 51
    new-instance v0, Lcom/android/systemui/k4/K4Trace$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Trace$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/k4/K4Trace;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Trace;->scan:Ljava/lang/Runnable;

    .line 52
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Trace;->confirmations:Ljava/util/WeakHashMap;

    .line 30
    return-void
.end method

.method public static attach(Landroid/view/ViewGroup;)V
    .registers 8

    .line 184
    sget-wide v0, Lcom/android/systemui/k4/K4Trace;->session:J

    .line 186
    const/4 v2, 0x0

    :try_start_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    if-eq v3, v4, :cond_11

    invoke-static {v0, v1, v2}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    return-void

    .line 187
    :cond_11
    sget-object v3, Lcom/android/systemui/k4/K4Trace;->rows:Ljava/util/WeakHashMap;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, p0, v4}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    invoke-static {}, Lcom/android/systemui/k4/K4Trace;->recording()Z

    move-result v3

    if-eqz v3, :cond_54

    .line 189
    invoke-static {v0, v1}, Lcom/android/systemui/k4/K4Trace;->cache(J)Lcom/android/systemui/k4/K4Trace;

    move-result-object v3

    .line 190
    const-class v4, Lcom/android/systemui/k4/K4Trace;

    monitor-enter v4
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_25} :catch_55
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_25} :catch_55

    .line 191
    if-eqz v3, :cond_4f

    :try_start_27
    sget-object v5, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;

    if-eq v5, v3, :cond_2c

    goto :goto_4f

    .line 193
    :cond_2c
    iget-object v5, v3, Lcom/android/systemui/k4/K4Trace;->confirmations:Ljava/util/WeakHashMap;

    invoke-virtual {v5, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Runnable;

    .line 194
    if-eqz v5, :cond_3b

    sget-object v6, Lcom/android/systemui/k4/K4Trace;->main:Landroid/os/Handler;

    invoke-virtual {v6, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 195
    :cond_3b
    iget-object v5, v3, Lcom/android/systemui/k4/K4Trace;->suspects:Ljava/util/WeakHashMap;

    invoke-virtual {v5, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    iget-object v5, v3, Lcom/android/systemui/k4/K4Trace;->since:Ljava/util/WeakHashMap;

    invoke-virtual {v5, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    iget-object v5, v3, Lcom/android/systemui/k4/K4Trace;->geometry:Ljava/util/WeakHashMap;

    invoke-virtual {v5, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    invoke-direct {v3}, Lcom/android/systemui/k4/K4Trace;->request()V

    .line 199
    monitor-exit v4

    goto :goto_54

    .line 191
    :cond_4f
    :goto_4f
    monitor-exit v4

    return-void

    .line 199
    :catchall_51
    move-exception p0

    monitor-exit v4
    :try_end_53
    .catchall {:try_start_27 .. :try_end_53} :catchall_51

    :try_start_53
    throw p0
    :try_end_54
    .catch Ljava/lang/RuntimeException; {:try_start_53 .. :try_end_54} :catch_55
    .catch Ljava/lang/LinkageError; {:try_start_53 .. :try_end_54} :catch_55

    .line 202
    :cond_54
    :goto_54
    goto :goto_59

    :catch_55
    move-exception p0

    invoke-static {v0, v1, v2}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    .line 203
    :goto_59
    return-void
.end method

.method private static declared-synchronized cache(J)Lcom/android/systemui/k4/K4Trace;
    .registers 5

    const-class v0, Lcom/android/systemui/k4/K4Trace;

    monitor-enter v0

    .line 28
    :try_start_3
    sget-wide v1, Lcom/android/systemui/k4/K4Trace;->session:J

    cmp-long p0, p0, v1

    if-nez p0, :cond_c

    sget-object p0, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_f

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    monitor-exit v0

    return-object p0

    .line 28
    :catchall_f
    move-exception p0

    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw p0
.end method

.method private cancel()V
    .registers 4

    .line 87
    sget-object v0, Lcom/android/systemui/k4/K4Trace;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Trace;->scan:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 88
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Trace;->pending:Z

    .line 89
    iget-object v0, p0, Lcom/android/systemui/k4/K4Trace;->confirmations:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    sget-object v2, Lcom/android/systemui/k4/K4Trace;->main:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_14

    .line 90
    :cond_26
    iget-object v0, p0, Lcom/android/systemui/k4/K4Trace;->confirmations:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 91
    return-void
.end method

.method private static clockPair(Landroid/view/ViewGroup;Landroid/view/View;)I
    .registers 11

    .line 217
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7e0a0d55

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 218
    const/4 v1, 0x0

    if-eqz v0, :cond_92

    invoke-static {p0, v0}, Lcom/android/systemui/k4/K4Trace;->shownInBar(Landroid/view/View;Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_16

    goto/16 :goto_92

    .line 219
    :cond_16
    const v2, 0x7e0a02ef

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 221
    if-eqz p1, :cond_20

    goto :goto_27

    :cond_20
    const p1, 0x7e0a019c

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 222
    :goto_27
    if-eqz v2, :cond_91

    if-eqz p1, :cond_91

    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_91

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-nez p0, :cond_38

    goto :goto_91

    .line 223
    :cond_38
    invoke-static {v2, v0}, Lcom/android/systemui/k4/K4Trace;->shownInBar(Landroid/view/View;Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_8f

    invoke-static {p1, v0}, Lcom/android/systemui/k4/K4Trace;->shownInBar(Landroid/view/View;Landroid/view/View;)Z

    move-result p0

    if-nez p0, :cond_45

    goto :goto_8f

    .line 224
    :cond_45
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0}, Landroid/graphics/Rect;-><init>()V

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 225
    invoke-virtual {v2, p0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v1

    if-eqz v1, :cond_8d

    invoke-virtual {p0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5c

    goto :goto_8d

    .line 226
    :cond_5c
    invoke-virtual {p1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result p1

    if-eqz p1, :cond_8b

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_69

    goto :goto_8b

    .line 227
    :cond_69
    iget v1, p0, Landroid/graphics/Rect;->left:I

    iget v2, p0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v4

    iget v5, v0, Landroid/graphics/Rect;->left:I

    iget v6, v0, Landroid/graphics/Rect;->top:I

    .line 228
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v7

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v8

    .line 227
    invoke-static/range {v1 .. v8}, Lcom/android/systemui/k4/Geometry;->overlaps(IIIIIIII)Z

    move-result p0

    if-eqz p0, :cond_89

    .line 228
    const/4 p0, 0x2

    goto :goto_8a

    :cond_89
    const/4 p0, 0x1

    .line 227
    :goto_8a
    return p0

    .line 226
    :cond_8b
    :goto_8b
    const/4 p0, 0x4

    return p0

    .line 225
    :cond_8d
    :goto_8d
    const/4 p0, 0x3

    return p0

    .line 223
    :cond_8f
    :goto_8f
    const/4 p0, 0x5

    return p0

    .line 222
    :cond_91
    :goto_91
    return v1

    .line 218
    :cond_92
    :goto_92
    return v1
.end method

.method static declared-synchronized command(Ljava/lang/String;)Landroid/os/Bundle;
    .registers 12

    const-class v0, Lcom/android/systemui/k4/K4Trace;

    monitor-enter v0

    .line 114
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 115
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 116
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    sparse-switch v4, :sswitch_data_12a

    :cond_15
    goto :goto_48

    :sswitch_16
    const-string v4, "snapshot"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    const/4 v4, 0x4

    goto :goto_49

    :sswitch_20
    const-string v4, "start"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    move v4, v6

    goto :goto_49

    :sswitch_2a
    const-string v4, "clear"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    const/4 v4, 0x2

    goto :goto_49

    :sswitch_34
    const-string v4, "stop"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    move v4, v5

    goto :goto_49

    :sswitch_3e
    const-string v4, "status"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    const/4 v4, 0x3

    goto :goto_49

    :goto_48
    const/4 v4, -0x1

    :goto_49
    packed-switch v4, :pswitch_data_140

    .line 141
    new-instance p0, Ljava/lang/IllegalArgumentException;

    goto/16 :goto_121

    .line 138
    :pswitch_50
    const-string p0, "trace"

    sget-object v4, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {v4, v1, v2}, Lcom/android/systemui/k4/History;->snapshot(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, p0, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    sget-object p0, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {p0}, Lcom/android/systemui/k4/History;->incident()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_ba

    const-string p0, "incident"

    sget-object v4, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {v4}, Lcom/android/systemui/k4/History;->incident()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, p0, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_ba

    .line 136
    :pswitch_6f
    goto :goto_ba

    .line 128
    :pswitch_70
    sput-boolean v6, Lcom/android/systemui/k4/K4Trace;->enabled:Z

    .line 129
    sget-object v4, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;

    if-eqz v4, :cond_7e

    .line 130
    sget-object v4, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;

    invoke-direct {v4}, Lcom/android/systemui/k4/K4Trace;->cancel()V

    .line 131
    const/4 v4, 0x0

    sput-object v4, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;

    .line 133
    :cond_7e
    const-string v4, "clear"

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8c

    sget-object p0, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {p0}, Lcom/android/systemui/k4/History;->clear()V

    goto :goto_ba

    .line 134
    :cond_8c
    sget-object p0, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {p0}, Lcom/android/systemui/k4/History;->stop()V

    .line 135
    goto :goto_ba

    .line 118
    :pswitch_92
    sget-object p0, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/k4/History;->active(J)Z

    move-result p0

    if-nez p0, :cond_ba

    .line 119
    sget-object p0, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/k4/History;->start(J)V

    .line 120
    new-instance p0, Lcom/android/systemui/k4/K4Trace;

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Trace;-><init>()V

    sput-object p0, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;

    .line 121
    sget-wide v7, Lcom/android/systemui/k4/K4Trace;->session:J

    const-wide/16 v9, 0x1

    add-long/2addr v7, v9

    sput-wide v7, Lcom/android/systemui/k4/K4Trace;->session:J

    .line 122
    sput-boolean v5, Lcom/android/systemui/k4/K4Trace;->enabled:Z

    .line 123
    invoke-static {}, Lcom/android/systemui/k4/K4Events;->awake()Z

    move-result p0

    if-eqz p0, :cond_ba

    sget-object p0, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Trace;->request()V

    .line 143
    :cond_ba
    :goto_ba
    const-string p0, "retained"

    sget-object v4, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {v4}, Lcom/android/systemui/k4/History;->retained()I

    move-result v4

    invoke-virtual {v3, p0, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 144
    const-string p0, "rows"

    sget-object v4, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {v4}, Lcom/android/systemui/k4/History;->rows()I

    move-result v4

    invoke-virtual {v3, p0, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 145
    const-string p0, "flagged"

    sget-object v4, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {v4}, Lcom/android/systemui/k4/History;->flagged()I

    move-result v4

    invoke-virtual {v3, p0, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 146
    const-string p0, "lost"

    sget-object v4, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {v4}, Lcom/android/systemui/k4/History;->dropped()J

    move-result-wide v7

    invoke-virtual {v3, p0, v7, v8}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 147
    const-string p0, "sampled"

    sget-object v4, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {v4}, Lcom/android/systemui/k4/History;->throttled()J

    move-result-wide v7

    invoke-virtual {v3, p0, v7, v8}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 148
    const-string p0, "gaps"

    sget-object v4, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {v4}, Lcom/android/systemui/k4/History;->incomplete()J

    move-result-wide v7

    invoke-virtual {v3, p0, v7, v8}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 149
    const-string p0, "incidentSaved"

    sget-object v4, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {v4}, Lcom/android/systemui/k4/History;->incident()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_107

    goto :goto_108

    :cond_107
    move v5, v6

    :goto_108
    invoke-virtual {v3, p0, v5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 150
    const-string p0, "remaining"

    sget-object v4, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {v4, v1, v2}, Lcom/android/systemui/k4/History;->remaining(J)J

    move-result-wide v1

    invoke-virtual {v3, p0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 151
    const-string p0, "pid"

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-virtual {v3, p0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_11f
    .catchall {:try_start_3 .. :try_end_11f} :catchall_127

    .line 152
    monitor-exit v0

    return-object v3

    .line 141
    :goto_121
    :try_start_121
    const-string v1, "Unknown diagnostics action"

    invoke-direct {p0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 113
    :catchall_127
    move-exception p0

    monitor-exit v0
    :try_end_129
    .catchall {:try_start_121 .. :try_end_129} :catchall_127

    throw p0

    :sswitch_data_12a
    .sparse-switch
        -0x3532300e -> :sswitch_3e
        0x360802 -> :sswitch_34
        0x5a5b64d -> :sswitch_2a
        0x68ac462 -> :sswitch_20
        0x10fad5c4 -> :sswitch_16
    .end sparse-switch

    :pswitch_data_140
    .packed-switch 0x0
        :pswitch_92
        :pswitch_70
        :pswitch_70
        :pswitch_6f
        :pswitch_50
    .end packed-switch
.end method

.method private confirmLater(Landroid/view/ViewGroup;)V
    .registers 7

    .line 63
    const-class v0, Lcom/android/systemui/k4/K4Trace;

    monitor-enter v0

    .line 64
    :try_start_3
    sget-object v1, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;

    if-eq v1, p0, :cond_9

    monitor-exit v0

    return-void

    .line 65
    :cond_9
    iget-object v1, p0, Lcom/android/systemui/k4/K4Trace;->confirmations:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p1}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 66
    if-eqz v1, :cond_18

    sget-object v2, Lcom/android/systemui/k4/K4Trace;->main:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 67
    :cond_18
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 68
    new-instance v2, Lcom/android/systemui/k4/K4Trace$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v1}, Lcom/android/systemui/k4/K4Trace$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/k4/K4Trace;Ljava/lang/ref/WeakReference;)V

    .line 80
    sget-object v1, Lcom/android/systemui/k4/K4Trace;->main:Landroid/os/Handler;

    const-wide/16 v3, 0x2ee

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v1

    if-eqz v1, :cond_32

    iget-object v1, p0, Lcom/android/systemui/k4/K4Trace;->confirmations:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p1, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_37

    .line 81
    :cond_32
    sget-object p1, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {p1}, Lcom/android/systemui/k4/History;->gap()V

    .line 82
    :goto_37
    monitor-exit v0

    .line 83
    return-void

    .line 82
    :catchall_39
    move-exception p1

    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_3 .. :try_end_3b} :catchall_39

    throw p1
.end method

.method private static declared-synchronized emit(JJLjava/lang/String;ZZ)Z
    .registers 10

    const-class v0, Lcom/android/systemui/k4/K4Trace;

    monitor-enter v0

    .line 157
    :try_start_3
    sget-wide v1, Lcom/android/systemui/k4/K4Trace;->session:J

    cmp-long p0, p0, v1

    if-nez p0, :cond_1c

    sget-object p0, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/android/systemui/k4/History;->record(JLjava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_12

    goto :goto_1c

    .line 158
    :cond_12
    if-eqz p6, :cond_19

    sget-object p0, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {p0, p2, p3}, Lcom/android/systemui/k4/History;->preserve(J)V
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_1f

    .line 159
    :cond_19
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 157
    :cond_1c
    :goto_1c
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 156
    :catchall_1f
    move-exception p0

    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    throw p0
.end method

.method private static inspect(Landroid/view/ViewGroup;Z)V
    .registers 69

    .line 242
    move-object/from16 v0, p0

    const-string v1, "-"

    sget-wide v2, Lcom/android/systemui/k4/K4Trace;->session:J

    .line 244
    const/4 v9, 0x0

    :try_start_7
    invoke-static {}, Lcom/android/systemui/k4/K4Trace;->recording()Z

    move-result v4

    if-nez v4, :cond_e

    return-void

    .line 245
    :cond_e
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    if-eq v4, v5, :cond_1c

    invoke-static {v2, v3, v9}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    return-void

    .line 246
    :cond_1c
    invoke-static {v2, v3}, Lcom/android/systemui/k4/K4Trace;->cache(J)Lcom/android/systemui/k4/K4Trace;

    move-result-object v10

    .line 247
    if-nez v10, :cond_23

    return-void

    .line 248
    :cond_23
    nop

    .line 249
    nop

    .line 250
    const/4 v4, 0x0

    move-object v6, v4

    move-object v7, v6

    move v5, v9

    :goto_29
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    if-ge v5, v8, :cond_4d

    .line 251
    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    instance-of v8, v8, Lcom/android/systemui/statusbar/phone/StatusIconContainer;

    if-eqz v8, :cond_3e

    .line 252
    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/statusbar/phone/StatusIconContainer;

    goto :goto_4a

    .line 253
    :cond_3e
    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    instance-of v8, v8, Landroidx/compose/ui/platform/AbstractComposeView;

    if-eqz v8, :cond_4a

    .line 254
    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 250
    :cond_4a
    :goto_4a
    add-int/lit8 v5, v5, 0x1

    goto :goto_29

    .line 255
    :cond_4d
    if-nez v6, :cond_53

    invoke-static {v2, v3, v9}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    return-void

    .line 256
    :cond_53
    nop

    .line 257
    nop

    .line 258
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 259
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWindowVisibility()I

    move-result v8

    if-nez v8, :cond_62

    const/4 v8, 0x1

    goto :goto_63

    :cond_62
    move v8, v9

    .line 260
    :goto_63
    move/from16 v16, v8

    move v12, v9

    move-object v8, v6

    :goto_67
    if-eqz v8, :cond_84

    .line 261
    invoke-static {v8}, Lcom/android/systemui/k4/K4Trace;->visible(Landroid/view/View;)Z

    move-result v13

    if-nez v13, :cond_77

    .line 262
    if-nez v12, :cond_75

    invoke-static {v8}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v12

    .line 263
    :cond_75
    move/from16 v16, v9

    .line 265
    :cond_77
    invoke-virtual {v8}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    .line 266
    instance-of v13, v8, Landroid/view/View;

    if-eqz v13, :cond_82

    check-cast v8, Landroid/view/View;

    goto :goto_83

    :cond_82
    move-object v8, v4

    .line 267
    :goto_83
    goto :goto_67

    .line 268
    :cond_84
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 270
    if-nez v7, :cond_8d

    const/4 v13, -0x1

    goto :goto_91

    :cond_8d
    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v13

    .line 271
    :goto_91
    if-nez v7, :cond_95

    const/4 v14, -0x1

    goto :goto_99

    :cond_95
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v14

    .line 272
    :goto_99
    if-eqz v7, :cond_a9

    invoke-static {v7}, Lcom/android/systemui/k4/K4Trace;->visible(Landroid/view/View;)Z

    move-result v15

    if-eqz v15, :cond_a9

    invoke-virtual {v7, v4}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v15

    if-eqz v15, :cond_a9

    const/4 v15, 0x1

    goto :goto_aa

    :cond_a9
    move v15, v9

    .line 273
    :goto_aa
    if-eqz v15, :cond_af

    iget v8, v4, Landroid/graphics/Rect;->left:I

    goto :goto_b0

    :cond_af
    move v8, v9

    :goto_b0
    if-eqz v15, :cond_b5

    iget v11, v4, Landroid/graphics/Rect;->top:I

    goto :goto_b6

    :cond_b5
    move v11, v9

    .line 274
    :goto_b6
    if-nez v7, :cond_bc

    move/from16 v17, v12

    const/4 v12, -0x1

    goto :goto_cc

    :cond_bc
    if-eqz v15, :cond_c9

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v17

    move/from16 v66, v17

    move/from16 v17, v12

    move/from16 v12, v66

    goto :goto_cc

    :cond_c9
    move/from16 v17, v12

    move v12, v9

    .line 275
    :goto_cc
    if-eqz v15, :cond_d5

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v18

    move/from16 v26, v18

    goto :goto_d7

    :cond_d5
    move/from16 v26, v9

    .line 276
    :goto_d7
    new-instance v9, Ljava/lang/StringBuilder;

    move/from16 v27, v13

    const-string v13, "0,"

    invoke-direct {v9, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v13, 0x2c

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 277
    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    move/from16 v18, v8

    const/4 v13, 0x0

    invoke-static {v13, v12}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v9, 0x2c

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    move/from16 v9, v26

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 278
    nop

    .line 279
    invoke-virtual {v6}, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->getWidth()I

    move-result v28

    invoke-virtual {v6}, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->getHeight()I

    move-result v29

    .line 280
    invoke-virtual {v6}, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->getChildCount()I

    move-result v13

    .line 281
    move/from16 v21, v9

    const/16 v9, 0x80

    if-le v13, v9, :cond_121

    const/4 v13, 0x0

    invoke-static {v2, v3, v13}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    return-void

    .line 282
    :cond_121
    mul-int/lit8 v13, v13, 0x5

    new-array v9, v13, [I

    .line 283
    nop

    .line 284
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_12b
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_12b} :catch_788
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_12b} :catch_788

    .line 285
    move-object/from16 v42, v1

    move-wide/from16 v40, v2

    move-object/from16 v26, v9

    move/from16 v19, v11

    move/from16 v20, v12

    move/from16 v49, v14

    move/from16 v50, v15

    move/from16 v48, v17

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v30, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    :goto_151
    move/from16 v22, v14

    :try_start_153
    invoke-virtual {v6}, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->getChildCount()I

    move-result v14

    if-ge v2, v14, :cond_46c

    .line 286
    invoke-virtual {v6, v2}, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    .line 287
    move/from16 v51, v2

    instance-of v2, v14, Lcom/android/systemui/statusbar/StatusIconDisplayable;

    if-nez v2, :cond_166

    move/from16 v23, v15

    goto :goto_178

    .line 288
    :cond_166
    iget-object v2, v10, Lcom/android/systemui/k4/K4Trace;->members:Ljava/util/WeakHashMap;

    move/from16 v23, v15

    sget-object v15, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v14, v15}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    move-object v2, v14

    check-cast v2, Lcom/android/systemui/statusbar/StatusIconDisplayable;

    .line 290
    invoke-interface {v2}, Lcom/android/systemui/statusbar/StatusIconDisplayable;->isIconVisible()Z

    move-result v15

    if-nez v15, :cond_18a

    .line 285
    :goto_178
    move-object/from16 v24, v4

    move-object/from16 v55, v5

    move-object/from16 v25, v8

    move/from16 v33, v9

    move-object/from16 v32, v10

    move/from16 v14, v22

    move/from16 v15, v23

    const/16 v9, 0x2c

    goto/16 :goto_45e

    .line 291
    :cond_18a
    invoke-interface {v2}, Lcom/android/systemui/statusbar/StatusIconDisplayable;->isIconBlocked()Z

    move-result v15

    if-eqz v15, :cond_1a4

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v24, v4

    move-object/from16 v55, v5

    move-object/from16 v25, v8

    move/from16 v33, v9

    move-object/from16 v32, v10

    move/from16 v14, v22

    move/from16 v15, v23

    const/16 v9, 0x2c

    goto/16 :goto_45e

    .line 292
    :cond_1a4
    iget-object v15, v6, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->mIgnoredSlots:Ljava/util/Set;

    move-object/from16 v24, v2

    invoke-interface/range {v24 .. v24}, Lcom/android/systemui/statusbar/StatusIconDisplayable;->getSlot()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v15, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c6

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v24, v4

    move-object/from16 v55, v5

    move-object/from16 v25, v8

    move/from16 v33, v9

    move-object/from16 v32, v10

    move/from16 v14, v22

    move/from16 v15, v23

    const/16 v9, 0x2c

    goto/16 :goto_45e

    .line 293
    :cond_1c6
    add-int/lit8 v2, v22, 0x1

    .line 294
    invoke-interface/range {v24 .. v24}, Lcom/android/systemui/statusbar/StatusIconDisplayable;->getVisibleState()I

    move-result v15

    .line 295
    move/from16 v52, v2

    const/4 v2, 0x1

    if-ne v15, v2, :cond_1d3

    add-int/lit8 v11, v11, 0x1

    .line 296
    :cond_1d3
    invoke-static {v14}, Lcom/android/systemui/k4/K4Trace;->visible(Landroid/view/View;)Z

    move-result v22

    if-eqz v22, :cond_1e2

    invoke-virtual {v14, v4}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v22

    if-eqz v22, :cond_1e2

    move/from16 v22, v2

    goto :goto_1e4

    :cond_1e2
    const/16 v22, 0x0

    .line 297
    :goto_1e4
    if-eqz v22, :cond_1ed

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v24

    move/from16 v2, v24

    goto :goto_1ee

    :cond_1ed
    const/4 v2, 0x0

    .line 298
    :goto_1ee
    if-eqz v22, :cond_1f9

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v24

    move/from16 v53, v11

    move/from16 v11, v24

    goto :goto_1fc

    :cond_1f9
    move/from16 v53, v11

    const/4 v11, 0x0

    .line 299
    :goto_1fc
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v24

    move-object/from16 v54, v14

    const/16 v14, 0x3b

    if-lez v24, :cond_209

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 300
    :cond_209
    invoke-static/range {v54 .. v54}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v14

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    move-object/from16 v55, v5

    const/16 v5, 0x2c

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    .line 301
    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v14, 0x2c

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getWidth()I

    move-result v14

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 302
    const/16 v14, 0x2c

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getLeft()I

    move-result v14

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v14, 0x2c

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getRight()I

    move-result v14

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 303
    if-eqz v15, :cond_26e

    move-object/from16 v24, v4

    move-object/from16 v25, v8

    move/from16 v33, v9

    move-object/from16 v32, v10

    move/from16 v15, v23

    move/from16 v14, v52

    move/from16 v11, v53

    const/16 v9, 0x2c

    goto/16 :goto_45e

    .line 304
    :cond_26e
    add-int/lit8 v15, v23, 0x1

    .line 305
    invoke-static/range {v54 .. v54}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    .line 306
    move/from16 v56, v15

    const/16 v14, 0x3b

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const/16 v15, 0x2c

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v14

    if-eqz v22, :cond_28b

    iget v15, v4, Landroid/graphics/Rect;->left:I

    goto :goto_28c

    :cond_28b
    const/4 v15, 0x0

    :goto_28c
    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    .line 307
    const/16 v15, 0x2c

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v14

    if-eqz v22, :cond_29b

    iget v15, v4, Landroid/graphics/Rect;->top:I

    goto :goto_29c

    :cond_29b
    const/4 v15, 0x0

    :goto_29c
    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const/16 v15, 0x2c

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 308
    if-eqz v50, :cond_2cf

    if-eqz v22, :cond_2cf

    if-nez v30, :cond_2cf

    iget v14, v4, Landroid/graphics/Rect;->left:I

    iget v15, v4, Landroid/graphics/Rect;->top:I

    .line 309
    move/from16 v24, v2

    move/from16 v25, v11

    move/from16 v22, v14

    move/from16 v23, v15

    invoke-static/range {v18 .. v25}, Lcom/android/systemui/k4/Geometry;->overlaps(IIIIIIII)Z

    move-result v2

    move/from16 v36, v24

    move/from16 v37, v25

    if-eqz v2, :cond_2d3

    move v2, v5

    goto :goto_2d5

    .line 308
    :cond_2cf
    move/from16 v36, v2

    move/from16 v37, v11

    .line 310
    :cond_2d3
    move/from16 v2, v30

    :goto_2d5
    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getX()F

    move-result v11

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v34

    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getY()F

    move-result v11

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v58

    .line 311
    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getScaleX()F

    move-result v11

    const/high16 v14, 0x447a0000    # 1000.0f

    mul-float/2addr v11, v14

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v38

    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getScaleY()F

    move-result v11

    mul-float/2addr v11, v14

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v39

    .line 312
    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getWidth()I

    move-result v59

    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getHeight()I

    move-result v60

    .line 313
    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getMeasuredWidth()I

    move-result v30

    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getMeasuredHeight()I

    move-result v31

    move/from16 v35, v58

    move/from16 v32, v59

    move/from16 v33, v60

    invoke-static/range {v28 .. v39}, Lcom/android/systemui/k4/Geometry;->flags(IIIIIIIIIIII)I

    move-result v11

    move/from16 v22, v2

    move-object/from16 v24, v4

    move/from16 v14, v36

    move/from16 v15, v37

    move/from16 v2, v38

    move/from16 v4, v39

    .line 315
    nop

    .line 316
    move-object/from16 v25, v8

    const/16 v8, 0x40

    if-eq v11, v8, :cond_38e

    if-lez v14, :cond_38e

    if-lez v15, :cond_38e

    const/16 v8, 0x3e8

    if-ne v2, v8, :cond_38e

    if-ne v4, v8, :cond_38e

    .line 317
    const/4 v8, 0x0

    :goto_331
    if-ge v8, v12, :cond_369

    .line 318
    add-int/lit8 v23, v8, 0x1

    aget v61, v26, v23

    add-int/lit8 v23, v8, 0x2

    aget v62, v26, v23

    add-int/lit8 v23, v8, 0x3

    aget v63, v26, v23

    add-int/lit8 v23, v8, 0x4

    aget v64, v26, v23

    move/from16 v57, v34

    invoke-static/range {v57 .. v64}, Lcom/android/systemui/k4/Geometry;->overlaps(IIIIIIII)Z

    move-result v23

    move/from16 v30, v8

    move-object/from16 v32, v10

    move/from16 v31, v12

    move/from16 v8, v57

    move/from16 v12, v58

    move/from16 v10, v60

    if-eqz v23, :cond_35a

    .line 319
    aget v23, v26, v30

    goto :goto_375

    .line 317
    :cond_35a
    add-int/lit8 v23, v30, 0x5

    move/from16 v34, v8

    move/from16 v60, v10

    move/from16 v58, v12

    move/from16 v8, v23

    move/from16 v12, v31

    move-object/from16 v10, v32

    goto :goto_331

    :cond_369
    move-object/from16 v32, v10

    move/from16 v31, v12

    move/from16 v8, v34

    move/from16 v12, v58

    move/from16 v10, v60

    const/16 v23, 0x0

    .line 321
    :goto_375
    add-int/lit8 v30, v31, 0x1

    aput v5, v26, v31

    .line 322
    add-int/lit8 v31, v30, 0x1

    aput v8, v26, v30

    .line 323
    add-int/lit8 v30, v31, 0x1

    aput v12, v26, v31

    .line 324
    add-int/lit8 v31, v30, 0x1

    aput v59, v26, v30

    .line 325
    add-int/lit8 v30, v31, 0x1

    aput v10, v26, v31

    move/from16 v31, v1

    move/from16 v1, v23

    goto :goto_39d

    .line 316
    :cond_38e
    move-object/from16 v32, v10

    move/from16 v31, v12

    move/from16 v8, v34

    move/from16 v12, v58

    move/from16 v10, v60

    .line 327
    move/from16 v30, v31

    move/from16 v31, v1

    const/4 v1, 0x0

    :goto_39d
    or-int v23, v46, v11

    .line 328
    if-nez v11, :cond_3a3

    if-eqz v1, :cond_3a7

    :cond_3a3
    if-nez v47, :cond_3a7

    move/from16 v47, v5

    .line 329
    :cond_3a7
    if-eqz v1, :cond_3ad

    if-nez v31, :cond_3ad

    move/from16 v31, v1

    .line 330
    :cond_3ad
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->length()I

    move-result v33

    if-lez v33, :cond_3bb

    move/from16 v33, v9

    const/16 v9, 0x3b

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3bd

    :cond_3bb
    move/from16 v33, v9

    .line 331
    :goto_3bd
    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v9, 0x2c

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getMeasuredHeight()I

    move-result v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v9, 0x2c

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 332
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 333
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 334
    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_420

    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    if-gtz v1, :cond_41d

    goto :goto_420

    :cond_41d
    move/from16 v1, v45

    goto :goto_422

    :cond_420
    :goto_420
    add-int/lit8 v1, v45, 0x1

    .line 335
    :goto_422
    if-lez v14, :cond_42e

    invoke-virtual/range {v54 .. v54}, Landroid/view/View;->getWidth()I

    move-result v2

    if-ge v14, v2, :cond_42e

    add-int/lit8 v2, v44, 0x1

    move/from16 v44, v2

    .line 336
    :cond_42e
    if-lez v14, :cond_443

    add-int/lit8 v17, v17, 0x1

    move/from16 v45, v1

    move/from16 v46, v23

    move/from16 v12, v30

    move/from16 v1, v31

    move/from16 v14, v52

    move/from16 v11, v53

    move/from16 v15, v56

    move/from16 v30, v22

    goto :goto_45e

    .line 337
    :cond_443
    if-nez v43, :cond_44e

    invoke-static/range {v54 .. v54}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    move/from16 v45, v1

    move/from16 v43, v2

    goto :goto_450

    :cond_44e
    move/from16 v45, v1

    :goto_450
    move/from16 v46, v23

    move/from16 v12, v30

    move/from16 v1, v31

    move/from16 v14, v52

    move/from16 v11, v53

    move/from16 v15, v56

    move/from16 v30, v22

    .line 285
    :goto_45e
    add-int/lit8 v2, v51, 0x1

    move-object/from16 v4, v24

    move-object/from16 v8, v25

    move-object/from16 v10, v32

    move/from16 v9, v33

    move-object/from16 v5, v55

    goto/16 :goto_151

    .line 339
    :cond_46c
    move/from16 v31, v1

    move-object/from16 v55, v5

    move-object/from16 v25, v8

    move/from16 v33, v9

    move-object/from16 v32, v10

    move/from16 v23, v15

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v12

    .line 340
    move-object v5, v13

    move/from16 v2, v20

    move/from16 v14, v22

    move/from16 v15, v23

    move/from16 v8, v27

    move/from16 v13, v28

    move/from16 v4, v29

    move/from16 v9, v48

    move/from16 v1, v49

    invoke-static/range {v12 .. v17}, Lcom/android/systemui/k4/History;->check(IIIIZI)Ljava/lang/String;

    move-result-object v10

    move/from16 v66, v16

    move-object/from16 v16, v5

    move/from16 v5, v17

    move/from16 v17, v66

    .line 341
    sget-boolean v18, Lcom/android/systemui/k4/K4Catalog;->LAB:Z

    if-eqz v18, :cond_4a4

    if-eqz v17, :cond_4a4

    invoke-static {v0, v7}, Lcom/android/systemui/k4/K4Trace;->clockPair(Landroid/view/ViewGroup;Landroid/view/View;)I

    move-result v7

    goto :goto_4a5

    :cond_4a4
    const/4 v7, 0x0

    .line 342
    :goto_4a5
    move/from16 v29, v4

    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    move/from16 v20, v2

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getId()I

    move-result v2

    .line 343
    move/from16 v49, v1

    invoke-static {v6}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    .line 344
    move/from16 v27, v8

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result v8

    move/from16 v48, v9

    iget v9, v6, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->mMaxAvailableWidth:I

    .line 349
    sget-boolean v18, Lcom/android/systemui/k4/K4Catalog;->LAB:Z

    if-eqz v18, :cond_4dd

    move-object/from16 v18, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v19, v11

    const-string v11, " clockPair="

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_4e3

    :cond_4dd
    move-object/from16 v18, v6

    move/from16 v19, v11

    const-string v6, ""

    .line 350
    :goto_4e3
    invoke-virtual/range {v55 .. v55}, Ljava/lang/StringBuilder;->length()I

    move-result v11
    :try_end_4e7
    .catch Ljava/lang/RuntimeException; {:try_start_153 .. :try_end_4e7} :catch_784
    .catch Ljava/lang/LinkageError; {:try_start_153 .. :try_end_4e7} :catch_784

    const-string v21, "none"

    if-nez v11, :cond_4ee

    move-object/from16 v11, v21

    goto :goto_4f2

    :cond_4ee
    :try_start_4ee
    invoke-virtual/range {v55 .. v55}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 351
    :goto_4f2
    move/from16 v22, v7

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutDirection()I

    move-result v7

    move/from16 v23, v7

    invoke-virtual/range {v18 .. v18}, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->getAlpha()F

    move-result v7

    .line 352
    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->length()I

    move-result v18

    if-nez v18, :cond_505

    goto :goto_509

    :cond_505
    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    :goto_509
    move-object/from16 v65, v21

    move/from16 v16, v7

    invoke-static/range {v25 .. v25}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v18, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v21, v11

    const-string v11, "kind=row id="

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " res="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " container="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " check="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " width="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " measured="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " icons="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " budget="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " wanted="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " shown="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " inBounds="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " blocked="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ignored="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, v33

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " dots="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v11, v19

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " hiddenParent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v9, v48

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " clipped="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, v43

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " partial="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, v44

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " zero="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v3, v45

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " batteryWidth="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v8, v27

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " batteryMeasured="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v4, v49

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " batteryVisible="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v9, v20

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " children="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v6, v21

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " rtl="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v6, v23

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " alpha="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v6, v16

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " height="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v6, v29

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " boxes="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v6, v65

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " screen="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v6, v18

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 353
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 354
    const/4 v1, 0x2

    move/from16 v7, v22

    if-lt v7, v1, :cond_65c

    const/4 v1, 0x4

    if-gt v7, v1, :cond_65c

    const/4 v1, 0x1

    goto :goto_65d

    :cond_65c
    const/4 v1, 0x0

    .line 355
    :goto_65d
    if-eqz v17, :cond_67d

    if-nez v1, :cond_679

    if-nez v30, :cond_679

    if-nez v47, :cond_679

    if-gtz v3, :cond_679

    if-gtz v2, :cond_679

    if-gt v15, v5, :cond_679

    if-lez v14, :cond_671

    if-nez v15, :cond_671

    if-eqz v11, :cond_679

    :cond_671
    if-lez v8, :cond_67d

    if-gt v4, v8, :cond_679

    if-lez v9, :cond_67d

    if-ge v9, v8, :cond_67d

    :cond_679
    move/from16 v22, v7

    const/4 v7, 0x1

    goto :goto_680

    :cond_67d
    move/from16 v22, v7

    const/4 v7, 0x0

    .line 357
    :goto_680
    nop

    .line 358
    if-eqz v7, :cond_72d

    .line 359
    if-eqz v1, :cond_688

    move/from16 v1, v22

    goto :goto_689

    :cond_688
    const/4 v1, 0x0

    :goto_689
    if-le v4, v8, :cond_68d

    const/4 v4, 0x1

    goto :goto_68e

    :cond_68d
    const/4 v4, 0x0

    :goto_68e
    if-ge v9, v8, :cond_692

    const/4 v5, 0x1

    goto :goto_693

    :cond_692
    const/4 v5, 0x0

    :goto_693
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-object/from16 v9, v42

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v8, v30

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v8, v47

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v8, v31

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v8, v46

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 360
    move-object/from16 v9, v32

    iget-object v2, v9, Lcom/android/systemui/k4/K4Trace;->suspects:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_712

    .line 361
    nop

    .line 362
    iget-object v2, v9, Lcom/android/systemui/k4/K4Trace;->suspects:Ljava/util/WeakHashMap;

    invoke-virtual {v2, v0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    iget-object v1, v9, Lcom/android/systemui/k4/K4Trace;->since:Ljava/util/WeakHashMap;

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    const/4 v11, 0x1

    goto :goto_72b

    .line 364
    :cond_712
    iget-object v1, v9, Lcom/android/systemui/k4/K4Trace;->since:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    sub-long v1, v12, v1

    const-wide/16 v3, 0x2bc

    cmp-long v1, v1, v3

    if-ltz v1, :cond_728

    const/4 v11, 0x1

    goto :goto_729

    :cond_728
    const/4 v11, 0x0

    :goto_729
    move v1, v11

    const/4 v11, 0x0

    .line 365
    :goto_72b
    move v8, v1

    goto :goto_736

    :cond_72d
    move-object/from16 v9, v32

    iget-object v1, v9, Lcom/android/systemui/k4/K4Trace;->suspects:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v8, 0x0

    const/4 v11, 0x0

    .line 366
    :goto_736
    iget-object v1, v9, Lcom/android/systemui/k4/K4Trace;->geometry:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_740
    .catch Ljava/lang/RuntimeException; {:try_start_4ee .. :try_end_740} :catch_784
    .catch Ljava/lang/LinkageError; {:try_start_4ee .. :try_end_740} :catch_784

    .line 367
    if-eqz v1, :cond_74a

    if-eqz p1, :cond_747

    if-eqz v8, :cond_747

    goto :goto_74a

    :cond_747
    move-wide/from16 v2, v40

    goto :goto_759

    .line 368
    :cond_74a
    :goto_74a
    move-wide v4, v12

    move-wide/from16 v2, v40

    :try_start_74d
    invoke-static/range {v2 .. v8}, Lcom/android/systemui/k4/K4Trace;->emit(JJLjava/lang/String;ZZ)Z

    move-result v4

    if-nez v4, :cond_754

    return-void

    .line 369
    :cond_754
    iget-object v4, v9, Lcom/android/systemui/k4/K4Trace;->geometry:Ljava/util/WeakHashMap;

    invoke-virtual {v4, v0, v6}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 371
    :goto_759
    invoke-static {v2, v3}, Lcom/android/systemui/k4/K4Trace;->cache(J)Lcom/android/systemui/k4/K4Trace;

    move-result-object v4

    if-ne v9, v4, :cond_783

    invoke-static {}, Lcom/android/systemui/k4/K4Trace;->recording()Z

    move-result v4

    if-nez v4, :cond_766

    goto :goto_783

    .line 372
    :cond_766
    if-eqz v7, :cond_779

    if-nez v8, :cond_779

    .line 373
    if-nez p1, :cond_772

    if-eqz v11, :cond_772

    invoke-direct {v9, v0}, Lcom/android/systemui/k4/K4Trace;->confirmLater(Landroid/view/ViewGroup;)V

    goto :goto_782

    .line 374
    :cond_772
    if-eqz p1, :cond_782

    const/4 v13, 0x0

    invoke-static {v2, v3, v13}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    goto :goto_782

    .line 375
    :cond_779
    if-eqz v17, :cond_782

    if-eqz v1, :cond_77f

    if-eqz p1, :cond_782

    .line 376
    :cond_77f
    invoke-static {v8}, Lcom/android/systemui/k4/K4Events;->geometry(Z)V
    :try_end_782
    .catch Ljava/lang/RuntimeException; {:try_start_74d .. :try_end_782} :catch_788
    .catch Ljava/lang/LinkageError; {:try_start_74d .. :try_end_782} :catch_788

    .line 378
    :cond_782
    :goto_782
    goto :goto_78d

    .line 371
    :cond_783
    :goto_783
    return-void

    .line 378
    :catch_784
    move-exception v0

    move-wide/from16 v2, v40

    goto :goto_789

    :catch_788
    move-exception v0

    :goto_789
    const/4 v13, 0x0

    invoke-static {v2, v3, v13}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    .line 379
    :goto_78d
    return-void
.end method

.method public static layout(Landroid/view/ViewGroup;)V
    .registers 2

    .line 206
    sget-boolean v0, Lcom/android/systemui/k4/K4Trace;->enabled:Z

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/systemui/k4/K4Trace;->inspect(Landroid/view/ViewGroup;Z)V

    .line 207
    :cond_8
    return-void
.end method

.method public static measure(Landroid/view/View;I)V
    .registers 13

    .line 383
    sget-boolean v0, Lcom/android/systemui/k4/K4Trace;->enabled:Z

    if-nez v0, :cond_5

    return-void

    .line 384
    :cond_5
    sget-wide v1, Lcom/android/systemui/k4/K4Trace;->session:J

    .line 386
    const/4 v8, 0x0

    :try_start_8
    invoke-static {}, Lcom/android/systemui/k4/K4Trace;->recording()Z

    move-result v0

    if-nez v0, :cond_f

    return-void

    .line 387
    :cond_f
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    if-eq v0, v3, :cond_1d

    invoke-static {v1, v2, v8}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    return-void

    .line 388
    :cond_1d
    invoke-static {v1, v2}, Lcom/android/systemui/k4/K4Trace;->cache(J)Lcom/android/systemui/k4/K4Trace;

    move-result-object v0

    .line 389
    if-nez v0, :cond_24

    return-void

    .line 390
    :cond_24
    instance-of v3, p0, Lcom/android/systemui/statusbar/StatusIconDisplayable;

    if-eqz v3, :cond_37

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Lcom/android/systemui/statusbar/phone/StatusIconContainer;

    if-eqz v3, :cond_37

    .line 391
    iget-object v3, v0, Lcom/android/systemui/k4/K4Trace;->members:Ljava/util/WeakHashMap;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, p0, v4}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 392
    :cond_37
    int-to-long v3, p1

    const/16 v5, 0x20

    shl-long/2addr v3, v5

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    int-to-long v5, v5

    const-wide v9, 0xffffffffL

    and-long/2addr v5, v9

    or-long/2addr v3, v5

    .line 393
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    .line 394
    iget-object v6, v0, Lcom/android/systemui/k4/K4Trace;->measures:Ljava/util/WeakHashMap;

    invoke-virtual {v6, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/k4/K4Trace$Measurement;

    .line 395
    if-eqz v6, :cond_6b

    iget-wide v9, v6, Lcom/android/systemui/k4/K4Trace$Measurement;->pair:J

    cmp-long v7, v9, v3

    if-nez v7, :cond_6b

    invoke-virtual {v6}, Lcom/android/systemui/k4/K4Trace$Measurement;->get()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v5, :cond_6b

    iget-boolean v6, v6, Lcom/android/systemui/k4/K4Trace$Measurement;->detached:Z

    if-nez v5, :cond_67

    const/4 v7, 0x1

    goto :goto_68

    :cond_67
    move v7, v8

    :goto_68
    if-ne v6, v7, :cond_6b

    return-void

    .line 396
    :cond_6b
    iget-object v0, v0, Lcom/android/systemui/k4/K4Trace;->measures:Ljava/util/WeakHashMap;

    new-instance v6, Lcom/android/systemui/k4/K4Trace$Measurement;

    invoke-direct {v6, v5, v3, v4}, Lcom/android/systemui/k4/K4Trace$Measurement;-><init>(Landroid/view/ViewParent;J)V

    invoke-virtual {v0, p0, v6}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 397
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 398
    invoke-static {v5}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    .line 399
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "kind=measure id="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " parent="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " spec="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " measured="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 397
    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lcom/android/systemui/k4/K4Trace;->emit(JJLjava/lang/String;ZZ)Z
    :try_end_bb
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_bb} :catch_bc
    .catch Ljava/lang/LinkageError; {:try_start_8 .. :try_end_bb} :catch_bc

    .line 400
    goto :goto_c0

    :catch_bc
    move-exception v0

    invoke-static {v1, v2, v8}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    .line 401
    :goto_c0
    return-void
.end method

.method private static declared-synchronized missed(JZ)V
    .registers 6

    const-class v0, Lcom/android/systemui/k4/K4Trace;

    monitor-enter v0

    .line 163
    :try_start_3
    sget-wide v1, Lcom/android/systemui/k4/K4Trace;->session:J

    cmp-long p0, p0, v1

    if-nez p0, :cond_1d

    sget-boolean p0, Lcom/android/systemui/k4/K4Trace;->enabled:Z

    if-nez p0, :cond_e

    goto :goto_1d

    .line 164
    :cond_e
    if-eqz p2, :cond_16

    sget-object p0, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {p0}, Lcom/android/systemui/k4/History;->sampled()V

    goto :goto_1b

    .line 165
    :cond_16
    sget-object p0, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {p0}, Lcom/android/systemui/k4/History;->gap()V
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_1f

    .line 166
    :goto_1b
    monitor-exit v0

    return-void

    .line 163
    :cond_1d
    :goto_1d
    monitor-exit v0

    return-void

    .line 162
    :catchall_1f
    move-exception p0

    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    throw p0
.end method

.method private static recording()Z
    .registers 1

    .line 169
    sget-boolean v0, Lcom/android/systemui/k4/K4Trace;->enabled:Z

    if-eqz v0, :cond_c

    invoke-static {}, Lcom/android/systemui/k4/K4Events;->awake()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private request()V
    .registers 4

    .line 55
    const-class v0, Lcom/android/systemui/k4/K4Trace;

    monitor-enter v0

    .line 56
    :try_start_3
    sget-object v1, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;

    if-ne v1, p0, :cond_21

    iget-boolean v1, p0, Lcom/android/systemui/k4/K4Trace;->pending:Z

    if-eqz v1, :cond_c

    goto :goto_21

    .line 57
    :cond_c
    sget-object v1, Lcom/android/systemui/k4/K4Trace;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/systemui/k4/K4Trace;->scan:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Trace;->pending:Z

    .line 58
    iget-boolean v1, p0, Lcom/android/systemui/k4/K4Trace;->pending:Z

    if-nez v1, :cond_1f

    sget-object v1, Lcom/android/systemui/k4/K4Trace;->history:Lcom/android/systemui/k4/History;

    invoke-virtual {v1}, Lcom/android/systemui/k4/History;->gap()V

    .line 59
    :cond_1f
    monitor-exit v0

    .line 60
    return-void

    .line 56
    :cond_21
    :goto_21
    monitor-exit v0

    return-void

    .line 59
    :catchall_23
    move-exception v1

    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_23

    throw v1
.end method

.method private scanRows()V
    .registers 8

    .line 94
    sget-wide v0, Lcom/android/systemui/k4/K4Trace;->session:J

    .line 96
    const/4 v2, 0x0

    :try_start_3
    const-class v3, Lcom/android/systemui/k4/K4Trace;

    monitor-enter v3
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_6} :catch_51
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_6} :catch_51

    .line 97
    :try_start_6
    sget-object v4, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;

    if-eq v4, p0, :cond_c

    monitor-exit v3

    return-void

    .line 98
    :cond_c
    iput-boolean v2, p0, Lcom/android/systemui/k4/K4Trace;->pending:Z

    .line 99
    monitor-exit v3
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_4e

    .line 100
    :try_start_f
    invoke-static {}, Lcom/android/systemui/k4/K4Trace;->recording()Z

    move-result v3

    if-nez v3, :cond_16

    return-void

    .line 101
    :cond_16
    nop

    .line 102
    new-instance v3, Ljava/util/ArrayList;

    sget-object v4, Lcom/android/systemui/k4/K4Trace;->rows:Ljava/util/WeakHashMap;

    invoke-virtual {v4}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v2

    :goto_27
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_48

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    .line 103
    invoke-static {v0, v1}, Lcom/android/systemui/k4/K4Trace;->cache(J)Lcom/android/systemui/k4/K4Trace;

    move-result-object v6

    if-eq p0, v6, :cond_3a

    return-void

    .line 104
    :cond_3a
    if-eqz v5, :cond_47

    invoke-virtual {v5}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v6

    if-eqz v6, :cond_47

    .line 105
    invoke-static {v5, v2}, Lcom/android/systemui/k4/K4Trace;->inspect(Landroid/view/ViewGroup;Z)V

    .line 106
    add-int/lit8 v4, v4, 0x1

    .line 108
    :cond_47
    goto :goto_27

    .line 109
    :cond_48
    if-nez v4, :cond_4d

    invoke-static {v0, v1, v2}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V
    :try_end_4d
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_4d} :catch_51
    .catch Ljava/lang/LinkageError; {:try_start_f .. :try_end_4d} :catch_51

    .line 110
    :cond_4d
    goto :goto_55

    .line 99
    :catchall_4e
    move-exception v4

    :try_start_4f
    monitor-exit v3
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_4e

    :try_start_50
    throw v4
    :try_end_51
    .catch Ljava/lang/RuntimeException; {:try_start_50 .. :try_end_51} :catch_51
    .catch Ljava/lang/LinkageError; {:try_start_50 .. :try_end_51} :catch_51

    .line 110
    :catch_51
    move-exception v3

    invoke-static {v0, v1, v2}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    .line 111
    :goto_55
    return-void
.end method

.method static declared-synchronized screen(Z)V
    .registers 3

    const-class v0, Lcom/android/systemui/k4/K4Trace;

    monitor-enter v0

    .line 174
    :try_start_3
    sget-object v1, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_26

    if-nez v1, :cond_9

    monitor-exit v0

    return-void

    .line 175
    :cond_9
    if-eqz p0, :cond_11

    :try_start_b
    sget-object p0, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Trace;->request()V

    goto :goto_24

    .line 177
    :cond_11
    sget-object p0, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Trace;->cancel()V

    .line 178
    sget-object p0, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;

    iget-object p0, p0, Lcom/android/systemui/k4/K4Trace;->suspects:Ljava/util/WeakHashMap;

    invoke-virtual {p0}, Ljava/util/WeakHashMap;->clear()V

    .line 179
    sget-object p0, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;

    iget-object p0, p0, Lcom/android/systemui/k4/K4Trace;->since:Ljava/util/WeakHashMap;

    invoke-virtual {p0}, Ljava/util/WeakHashMap;->clear()V
    :try_end_24
    .catchall {:try_start_b .. :try_end_24} :catchall_26

    .line 181
    :goto_24
    monitor-exit v0

    return-void

    .line 173
    :catchall_26
    move-exception p0

    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0
.end method

.method private static shownInBar(Landroid/view/View;Landroid/view/View;)Z
    .registers 4

    .line 232
    nop

    :goto_1
    invoke-static {p0}, Lcom/android/systemui/k4/K4Trace;->visible(Landroid/view/View;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    .line 233
    if-ne p0, p1, :cond_c

    const/4 p0, 0x1

    return p0

    .line 234
    :cond_c
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 235
    instance-of v0, p0, Landroid/view/View;

    if-nez v0, :cond_15

    return v1

    .line 236
    :cond_15
    check-cast p0, Landroid/view/View;

    .line 237
    goto :goto_1

    .line 238
    :cond_18
    return v1
.end method

.method public static state(Landroid/view/View;I)V
    .registers 3

    .line 404
    sget-boolean v0, Lcom/android/systemui/k4/K4Trace;->enabled:Z

    if-eqz v0, :cond_9

    const/4 v0, 0x4

    int-to-float p1, p1

    invoke-static {p0, v0, p1}, Lcom/android/systemui/k4/K4Trace;->write(Landroid/view/View;IF)V

    :cond_9
    return-void
.end method

.method private static visible(Landroid/view/View;)Z
    .registers 3

    .line 210
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_24

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_24

    .line 211
    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_24

    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result p0

    cmpl-float p0, p0, v1

    if-eqz p0, :cond_24

    const/4 p0, 0x1

    goto :goto_25

    :cond_24
    const/4 p0, 0x0

    .line 210
    :goto_25
    return p0
.end method

.method public static write(Landroid/view/View;IF)V
    .registers 16

    .line 406
    sget-boolean v0, Lcom/android/systemui/k4/K4Trace;->enabled:Z

    if-nez v0, :cond_5

    return-void

    .line 407
    :cond_5
    sget-wide v1, Lcom/android/systemui/k4/K4Trace;->session:J

    .line 409
    const/4 v8, 0x0

    :try_start_8
    invoke-static {}, Lcom/android/systemui/k4/K4Trace;->recording()Z

    move-result v0

    if-nez v0, :cond_f

    return-void

    .line 410
    :cond_f
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    if-eq v0, v3, :cond_1d

    invoke-static {v1, v2, v8}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    return-void

    .line 411
    :cond_1d
    invoke-static {v1, v2}, Lcom/android/systemui/k4/K4Trace;->cache(J)Lcom/android/systemui/k4/K4Trace;

    move-result-object v0

    .line 412
    if-nez v0, :cond_24

    return-void

    .line 413
    :cond_24
    instance-of v3, p0, Lcom/android/systemui/statusbar/StatusIconDisplayable;

    if-eqz v3, :cond_43

    .line 414
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Lcom/android/systemui/statusbar/phone/StatusIconContainer;

    if-nez v3, :cond_3c

    .line 416
    iget-object p1, v0, Lcom/android/systemui/k4/K4Trace;->members:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3b

    invoke-static {v1, v2, v8}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    .line 417
    :cond_3b
    return-void

    .line 419
    :cond_3c
    iget-object v3, v0, Lcom/android/systemui/k4/K4Trace;->members:Ljava/util/WeakHashMap;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, p0, v4}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 421
    :cond_43
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 422
    iget-wide v5, v0, Lcom/android/systemui/k4/K4Trace;->bucket:J

    const-wide/16 v9, 0x3e8

    div-long v11, v3, v9

    cmp-long v5, v5, v11

    if-eqz v5, :cond_57

    div-long v5, v3, v9

    iput-wide v5, v0, Lcom/android/systemui/k4/K4Trace;->bucket:J

    iput v8, v0, Lcom/android/systemui/k4/K4Trace;->writes:I

    .line 423
    :cond_57
    invoke-direct {v0}, Lcom/android/systemui/k4/K4Trace;->request()V

    .line 424
    iget v5, v0, Lcom/android/systemui/k4/K4Trace;->writes:I

    const/4 v6, 0x1

    add-int/2addr v5, v6

    iput v5, v0, Lcom/android/systemui/k4/K4Trace;->writes:I

    const/16 v0, 0x10

    if-le v5, v0, :cond_68

    invoke-static {v1, v2, v6}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    return-void

    .line 425
    :cond_68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 426
    nop

    .line 427
    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v5

    array-length v6, v5

    move v7, v8

    move v9, v7

    :goto_7a
    if-ge v7, v6, :cond_d0

    aget-object v10, v5, v7

    .line 428
    invoke-virtual {v10}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v11

    .line 429
    const-class v12, Lcom/android/systemui/k4/K4Trace;

    invoke-virtual {v12}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_8f

    goto :goto_cd

    .line 430
    :cond_8f
    const-string v12, "com.android.systemui."

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_a0

    const-string v12, "android."

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_a0

    goto :goto_cd

    .line 431
    :cond_a0
    add-int/lit8 v12, v9, 0x1

    if-lez v9, :cond_a9

    const/16 v9, 0x2c

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 432
    :cond_a9
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v11, 0x2e

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v10}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v11, 0x40

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v10}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 433
    const/4 v9, 0x4

    if-lt v12, v9, :cond_cc

    goto :goto_d0

    :cond_cc
    move v9, v12

    .line 427
    :goto_cd
    add-int/lit8 v7, v7, 0x1

    goto :goto_7a

    .line 435
    :cond_d0
    :goto_d0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-nez v5, :cond_d9

    const-string v0, "unknown"

    goto :goto_e5

    :cond_d9
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "[^A-Za-z0-9_.$,@<>-]"

    const-string v6, "_"

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 436
    :goto_e5
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    .line 437
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v6

    .line 438
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v7

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v9

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v10

    .line 439
    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result p0

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "kind=write id="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v11, " parent="

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " field="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v5, " value="

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " vis="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " alpha="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " width="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " x="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " callers="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 436
    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lcom/android/systemui/k4/K4Trace;->emit(JJLjava/lang/String;ZZ)Z
    :try_end_169
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_169} :catch_16a
    .catch Ljava/lang/LinkageError; {:try_start_8 .. :try_end_169} :catch_16a

    .line 440
    goto :goto_16e

    :catch_16a
    move-exception v0

    invoke-static {v1, v2, v8}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    .line 441
    :goto_16e
    return-void
.end method


# virtual methods
.method synthetic lambda$confirmLater$0$com-android-systemui-k4-K4Trace(Ljava/lang/ref/WeakReference;)V
    .registers 7

    .line 69
    sget-wide v0, Lcom/android/systemui/k4/K4Trace;->session:J

    .line 71
    const/4 v2, 0x0

    :try_start_3
    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 72
    const-class v3, Lcom/android/systemui/k4/K4Trace;

    monitor-enter v3
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_c} :catch_33
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_c} :catch_33

    .line 73
    :try_start_c
    sget-object v4, Lcom/android/systemui/k4/K4Trace;->current:Lcom/android/systemui/k4/K4Trace;

    if-ne v4, p0, :cond_2e

    invoke-static {}, Lcom/android/systemui/k4/K4Trace;->recording()Z

    move-result v4

    if-nez v4, :cond_17

    goto :goto_2e

    .line 74
    :cond_17
    iget-object v4, p0, Lcom/android/systemui/k4/K4Trace;->confirmations:Ljava/util/WeakHashMap;

    invoke-virtual {v4, p1}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    monitor-exit v3
    :try_end_1d
    .catchall {:try_start_c .. :try_end_1d} :catchall_30

    .line 76
    if-eqz p1, :cond_2a

    :try_start_1f
    invoke-virtual {p1}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v3

    if-eqz v3, :cond_2a

    const/4 v3, 0x1

    invoke-static {p1, v3}, Lcom/android/systemui/k4/K4Trace;->inspect(Landroid/view/ViewGroup;Z)V

    goto :goto_2d

    .line 77
    :cond_2a
    invoke-static {v0, v1, v2}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V
    :try_end_2d
    .catch Ljava/lang/RuntimeException; {:try_start_1f .. :try_end_2d} :catch_33
    .catch Ljava/lang/LinkageError; {:try_start_1f .. :try_end_2d} :catch_33

    .line 78
    :goto_2d
    goto :goto_37

    .line 73
    :cond_2e
    :goto_2e
    :try_start_2e
    monitor-exit v3

    return-void

    .line 75
    :catchall_30
    move-exception p1

    monitor-exit v3
    :try_end_32
    .catchall {:try_start_2e .. :try_end_32} :catchall_30

    :try_start_32
    throw p1
    :try_end_33
    .catch Ljava/lang/RuntimeException; {:try_start_32 .. :try_end_33} :catch_33
    .catch Ljava/lang/LinkageError; {:try_start_32 .. :try_end_33} :catch_33

    .line 78
    :catch_33
    move-exception p1

    invoke-static {v0, v1, v2}, Lcom/android/systemui/k4/K4Trace;->missed(JZ)V

    .line 79
    :goto_37
    return-void
.end method
