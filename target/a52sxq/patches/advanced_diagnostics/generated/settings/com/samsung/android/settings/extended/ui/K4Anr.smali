.class final Lcom/samsung/android/settings/extended/ui/K4Anr;
.super Ljava/lang/Object;
.source "K4Anr.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;,
        Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;
    }
.end annotation


# static fields
.field private static final CLOCK_SLACK_MS:J = 0x493e0L

.field private static final DAY_MS:J = 0x5265c00L

.field private static final FRAME:Ljava/util/regex/Pattern;

.field private static final HEADER:Ljava/util/regex/Pattern;

.field private static final LIBRARY:Ljava/util/regex/Pattern;

.field private static final LOCK:Ljava/util/regex/Pattern;

.field static final MAX_CHAIN:I = 0x8

.field static final MAX_FRAMES:I = 0x30

.field static final MAX_INPUT:I = 0x400000

.field static final MAX_LINE:I = 0x3e8

.field static final MAX_LOCKS:I = 0x20

.field static final MAX_SECTION:I = 0x2ee0

.field static final MAX_THREADS:I = 0x1f4

.field private static final NATIVE:Ljava/util/regex/Pattern;

.field private static final OURS:Ljava/lang/String; = "(android|androidx|com[.]android|com[.]samsung|com[.]sec|com[.]google|com[.]qualcomm|vendor[.]qti|java|javax|kotlin|kotlinx|dagger|dalvik|libcore|sun)[.]"

.field private static final PRIMITIVE:Ljava/util/regex/Pattern;

.field private static final REASON:Ljava/util/regex/Pattern;

.field private static final STATE:Ljava/util/regex/Pattern;

.field private static final SYMBOL:Ljava/util/regex/Pattern;

.field private static final SYSTEM_NAME:Ljava/util/regex/Pattern;

.field private static final THREAD_NAME:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 38
    const-string v0, "(android|androidx|com[.]android|com[.]samsung|com[.]sec|com[.]google|com[.]qualcomm|vendor[.]qti|java|javax|kotlin|kotlinx|dagger|dalvik|libcore|sun)[.].*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->SYSTEM_NAME:Ljava/util/regex/Pattern;

    .line 39
    const-string v0, "(boolean|byte|char|short|int|long|float|double)(\\[\\]){1,3}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->PRIMITIVE:Ljava/util/regex/Pattern;

    .line 40
    const-string v0, "\"(.*)\" (?:daemon )?prio=-?[0-9]{1,3} (?:tid=([0-9]{1,6}) ([A-Za-z]{1,48})(?: .*)?|[(]not attached[)])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->HEADER:Ljava/util/regex/Pattern;

    .line 42
    const-string v0, "Terminated|Runnable|TimedWaiting|Sleeping|Blocked|Native|Suspended|Starting|Waiting(For[A-Za-z]{1,40}|PerformingGc)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->STATE:Ljava/util/regex/Pattern;

    .line 44
    const-string v0, "main|RenderThread|Signal Catcher|FinalizerDaemon|FinalizerWatchdogDaemon|ReferenceQueueDaemon|HeapTaskDaemon|Profile Saver|android[.](ui|bg|io|fg|display|anim)|wmshell[.](main|anim|splashscreen)|queued-work-looper|(binder|Binder|HwBinder):[0-9]{1,7}_[0-9A-F]{1,3}|Jit thread pool worker thread [0-9]{1,2}|(Thread-|SystemUIBg-|arch_disk_io_|hwuiTask|AsyncTask #|DefaultDispatcher-worker-)[0-9]{1,3}|pool-[0-9]{1,3}-thread-[0-9]{1,3}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->THREAD_NAME:Ljava/util/regex/Pattern;

    .line 50
    const-string v0, " +at ([A-Za-z0-9_$<>-]+(?:[.][A-Za-z0-9_$<>-]+)+)[(]([A-Za-z0-9_$-]{1,120}[.](?:java|kt):[0-9]{1,6}|Native method|(?:Unknown Source|unavailable|SourceFile|[DR]8[$][$]SyntheticClass|r8-map-id-[0-9a-f]{1,64})?(?::[0-9]{1,6})?)[)]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->FRAME:Ljava/util/regex/Pattern;

    .line 54
    const-string v0, " +- (waiting to lock|waiting on|locked|sleeping on) <(0x[0-9a-f]{1,16})> [(]a ([A-Za-z0-9_$.\\[\\]]{1,200})(?:<([A-Za-z0-9_$.\\[\\]]{1,200})>)?[)](?: held by thread ([0-9]{1,6}))?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->LOCK:Ljava/util/regex/Pattern;

    .line 57
    const-string v0, " +(?:native: )?#([0-9]{1,3}) pc ([0-9a-f]{1,16}) +([^ ]{1,300})(.*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->NATIVE:Ljava/util/regex/Pattern;

    .line 59
    const-string v0, "[(]([A-Za-z_][A-Za-z0-9_:$~]{0,150})(?:[(][^()]{0,200}[)](?: const)?)?[+]([0-9]{1,9})[)]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->SYMBOL:Ljava/util/regex/Pattern;

    .line 61
    const-string v0, "/(?:system|system_ext|apex|vendor|product)/(?:[^ ]*/)?([A-Za-z0-9_.@+-]{1,80}[.](?:so|oat|odex|vdex|jar)|app_process(?:32|64))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->LIBRARY:Ljava/util/regex/Pattern;

    .line 65
    const-string v0, "(?<![A-Za-z0-9_.])(?:user request after error|bg anr|anr|Input dispatching timed out|Application does not have a focused window|is not responding|Waited [0-9]{1,7} ?ms|MotionEvent|KeyEvent|FocusEvent|executing service|Broadcast of Intent|ContentProvider not responding|Context[.]startForegroundService[(][)] did not then call Service[.]startForeground[(][)]|com[.]android[.]systemui|com[.]android[.]settings)(?![A-Za-z0-9_]|[.][A-Za-z0-9_])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->REASON:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static className(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 272
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->SYSTEM_NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_1b

    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->PRIMITIVE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1b

    :cond_19
    const-string p0, "<other class>"

    :cond_1b
    :goto_1b
    return-object p0
