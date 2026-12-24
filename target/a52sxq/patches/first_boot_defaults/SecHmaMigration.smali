.class final Lcom/samsung/android/server/util/SecHmaMigration;
.super Ljava/lang/Object;
.source "SecHmaMigration.java"


# static fields
.field static final CHUNK:I = 0x5b

.field static final LIST_KEY:Ljava/lang/String; = "sec_ext_hma_list"

.field static final MAX_CHUNKS:I = 0x40

.field static final PREFIX:Ljava/lang/String; = "persist.sys.hma_list."

.field private static final STAMP:Ljava/lang/String; = "persist.sys.hma_list.stamp"

.field private static final TABLES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "SecFirstBootDefaults"

.field private static final UNDO:Ljava/lang/String; = "persist.sys.hma_list.undo"


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 29
    const-string v0, "secure"

    const-string v1, "global"

    const-string v2, "system"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/server/util/SecHmaMigration;->TABLES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkedSet(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 98
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    const-string v0, ""

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    .line 100
    return-void

    .line 99
    :cond_10
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method private static delete(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DELETE_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3}, Lcom/samsung/android/server/util/SecHmaMigration;->user(I)Landroid/os/Bundle;

    move-result-object p3

    const-string v0, "settings"

    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/content/ContentResolver;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 169
    return-void
.end method

.method private static deleteSelection(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    .registers 8

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DELETE_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Lcom/samsung/android/server/util/SecHmaMigration;->user(I)Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "settings"

    const-string v3, "sec_ext_hma_list"

    invoke-virtual {p0, v2, v0, v3, v1}, Landroid/content/ContentResolver;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 173
    const/4 v1, 0x0

    if-nez v0, :cond_23

    return v1

    .line 174
    :cond_23
    const-string v2, "result_rows_deleted"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 175
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_35

    return v2

    .line 177
    :cond_35
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-static {p0, p1, v3, p2}, Lcom/samsung/android/server/util/SecHmaMigration;->get(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_46

    move v1, v2

    :cond_46
    return v1
.end method

.method private static discardSnapshot()V
    .registers 4

    .line 145
    const-string v0, "persist.sys.hma_list.undo"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_11

    invoke-static {v0, v1}, Lcom/samsung/android/server/util/SecHmaMigration;->checkedSet(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    :cond_11
    const/4 v2, 0x0

    :goto_12
    const/16 v3, 0x40

    if-ge v2, v3, :cond_48

    .line 147
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_45

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/samsung/android/server/util/SecHmaMigration;->checkedSet(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    :cond_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 149
    :cond_48
    return-void
.end method

.method private static get(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .registers 6

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GET_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3}, Lcom/samsung/android/server/util/SecHmaMigration;->user(I)Landroid/os/Bundle;

    move-result-object p3

    const-string v0, "settings"

    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/content/ContentResolver;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    .line 161
    if-eqz p0, :cond_2e

    const-string p1, "value"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2e

    .line 164
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 162
    :cond_2e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Selection read unavailable"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static load()Ljava/lang/String;
    .registers 4

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 84
    const/4 v1, 0x0

    :goto_6
    const/16 v2, 0x40

    if-ge v1, v2, :cond_32

    .line 85
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "persist.sys.hma_list."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 86
    if-eqz v2, :cond_32

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2c

    goto :goto_32

    .line 87
    :cond_2c
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 89
    :cond_32
    :goto_32
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_3a

    const/4 v0, 0x0

    goto :goto_3e

    :cond_3a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3e
    return-object v0
.end method

.method static moveHmaList(Landroid/content/ContentResolver;[ILjava/lang/String;)Z
    .registers 15

    .line 185
    const-string v0, ", "

    const-string v1, "SecFirstBootDefaults"

    const-string v2, ""

    const/4 v3, 0x0

    :try_start_7
    const-string v4, "persist.sys.hma_list.edited"

    .line 186
    invoke-static {v4, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 187
    const-string v6, "1"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 188
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_17} :catch_10a

    const-string v8, "pending"

    const-string v9, "ready"

    if-nez v7, :cond_2d

    :try_start_1d
    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_24

    goto :goto_2d

    .line 194
    :cond_24
    if-nez v6, :cond_41

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_41

    .line 195
    return v3

    .line 189
    :cond_2d
    :goto_2d
    invoke-static {}, Lcom/samsung/android/server/util/SecHmaMigration;->discardSnapshot()V

    .line 190
    invoke-static {v4, v8}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    invoke-static {v4, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3e

    return v3

    .line 193
    :cond_3e
    invoke-static {}, Lcom/samsung/android/server/util/SecHmaMigration;->newStamp()V

    .line 197
    :cond_41
    const-string v5, "secure"

    const-string v7, "sec_ext_hma_list"

    invoke-static {p0, v5, v7, v3}, Lcom/samsung/android/server/util/SecHmaMigration;->get(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    .line 198
    if-nez v6, :cond_90

    .line 199
    const-string v6, "persist.sys.hma_list.undo"

    invoke-static {v6, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 200
    if-eqz v5, :cond_72

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_72

    .line 201
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_62

    invoke-static {}, Lcom/samsung/android/server/util/SecHmaMigration;->snapshot()V

    .line 202
    :cond_62
    invoke-static {v5, p2}, Lcom/samsung/android/server/util/SecHmaMigration;->withManager(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/samsung/android/server/util/SecHmaMigration;->store(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_7f

    .line 203
    const-string p0, "Selection copy incomplete, Settings value kept"

    invoke-static {v1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    return v3

    .line 206
    :cond_72
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_7f

    invoke-static {v6}, Lcom/samsung/android/server/util/SecHmaMigration;->recover(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_7f

    .line 207
    return v3

    .line 210
    :cond_7f
    invoke-static {v4, v9}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    invoke-static {v4, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v9, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8d

    return v3

    .line 212
    :cond_8d
    invoke-static {}, Lcom/samsung/android/server/util/SecHmaMigration;->newStamp()V

    .line 214
    :cond_90
    invoke-static {}, Lcom/samsung/android/server/util/SecHmaMigration;->discardSnapshot()V
    :try_end_93
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_93} :catch_10a

    .line 218
    nop

    .line 219
    nop

    .line 220
    array-length p2, p1

    const/4 v2, 0x1

    move v4, v3

    :goto_98
    if-ge v4, p2, :cond_109

    aget v5, p1, v4

    .line 221
    sget-object v6, Lcom/samsung/android/server/util/SecHmaMigration;->TABLES:[Ljava/lang/String;

    array-length v7, v6

    move v8, v3

    :goto_a0
    if-ge v8, v7, :cond_106

    aget-object v9, v6, v8

    .line 222
    const-string v10, "global"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_af

    if-eqz v5, :cond_af

    goto :goto_103

    .line 224
    :cond_af
    :try_start_af
    invoke-static {p0, v9, v5}, Lcom/samsung/android/server/util/SecHmaMigration;->deleteSelection(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v10

    if-nez v10, :cond_db

    .line 225
    nop

    .line 226
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "hma_list cleanup unconfirmed (user "

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v10, ")"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_da
    .catch Ljava/lang/RuntimeException; {:try_start_af .. :try_end_da} :catch_dc

    move v2, v3

    .line 231
    :cond_db
    goto :goto_103

    .line 228
    :catch_dc
    move-exception v2

    .line 229
    nop

    .line 230
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "hma_list (user "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ") not deleted"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v1, v9, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v2, v3

    .line 221
    :goto_103
    add-int/lit8 v8, v8, 0x1

    goto :goto_a0

    .line 220
    :cond_106
    add-int/lit8 v4, v4, 0x1

    goto :goto_98

    .line 234
    :cond_109
    return v2

    .line 215
    :catch_10a
    move-exception p0

    .line 216
    const-string p1, "hma_list not moved"

    invoke-static {v1, p1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 217
    return v3
.end method

.method private static newStamp()V
    .registers 4

    .line 106
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/16 v2, -0x2

    and-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "persist.sys.hma_list.stamp"

    invoke-static {v1, v0}, Lcom/samsung/android/server/util/SecHmaMigration;->checkedSet(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    return-void
.end method

.method private static recover(Ljava/lang/String;)Z
    .registers 8

    .line 133
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 134
    const/4 v0, 0x0

    if-ltz p0, :cond_4d

    const/16 v1, 0x16c0

    if-le p0, v1, :cond_c

    goto :goto_4d

    .line 135
    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 136
    move v2, v0

    :goto_12
    mul-int/lit8 v3, v2, 0x5b

    if-ge v3, p0, :cond_44

    .line 137
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "persist.sys.hma_list.undo"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    invoke-static {v4, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 138
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    sub-int v3, p0, v3

    const/16 v6, 0x5b

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-eq v5, v3, :cond_3e

    return v0

    .line 139
    :cond_3e
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 141
    :cond_44
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/server/util/SecHmaMigration;->store(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 134
    :cond_4d
    :goto_4d
    return v0
.end method

.method static removeKeyboxKeys(Landroid/content/ContentResolver;[I)Z
    .registers 20

    .line 239
    move-object/from16 v1, p1

    .line 240
    array-length v2, v1

    const/4 v0, 0x1

    const/4 v3, 0x0

    move v4, v3

    :goto_6
    if-ge v4, v2, :cond_cc

    aget v5, v1, v4

    .line 241
    sget-object v6, Lcom/samsung/android/server/util/SecHmaMigration;->TABLES:[Ljava/lang/String;

    array-length v7, v6

    move v8, v3

    :goto_e
    if-ge v8, v7, :cond_c6

    aget-object v9, v6, v8

    .line 242
    const-string v10, "global"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_20

    if-eqz v5, :cond_20

    move-object/from16 v12, p0

    goto/16 :goto_c2

    .line 243
    :cond_20
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 245
    :try_start_25
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "content://"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "@settings/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v13

    const-string v11, "name"

    filled-new-array {v11}, [Ljava/lang/String;

    move-result-object v14
    :try_end_4c
    .catch Ljava/lang/RuntimeException; {:try_start_25 .. :try_end_4c} :catch_95

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v15, 0x0

    move-object/from16 v12, p0

    :try_start_53
    invoke-virtual/range {v12 .. v17}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11
    :try_end_57
    .catch Ljava/lang/RuntimeException; {:try_start_53 .. :try_end_57} :catch_93

    .line 247
    if-eqz v11, :cond_7a

    .line 249
    :goto_59
    :try_start_59
    invoke-interface {v11}, Landroid/database/Cursor;->moveToNext()Z

    move-result v12

    if-eqz v12, :cond_71

    .line 250
    invoke-interface {v11, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 251
    if-eqz v12, :cond_70

    const-string v13, "keybox"

    invoke-virtual {v12, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_70

    invoke-interface {v10, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_70
    .catchall {:try_start_59 .. :try_end_70} :catchall_75

    .line 252
    :cond_70
    goto :goto_59

    .line 254
    :cond_71
    :try_start_71
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 255
    goto :goto_7a

    .line 254
    :catchall_75
    move-exception v0

    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 255
    throw v0

    .line 257
    :cond_7a
    :goto_7a
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_7e
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_90

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;
    :try_end_8a
    .catch Ljava/lang/RuntimeException; {:try_start_71 .. :try_end_8a} :catch_95

    move-object/from16 v12, p0

    :try_start_8c
    invoke-static {v12, v9, v11, v5}, Lcom/samsung/android/server/util/SecHmaMigration;->delete(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_8f
    .catch Ljava/lang/RuntimeException; {:try_start_8c .. :try_end_8f} :catch_93

    goto :goto_7e

    .line 261
    :cond_90
    move-object/from16 v12, p0

    goto :goto_c2

    .line 258
    :catch_93
    move-exception v0

    goto :goto_98

    :catch_95
    move-exception v0

    move-object/from16 v12, p0

    .line 259
    :goto_98
    nop

    .line 260
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "keybox keys (user "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ", "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ") not cleared"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "SecFirstBootDefaults"

    invoke-static {v10, v9, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v0, v3

    .line 241
    :goto_c2
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_e

    .line 240
    :cond_c6
    move-object/from16 v12, p0

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_6

    .line 264
    :cond_cc
    return v0
.end method

.method static settleStamp()V
    .registers 3

    .line 116
    :try_start_0
    const-string v0, "persist.sys.hma_list.stamp"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 117
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1c

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1f

    :cond_1c
    invoke-static {}, Lcom/samsung/android/server/util/SecHmaMigration;->newStamp()V
    :try_end_1f
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1f} :catch_20

    .line 120
    :cond_1f
    goto :goto_28

    .line 118
    :catch_20
    move-exception v0

    .line 119
    const-string v1, "SecFirstBootDefaults"

    const-string v2, "hma_list stamp not set"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 121
    :goto_28
    return-void
.end method

.method private static snapshot()V
    .registers 6

    .line 124
    invoke-static {}, Lcom/samsung/android/server/util/SecHmaMigration;->load()Ljava/lang/String;

    move-result-object v0

    .line 125
    const/4 v1, 0x0

    if-nez v0, :cond_9

    move v2, v1

    goto :goto_d

    :cond_9
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    .line 126
    :goto_d
    mul-int/lit8 v3, v1, 0x5b

    const-string v4, "persist.sys.hma_list.undo"

    if-ge v3, v2, :cond_34

    .line 127
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v1, v1, 0x1

    mul-int/lit8 v5, v1, 0x5b

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {v0, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/samsung/android/server/util/SecHmaMigration;->checkedSet(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_d

    .line 129
    :cond_34
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/samsung/android/server/util/SecHmaMigration;->checkedSet(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    return-void
.end method

.method static store(Ljava/lang/String;)Z
    .registers 15

    .line 50
    const-string v0, ""

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x5b

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x5b

    .line 51
    const/4 v3, 0x0

    const/16 v4, 0x40

    if-le v1, v4, :cond_12

    return v3

    .line 54
    :cond_12
    new-array v5, v4, [Ljava/lang/String;

    .line 55
    nop

    .line 57
    const/4 v6, -0x1

    move v7, v6

    move v6, v3

    :goto_18
    const-string v8, "persist.sys.hma_list."

    if-ge v6, v4, :cond_7a

    .line 58
    :try_start_1c
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 59
    invoke-static {v9, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v5, v6

    .line 60
    aget-object v10, v5, v6

    if-eqz v10, :cond_74

    .line 61
    if-lt v6, v1, :cond_42

    aget-object v10, v5, v6

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_42

    goto :goto_7a

    .line 62
    :cond_42
    if-lt v6, v1, :cond_46

    move-object v7, v0

    goto :goto_58

    :cond_46
    mul-int/lit8 v10, v6, 0x5b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v11

    add-int/lit8 v12, v6, 0x1

    mul-int/lit8 v12, v12, 0x5b

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    invoke-virtual {p0, v10, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7
    :try_end_58
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_58} :catch_8f

    .line 63
    :goto_58
    nop

    .line 64
    :try_start_59
    invoke-static {v9, v7}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    invoke-static {v9, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6c

    .line 57
    add-int/lit8 v7, v6, 0x1

    move v13, v7

    move v7, v6

    move v6, v13

    goto :goto_18

    .line 65
    :cond_6c
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
    :try_end_72
    .catch Ljava/lang/RuntimeException; {:try_start_59 .. :try_end_72} :catch_72

    .line 69
    :catch_72
    move-exception p0

    goto :goto_91

    .line 60
    :cond_74
    :try_start_74
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    .line 67
    :cond_7a
    :goto_7a
    invoke-static {}, Lcom/samsung/android/server/util/SecHmaMigration;->load()Ljava/lang/String;

    move-result-object v0

    .line 68
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_87

    if-nez v0, :cond_8e

    goto :goto_8d

    :cond_87
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_8b
    .catch Ljava/lang/RuntimeException; {:try_start_74 .. :try_end_8b} :catch_8f

    if-eqz p0, :cond_8e

    :goto_8d
    return v2

    .line 71
    :cond_8e
    goto :goto_92

    .line 69
    :catch_8f
    move-exception p0

    move v6, v7

    :goto_91
    move v7, v6

    .line 72
    :goto_92
    nop

    :goto_93
    if-ltz v7, :cond_b0

    .line 74
    :try_start_95
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aget-object v0, v5, v7

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_ab
    .catch Ljava/lang/RuntimeException; {:try_start_95 .. :try_end_ab} :catch_ac

    .line 77
    goto :goto_ad

    .line 75
    :catch_ac
    move-exception p0

    .line 72
    :goto_ad
    add-int/lit8 v7, v7, -0x1

    goto :goto_93

    .line 79
    :cond_b0
    return v3
.end method

.method private static user(I)Landroid/os/Bundle;
    .registers 3

    .line 152
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 153
    const-string v1, "_user"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 154
    return-object v0
.end method

.method static withManager(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 41
    if-eqz p0, :cond_3f

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3f

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_3f

    .line 42
    :cond_11
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_17
    if-ge v3, v2, :cond_29

    aget-object v4, v1, v3

    .line 43
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_26

    return-object p0

    .line 42
    :cond_26
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 45
    :cond_29
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 41
    :cond_3f
    :goto_3f
    return-object p0
.end method
