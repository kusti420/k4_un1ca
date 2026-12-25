.class final Lcom/samsung/android/settings/extended/ui/K4Paths;
.super Ljava/lang/Object;
.source "K4Paths.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/ui/K4Paths$Lines;
    }
.end annotation


# static fields
.field private static final CHANGES:[Ljava/lang/String;

.field private static final STORE:Ljava/lang/String; = "k4_paths"

.field private static final TOMBS:Ljava/lang/String; = "SYSTEM_TOMBSTONE_PROTO_WITH_HEADERS"

.field private static final WINDOW:J = 0x927c0L

.field static limitMillis:J

.field static logcat:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 33
    const-wide/16 v0, 0x4e20

    sput-wide v0, Lcom/samsung/android/settings/extended/ui/K4Paths;->limitMillis:J

    .line 34
    const-string v0, "/system/bin/logcat"

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Paths;->logcat:Ljava/lang/String;

    .line 181
    const-string v5, "baseband"

    const-string v6, "csc"

    const-string v1, "kernel_running"

    const-string v2, "kernel_selected"

    const-string v3, "module_count"

    const-string v4, "bootloader"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Paths;->CHANGES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static after(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 213
    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 214
    const-string v0, "[0-9.]{3,20}(-degoogled)?"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const-string p0, ""

    :goto_17
    return-object p0
.end method

.method private static appId(Landroid/content/Context;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;)I
    .registers 5

    .line 63
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result p0

    const p1, 0x186a0

    rem-int/2addr p0, p1
    :try_end_d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_d} :catch_16
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_d} :catch_e

    return p0

    .line 65
    :catch_e
    move-exception p0

    iget-object p0, p2, Lcom/samsung/android/settings/extended/ui/K4PathBook;->unread:Ljava/util/Set;

    invoke-interface {p0, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 p0, -0x2

    return p0

    .line 64
    :catch_16
    move-exception p0

    const/4 p0, -0x1

    return p0
.end method

.method private static ask(Landroid/content/Context;)Landroid/os/Bundle;
    .registers 2

    .line 123
    :try_start_0
    const-string v0, "paths"

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->request(Landroid/content/Context;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_6} :catch_7
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    .line 124
    :catch_7
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static causes(Landroid/content/Context;Lcom/samsung/android/settings/extended/ui/K4PathBook;)Ljava/lang/String;
    .registers 13

    .line 177
    const-string v0, "com.android.systemui"

    const-string v1, "SystemUI\'s cause lines"

    invoke-static {p0, v0, p1, v1}, Lcom/samsung/android/settings/extended/ui/K4Paths;->appId(Landroid/content/Context;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;)I

    move-result p0

    .line 178
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda1;-><init>(I)V

    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4Paths;->logcat:Ljava/lang/String;

    const-string v9, "-s"

    const-string v10, "K4CAUSE:W"

    const-string v2, "-d"

    const-string v3, "-b"

    const-string v4, "main,system"

    const-string v5, "-v"

    const-string v6, "epoch"

    const-string v7, "-v"

    const-string v8, "uid"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object p0

    const-string v1, "the system\'s cause lines"

    const-string v2, "could not be read\n"

    invoke-static {p1, v1, v0, v2, p0}, Lcom/samsung/android/settings/extended/ui/K4Paths;->log(Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Paths$Lines;Ljava/lang/Object;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method static declared-synchronized clear(Landroid/content/Context;)V
    .registers 3

    const-class v0, Lcom/samsung/android/settings/extended/ui/K4Paths;

    monitor-enter v0

    .line 119
    :try_start_3
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Paths;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_1f

    if-eqz p0, :cond_17

    .line 120
    monitor-exit v0

    return-void

    .line 119
    :cond_17
    :try_start_17
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Action paths not cleared"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 118
    :catchall_1f
    move-exception p0

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_17 .. :try_end_21} :catchall_1f

    throw p0
.end method

.method private static crash(Landroid/content/Context;Lcom/samsung/android/settings/extended/ui/K4PathBook;Lcom/samsung/android/settings/extended/ui/K4PathRun;)Ljava/lang/String;
    .registers 15

    .line 151
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 152
    iget-object v1, p2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v1, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->name:Ljava/lang/String;

    const-string v2, "photo"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    iget-object v1, p2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v1, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->name:Ljava/lang/String;

    const-string v2, "text_scan"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_72

    .line 153
    :cond_1d
    iget v1, p2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->pid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 154
    iget-object v1, p1, Lcom/samsung/android/settings/extended/ui/K4PathBook;->entries:Ljava/util/Map;

    const-string v2, "camera_hal"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;

    iget-object v1, v1, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->bad:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_36
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    iget v3, v3, Lcom/samsung/android/settings/extended/ui/K4PathRun;->pid:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_36

    .line 155
    :cond_4c
    iget-object p1, p1, Lcom/samsung/android/settings/extended/ui/K4PathBook;->open:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_52
    :goto_52
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_72

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    iget-object v3, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v3, v3, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_52

    iget v1, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun;->pid:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_52

    .line 157
    :cond_72
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 158
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_83

    return-object v2

    .line 160
    :cond_83
    :try_start_83
    const-class v1, Landroid/os/DropBoxManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/DropBoxManager;

    .line 161
    invoke-virtual {p2}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->begin()J

    move-result-wide v3

    .line 162
    nop

    .line 163
    move v1, p1

    :goto_91
    const/16 v5, 0xa

    if-ge p1, v5, :cond_153

    const-string v5, "SYSTEM_TOMBSTONE_PROTO_WITH_HEADERS"

    invoke-virtual {p0, v5, v3, v4}, Landroid/os/DropBoxManager;->getNextEntry(Ljava/lang/String;J)Landroid/os/DropBoxManager$Entry;

    move-result-object v5
    :try_end_9b
    .catch Ljava/io/IOException; {:try_start_83 .. :try_end_9b} :catch_157
    .catch Ljava/lang/RuntimeException; {:try_start_83 .. :try_end_9b} :catch_157
    .catch Ljava/lang/LinkageError; {:try_start_83 .. :try_end_9b} :catch_157

    .line 164
    if-eqz v5, :cond_125

    :try_start_9d
    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->getTimeMillis()J

    move-result-wide v6

    invoke-virtual {p2}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->begin()J

    move-result-wide v8

    const-wide/32 v10, 0x927c0

    add-long/2addr v8, v10

    cmp-long v6, v6, v8

    if-lez v6, :cond_af

    goto/16 :goto_125

    .line 166
    :cond_af
    const-wide/16 v6, 0x1

    add-long/2addr v3, v6

    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->getTimeMillis()J

    move-result-wide v6

    invoke-static {v3, v4, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 167
    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    if-nez v6, :cond_c2

    const/4 v6, 0x0

    goto :goto_ca

    :cond_c2
    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-static {v6}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->entry(Ljava/io/InputStream;)Lcom/samsung/android/settings/extended/ui/K4Tomb;

    move-result-object v6

    .line 168
    :goto_ca
    if-nez v6, :cond_ce

    add-int/lit8 v1, v1, 0x1

    .line 169
    :cond_ce
    if-eqz v6, :cond_11a

    iget v7, v6, Lcom/samsung/android/settings/extended/ui/K4Tomb;->pid:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11a

    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->getTimeMillis()J

    move-result-wide p0

    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->time(J)Ljava/lang/String;

    move-result-object p0

    iget p1, v6, Lcom/samsung/android/settings/extended/ui/K4Tomb;->pid:I

    iget p2, p2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->pid:I

    if-ne p1, p2, :cond_ed

    const-string p1, "process=camera_app "

    goto :goto_ef

    :cond_ed
    const-string p1, "process=camera_service "

    :goto_ef
    invoke-virtual {v6}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->text()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_114
    .catchall {:try_start_9d .. :try_end_114} :catchall_123

    .line 170
    if-eqz v5, :cond_119

    :try_start_116
    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->close()V

    .line 169
    :cond_119
    return-object p0

    .line 170
    :cond_11a
    if-eqz v5, :cond_11f

    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_11f
    .catch Ljava/io/IOException; {:try_start_116 .. :try_end_11f} :catch_157
    .catch Ljava/lang/RuntimeException; {:try_start_116 .. :try_end_11f} :catch_157
    .catch Ljava/lang/LinkageError; {:try_start_116 .. :try_end_11f} :catch_157

    .line 163
    :cond_11f
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_91

    :catchall_123
    move-exception p0

    goto :goto_148

    .line 165
    :cond_125
    :goto_125
    if-nez v1, :cond_128

    :goto_127
    goto :goto_142

    :cond_128
    :try_start_128
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "none readable for this action; damaged or empty records of that time: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_141
    .catchall {:try_start_128 .. :try_end_141} :catchall_123

    goto :goto_127

    .line 170
    :goto_142
    if-eqz v5, :cond_147

    :try_start_144
    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_147
    .catch Ljava/io/IOException; {:try_start_144 .. :try_end_147} :catch_157
    .catch Ljava/lang/RuntimeException; {:try_start_144 .. :try_end_147} :catch_157
    .catch Ljava/lang/LinkageError; {:try_start_144 .. :try_end_147} :catch_157

    .line 165
    :cond_147
    return-object v2

    .line 163
    :goto_148
    if-eqz v5, :cond_152

    :try_start_14a
    invoke-virtual {v5}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_14d
    .catchall {:try_start_14a .. :try_end_14d} :catchall_14e

    goto :goto_152

    :catchall_14e
    move-exception p1

    :try_start_14f
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_152
    :goto_152
    throw p0
    :try_end_153
    .catch Ljava/io/IOException; {:try_start_14f .. :try_end_153} :catch_157
    .catch Ljava/lang/RuntimeException; {:try_start_14f .. :try_end_153} :catch_157
    .catch Ljava/lang/LinkageError; {:try_start_14f .. :try_end_153} :catch_157

    .line 171
    :cond_153
    nop

    .line 172
    const-string p0, "none among the first ten records of that time, the others were not looked at\n"

    return-object p0

    .line 171
    :catch_157
    move-exception p0

    const-string p0, "could not be read\n"

    return-object p0
.end method

.method static export(Landroid/content/Context;)[Ljava/lang/String;
    .registers 8

    .line 140
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Paths;->ask(Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Paths;->update(Landroid/content/Context;Landroid/os/Bundle;)Lcom/samsung/android/settings/extended/ui/K4PathBook;

    move-result-object v0

    .line 141
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->text()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 142
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const-string v3, "END\n"

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 143
    iget-object v2, v0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->open:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_25
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/16 v5, 0xa

    if-eqz v4, :cond_45

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    const-string v6, "open "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->line()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_25

    .line 144
    :cond_45
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->headline()Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-result-object v2

    .line 145
    if-eqz v2, :cond_56

    invoke-virtual {v0, v2}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->cause(Lcom/samsung/android/settings/extended/ui/K4PathRun;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 146
    :cond_56
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Paths;->facts(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    if-nez v2, :cond_5f

    const-string v2, ""

    goto :goto_63

    :cond_5f
    invoke-static {p0, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Paths;->crash(Landroid/content/Context;Lcom/samsung/android/settings/extended/ui/K4PathBook;Lcom/samsung/android/settings/extended/ui/K4PathRun;)Ljava/lang/String;

    move-result-object v2

    :goto_63
    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Paths;->causes(Landroid/content/Context;Lcom/samsung/android/settings/extended/ui/K4PathBook;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v4, v2, p0}, Lcom/samsung/android/settings/extended/ui/K4PathText;->report(Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static facts(Landroid/content/Context;)Ljava/lang/String;
    .registers 21

    .line 184
    const-string v0, "device_"

    const-string v1, ""

    invoke-static/range {p0 .. p0}, Lcom/samsung/android/settings/extended/ui/K4DeviceFacts;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/android/settings/extended/ui/K4Paths;->fields(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    .line 185
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4Paths;->rom()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Phone\nrom="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 186
    const-string v12, "sim_mode"

    const-string v13, "module_count"

    const-string v5, "kernel_running"

    const-string v6, "kernel_variant"

    const-string v7, "firmware_family"

    const-string v8, "bit"

    const-string v9, "csc"

    const-string v10, "omc"

    const-string v11, "country"

    filled-new-array/range {v5 .. v13}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    move v6, v5

    :goto_46
    const-string v7, "unknown"

    const/16 v8, 0xa

    const/16 v9, 0x9

    if-ge v6, v9, :cond_6a

    aget-object v9, v4, v6

    .line 187
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/16 v11, 0x3d

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-interface {v2, v9, v7}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 186
    add-int/lit8 v6, v6, 0x1

    goto :goto_46

    .line 188
    :cond_6a
    const-string v2, "\nWhat changed before (newest first, only starts while recording was on)\n"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    .line 191
    :try_start_73
    invoke-static/range {p0 .. p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->history(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 192
    const-string v6, "versions"

    invoke-interface {v4, v6, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, ","

    invoke-virtual {v6, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 193
    move v9, v5

    :goto_84
    add-int/lit8 v10, v9, 0x1

    const/16 v11, 0xc

    if-ge v10, v11, :cond_192

    .line 194
    array-length v11, v6

    if-ge v9, v11, :cond_90

    aget-object v11, v6, v9

    goto :goto_91

    :cond_90
    move-object v11, v1

    :goto_91
    array-length v12, v6

    if-ge v10, v12, :cond_97

    aget-object v12, v6, v10

    goto :goto_98

    :cond_97
    move-object v12, v1

    .line 195
    :goto_98
    invoke-static {v11}, Lcom/samsung/android/settings/extended/ui/K4Paths;->after(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v12}, Lcom/samsung/android/settings/extended/ui/K4Paths;->after(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v14, "[0-9]{9,11}:.*"

    invoke-virtual {v11, v14}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_bf

    const/16 v14, 0x3a

    invoke-virtual {v11, v14}, Ljava/lang/String;->indexOf(I)I

    move-result v14

    invoke-virtual {v11, v5, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v14

    const-wide/16 v16, 0x3e8

    mul-long v14, v14, v16

    invoke-static {v14, v15}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->time(J)Ljava/lang/String;

    move-result-object v11

    goto :goto_c0

    :cond_bf
    move-object v11, v7

    .line 196
    :goto_c0
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14
    :try_end_c4
    .catch Ljava/lang/RuntimeException; {:try_start_73 .. :try_end_c4} :catch_193
    .catch Ljava/lang/LinkageError; {:try_start_73 .. :try_end_c4} :catch_193

    const-string v15, " -> "

    if-nez v14, :cond_ed

    :try_start_c8
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_ed

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_ed

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v5, " rom "

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 197
    :cond_ed
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/samsung/android/settings/extended/ui/K4Paths;->fields(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v4, v9, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/samsung/android/settings/extended/ui/K4Paths;->fields(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v9

    .line 198
    sget-object v12, Lcom/samsung/android/settings/extended/ui/K4Paths;->CHANGES:[Ljava/lang/String;

    array-length v13, v12

    const/4 v14, 0x0

    :goto_123
    if-ge v14, v13, :cond_187

    aget-object v8, v12, v14

    invoke-interface {v5, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_179

    invoke-interface {v9, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_179

    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v19, v0

    move-object/from16 v0, v18

    check-cast v0, Ljava/lang/String;

    move-object/from16 v18, v1

    invoke-interface {v9, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17d

    .line 199
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v9, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_178
    .catch Ljava/lang/RuntimeException; {:try_start_c8 .. :try_end_178} :catch_193
    .catch Ljava/lang/LinkageError; {:try_start_c8 .. :try_end_178} :catch_193

    goto :goto_17f

    .line 198
    :cond_179
    move-object/from16 v19, v0

    move-object/from16 v18, v1

    :cond_17d
    const/16 v1, 0xa

    :goto_17f
    add-int/lit8 v14, v14, 0x1

    move v8, v1

    move-object/from16 v1, v18

    move-object/from16 v0, v19

    goto :goto_123

    .line 193
    :cond_187
    move-object/from16 v19, v0

    move-object/from16 v18, v1

    move v1, v8

    move v9, v10

    move-object/from16 v1, v18

    const/4 v5, 0x0

    goto/16 :goto_84

    .line 201
    :cond_192
    goto :goto_199

    :catch_193
    move-exception v0

    const-string v0, "start history could not be read\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 202
    :goto_199
    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4State;->GOOD_LOCK:[[Ljava/lang/String;

    array-length v4, v1

    const/4 v5, 0x0

    :goto_19d
    if-ge v5, v4, :cond_1f6

    aget-object v0, v1, v5

    .line 204
    :try_start_1a1
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    const/4 v7, 0x1

    aget-object v7, v0, v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "com.samsung."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7
    :try_end_1bb
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1a1 .. :try_end_1bb} :catch_1ef
    .catch Ljava/lang/RuntimeException; {:try_start_1a1 .. :try_end_1bb} :catch_1ef

    const/4 v8, 0x0

    :try_start_1bc
    invoke-virtual {v6, v7, v8}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v6
    :try_end_1c0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1bc .. :try_end_1c0} :catch_1eb
    .catch Ljava/lang/RuntimeException; {:try_start_1bc .. :try_end_1c0} :catch_1eb

    .line 205
    :try_start_1c0
    iget-wide v7, v6, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    invoke-static {v7, v8}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->time(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " goodlock_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7
    :try_end_1d0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1c0 .. :try_end_1d0} :catch_1ef
    .catch Ljava/lang/RuntimeException; {:try_start_1c0 .. :try_end_1d0} :catch_1ef

    const/16 v16, 0x0

    :try_start_1d2
    aget-object v0, v0, v16

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 206
    iget-wide v7, v6, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v9, v6, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    cmp-long v6, v7, v9

    if-nez v6, :cond_1e3

    const-string v6, " installed\n"

    goto :goto_1e5

    :cond_1e3
    const-string v6, " updated\n"

    :goto_1e5
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1e8
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1d2 .. :try_end_1e8} :catch_1e9
    .catch Ljava/lang/RuntimeException; {:try_start_1d2 .. :try_end_1e8} :catch_1e9

    goto :goto_1f2

    .line 207
    :catch_1e9
    move-exception v0

    goto :goto_1f2

    :catch_1eb
    move-exception v0

    move/from16 v16, v8

    goto :goto_1f2

    :catch_1ef
    move-exception v0

    const/16 v16, 0x0

    :goto_1f2
    nop

    .line 202
    add-int/lit8 v5, v5, 0x1

    goto :goto_19d

    .line 209
    :cond_1f6
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-ne v0, v2, :cond_201

    const-string v0, "no change recorded\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    :cond_201
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static fields(Ljava/lang/String;)Ljava/util/Map;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 217
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 218
    const/4 v1, 0x0

    if-nez p0, :cond_b

    new-array p0, v1, [Ljava/lang/String;

    goto :goto_11

    :cond_b
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    :goto_11
    array-length v2, p0

    :goto_12
    if-ge v1, v2, :cond_43

    aget-object v3, p0, v1

    .line 219
    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 220
    const/4 v5, 0x7

    if-le v4, v5, :cond_40

    const-string v6, "device."

    invoke-virtual {v3, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_40

    add-int/lit8 v6, v4, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, "[A-Za-z0-9._,:/ -]{1,80}"

    invoke-virtual {v7, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_40

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    :cond_40
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 222
    :cond_43
    return-object v0
.end method

.method static synthetic lambda$causes$0(ILjava/io/BufferedReader;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 178
    invoke-static {p1, p0}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->causes(Ljava/io/BufferedReader;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$log$0(Ljava/lang/Process;)V
    .registers 4

    .line 46
    :try_start_0
    sget-wide v0, Lcom/samsung/android/settings/extended/ui/K4Paths;->limitMillis:J

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0, v1, v2}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p0}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;
    :try_end_d
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_d} :catch_e

    goto :goto_f

    .line 47
    :catch_e
    move-exception p0

    :cond_f
    :goto_f
    nop

    .line 48
    return-void
.end method

.method static synthetic lambda$update$0(Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;JJILjava/io/BufferedReader;)Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    move-wide v0, p1

    move-object p1, p0

    move-object p0, p6

    move p6, p5

    move-wide p4, p3

    move-wide p2, v0

    invoke-static/range {p0 .. p6}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->camera(Ljava/io/BufferedReader;Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;JJI)Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$update$1(JILjava/io/BufferedReader;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    int-to-long v0, p2

    invoke-static {p3, p0, p1, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->boot(Ljava/io/BufferedReader;JJ)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static varargs log(Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Paths$Lines;Ljava/lang/Object;[Ljava/lang/String;)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/samsung/android/settings/extended/ui/K4PathBook;",
            "Ljava/lang/String;",
            "Lcom/samsung/android/settings/extended/ui/K4Paths$Lines<",
            "TT;>;TT;[",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 44
    :try_start_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-direct {v0, p4}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 p4, 0x1

    invoke-virtual {v0, p4}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p4

    .line 45
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda0;

    invoke-direct {v1, p4}, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Process;)V

    const-string v2, "k4paths-limit"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 49
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1d
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_1d} :catch_91
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1d} :catch_8f
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1d} :catch_8f

    .line 50
    :try_start_1d
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p4}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2d
    .catchall {:try_start_1d .. :try_end_2d} :catchall_87

    .line 51
    :try_start_2d
    invoke-interface {p2, v1}, Lcom/samsung/android/settings/extended/ui/K4Paths$Lines;->read(Ljava/io/BufferedReader;)Ljava/lang/Object;

    move-result-object p2

    .line 52
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_59

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->unread:Ljava/util/Set;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "the end of "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_4f
    .catchall {:try_start_2d .. :try_end_4f} :catchall_7d

    .line 54
    :try_start_4f
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_87

    :try_start_52
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    invoke-virtual {p4}, Ljava/lang/Process;->destroy()V
    :try_end_58
    .catch Ljava/lang/InterruptedException; {:try_start_52 .. :try_end_58} :catch_91
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_58} :catch_8f
    .catch Ljava/lang/RuntimeException; {:try_start_52 .. :try_end_58} :catch_8f

    .line 52
    return-object p2

    .line 53
    :cond_59
    :try_start_59
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x5

    invoke-virtual {p4, v3, v4, v2}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2

    if-eqz v2, :cond_73

    invoke-virtual {p4}, Ljava/lang/Process;->exitValue()I

    move-result v2
    :try_end_67
    .catchall {:try_start_59 .. :try_end_67} :catchall_7d

    if-nez v2, :cond_73

    .line 54
    :try_start_69
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_87

    :try_start_6c
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    invoke-virtual {p4}, Ljava/lang/Process;->destroy()V
    :try_end_72
    .catch Ljava/lang/InterruptedException; {:try_start_6c .. :try_end_72} :catch_91
    .catch Ljava/io/IOException; {:try_start_6c .. :try_end_72} :catch_8f
    .catch Ljava/lang/RuntimeException; {:try_start_6c .. :try_end_72} :catch_8f

    .line 53
    return-object p2

    .line 54
    :cond_73
    :try_start_73
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_76
    .catchall {:try_start_73 .. :try_end_76} :catchall_87

    :try_start_76
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    invoke-virtual {p4}, Ljava/lang/Process;->destroy()V
    :try_end_7c
    .catch Ljava/lang/InterruptedException; {:try_start_76 .. :try_end_7c} :catch_91
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_7c} :catch_8f
    .catch Ljava/lang/RuntimeException; {:try_start_76 .. :try_end_7c} :catch_8f

    goto :goto_99

    .line 50
    :catchall_7d
    move-exception p2

    :try_start_7e
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_81
    .catchall {:try_start_7e .. :try_end_81} :catchall_82

    goto :goto_86

    :catchall_82
    move-exception v1

    :try_start_83
    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_86
    throw p2
    :try_end_87
    .catchall {:try_start_83 .. :try_end_87} :catchall_87

    .line 54
    :catchall_87
    move-exception p2

    :try_start_88
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    invoke-virtual {p4}, Ljava/lang/Process;->destroy()V

    throw p2
    :try_end_8f
    .catch Ljava/lang/InterruptedException; {:try_start_88 .. :try_end_8f} :catch_91
    .catch Ljava/io/IOException; {:try_start_88 .. :try_end_8f} :catch_8f
    .catch Ljava/lang/RuntimeException; {:try_start_88 .. :try_end_8f} :catch_8f

    .line 56
    :catch_8f
    move-exception p2

    goto :goto_99

    .line 55
    :catch_91
    move-exception p2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->interrupt()V

    .line 56
    :goto_99
    nop

    .line 57
    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->unread:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 58
    return-object p3
.end method

.method static page(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 130
    const-string v0, "s_unread"

    :try_start_2
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Paths;->ask(Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Paths;->update(Landroid/content/Context;Landroid/os/Bundle;)Lcom/samsung/android/settings/extended/ui/K4PathBook;

    move-result-object p0

    .line 131
    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->steps(Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 132
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v2

    invoke-static {p0, p1, v2}, Lcom/samsung/android/settings/extended/ui/K4PathText;->lead(Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;Ljava/time/ZoneId;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3
    :try_end_1a
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_1a} :catch_8f
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_1a} :catch_8f

    const-string v4, ""

    if-eqz v3, :cond_1f

    goto :goto_7d

    .line 134
    :cond_1f
    nop

    .line 133
    :try_start_20
    const-string v3, "("

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_42

    const-string v3, "s_brackets"

    invoke-static {v3, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_43

    :cond_42
    move-object v3, v4

    .line 134
    :goto_43
    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->unread:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p0
    :try_end_49
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_49} :catch_8f
    .catch Ljava/lang/LinkageError; {:try_start_20 .. :try_end_49} :catch_8f

    const-string v5, "\n\n"

    if-eqz p0, :cond_4e

    :goto_4d
    goto :goto_64

    :cond_4e
    :try_start_4e
    invoke-static {v0, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_4d

    :goto_64
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_7d
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_8e
    .catch Ljava/lang/RuntimeException; {:try_start_4e .. :try_end_8e} :catch_8f
    .catch Ljava/lang/LinkageError; {:try_start_4e .. :try_end_8e} :catch_8f

    .line 132
    return-object p0

    .line 135
    :catch_8f
    move-exception p0

    invoke-static {v0, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static rom()Ljava/lang/String;
    .registers 2

    .line 69
    const-string v0, "ro.build.version.rom_release"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 70
    if-eqz v0, :cond_11

    const-string v1, "[0-9]{1,4}[.][0-9]{1,4}[.][0-9]{1,6}(-degoogled)?"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_13

    :cond_11
    const-string v0, "unknown"

    :goto_13
    return-object v0
.end method

.method private static store(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 37
    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "k4_paths"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized update(Landroid/content/Context;Landroid/os/Bundle;)Lcom/samsung/android/settings/extended/ui/K4PathBook;
    .registers 36

    move-object/from16 v0, p1

    const-class v1, Lcom/samsung/android/settings/extended/ui/K4Paths;

    monitor-enter v1

    .line 75
    :try_start_5
    invoke-static/range {p0 .. p0}, Lcom/samsung/android/settings/extended/ui/K4Paths;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 76
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long v11, v3, v5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sub-long v3, v5, v3

    .line 77
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const-string v8, "boot_count"

    const/4 v13, 0x0

    invoke-static {v7, v8, v13}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v7

    invoke-static {v13, v7}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 78
    const-string v7, "book"

    const/4 v15, 0x0

    invoke-interface {v2, v7, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->parse(Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4PathBook;

    move-result-object v7

    .line 79
    if-nez v0, :cond_3e

    iget-object v0, v7, Lcom/samsung/android/settings/extended/ui/K4PathBook;->unread:Ljava/util/Set;

    const-string v2, "the steps SystemUI recorded and the logs that belong to them"

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_3c
    .catchall {:try_start_5 .. :try_end_3c} :catchall_228

    monitor-exit v1

    return-object v7

    .line 80
    :cond_3e
    :try_start_3e
    const-string v8, "paths_lost"

    invoke-virtual {v0, v8, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    if-lez v8, :cond_4d

    iget-object v8, v7, Lcom/samsung/android/settings/extended/ui/K4PathBook;->unread:Ljava/util/Set;

    const-string v9, "steps that SystemUI could not store or read back"

    invoke-interface {v8, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 81
    :cond_4d
    const-string v8, "paths"

    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_53
    .catchall {:try_start_3e .. :try_end_53} :catchall_228

    if-nez v8, :cond_57

    monitor-exit v1

    return-object v7

    .line 82
    :cond_57
    :try_start_57
    const-string v8, "paths_previous_start"

    const-wide/16 v9, -0x1

    invoke-virtual {v0, v8, v9, v10}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v16

    .line 83
    const-string v8, "paths_previous"

    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 84
    move/from16 v18, v14

    const-wide/16 v13, 0x0

    cmp-long v19, v16, v13

    if-gtz v19, :cond_7c

    if-eqz v8, :cond_7c

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_7c

    iget-object v8, v7, Lcom/samsung/android/settings/extended/ui/K4PathBook;->unread:Ljava/util/Set;

    const-string v9, "the steps from before the last start"

    invoke-interface {v8, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 85
    :cond_7c
    const-wide/16 v22, 0x3e8

    if-lez v19, :cond_aa

    const-string v8, "paths_previous"

    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    new-instance v25, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;

    const-string v8, "paths_previous"

    .line 86
    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    add-int/lit8 v8, v18, -0x1

    const/4 v9, 0x0

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    int-to-long v8, v8

    mul-long v29, v16, v22

    move-wide/from16 v27, v8

    invoke-direct/range {v25 .. v30}, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;-><init>(Ljava/lang/String;JJ)V

    .line 85
    const-wide/16 v26, -0x1

    const-wide/16 v28, 0x0

    invoke-static/range {v24 .. v29}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->journal(Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;JJ)Ljava/util/List;

    move-result-object v8

    const-string v9, "unknown"

    invoke-virtual {v7, v8, v9}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 87
    :cond_aa
    move-object v8, v7

    new-instance v7, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;

    const-string v9, "paths"

    invoke-virtual {v0, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-wide/from16 v16, v13

    move/from16 v10, v18

    int-to-long v13, v10

    move-wide/from16 v32, v13

    move-object v14, v8

    move-object v8, v9

    move v13, v10

    move-wide/from16 v9, v32

    invoke-direct/range {v7 .. v12}, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;-><init>(Ljava/lang/String;JJ)V

    .line 88
    const-string v8, "paths"

    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-wide/from16 v32, v3

    move-object v4, v7

    move-object v3, v8

    move-wide/from16 v7, v32

    invoke-static/range {v3 .. v8}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->journal(Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;JJ)Ljava/util/List;

    move-result-object v3

    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4Paths;->rom()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v14, v3, v7}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 90
    const-string v3, "paths"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->recordingSince(Ljava/lang/String;)J

    move-result-wide v7

    .line 91
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 92
    cmp-long v3, v7, v16

    if-gez v3, :cond_fa

    const-string v2, "book"

    invoke-virtual {v14}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->text()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_f8
    .catchall {:try_start_57 .. :try_end_f8} :catchall_228

    monitor-exit v1

    return-object v14

    .line 94
    :cond_fa
    :try_start_fa
    const-string v3, "camera_boot"

    const-wide/16 v9, -0x1

    invoke-interface {v2, v3, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v9

    move-wide/from16 v18, v5

    iget-wide v5, v4, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->count:J

    cmp-long v3, v9, v5

    if-nez v3, :cond_114

    const-string v3, "camera_next"

    move-wide/from16 v5, v16

    invoke-interface {v2, v3, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v9

    move-wide v5, v9

    goto :goto_116

    :cond_114
    const-wide/16 v5, 0x0

    :goto_116
    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->base(J)J

    move-result-wide v7

    add-long/2addr v7, v5

    const-wide/16 v9, 0x7d0

    sub-long/2addr v7, v9

    const-wide/16 v9, 0x0

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    .line 95
    new-instance v10, Ljava/util/ArrayList;

    sget-object v24, Lcom/samsung/android/settings/extended/ui/K4Paths;->logcat:Ljava/lang/String;

    const-string v25, "-d"

    const-string v26, "-b"

    const-string v27, "main"

    const-string v28, "-v"

    const-string v29, "epoch"

    const-string v30, "-v"

    const-string v31, "uid"

    invoke-static/range {v24 .. v31}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v10, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 96
    invoke-virtual {v4, v5, v6}, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->changedAfter(J)Z

    move-result v3

    if-nez v3, :cond_16b

    const-string v3, "-T"

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v15, "%d.%03d"

    div-long v20, v7, v22

    move-object/from16 v17, v4

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    rem-long v7, v7, v22

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    filled-new-array {v4, v7}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v9, v15, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v10, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_16d

    :cond_16b
    move-object/from16 v17, v4

    .line 97
    :goto_16d
    const-string v3, "-s"

    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4PathLog;->TAGS:[Ljava/lang/String;

    invoke-static {v3}, Ljava/util/List;->of([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v10, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 99
    const-string v3, "com.sec.android.app.camera"

    const-string v4, "the camera log"

    move-object/from16 v7, p0

    invoke-static {v7, v3, v14, v4}, Lcom/samsung/android/settings/extended/ui/K4Paths;->appId(Landroid/content/Context;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;)I

    move-result v9

    .line 101
    const/4 v3, -0x2

    if-ne v9, v3, :cond_18c

    move-object/from16 v4, v17

    const/4 v6, 0x0

    goto :goto_1a8

    :cond_18c
    const-string v15, "the camera log"

    new-instance v3, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda2;

    move-object/from16 v4, v17

    move-wide/from16 v7, v18

    invoke-direct/range {v3 .. v9}, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda2;-><init>(Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;JJI)V

    const/4 v9, 0x0

    new-array v5, v9, [Ljava/lang/String;

    invoke-interface {v10, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    const/4 v6, 0x0

    invoke-static {v14, v15, v3, v6, v5}, Lcom/samsung/android/settings/extended/ui/K4Paths;->log(Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Paths$Lines;Ljava/lang/Object;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;

    .line 102
    :goto_1a8
    if-eqz v6, :cond_1c2

    .line 103
    iget-object v3, v6, Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;->runs:Ljava/util/List;

    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4Paths;->rom()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v14, v3, v5}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 104
    const-string v3, "camera_boot"

    iget-wide v4, v4, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->count:J

    invoke-interface {v0, v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "camera_next"

    iget-wide v5, v6, Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;->next:J

    invoke-interface {v3, v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 106
    :cond_1c2
    const-string v3, "boot_read"

    const/4 v4, -0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eq v2, v13, :cond_219

    .line 107
    const-string v2, "the log of this start"

    new-instance v3, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda3;

    invoke-direct {v3, v11, v12, v13}, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda3;-><init>(JI)V

    sget-object v4, Lcom/samsung/android/settings/extended/ui/K4Paths;->logcat:Ljava/lang/String;

    const-string v5, "-d"

    const-string v6, "-b"

    const-string v7, "events"

    const-string v8, "-v"

    const-string v9, "epoch"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    invoke-static {v14, v2, v3, v6, v4}, Lcom/samsung/android/settings/extended/ui/K4Paths;->log(Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4Paths$Lines;Ljava/lang/Object;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 108
    if-eqz v2, :cond_219

    .line 109
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1ef
    :goto_1ef
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_20d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    invoke-virtual {v4}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v5

    if-eqz v5, :cond_1ef

    const-string v5, "unknown"

    const-string v6, "none"

    invoke-virtual {v4}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->last()J

    move-result-wide v7

    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->close(Ljava/lang/String;Ljava/lang/String;J)Z

    goto :goto_1ef

    .line 110
    :cond_20d
    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4Paths;->rom()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 111
    const-string v2, "boot_read"

    invoke-interface {v0, v2, v13}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 114
    :cond_219
    const-string v2, "book"

    invoke-virtual {v14}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->text()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_226
    .catchall {:try_start_fa .. :try_end_226} :catchall_228

    .line 115
    monitor-exit v1

    return-object v14

    .line 74
    :catchall_228
    move-exception v0

    :try_start_229
    monitor-exit v1
    :try_end_22a
    .catchall {:try_start_229 .. :try_end_22a} :catchall_228

    throw v0
.end method
