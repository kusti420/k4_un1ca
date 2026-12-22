.class final Lcom/android/systemui/recents/slim/SlimThumbs;
.super Ljava/lang/Object;
.source "SlimThumbs.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/recents/slim/SlimThumbs$Entry;
    }
.end annotation


# static fields
.field private static final MAX_ENTRIES:I = 0x14

.field private static final RESOLUTION_ANY:I = 0x3

.field private static final RESOLUTION_LOW:I = 0x2

.field private static final TAG:Ljava/lang/String; = "SlimRecents"

.field private static final sCache:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/systemui/recents/slim/SlimThumbs$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private static sCaptureTime:Ljava/lang/reflect/Method;

.field private static sFromSnapshot:Ljava/lang/reflect/Method;

.field private static sGetSnapshot:Ljava/lang/reflect/Method;

.field private static sLooked:Z

.field private static sManager:Ljava/lang/Object;

.field private static volatile sScaleLogged:Z

.field private static sSnapshotId:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 61
    new-instance v0, Lcom/android/systemui/recents/slim/SlimThumbs$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x10

    invoke-direct {v0, v3, v1, v2}, Lcom/android/systemui/recents/slim/SlimThumbs$1;-><init>(IFZ)V

    sput-object v0, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static cached(I)Landroid/graphics/Bitmap;
    .registers 3

    .line 96
    sget-object v0, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 97
    :try_start_3
    sget-object v1, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;

    .line 98
    if-eqz p0, :cond_14

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;->bitmap:Landroid/graphics/Bitmap;

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    monitor-exit v0

    return-object p0

    .line 99
    :catchall_17
    move-exception p0

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw p0
.end method

.method static load(ILjava/lang/String;Lcom/android/systemui/recents/slim/SlimThumbs$Entry;)Landroid/graphics/Bitmap;
    .registers 6

    .line 137
    monitor-enter p2

    .line 138
    :try_start_1
    sget-object v0, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    monitor-enter v0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_1e

    .line 139
    :try_start_4
    sget-object v1, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eq v1, p2, :cond_14

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_1b

    :try_start_11
    monitor-exit p2
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_1e

    const/4 p0, 0x0

    return-object p0

    .line 140
    :cond_14
    :try_start_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_1b

    .line 141
    :try_start_15
    invoke-static {p0, p1, p2}, Lcom/android/systemui/recents/slim/SlimThumbs;->loadCurrent(ILjava/lang/String;Lcom/android/systemui/recents/slim/SlimThumbs$Entry;)Landroid/graphics/Bitmap;

    move-result-object p0

    monitor-exit p2
    :try_end_1a
    .catchall {:try_start_15 .. :try_end_1a} :catchall_1e

    return-object p0

    .line 140
    :catchall_1b
    move-exception p0

    :try_start_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    :try_start_1d
    throw p0

    .line 142
    :catchall_1e
    move-exception p0

    monitor-exit p2
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_1e

    throw p0
.end method

