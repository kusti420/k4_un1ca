.class final Lcom/android/systemui/recents/slim/SlimLabelCache;
.super Ljava/lang/Object;
.source "SlimLabelCache.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        "P:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field static final CAPACITY:I = 0x2d


# instance fields
.field private density:I

.field private final entries:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "TV;>;"
        }
    .end annotation
.end field

.field private locales:Ljava/lang/String;

.field private night:I

.field private pack:Ljava/lang/String;

.field private parsedPack:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TP;"
        }
    .end annotation
.end field

.field private version:J


# direct methods
.method constructor <init>()V
    .registers 5

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    new-instance v0, Ljava/util/LinkedHashMap;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x2d

    invoke-direct {v0, v3, v1, v2}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->entries:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method declared-synchronized configure(Ljava/lang/String;Ljava/lang/String;II)J
    .registers 6

    monitor-enter p0

    .line 18
    if-nez p1, :cond_6

    :try_start_3
    const-string p1, ""

    goto :goto_a

    :cond_6
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 19
    :goto_a
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->pack:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->locales:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    iget v0, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->density:I

    if-ne v0, p3, :cond_22

    iget v0, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->night:I

    if-eq v0, p4, :cond_2e

    .line 20
    :cond_22
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->pack:Ljava/lang/String;

    .line 21
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->locales:Ljava/lang/String;

    .line 22
    iput p3, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->density:I

    .line 23
    iput p4, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->night:I

    .line 24
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimLabelCache;->forget(Ljava/lang/String;)V

    .line 26
    :cond_2e
    iget-wide p1, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->version:J
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_32

    monitor-exit p0

    return-wide p1

    .line 17
    :catchall_32
    move-exception p1

    :try_start_33
    monitor-exit p0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    throw p1
.end method

.method declared-synchronized forget(Ljava/lang/String;)V
    .registers 6

    monitor-enter p0

    .line 30
    :try_start_1
    iget-wide v0, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->version:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->version:J

    .line 31
    if-eqz p1, :cond_33

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->pack:Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_33

    .line 35
    :cond_13
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->entries:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1d
    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 36
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, p1}, Lcom/android/systemui/recents/slim/SlimLogic;->labelKeyIsPackage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_1d

    .line 32
    :cond_33
    :goto_33
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->entries:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->clear()V

    .line 33
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->parsedPack:Ljava/lang/Object;
    :try_end_3b
    .catchall {:try_start_1 .. :try_end_3b} :catchall_3d

    .line 39
    :cond_3b
    monitor-exit p0

    return-void

    .line 29
    :catchall_3d
    move-exception p1

    :try_start_3e
    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_3d

    throw p1
.end method

.method declared-synchronized get(JLjava/lang/String;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            ")TV;"
        }
    .end annotation

    monitor-enter p0

    .line 42
    :try_start_1
    iget-wide v0, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->version:J

    cmp-long p1, p1, v0

    if-nez p1, :cond_e

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->entries:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, p3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_11

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    monitor-exit p0

    return-object p1

    .line 42
    :catchall_11
    move-exception p1

    :try_start_12
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_11

    throw p1
.end method

.method declared-synchronized pack(J)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TP;"
        }
    .end annotation

    monitor-enter p0

    .line 56
    :try_start_1
    iget-wide v0, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->version:J

    cmp-long p1, p1, v0

    if-nez p1, :cond_a

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->parsedPack:Ljava/lang/Object;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_d

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    monitor-exit p0

    return-object p1

    .line 56
    :catchall_d
    move-exception p1

    :try_start_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw p1
.end method

.method declared-synchronized put(JLjava/lang/String;Ljava/lang/Object;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "TV;)V"
        }
    .end annotation

    monitor-enter p0

    .line 46
    :try_start_1
    iget-wide v0, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->version:J
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_2a

    cmp-long p1, p1, v0

    if-eqz p1, :cond_9

    monitor-exit p0

    return-void

    .line 47
    :cond_9
    :try_start_9
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->entries:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, p3, p4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->entries:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->size()I

    move-result p1

    const/16 p2, 0x2d

    if-le p1, p2, :cond_28

    .line 49
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->entries:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 50
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 51
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V
    :try_end_28
    .catchall {:try_start_9 .. :try_end_28} :catchall_2a

    .line 53
    :cond_28
    monitor-exit p0

    return-void

    .line 45
    :catchall_2a
    move-exception p1

    :try_start_2b
    monitor-exit p0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw p1
.end method

.method declared-synchronized savePack(JLjava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JTP;)V"
        }
    .end annotation

    monitor-enter p0

    .line 60
    :try_start_1
    iget-wide v0, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->version:J

    cmp-long p1, p1, v0

    if-nez p1, :cond_9

    iput-object p3, p0, Lcom/android/systemui/recents/slim/SlimLabelCache;->parsedPack:Ljava/lang/Object;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    .line 61
    :cond_9
    monitor-exit p0

    return-void

    .line 59
    :catchall_b
    move-exception p1

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw p1
.end method
