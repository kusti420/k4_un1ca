.class final Lcom/samsung/android/settings/extended/ui/K4Freeze;
.super Ljava/lang/Object;
.source "K4Freeze.java"


# static fields
.field private static final CAP:I = 0x400000

.field private static final CONSUMER:Ljava/util/regex/Pattern;

.field private static final CONSUMERS:Ljava/util/regex/Pattern;

.field private static final CURRENT:Ljava/util/regex/Pattern;

.field private static final FOCUSED:Ljava/util/regex/Pattern;

.field private static final NA:Ljava/lang/String; = "unavailable"

.field private static final RECT:Ljava/util/regex/Pattern;

.field private static final RESUMED:Ljava/util/regex/Pattern;

.field private static final RESUMED_LINE:Ljava/util/regex/Pattern;

.field private static final SIZE:Ljava/util/regex/Pattern;

.field private static final TOP:I = 0x8

.field private static final WINDOW:Ljava/util/regex/Pattern;

.field static boxMillis:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 19
    const-wide/16 v0, 0x1388

    sput-wide v0, Lcom/samsung/android/settings/extended/ui/K4Freeze;->boxMillis:J

    .line 112
    const-string v0, "displayId=0, name=\'(.*)\'"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Freeze;->FOCUSED:Ljava/util/regex/Pattern;

    .line 113
    const-string v0, "logicalSize=([0-9]{1,6})x([0-9]{1,6})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Freeze;->SIZE:Ljava/util/regex/Pattern;

    .line 114
    const-string v0, "[0-9]+: name=(.*?), id=[0-9-]+, .*?inputConfig=([A-Z0-9_x |]*),.*?touchableRegion=([^a-zA-Z]*|<empty>)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Freeze;->WINDOW:Ljava/util/regex/Pattern;

    .line 116
    const-string v0, "\\[(-?[0-9]{1,7}),(-?[0-9]{1,7})\\]\\[(-?[0-9]{1,7}),(-?[0-9]{1,7})\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Freeze;->RECT:Ljava/util/regex/Pattern;

    .line 185
    const-string v0, "(?m)^ *mCurrentFocus=(?:null|Window\\{[0-9a-f]+ u[0-9]+ (.*?)(?: EXITING)?\\})$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Freeze;->CURRENT:Ljava/util/regex/Pattern;

    .line 187
    const-string v0, "(?m)^ *InputConsumers:\n((?: +name=.*\n)*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Freeze;->CONSUMERS:Ljava/util/regex/Pattern;

    .line 188
    const-string v0, "name=([A-Za-z0-9_]+) "

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Freeze;->CONSUMER:Ljava/util/regex/Pattern;

    .line 218
    const-string v0, "(?m)^ *(?:topResumedActivity=|Resumed: |ResumedActivity: )ActivityRecord\\{[0-9a-f]+ u[0-9]+ ([^ /}]+/[^ }]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Freeze;->RESUMED:Ljava/util/regex/Pattern;

    .line 221
    const-string v0, "(?m)^ *(?:topResumedActivity=|Resumed: |ResumedActivity: )(?!null *$)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Freeze;->RESUMED_LINE:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static varargs dump(Ljava/io/File;[Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 40
    array-length v0, p1

    const/4 v1, 0x3

    add-int/2addr v0, v1

    new-array v0, v0, [Ljava/lang/String;

    .line 41
    new-instance v2, Ljava/io/File;

    const-string v3, "system/bin/dumpsys"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    aput-object p0, v0, v2

    .line 42
    const-string p0, "-t"

    const/4 v3, 0x1

    aput-object p0, v0, v3

    .line 43
    const/4 p0, 0x2

    const-string v4, "3"

    aput-object v4, v0, p0

    .line 44
    array-length p0, p1

    invoke-static {p1, v2, v0, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 45
    nop

    .line 47
    const/4 p0, 0x0

    :try_start_23
    new-instance p1, Ljava/lang/ProcessBuilder;

    invoke-direct {p1, v0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_30} :catch_94
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_30} :catch_94
    .catch Ljava/lang/InterruptedException; {:try_start_23 .. :try_end_30} :catch_7d
    .catchall {:try_start_23 .. :try_end_30} :catchall_78

    .line 48
    nop

    .line 49
    :try_start_31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 50
    new-array v1, v3, [Z

    aput-boolean v2, v1, v2

    .line 51
    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Lcom/samsung/android/settings/extended/ui/K4Freeze$$ExternalSyntheticLambda0;

    invoke-direct {v5, p1, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Freeze$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Process;Ljava/lang/StringBuilder;[Z)V

    const-string v6, "k4-freeze"

    invoke-direct {v4, v5, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 62
    invoke-virtual {v4, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 63
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 64
    sget-wide v5, Lcom/samsung/android/settings/extended/ui/K4Freeze;->boxMillis:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/Thread;->join(J)V

    .line 66
    invoke-virtual {v4}, Ljava/lang/Thread;->isAlive()Z

    move-result v3

    if-nez v3, :cond_6e

    aget-boolean v1, v1, v2

    if-eqz v1, :cond_6e

    const-string v1, "DUMP TIMEOUT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_64

    goto :goto_6e

    .line 67
    :cond_64
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_68
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_68} :catch_76
    .catch Ljava/lang/RuntimeException; {:try_start_31 .. :try_end_68} :catch_76
    .catch Ljava/lang/InterruptedException; {:try_start_31 .. :try_end_68} :catch_74
    .catchall {:try_start_31 .. :try_end_68} :catchall_8d

    .line 74
    if-eqz p1, :cond_6d

    invoke-virtual {p1}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 67
    :cond_6d
    return-object p0

    .line 74
    :cond_6e
    :goto_6e
    if-eqz p1, :cond_73

    invoke-virtual {p1}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 66
    :cond_73
    return-object p0

    .line 70
    :catch_74
    move-exception v0

    goto :goto_7f

    .line 68
    :catch_76
    move-exception v0

    goto :goto_96

    .line 74
    :catchall_78
    move-exception p1

    move-object v7, p1

    move-object p1, p0

    move-object p0, v7

    goto :goto_8e

    .line 70
    :catch_7d
    move-exception p1

    move-object p1, p0

    .line 71
    :goto_7f
    :try_start_7f
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_86
    .catchall {:try_start_7f .. :try_end_86} :catchall_8d

    .line 72
    nop

    .line 74
    if-eqz p1, :cond_8c

    invoke-virtual {p1}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 72
    :cond_8c
    return-object p0

    .line 74
    :catchall_8d
    move-exception p0

    :goto_8e
    if-eqz p1, :cond_93

    invoke-virtual {p1}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 75
    :cond_93
    throw p0

    .line 68
    :catch_94
    move-exception p1

    move-object p1, p0

    .line 69
    :goto_96
    nop

    .line 74
    if-eqz p1, :cond_9c

    invoke-virtual {p1}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 69
    :cond_9c
    return-object p0
.end method

.method private static input(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 33

    .line 123
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 124
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 125
    nop

    .line 126
    nop

    .line 127
    if-nez v1, :cond_f

    const/4 v3, -0x1

    goto :goto_15

    :cond_f
    const-string v3, "Input Dispatcher State:"

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 128
    :goto_15
    const-string v4, "freeze_top"

    const-string v5, "none"

    const-string v6, "unavailable"

    if-ltz v3, :cond_247

    .line 129
    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 130
    nop

    .line 131
    nop

    .line 132
    array-length v3, v1

    move-object v11, v6

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    :goto_38
    if-ge v10, v3, :cond_241

    aget-object v22, v1, v10

    .line 133
    const-wide/16 v23, 0x0

    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 134
    const-string v9, "<none>"

    const/4 v7, 0x1

    if-eqz v14, :cond_68

    .line 135
    sget-object v14, Lcom/samsung/android/settings/extended/ui/K4Freeze;->FOCUSED:Ljava/util/regex/Pattern;

    invoke-virtual {v14, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v14

    .line 136
    invoke-virtual {v14}, Ljava/util/regex/Matcher;->matches()Z

    move-result v25

    if-eqz v25, :cond_60

    invoke-virtual {v14, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->unhashed(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_67

    :cond_60
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_67

    move-object v11, v5

    .line 137
    :cond_67
    :goto_67
    const/4 v14, 0x0

    .line 139
    :cond_68
    const-string v7, "FocusedWindows:"

    invoke-virtual {v8, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_79

    .line 140
    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_78

    move-object v11, v5

    goto :goto_79

    :cond_78
    const/4 v14, 0x1

    .line 142
    :cond_79
    :goto_79
    const-string v7, "Display: "

    invoke-virtual {v8, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_89

    const-string v7, "Display: 0"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    const/16 v17, 0x0

    .line 143
    :cond_89
    sget-object v7, Lcom/samsung/android/settings/extended/ui/K4Freeze;->SIZE:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 144
    if-eqz v16, :cond_a9

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v25

    if-eqz v25, :cond_a9

    .line 145
    const/4 v9, 0x1

    invoke-virtual {v7, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v18 .. v18}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v18

    .line 146
    const/4 v9, 0x2

    invoke-virtual {v7, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v20

    .line 148
    :cond_a9
    if-eqz v16, :cond_c4

    const-string v7, "Windows:"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c4

    cmp-long v7, v18, v23

    if-lez v7, :cond_b9

    const/4 v13, 0x1

    goto :goto_ba

    :cond_b9
    const/4 v13, 0x0

    :goto_ba
    move-object/from16 v26, v1

    move/from16 v27, v3

    move-object/from16 v25, v5

    move/from16 v17, v13

    goto/16 :goto_237

    .line 149
    :cond_c4
    if-nez v17, :cond_ce

    move-object/from16 v26, v1

    move/from16 v27, v3

    move-object/from16 v25, v5

    goto/16 :goto_237

    .line 151
    :cond_ce
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_f2

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Ljava/lang/Character;->isLetter(C)Z

    move-result v7

    if-eqz v7, :cond_f3

    const-string v7, "transform"

    invoke-virtual {v8, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_f3

    .line 152
    nop

    .line 153
    move-object/from16 v26, v1

    move/from16 v27, v3

    move-object/from16 v25, v5

    move/from16 v17, v9

    goto/16 :goto_237

    .line 151
    :cond_f2
    const/4 v9, 0x0

    .line 155
    :cond_f3
    sget-object v7, Lcom/samsung/android/settings/extended/ui/K4Freeze;->WINDOW:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 156
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->lookingAt()Z

    move-result v8

    if-nez v8, :cond_107

    move-object/from16 v26, v1

    move/from16 v27, v3

    move-object/from16 v25, v5

    goto/16 :goto_237

    .line 157
    :cond_107
    const/4 v8, 0x2

    invoke-virtual {v7, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    .line 158
    const-string v8, "NOT_VISIBLE"

    invoke-virtual {v9, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_231

    const-string v8, "NOT_TOUCHABLE"

    invoke-virtual {v9, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_231

    .line 159
    const-string v8, "NO_INPUT_CHANNEL"

    invoke-virtual {v9, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_22a

    const-string v8, "SPY"

    invoke-virtual {v9, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_134

    move-object/from16 v26, v1

    move/from16 v27, v3

    move-object/from16 v25, v5

    goto/16 :goto_237

    .line 160
    :cond_134
    sget-object v8, Lcom/samsung/android/settings/extended/ui/K4Freeze;->RECT:Ljava/util/regex/Pattern;

    move-object/from16 v26, v1

    const/4 v1, 0x3

    move/from16 v27, v3

    invoke-virtual {v7, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 161
    const/4 v8, 0x0

    const/16 v28, 0x0

    .line 162
    :goto_146
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v29

    if-eqz v29, :cond_189

    .line 163
    nop

    .line 164
    const/4 v8, 0x1

    invoke-virtual {v3, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v29

    invoke-static/range {v29 .. v29}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v29

    cmp-long v8, v29, v23

    if-gtz v8, :cond_182

    const/4 v8, 0x2

    invoke-virtual {v3, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v25

    invoke-static/range {v25 .. v25}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v29

    cmp-long v25, v29, v23

    if-gtz v25, :cond_183

    .line 165
    invoke-virtual {v3, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v25

    invoke-static/range {v25 .. v25}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v29

    cmp-long v25, v29, v18

    if-ltz v25, :cond_183

    const/4 v1, 0x4

    invoke-virtual {v3, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v29

    cmp-long v1, v29, v20

    if-ltz v1, :cond_183

    const/4 v1, 0x1

    goto :goto_184

    .line 164
    :cond_182
    const/4 v8, 0x2

    .line 165
    :cond_183
    const/4 v1, 0x0

    :goto_184
    or-int v28, v28, v1

    const/4 v1, 0x3

    const/4 v8, 0x1

    goto :goto_146

    .line 167
    :cond_189
    if-nez v8, :cond_18f

    move-object/from16 v25, v5

    goto/16 :goto_237

    .line 168
    :cond_18f
    const/16 v1, 0x8

    if-ne v12, v1, :cond_198

    move-object/from16 v25, v5

    const/4 v15, 0x1

    goto/16 :goto_237

    .line 169
    :cond_198
    const-string v1, "TRUSTED_OVERLAY"

    invoke-virtual {v9, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    .line 170
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->unhashed(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 172
    if-nez v1, :cond_1db

    invoke-virtual {v7, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x2f

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-gez v7, :cond_1db

    const-string v7, "shade"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1d9

    const-string v7, "statusbar"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1d9

    .line 173
    const-string v7, "navbar"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1d9

    const-string v7, "systemui"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1db

    :cond_1d9
    const-string v3, "other"

    .line 174
    :cond_1db
    add-int/lit8 v12, v12, 0x1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    if-eqz v28, :cond_1f3

    const-string v8, "_full"

    goto :goto_1f5

    :cond_1f3
    const-string v8, "_part"

    .line 175
    :goto_1f5
    move/from16 p1, v1

    const-string v1, "NOT_FOCUSABLE"

    invoke-virtual {v9, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_202

    const-string v1, "_nofocus"

    goto :goto_204

    :cond_202
    const-string v1, "_focus"

    .line 176
    :goto_204
    if-eqz p1, :cond_209

    const-string v9, "_overlay"

    goto :goto_20b

    :cond_209
    const-string v9, "_window"

    :goto_20b
    move-object/from16 v25, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 174
    invoke-static {v2, v7, v1}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_237

    .line 159
    :cond_22a
    move-object/from16 v26, v1

    move/from16 v27, v3

    move-object/from16 v25, v5

    goto :goto_237

    .line 158
    :cond_231
    move-object/from16 v26, v1

    move/from16 v27, v3

    move-object/from16 v25, v5

    .line 132
    :goto_237
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v5, v25

    move-object/from16 v1, v26

    move/from16 v3, v27

    goto/16 :goto_38

    :cond_241
    move-object/from16 v25, v5

    move v7, v12

    move/from16 v22, v13

    goto :goto_24e

    .line 128
    :cond_247
    move-object/from16 v25, v5

    move-object v11, v6

    const/4 v7, 0x0

    const/4 v15, 0x0

    const/16 v22, 0x0

    .line 179
    :goto_24e
    const-string v1, "freeze_input_focus"

    invoke-static {v0, v1, v11}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    if-nez v7, :cond_25e

    if-eqz v22, :cond_25a

    move-object/from16 v5, v25

    goto :goto_25b

    :cond_25a
    move-object v5, v6

    :goto_25b
    invoke-static {v0, v4, v5}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    :cond_25e
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 182
    if-eqz v15, :cond_26a

    const-string v1, "freeze_top_more"

    const-string v2, "yes"

    invoke-static {v0, v1, v2}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    :cond_26a
    return-void
.end method

.method private static join(Ljava/lang/Iterable;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 237
    const-string v0, "_"

    invoke-static {v0, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$dump$0(Ljava/lang/Process;Ljava/lang/StringBuilder;[Z)V
    .registers 9

    .line 52
    :try_start_0
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_b} :catch_40
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_b} :catch_40
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_b} :catch_40

    .line 53
    const/16 v1, 0x2000

    :try_start_d
    new-array v1, v1, [C

    .line 55
    :goto_f
    invoke-virtual {v0, v1}, Ljava/io/Reader;->read([C)I

    move-result v2

    const/4 v3, 0x0

    if-ltz v2, :cond_27

    .line 56
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v4
    :try_end_1a
    .catchall {:try_start_d .. :try_end_1a} :catchall_36

    add-int/2addr v4, v2

    const/high16 v5, 0x400000

    if-le v4, v5, :cond_23

    .line 60
    :try_start_1f
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_22} :catch_40
    .catch Ljava/lang/RuntimeException; {:try_start_1f .. :try_end_22} :catch_40
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_22} :catch_40

    .line 56
    return-void

    .line 57
    :cond_23
    :try_start_23
    invoke-virtual {p1, v1, v3, v2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_f

    .line 59
    :cond_27
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    move-result p0

    if-nez p0, :cond_2f

    const/4 p0, 0x1

    goto :goto_30

    :cond_2f
    move p0, v3

    :goto_30
    aput-boolean p0, p2, v3
    :try_end_32
    .catchall {:try_start_23 .. :try_end_32} :catchall_36

    .line 60
    :try_start_32
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_35} :catch_40
    .catch Ljava/lang/RuntimeException; {:try_start_32 .. :try_end_35} :catch_40
    .catch Ljava/lang/InterruptedException; {:try_start_32 .. :try_end_35} :catch_40

    goto :goto_41

    .line 52
    :catchall_36
    move-exception p0

    :try_start_37
    invoke-virtual {v0}, Ljava/io/Reader;->close()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_3b

    goto :goto_3f

    :catchall_3b
    move-exception p1

    :try_start_3c
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3f
    throw p0
    :try_end_40
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_40} :catch_40
    .catch Ljava/lang/RuntimeException; {:try_start_3c .. :try_end_40} :catch_40
    .catch Ljava/lang/InterruptedException; {:try_start_3c .. :try_end_40} :catch_40

    .line 60
    :catch_40
    move-exception p0

    .line 61
    :goto_41
    return-void
.end method

.method private static put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 23
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0x3d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 24
    return-void
.end method

.method private static resumed(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 6

    .line 225
    nop

    .line 226
    if-eqz p1, :cond_4a

    const-string v0, "Display #"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 227
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 228
    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4Freeze;->RESUMED:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 229
    :goto_16
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->size()I

    move-result v2

    const/4 v3, 0x3

    if-ge v2, v3, :cond_30

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 231
    :cond_30
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3b

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->join(Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    goto :goto_4c

    .line 232
    :cond_3b
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Freeze;->RESUMED_LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-nez p1, :cond_4a

    const-string p1, "none"

    goto :goto_4c

    .line 234
    :cond_4a
    const-string p1, "unavailable"

    :goto_4c
    const-string v0, "freeze_resumed"

    invoke-static {p0, v0, p1}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    return-void
.end method

.method static snapshot()Ljava/lang/String;
    .registers 2

    .line 26
    new-instance v0, Ljava/io/File;

    const-string v1, "/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->snapshot(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static snapshot(Ljava/io/File;)Ljava/lang/String;
    .registers 6

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 30
    const-string v1, "input"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->dump(Ljava/io/File;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->input(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 31
    const-string v1, "window"

    const-string v2, "displays"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->dump(Ljava/io/File;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->window(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 32
    const-string v1, "activities"

    const-string v2, "activity"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->dump(Ljava/io/File;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->resumed(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 33
    const-string v1, "com.android.systemui/.SystemUIService"

    const-string v3, "WMShell"

    const-string v4, "service"

    filled-new-array {v2, v4, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->dump(Ljava/io/File;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->transition(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "freeze_transition"

    invoke-static {v0, v1, p0}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static transition(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 241
    if-nez p0, :cond_4

    const/4 v0, -0x1

    goto :goto_a

    :cond_4
    const-string v0, "ShellTransitions"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 242
    :goto_a
    const-string v1, "unavailable"

    if-gez v0, :cond_f

    return-object v1

    .line 243
    :cond_f
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 244
    nop

    .line 245
    const/4 v0, 0x0

    move v2, v0

    move v3, v2

    move v4, v3

    :goto_1e
    add-int/lit8 v5, v0, 0x1

    array-length v6, p0

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-ge v5, v6, :cond_6f

    .line 246
    aget-object v0, p0, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    aget-object v6, p0, v5

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 247
    const-string v9, "Pending Transitions:"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const-string v10, "none"

    if-eqz v9, :cond_46

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    move v0, v8

    goto :goto_44

    :cond_43
    move v0, v7

    :goto_44
    move v2, v0

    goto :goto_58

    .line 248
    :cond_46
    const-string v9, "Ready-during-sync Transitions:"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    move v0, v8

    goto :goto_57

    :cond_56
    move v0, v7

    :goto_57
    move v3, v0

    .line 249
    :cond_58
    :goto_58
    const-string v0, "active="

    invoke-virtual {v6, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6d

    .line 250
    const-string v0, "active=null"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6a

    move v4, v7

    goto :goto_6d

    .line 251
    :cond_6a
    if-nez v4, :cond_6d

    move v4, v8

    .line 245
    :cond_6d
    :goto_6d
    move v0, v5

    goto :goto_1e

    .line 254
    :cond_6f
    if-eq v2, v7, :cond_7f

    if-eq v3, v7, :cond_7f

    if-ne v4, v7, :cond_76

    goto :goto_7f

    .line 255
    :cond_76
    if-ne v2, v8, :cond_7e

    if-ne v3, v8, :cond_7e

    if-ne v4, v8, :cond_7e

    const-string v1, "idle"

    :cond_7e
    return-object v1

    .line 254
    :cond_7f
    :goto_7f
    const-string p0, "running"

    return-object p0
.end method

.method private static unhashed(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 120
    const-string v0, "^[0-9a-f]{4,10} "

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static window(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 11

    .line 191
    nop

    .line 192
    const-string v0, "unavailable"

    if-eqz p1, :cond_98

    .line 193
    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4Freeze;->CURRENT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    move-object v2, v0

    .line 194
    :cond_c
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    const-string v4, "none"

    const/4 v5, 0x1

    if-eqz v3, :cond_2b

    .line 195
    invoke-virtual {v1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1d

    move-object v2, v4

    goto :goto_25

    :cond_1d
    invoke-virtual {v1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 196
    :goto_25
    invoke-virtual {v1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_c

    .line 198
    :cond_2b
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 199
    nop

    .line 200
    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4Freeze;->CONSUMERS:Ljava/util/regex/Pattern;

    invoke-virtual {v3, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    const/4 v6, 0x0

    .line 201
    :goto_38
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    if-eqz v7, :cond_7c

    .line 202
    nop

    .line 203
    sget-object v6, Lcom/samsung/android/settings/extended/ui/K4Freeze;->CONSUMER:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 204
    :goto_49
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    if-eqz v7, :cond_7a

    .line 205
    invoke-virtual {v6, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    .line 206
    const-string v8, "recents_animation_input_consumer"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5e

    const-string v7, "recents"

    goto :goto_76

    .line 207
    :cond_5e
    const-string v8, "pip_input_consumer"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_69

    const-string v7, "pip"

    goto :goto_76

    .line 208
    :cond_69
    const-string v8, "wallpaper_input_consumer"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_74

    const-string v7, "wallpaper"

    goto :goto_76

    :cond_74
    const-string v7, "other"

    .line 206
    :goto_76
    invoke-virtual {v1, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 209
    goto :goto_49

    .line 210
    :cond_7a
    move v6, v5

    goto :goto_38

    .line 212
    :cond_7c
    if-nez v6, :cond_8a

    const-string v3, "mCurrentFocus="

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_87

    goto :goto_8a

    :cond_87
    :goto_87
    move-object p1, v0

    move-object v0, v2

    goto :goto_99

    :cond_8a
    :goto_8a
    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_92

    move-object v0, v4

    goto :goto_87

    :cond_92
    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->join(Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    move-object v0, p1

    goto :goto_87

    .line 192
    :cond_98
    move-object p1, v0

    .line 214
    :goto_99
    const-string v1, "freeze_focus"

    invoke-static {p0, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    const-string v0, "freeze_consumers"

    invoke-static {p0, v0, p1}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    return-void
.end method

.method private static word(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 80
    const-string v0, "[Gesture Monitor]"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "monitor"

    return-object p0

    .line 81
    :cond_b
    const-string v0, "recents_animation_input_consumer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "recents_input"

    return-object p0

    .line 82
    :cond_16
    const-string v0, "pip_input_consumer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string p0, "pip_input"

    return-object p0

    .line 83
    :cond_21
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 84
    const-string v1, "recents"

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x4

    const-string v5, "other"

    const-string v6, "systemui"

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-gez v0, :cond_d5

    .line 85
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_13e

    :cond_3c
    goto/16 :goto_bc

    :sswitch_3e
    const-string v0, "Bouncer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    move v2, v4

    goto/16 :goto_bd

    :sswitch_49
    const-string v0, "com.android.systemui.ImageWallpaper"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    const/16 v2, 0xb

    goto/16 :goto_bd

    :sswitch_55
    const-string v0, "InputMethod"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    goto/16 :goto_bd

    :sswitch_5f
    const-string v0, "EdgeLightingWindow"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    const/16 v2, 0x9

    goto :goto_bd

    :sswitch_6a
    const-string v0, "SecondaryHomeHandle0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    const/16 v2, 0x8

    goto :goto_bd

    :sswitch_75
    const-string v0, "RecentsTransitionOverlay"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    const/4 v2, 0x5

    goto :goto_bd

    :sswitch_7f
    const-string v0, "StatusBar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    move v2, v9

    goto :goto_bd

    :sswitch_89
    const-string v0, "NavigationBar0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    move v2, v3

    goto :goto_bd

    :sswitch_93
    const-string v0, "ShellDropTarget"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    const/4 v2, 0x6

    goto :goto_bd

    :sswitch_9d
    const-string v0, "com.samsung.android.wallpaper.live.layered.LayeredWallpaperService"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    const/16 v2, 0xa

    goto :goto_bd

    :sswitch_a8
    const-string v0, "BackPanelController"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    const/4 v2, 0x7

    goto :goto_bd

    :sswitch_b2
    const-string v0, "NotificationShade"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    move v2, v8

    goto :goto_bd

    :goto_bc
    move v2, v7

    :goto_bd
    packed-switch v2, :pswitch_data_170

    .line 96
    return-object v5

    .line 95
    :pswitch_c1
    const-string p0, "wallpaper"

    return-object p0

    .line 93
    :pswitch_c4
    return-object v6

    .line 91
    :pswitch_c5
    return-object v1

    .line 90
    :pswitch_c6
    const-string p0, "bouncer"

    return-object p0

    .line 89
    :pswitch_c9
    const-string p0, "keyboard"

    return-object p0

    .line 88
    :pswitch_cc
    const-string p0, "navbar"

    return-object p0

    .line 87
    :pswitch_cf
    const-string p0, "statusbar"

    return-object p0

    .line 86
    :pswitch_d2
    const-string p0, "shade"

    return-object p0

    .line 99
    :cond_d5
    add-int/lit8 v10, v0, 0x1

    invoke-virtual {p0, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    .line 100
    invoke-virtual {p0, v8, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_18c

    :cond_e6
    goto :goto_118

    :sswitch_e7
    const-string v0, "com.sec.android.app.camera"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e6

    goto :goto_119

    :sswitch_f0
    const-string v0, "com.android.systemui"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e6

    move v2, v9

    goto :goto_119

    :sswitch_fa
    const-string v0, "com.android.settings"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e6

    move v2, v3

    goto :goto_119

    :sswitch_104
    const-string v0, "com.sec.android.app.launcher"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e6

    move v2, v8

    goto :goto_119

    :sswitch_10e
    const-string v0, "com.sec.android.gallery3d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e6

    move v2, v4

    goto :goto_119

    :goto_118
    move v2, v7

    :goto_119
    packed-switch v2, :pswitch_data_1a2

    .line 108
    return-object v5

    .line 107
    :pswitch_11d
    const-string p0, "gallery"

    return-object p0

    .line 106
    :pswitch_120
    const-string p0, "camera"

    return-object p0

    .line 105
    :pswitch_123
    const-string p0, "settings"

    return-object p0

    .line 104
    :pswitch_126
    return-object v6

    .line 102
    :pswitch_127
    const-string p0, "RecentsActivity"

    invoke-virtual {v10, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_130

    return-object v1

    .line 103
    :cond_130
    const-string p0, "CocktailBarService"

    invoke-virtual {v10, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_13b

    const-string p0, "edge_panel"

    goto :goto_13d

    :cond_13b
    const-string p0, "launcher"

    :goto_13d
    return-object p0

    :sswitch_data_13e
    .sparse-switch
        -0x739c101e -> :sswitch_b2
        -0x68da3b47 -> :sswitch_a8
        -0x4d1ee2f1 -> :sswitch_9d
        -0x4468ac70 -> :sswitch_93
        -0x318ed92f -> :sswitch_89
        -0x3f3095f -> :sswitch_7f
        0xb9d32c3 -> :sswitch_75
        0x26274b35 -> :sswitch_6a
        0x31123959 -> :sswitch_5f
        0x461d3d2b -> :sswitch_55
        0x50ad8466 -> :sswitch_49
        0x676972ca -> :sswitch_3e
    .end sparse-switch

    :pswitch_data_170
    .packed-switch 0x0
        :pswitch_d2
        :pswitch_cf
        :pswitch_cc
        :pswitch_c9
        :pswitch_c6
        :pswitch_c5
        :pswitch_c4
        :pswitch_c4
        :pswitch_c4
        :pswitch_c4
        :pswitch_c1
        :pswitch_c1
    .end packed-switch

    :sswitch_data_18c
    .sparse-switch
        -0x1310b466 -> :sswitch_10e
        0x1f29c336 -> :sswitch_104
        0x44f4b98f -> :sswitch_fa
        0x653aae6f -> :sswitch_f0
        0x72a8643b -> :sswitch_e7
    .end sparse-switch

    :pswitch_data_1a2
    .packed-switch 0x0
        :pswitch_127
        :pswitch_126
        :pswitch_123
        :pswitch_120
        :pswitch_11d
    .end packed-switch
.end method