.end method

.method private static gap(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 5

    .line 161
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_31

    .line 162
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 163
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/16 v2, 0x20

    if-eqz v1, :cond_1f

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 164
    :cond_1f
    const-string v1, "[removed]"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2d

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 166
    :cond_2d
    return-void

    .line 161
    :cond_2e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 169
    :cond_31
    nop

    :goto_32
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_4e

    const-string v1, " :(),."

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_4b

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4b
    add-int/lit8 v0, v0, 0x1

    goto :goto_32

    .line 170
    :cond_4e
    return-void
.end method

.method private static parse(Ljava/io/InputStream;)Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;
    .registers 18

    .line 173
    new-instance v1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;

    const/4 v0, 0x0

    invoke-direct {v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;-><init>(Lcom/samsung/android/settings/extended/ui/K4Anr-IA;)V

    .line 174
    const/16 v2, 0x2000

    new-array v3, v2, [B

    .line 175
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 176
    nop

    .line 177
    nop

    .line 178
    const/4 v5, 0x0

    move-object v9, v0

    move v6, v5

    move v7, v6

    move v8, v7

    move v10, v8

    .line 180
    :goto_17
    if-nez v6, :cond_10d

    .line 181
    const/high16 v11, 0x400000

    sub-int v12, v11, v7

    add-int/lit8 v13, v12, 0x1

    const/4 v14, 0x1

    :try_start_20
    invoke-static {v2, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    move-object/from16 v15, p0

    invoke-virtual {v15, v3, v5, v13}, Ljava/io/InputStream;->read([BII)I

    move-result v13

    .line 182
    if-gez v13, :cond_2e

    goto/16 :goto_10d

    .line 183
    :cond_2e
    add-int v0, v7, v13

    if-le v0, v11, :cond_37

    .line 184
    iput-boolean v14, v1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->inputCut:Z

    .line 185
    nop

    .line 186
    move v6, v14

    goto :goto_38

    .line 183
    :cond_37
    move v12, v13

    .line 188
    :goto_38
    add-int/2addr v7, v12

    .line 189
    move v0, v5

    :goto_3a
    if-ge v0, v12, :cond_102

    .line 190
    aget-byte v11, v3, v0

    and-int/lit16 v11, v11, 0xff

    int-to-char v11, v11

    .line 191
    const/16 v13, 0xa

    if-eq v11, v13, :cond_55

    .line 192
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v13

    const/16 v2, 0x3e8

    if-ge v13, v2, :cond_52

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_fa

    .line 193
    :cond_52
    move v8, v14

    goto/16 :goto_fa

    .line 195
    :cond_55
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 196
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 197
    if-eqz v8, :cond_64

    .line 198
    nop

    .line 199
    iput-boolean v14, v1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->linesCut:Z

    .line 200
    move v8, v5

    goto/16 :goto_fa

    .line 203
    :cond_64
    const-string v11, "----- end "

    invoke-virtual {v2, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_6d

    return-object v1

    .line 204
    :cond_6d
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_76

    .line 205
    const/4 v9, 0x0

    goto/16 :goto_fa

    .line 206
    :cond_76
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v11

    const/16 v13, 0x22

    if-ne v11, v13, :cond_f5

    .line 207
    sget-object v9, Lcom/samsung/android/settings/extended/ui/K4Anr;->HEADER:Ljava/util/regex/Pattern;

    invoke-virtual {v9, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 208
    nop

    .line 209
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v9

    if-nez v9, :cond_8c

    goto :goto_93

    .line 210
    :cond_8c
    const/16 v9, 0x1f4

    if-ne v10, v9, :cond_95

    .line 211
    iput-boolean v14, v1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->threadsCut:Z

    .line 212
    nop

    .line 189
    :goto_93
    const/4 v9, 0x0

    goto :goto_fa

    .line 214
    :cond_95
    add-int/lit8 v10, v10, 0x1

    .line 215
    invoke-virtual {v2, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    const/4 v11, 0x3

    invoke-virtual {v2, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    .line 216
    const/4 v13, 0x2

    invoke-virtual {v2, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v16

    if-nez v16, :cond_a9

    const/4 v2, -0x1

    goto :goto_b1

    :cond_a9
    invoke-virtual {v2, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 217
    :goto_b1
    new-instance v13, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;

    sget-object v5, Lcom/samsung/android/settings/extended/ui/K4Anr;->THREAD_NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-eqz v5, :cond_c1

    move-object v5, v9

    goto :goto_c3

    :cond_c1
    const-string v5, "other-thread"

    .line 218
    :goto_c3
    if-nez v11, :cond_c8

    const-string v11, "not_attached"

    goto :goto_d7

    :cond_c8
    sget-object v14, Lcom/samsung/android/settings/extended/ui/K4Anr;->STATE:Ljava/util/regex/Pattern;

    invoke-virtual {v14, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v14

    invoke-virtual {v14}, Ljava/util/regex/Matcher;->matches()Z

    move-result v14

    if-eqz v14, :cond_d5

    goto :goto_d7

    :cond_d5
    const-string v11, "unknown"

    :goto_d7
    invoke-direct {v13, v5, v2, v11}, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 219
    if-ltz v2, :cond_e5

    iget-object v5, v1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->byTid:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v5, v2, v13}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    :cond_e5
    iget-object v2, v1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->main:Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;

    if-nez v2, :cond_f3

    const-string v2, "main"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f3

    iput-object v13, v1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->main:Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;

    .line 221
    :cond_f3
    move-object v9, v13

    goto :goto_fa

    :cond_f5
    if-eqz v9, :cond_fa

    .line 222
    invoke-static {v9, v2}, Lcom/samsung/android/settings/extended/ui/K4Anr;->stackLine(Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;Ljava/lang/String;)V
    :try_end_fa
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_fa} :catch_108
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_fa} :catch_108

    .line 189
    :cond_fa
    :goto_fa
    add-int/lit8 v0, v0, 0x1

    const/16 v2, 0x2000

    const/4 v5, 0x0

    const/4 v14, 0x1

    goto/16 :goto_3a

    .line 225
    :cond_102
    const/4 v0, 0x0

    const/16 v2, 0x2000

    const/4 v5, 0x0

    goto/16 :goto_17

    .line 226
    :catch_108
    move-exception v0

    .line 227
    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->readError:Z

    goto :goto_10e

    .line 228
    :cond_10d
    :goto_10d
    nop

    .line 229
    :goto_10e
    return-object v1
.end method

.method static reason(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 144
    if-eqz p0, :cond_58

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_58

    .line 145
    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x258

    if-le v0, v2, :cond_17

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_18

    :cond_17
    move-object v0, p0

    .line 146
    :goto_18
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 147
    sget-object v4, Lcom/samsung/android/settings/extended/ui/K4Anr;->REASON:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 148
    nop

    .line 149
    :goto_24
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_41

    .line 150
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->start()I

    move-result v5

    invoke-virtual {v0, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/samsung/android/settings/extended/ui/K4Anr;->gap(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 151
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->end()I

    move-result v1

    goto :goto_24

    .line 154
    :cond_41
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/samsung/android/settings/extended/ui/K4Anr;->gap(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 155
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-le p0, v2, :cond_53

    const-string p0, " (cut)"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    :cond_53
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 144
    :cond_58
    :goto_58
    const-string p0, "none"

    return-object p0
.end method

.method static report(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "K4ANR v1\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 98
    const-string v1, "systemui"

    const-string v2, "com.android.systemui"

    invoke-static {v0, p0, v1, v2}, Lcom/samsung/android/settings/extended/ui/K4Anr;->section(Ljava/lang/StringBuilder;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    const-string v1, "settings"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, p0, v1, v2}, Lcom/samsung/android/settings/extended/ui/K4Anr;->section(Ljava/lang/StringBuilder;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static section(Ljava/lang/StringBuilder;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    .line 104
    const/16 v0, 0x5b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "]\n"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    nop

    .line 107
    :try_start_10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 108
    const-class p2, Landroid/app/ActivityManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    .line 109
    const/4 p2, 0x0

    invoke-virtual {p1, p3, p2, p2}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object p1

    .line 108
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    :goto_26
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_61

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ApplicationExitInfo;

    .line 110
    invoke-virtual {v2}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v3

    .line 111
    invoke-virtual {v2}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v5

    const/4 v6, 0x6

    if-ne v5, v6, :cond_60

    invoke-static {v2, p3}, Lcom/samsung/android/settings/extended/ui/K4Exits;->helper(Landroid/app/ApplicationExitInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_60

    sub-long v5, v0, v3

    const-wide/32 v7, 0x5265c00

    cmp-long v5, v5, v7

    if-gtz v5, :cond_60

    sub-long v5, v3, v0

    const-wide/32 v7, 0x493e0

    cmp-long v5, v5, v7

    if-gtz v5, :cond_60

    if-eqz p2, :cond_5f

    .line 113
    invoke-virtual {p2}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v5
    :try_end_5b
    .catch Ljava/lang/SecurityException; {:try_start_10 .. :try_end_5b} :catch_e0
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_5b} :catch_d9
    .catch Ljava/lang/LinkageError; {:try_start_10 .. :try_end_5b} :catch_d9

    cmp-long v3, v3, v5

    if-lez v3, :cond_60

    :cond_5f
    move-object p2, v2

    .line 114
    :cond_60
    goto :goto_26

    .line 121
    :cond_61
    nop

    .line 122
    if-nez p2, :cond_6a

    .line 123
    const-string p1, "status=no_anr_in_24h\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    return-void

    .line 126
    :cond_6a
    const-string p1, "status=anr\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    :try_start_6f
    const-string p1, "time_utc="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochSecond(J)Ljava/time/Instant;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 p3, 0xa

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 129
    const-string p1, "reason="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Anr;->reason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_9e
    .catch Ljava/lang/RuntimeException; {:try_start_6f .. :try_end_9e} :catch_9f
    .catch Ljava/lang/LinkageError; {:try_start_6f .. :try_end_9e} :catch_9f

    .line 132
    goto :goto_a5

    .line 130
    :catch_9f
    move-exception p1

    .line 131
    const-string p1, "reason=unavailable\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    :goto_a5
    :try_start_a5
    invoke-virtual {p2}, Landroid/app/ApplicationExitInfo;->getTraceInputStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_a9
    .catch Ljava/lang/SecurityException; {:try_start_a5 .. :try_end_a9} :catch_d1
    .catch Ljava/io/IOException; {:try_start_a5 .. :try_end_a9} :catch_ca
    .catch Ljava/lang/RuntimeException; {:try_start_a5 .. :try_end_a9} :catch_ca
    .catch Ljava/lang/LinkageError; {:try_start_a5 .. :try_end_a9} :catch_ca

    .line 134
    if-nez p1, :cond_b1

    :try_start_ab
    const-string p2, "trace=none_kept\n"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_b8

    .line 135
    :cond_b1
    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/K4Anr;->parse(Ljava/io/InputStream;)Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/samsung/android/settings/extended/ui/K4Anr;->write(Ljava/lang/StringBuilder;Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;)V
    :try_end_b8
    .catchall {:try_start_ab .. :try_end_b8} :catchall_be

    .line 136
    :goto_b8
    if-eqz p1, :cond_d7

    :try_start_ba
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_bd
    .catch Ljava/lang/SecurityException; {:try_start_ba .. :try_end_bd} :catch_d1
    .catch Ljava/io/IOException; {:try_start_ba .. :try_end_bd} :catch_ca
    .catch Ljava/lang/RuntimeException; {:try_start_ba .. :try_end_bd} :catch_ca
    .catch Ljava/lang/LinkageError; {:try_start_ba .. :try_end_bd} :catch_ca

    goto :goto_d7

    .line 133
    :catchall_be
    move-exception p2

    if-eqz p1, :cond_c9

    :try_start_c1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_c4
    .catchall {:try_start_c1 .. :try_end_c4} :catchall_c5

    goto :goto_c9

    :catchall_c5
    move-exception p1

    :try_start_c6
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c9
    :goto_c9
    throw p2
    :try_end_ca
    .catch Ljava/lang/SecurityException; {:try_start_c6 .. :try_end_ca} :catch_d1
    .catch Ljava/io/IOException; {:try_start_c6 .. :try_end_ca} :catch_ca
    .catch Ljava/lang/RuntimeException; {:try_start_c6 .. :try_end_ca} :catch_ca
    .catch Ljava/lang/LinkageError; {:try_start_c6 .. :try_end_ca} :catch_ca

    .line 138
    :catch_ca
    move-exception p1

    .line 139
    const-string p1, "trace=unreadable\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_d8

    .line 136
    :catch_d1
    move-exception p1

    .line 137
    const-string p1, "trace=no_permission\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    :cond_d7
    :goto_d7
    nop

    .line 141
    :goto_d8
    return-void

    .line 118
    :catch_d9
    move-exception p1

    .line 119
    const-string p1, "status=history_unavailable\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    return-void

    .line 115
    :catch_e0
    move-exception p1

    .line 116
    const-string p1, "status=no_permission\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    return-void
.end method

.method private static stackLine(Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;Ljava/lang/String;)V
    .registers 10

    .line 234
    nop

    .line 235
    nop

    .line 236
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->FRAME:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const-string v2, ")"

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_67

    .line 237
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 238
    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4Anr;->SYSTEM_NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    .line 239
    if-eqz v1, :cond_48

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "at "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4a

    :cond_48
    const-string v0, "at <other code>"

    .line 240
    :goto_4a
    const-string v2, "android.os.BinderProxy.transact"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_55

    .line 241
    iput-boolean v4, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->transact:Z

    goto :goto_64

    .line 242
    :cond_55
    iget-boolean v2, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->transact:Z

    if-eqz v2, :cond_64

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->binderCall:Ljava/lang/String;

    if-nez v2, :cond_64

    .line 243
    if-eqz v1, :cond_60

    goto :goto_62

    :cond_60
    const-string p1, "<other code>"

    :goto_62
    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->binderCall:Ljava/lang/String;

    .line 245
    :cond_64
    :goto_64
    move v3, v4

    goto/16 :goto_1b2

    :cond_67
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->NATIVE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const-string v5, ""

    const/4 v6, 0x3

    const/4 v7, 0x4

    if-eqz v1, :cond_fe

    .line 246
    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4Anr;->LIBRARY:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4Anr;->SYMBOL:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 247
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    .line 248
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 249
    if-eqz v6, :cond_9e

    invoke-virtual {p1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_a0

    :cond_9e
    const-string p1, "<other library>"

    .line 250
    :goto_a0
    if-eqz v6, :cond_d1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_d1

    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " ("

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "+"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_d1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "native: #"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pc "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 251
    goto/16 :goto_1b1

    :cond_fe
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Anr;->LOCK:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_1b0

    .line 252
    nop

    .line 253
    invoke-virtual {p1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/samsung/android/settings/extended/ui/K4Anr;->className(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 254
    invoke-virtual {p1, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_122

    goto :goto_143

    :cond_122
    invoke-virtual {p1, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/samsung/android/settings/extended/ui/K4Anr;->className(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "<"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ">"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_143
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "- "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " <"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "> (a "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 255
    const/4 v1, 0x5

    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1b2

    .line 256
    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " held by thread "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 257
    iget v2, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->holder:I

    if-gez v2, :cond_1b2

    const-string v2, "waiting to lock"

    invoke-virtual {p1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b2

    .line 258
    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->holder:I

    goto :goto_1b2

    .line 251
    :cond_1b0
    const/4 v0, 0x0

    :goto_1b1
    move v3, v4

    .line 262
    :cond_1b2
    :goto_1b2
    if-nez v0, :cond_1b5

    return-void

    .line 263
    :cond_1b5
    if-eqz v3, :cond_1be

    iget p1, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->frames:I

    const/16 v1, 0x30

    if-ne p1, v1, :cond_1c7

    goto :goto_1c4

    :cond_1be
    iget p1, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->locks:I

    const/16 v1, 0x20

    if-ne p1, v1, :cond_1c7

    .line 264
    :goto_1c4
    iput-boolean v4, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->cut:Z

    .line 265
    return-void

    .line 267
    :cond_1c7
    if-eqz v3, :cond_1cf

    iget p1, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->frames:I

    add-int/2addr p1, v4

    iput p1, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->frames:I

    goto :goto_1d4

    :cond_1cf
    iget p1, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->locks:I

    add-int/2addr p1, v4

    iput p1, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->locks:I

    .line 268
    :goto_1d4
    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->lines:Ljava/util/List;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 269
    return-void
.end method

.method private static write(Ljava/lang/StringBuilder;Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;)V
    .registers 9

    .line 276
    iget-object v0, p1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->main:Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;

    if-nez v0, :cond_a

    .line 277
    const-string p1, "trace=unreadable\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 278
    return-void

    .line 280
    :cond_a
    const-string v0, "trace="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->readError:Z

    if-eqz v1, :cond_17

    const-string v1, "partial_read_error"

    goto :goto_19

    :cond_17
    const-string v1, "read"

    :goto_19
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 281
    iget-boolean v0, p1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->inputCut:Z

    if-eqz v0, :cond_37

    const-string v0, "cut=input_over_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/high16 v2, 0x400000

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "_bytes\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 282
    :cond_37
    iget-boolean v0, p1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->linesCut:Z

    if-eqz v0, :cond_40

    const-string v0, "cut=long_lines\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 283
    :cond_40
    iget-boolean v0, p1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->threadsCut:Z

    if-eqz v0, :cond_53

    const-string v0, "cut=threads_over_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x1f4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 284
    :cond_53
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    .line 285
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 286
    iget-object v3, p1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->main:Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;

    .line 288
    :goto_5e
    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 289
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "thread="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v3, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " tid="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 290
    iget v5, v3, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->tid:I

    if-gez v5, :cond_7b

    const-string v5, "none"

    goto :goto_81

    :cond_7b
    iget v5, v3, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->tid:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    :goto_81
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 291
    const-string v5, " state="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v3, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->state:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 292
    iget-object v5, v3, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->binderCall:Ljava/lang/String;

    if-eqz v5, :cond_a8

    const-string v5, "binder_call="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v3, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->binderCall:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 293
    :cond_a8
    iget-object v5, v3, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->lines:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_ae
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_ae

    .line 294
    :cond_c2
    iget-boolean v5, v3, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->cut:Z

    if-eqz v5, :cond_cb

    const-string v5, "cut=frames\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    :cond_cb
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    sub-int/2addr v5, v0

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    add-int/2addr v5, v6

    const/16 v6, 0x2ee0

    if-le v5, v6, :cond_f2

    .line 297
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    sub-int/2addr p1, v0

    sub-int/2addr v6, p1

    .line 298
    const-string p1, "\n"

    invoke-virtual {v4, p1, v6}, Ljava/lang/StringBuilder;->lastIndexOf(Ljava/lang/String;I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0, v4, v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "cut=size\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 299
    return-void

    .line 301
    :cond_f2
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 302
    iget v4, v3, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->holder:I

    if-gez v4, :cond_fa

    return-void

    .line 303
    :cond_fa
    iget-object v4, p1, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->byTid:Ljava/util/Map;

    iget v5, v3, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->holder:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;

    .line 304
    if-nez v4, :cond_11a

    .line 305
    const-string p1, "chain=holder_not_in_trace tid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p1, v3, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->holder:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 306
    return-void

    .line 308
    :cond_11a
    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_130

    .line 309
    const-string p1, "chain=lock_cycle back_to_tid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p1, v4, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->tid:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 310
    return-void

    .line 312
    :cond_130
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v3

    const/16 v5, 0x8

    if-ne v3, v5, :cond_13e

    .line 313
    const-string p1, "cut=lock_chain\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    return-void

    .line 316
    :cond_13e
    nop

    .line 317
    move-object v3, v4

    goto/16 :goto_5e
.end method