.method private static loadCurrent(ILjava/lang/String;Lcom/android/systemui/recents/slim/SlimThumbs$Entry;)Landroid/graphics/Bitmap;
    .registers 16

    .line 155
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimThumbs;->lookUp()V

    .line 156
    const-string v0, ""

    .line 157
    sget-object v1, Lcom/android/systemui/recents/slim/SlimThumbs;->sGetSnapshot:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-eqz v1, :cond_10e

    .line 158
    const/4 v1, 0x3

    const/4 v3, 0x2

    filled-new-array {v3, v1}, [I

    move-result-object v1

    const/4 v4, 0x0

    move v5, v4

    :goto_12
    if-ge v5, v3, :cond_10e

    aget v6, v1, v5

    .line 160
    :try_start_16
    sget-object v7, Lcom/android/systemui/recents/slim/SlimThumbs;->sGetSnapshot:Ljava/lang/reflect/Method;

    sget-object v8, Lcom/android/systemui/recents/slim/SlimThumbs;->sManager:Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v9, v10}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 161
    if-nez v7, :cond_54

    .line 162
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_35

    const-string v7, ""

    goto :goto_37

    :cond_35
    const-string v7, "; "

    :goto_37
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "no snapshot at resolution "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 163
    goto/16 :goto_10a

    .line 165
    :cond_54
    sget-object v8, Lcom/android/systemui/recents/slim/SlimThumbs;->sSnapshotId:Ljava/lang/reflect/Method;

    new-array v9, v4, [Ljava/lang/Object;

    invoke-virtual {v8, v7, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    sget-object v10, Lcom/android/systemui/recents/slim/SlimThumbs;->sCaptureTime:Ljava/lang/reflect/Method;

    new-array v11, v4, [Ljava/lang/Object;

    invoke-virtual {v10, v7, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    invoke-static {v8, v9, v10, v11}, Lcom/android/systemui/recents/slim/SlimLogic;->snapshotKey(JJ)J

    move-result-wide v8

    .line 166
    sget-object v10, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    monitor-enter v10
    :try_end_77
    .catchall {:try_start_16 .. :try_end_77} :catchall_df

    .line 167
    :try_start_77
    sget-object v11, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-eq v11, p2, :cond_85

    monitor-exit v10

    return-object v2

    .line 168
    :cond_85
    iget-object v11, p2, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v11, :cond_93

    iget-wide v11, p2, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;->key:J

    cmp-long v11, v11, v8

    if-nez v11, :cond_93

    iget-object v6, p2, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;->bitmap:Landroid/graphics/Bitmap;

    monitor-exit v10

    return-object v6

    .line 169
    :cond_93
    monitor-exit v10
    :try_end_94
    .catchall {:try_start_77 .. :try_end_94} :catchall_dc

    .line 170
    :try_start_94
    sget-object v10, Lcom/android/systemui/recents/slim/SlimThumbs;->sFromSnapshot:Ljava/lang/reflect/Method;

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v10, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lcom/android/systemui/recents/slim/SlimThumbs;->usable(Ljava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 171
    if-nez v7, :cond_d1

    .line 172
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_ad

    const-string v7, ""

    goto :goto_af

    :cond_ad
    const-string v7, "; "

    :goto_af
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "snapshot at resolution "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " could not be wrapped"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 173
    goto :goto_10a

    .line 175
    :cond_d1
    iget v6, p2, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;->width:I

    invoke-static {v7, v6}, Lcom/android/systemui/recents/slim/SlimThumbs;->scaled(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-static {p0, p2, v8, v9, v6}, Lcom/android/systemui/recents/slim/SlimThumbs;->publish(ILcom/android/systemui/recents/slim/SlimThumbs$Entry;JLandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_db
    .catchall {:try_start_94 .. :try_end_db} :catchall_df

    return-object p0

    .line 169
    :catchall_dc
    move-exception v6

    :try_start_dd
    monitor-exit v10
    :try_end_de
    .catchall {:try_start_dd .. :try_end_de} :catchall_dc

    :try_start_de
    throw v6
    :try_end_df
    .catchall {:try_start_de .. :try_end_df} :catchall_df

    .line 176
    :catchall_df
    move-exception v6

    .line 177
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_e9

    const-string v7, ""

    goto :goto_eb

    :cond_e9
    const-string v7, "; "

    :goto_eb
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, "TaskSnapshotManager: "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 158
    :goto_10a
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_12

    .line 182
    :cond_10e
    :try_start_10e
    invoke-static {p0}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getTaskThumbnail(I)Lcom/android/systemui/shared/recents/model/ThumbnailData;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimThumbs;->usable(Ljava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 183
    if-eqz v1, :cond_125

    .line 184
    iget v3, p2, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;->width:I

    invoke-static {v1, v3}, Lcom/android/systemui/recents/slim/SlimThumbs;->scaled(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v1

    const-wide/high16 v3, -0x8000000000000000L

    invoke-static {p0, p2, v3, v4, v1}, Lcom/android/systemui/recents/slim/SlimThumbs;->publish(ILcom/android/systemui/recents/slim/SlimThumbs$Entry;JLandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 186
    :cond_125
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "; none at full resolution"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_138
    .catchall {:try_start_10e .. :try_end_138} :catchall_139

    .line 189
    goto :goto_155

    .line 187
    :catchall_139
    move-exception v1

    .line 188
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "; getTaskThumbnail: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 190
    :goto_155
    const-string v1, "SlimRecents"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "no preview for task "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "): "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    const-wide/16 v0, 0x0

    invoke-static {p0, p2, v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimThumbs;->publish(ILcom/android/systemui/recents/slim/SlimThumbs$Entry;JLandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private static declared-synchronized lookUp()V
    .registers 8

    const-class v0, Lcom/android/systemui/recents/slim/SlimThumbs;

    monitor-enter v0

    .line 78
    :try_start_3
    sget-boolean v1, Lcom/android/systemui/recents/slim/SlimThumbs;->sLooked:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_69

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 79
    :cond_9
    const/4 v1, 0x1

    :try_start_a
    sput-boolean v1, Lcom/android/systemui/recents/slim/SlimThumbs;->sLooked:Z
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_69

    .line 81
    const/4 v1, 0x0

    :try_start_d
    const-string v2, "android.window.TaskSnapshotManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 82
    const-string v3, "android.window.TaskSnapshot"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 83
    const-string v4, "getInstance"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {v4, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    sput-object v4, Lcom/android/systemui/recents/slim/SlimThumbs;->sManager:Ljava/lang/Object;

    .line 84
    const-string v4, "getTaskSnapshot"

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v7}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v2, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lcom/android/systemui/recents/slim/SlimThumbs;->sGetSnapshot:Ljava/lang/reflect/Method;

    .line 85
    const-class v2, Lcom/android/systemui/shared/recents/model/ThumbnailData;

    const-string v4, "fromSnapshot"

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v2, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lcom/android/systemui/recents/slim/SlimThumbs;->sFromSnapshot:Ljava/lang/reflect/Method;

    .line 86
    const-string v2, "getId"

    new-array v4, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lcom/android/systemui/recents/slim/SlimThumbs;->sSnapshotId:Ljava/lang/reflect/Method;

    .line 87
    const-string v2, "getCaptureTime"

    new-array v4, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lcom/android/systemui/recents/slim/SlimThumbs;->sCaptureTime:Ljava/lang/reflect/Method;
    :try_end_5c
    .catchall {:try_start_d .. :try_end_5c} :catchall_5d

    .line 91
    goto :goto_67

    .line 88
    :catchall_5d
    move-exception v2

    .line 89
    :try_start_5e
    const-string v3, "SlimRecents"

    const-string v4, "TaskSnapshotManager unavailable, previews at full resolution"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 90
    sput-object v1, Lcom/android/systemui/recents/slim/SlimThumbs;->sGetSnapshot:Ljava/lang/reflect/Method;
    :try_end_67
    .catchall {:try_start_5e .. :try_end_67} :catchall_69

    .line 92
    :goto_67
    monitor-exit v0

    return-void

    .line 77
    :catchall_69
    move-exception v1

    :try_start_6a
    monitor-exit v0
    :try_end_6b
    .catchall {:try_start_6a .. :try_end_6b} :catchall_69

    throw v1
.end method

.method private static publish(ILcom/android/systemui/recents/slim/SlimThumbs$Entry;JLandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 7

    .line 146
    sget-object v0, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 147
    :try_start_3
    sget-object v1, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eq p0, p1, :cond_12

    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 148
    :cond_12
    iput-wide p2, p1, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;->key:J

    .line 149
    iput-object p4, p1, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;->bitmap:Landroid/graphics/Bitmap;

    .line 150
    monitor-exit v0

    return-object p4

    .line 151
    :catchall_18
    move-exception p0

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_18

    throw p0
.end method

.method static remove(I)V
    .registers 3

    .line 103
    sget-object v0, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 104
    :try_start_3
    sget-object v1, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;

    .line 105
    if-eqz p0, :cond_14

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;->bitmap:Landroid/graphics/Bitmap;

    .line 106
    :cond_14
    monitor-exit v0

    .line 107
    return-void

    .line 106
    :catchall_16
    move-exception p0

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p0
.end method

.method static request(II)Lcom/android/systemui/recents/slim/SlimThumbs$Entry;
    .registers 5

    .line 51
    sget-object v0, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 52
    :try_start_3
    sget-object v1, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;

    .line 53
    if-eqz v1, :cond_17

    iget v2, v1, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;->width:I

    if-ne v2, p1, :cond_17

    monitor-exit v0

    return-object v1

    .line 54
    :cond_17
    if-eqz v1, :cond_1c

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;->bitmap:Landroid/graphics/Bitmap;

    .line 55
    :cond_1c
    new-instance v1, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;

    invoke-direct {v1, p1}, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;-><init>(I)V

    .line 56
    sget-object p1, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    monitor-exit v0

    return-object v1

    .line 58
    :catchall_2c
    move-exception p0

    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_2c

    throw p0
.end method

.method static retain([I)V
    .registers 5

    .line 111
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 112
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_15

    aget v3, p0, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 113
    :cond_15
    sget-object p0, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    monitor-enter p0

    .line 114
    :try_start_18
    sget-object v1, Lcom/android/systemui/recents/slim/SlimThumbs;->sCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_22
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_45

    .line 115
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 116
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_44

    .line 117
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;

    const/4 v3, 0x0

    iput-object v3, v2, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;->bitmap:Landroid/graphics/Bitmap;

    .line 118
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 120
    :cond_44
    goto :goto_22

    .line 121
    :cond_45
    monitor-exit p0

    .line 122
    return-void

    .line 121
    :catchall_47
    move-exception v0

    monitor-exit p0
    :try_end_49
    .catchall {:try_start_18 .. :try_end_49} :catchall_47

    throw v0
.end method

.method private static scaled(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .registers 12

    .line 200
    const-string v0, "x"

    const-string v1, "SlimRecents"

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-static {v2, p1}, Lcom/android/systemui/recents/slim/SlimLogic;->thumbScaledWidth(II)I

    move-result p1

    .line 201
    if-gtz p1, :cond_f

    return-object p0

    .line 202
    :cond_f
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-static {v2, v3, p1}, Lcom/android/systemui/recents/slim/SlimLogic;->thumbScaledHeight(III)I

    move-result v2

    .line 205
    add-int/lit8 v3, p1, 0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 207
    const/4 v4, 0x1

    :try_start_22
    new-instance v5, Landroid/graphics/Picture;

    invoke-direct {v5}, Landroid/graphics/Picture;-><init>()V

    .line 208
    invoke-virtual {v5, p1, v3}, Landroid/graphics/Picture;->beginRecording(II)Landroid/graphics/Canvas;

    move-result-object v6

    .line 209
    new-instance v7, Landroid/graphics/Rect;

    const/4 v8, 0x0

    invoke-direct {v7, v8, v8, p1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v2, Landroid/graphics/Paint;

    const/4 v8, 0x2

    invoke-direct {v2, v8}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v8, 0x0

    invoke-virtual {v6, p0, v8, v7, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 210
    invoke-virtual {v5}, Landroid/graphics/Picture;->endRecording()V

    .line 211
    sget-object v2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, p1, v3, v2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Picture;IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 212
    sget-boolean v5, Lcom/android/systemui/recents/slim/SlimThumbs;->sScaleLogged:Z

    if-nez v5, :cond_8d

    .line 213
    sput-boolean v4, Lcom/android/systemui/recents/slim/SlimThumbs;->sScaleLogged:Z

    .line 214
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    .line 215
    if-eqz v2, :cond_57

    const-string v7, ""

    goto :goto_59

    :cond_57
    const-string v7, " FAILED (null), previews kept at snapshot size"

    :goto_59
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "previews scaled on the GPU: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " -> "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 214
    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8d
    .catchall {:try_start_22 .. :try_end_8d} :catchall_91

    .line 217
    :cond_8d
    if-eqz v2, :cond_90

    move-object p0, v2

    :cond_90
    return-object p0

    .line 218
    :catchall_91
    move-exception p1

    .line 219
    sget-boolean v0, Lcom/android/systemui/recents/slim/SlimThumbs;->sScaleLogged:Z

    if-nez v0, :cond_9d

    .line 220
    sput-boolean v4, Lcom/android/systemui/recents/slim/SlimThumbs;->sScaleLogged:Z

    .line 221
    const-string v0, "preview scaling failed, previews kept at snapshot size"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 223
    :cond_9d
    return-object p0
.end method

.method private static usable(Ljava/lang/Object;)Landroid/graphics/Bitmap;
    .registers 4

    .line 126
    instance-of v0, p0, Lcom/android/systemui/shared/recents/model/ThumbnailData;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    check-cast p0, Lcom/android/systemui/shared/recents/model/ThumbnailData;

    iget-object p0, p0, Lcom/android/systemui/shared/recents/model/ThumbnailData;->thumbnail:Landroid/graphics/Bitmap;

    goto :goto_b

    :cond_a
    move-object p0, v1

    .line 127
    :goto_b
    if-eqz p0, :cond_2a

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lez v0, :cond_2a

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-gtz v0, :cond_20

    goto :goto_2a

    .line 128
    :cond_20
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v0, v2, :cond_29

    move-object v1, p0

    :cond_29
    return-object v1

    .line 127
    :cond_2a
    :goto_2a
    return-object v1
.end method
