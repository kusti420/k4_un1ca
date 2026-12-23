.class final Lcom/android/systemui/k4/K4Watch$State;
.super Ljava/lang/Object;
.source "K4Watch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Watch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "State"
.end annotation


# instance fields
.field private final baseline:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final cameras:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field off:I


# direct methods
.method static bridge synthetic -$$Nest$fgetcameras(Lcom/android/systemui/k4/K4Watch$State;)Ljava/util/HashMap;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/k4/K4Watch$State;->cameras:Ljava/util/HashMap;

    return-object p0
.end method

.method constructor <init>()V
    .registers 2

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Watch$State;->baseline:Ljava/util/HashMap;

    .line 73
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Watch$State;->cameras:Ljava/util/HashMap;

    return-void
.end method

.method static abyss(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 101
    const-string v0, "off"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "idle"

    return-object p0

    .line 102
    :cond_b
    const-string v0, "entering"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "active"

    if-nez v0, :cond_27

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    .line 103
    const-string v0, "leaving"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_24

    goto :goto_27

    .line 104
    :cond_24
    const-string p0, "unknown"

    return-object p0

    .line 103
    :cond_27
    :goto_27
    return-object v1
.end method

.method static hotspot(I)Ljava/lang/String;
    .registers 2

    .line 107
    const/16 v0, 0xd

    if-ne p0, v0, :cond_7

    const-string p0, "active"

    goto :goto_10

    :cond_7
    const/16 v0, 0xb

    if-ne p0, v0, :cond_e

    const-string p0, "idle"

    goto :goto_10

    :cond_e
    const-string p0, "unknown"

    :goto_10
    return-object p0
.end method

.method static synthetic lambda$camera$0(Ljava/lang/Integer;)Ljava/util/HashSet;
    .registers 1

    .line 89
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method static pinned(ILjava/lang/String;J)Ljava/lang/String;
    .registers 7

    .line 110
    if-eqz p1, :cond_49

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_49

    .line 111
    :cond_9
    invoke-static {}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$sfgetAPK()[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, p0

    .line 112
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/system/priv-app/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".apk"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v0, "bad"

    if-nez p1, :cond_3b

    .line 113
    return-object v0

    .line 114
    :cond_3b
    const/4 p1, 0x1

    if-ne p0, p1, :cond_46

    const-wide/32 p0, 0x77340d60

    cmp-long p0, p2, p0

    if-eqz p0, :cond_46

    goto :goto_48

    :cond_46
    const-string v0, "good"

    :goto_48
    return-object v0

    .line 110
    :cond_49
    :goto_49
    const-string p0, "unknown"

    return-object p0
.end method


# virtual methods
.method camera(ILjava/lang/String;Z)Ljava/lang/String;
    .registers 7

    .line 85
    const-string v0, "unknown"

    if-ltz p1, :cond_60

    if-eqz p2, :cond_60

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_60

    .line 89
    :cond_d
    const-string v1, "active"

    if-eqz p3, :cond_26

    iget-object p3, p0, Lcom/android/systemui/k4/K4Watch$State;->cameras:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v0, Lcom/android/systemui/k4/K4Watch$State$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/systemui/k4/K4Watch$State$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p3, p1, v0}, Ljava/util/HashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/HashSet;

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_4a

    .line 91
    :cond_26
    iget-object p3, p0, Lcom/android/systemui/k4/K4Watch$State;->cameras:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/HashSet;

    .line 92
    if-eqz p3, :cond_55

    invoke-virtual {p3, p2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3b

    goto :goto_55

    .line 94
    :cond_3b
    invoke-virtual {p3}, Ljava/util/HashSet;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_4a

    iget-object p2, p0, Lcom/android/systemui/k4/K4Watch$State;->cameras:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    :cond_4a
    :goto_4a
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$State;->cameras:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_54

    const-string v1, "observed_end"

    :cond_54
    return-object v1

    .line 93
    :cond_55
    :goto_55
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$State;->cameras:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5e

    goto :goto_5f

    :cond_5e
    move-object v0, v1

    :goto_5f
    return-object v0

    .line 86
    :cond_60
    :goto_60
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$State;->cameras:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 87
    return-object v0
.end method

.method count()V
    .registers 3

    .line 76
    iget v0, p0, Lcom/android/systemui/k4/K4Watch$State;->off:I

    const v1, 0x7fffffff

    if-ge v0, v1, :cond_d

    iget v0, p0, Lcom/android/systemui/k4/K4Watch$State;->off:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/systemui/k4/K4Watch$State;->off:I

    .line 77
    :cond_d
    return-void
.end method

.method relative(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 79
    if-eqz p2, :cond_20

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_20

    .line 80
    :cond_9
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$State;->baseline:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 81
    if-eqz p1, :cond_1d

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1a

    goto :goto_1d

    :cond_1a
    const-string p1, "changed"

    goto :goto_1f

    :cond_1d
    :goto_1d
    const-string p1, "same"

    :goto_1f
    return-object p1

    .line 79
    :cond_20
    :goto_20
    const-string p1, "unknown"

    return-object p1
.end method
