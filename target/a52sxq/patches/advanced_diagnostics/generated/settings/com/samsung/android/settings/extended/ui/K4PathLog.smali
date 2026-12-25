.class final Lcom/samsung/android/settings/extended/ui/K4PathLog;
.super Ljava/lang/Object;
.source "K4PathLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;,
        Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;
    }
.end annotation


# static fields
.field private static final BOOT:Ljava/util/regex/Pattern;

.field private static final CAUSE:Ljava/util/regex/Pattern;

.field private static final CLOSED:Ljava/util/regex/Pattern;

.field private static final DONE:Ljava/util/regex/Pattern;

.field private static final HAL:[Ljava/util/regex/Pattern;

.field private static final HAL_STEPS:[Ljava/lang/String;

.field private static final LINE:Ljava/util/regex/Pattern;

.field private static final LOST:Ljava/util/regex/Pattern;

.field static final MAX_CHARS:I = 0x1000000

.field private static final RECEIVED:Ljava/util/regex/Pattern;

.field private static final RESULT:Ljava/util/regex/Pattern;

.field private static final SENT:Ljava/util/regex/Pattern;

.field private static final START:Ljava/util/regex/Pattern;

.field private static final STEP:Ljava/util/regex/Pattern;

.field private static final STOPPED:Ljava/util/regex/Pattern;

.field static final TAGS:[Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$smsteps(Ljava/lang/String;)Ljava/util/List;
    .registers 1

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->steps(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 9

    .line 23
    const-string v0, "([0-9]{1,13})\t([a-z_]{1,20})\t([a-z0-9_]{1,40})\tunknown"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->STEP:Ljava/util/regex/Pattern;

    .line 109
    const-string v0, "\\s*([0-9]{9,11})\\.([0-9]{3})[0-9]*\\s+([A-Za-z0-9_]{1,20}):?\\s+([0-9]{1,7})\\s+([0-9]{1,7})\\s+[VDIWEF]\\s+([A-Za-z0-9_-]{1,40})\\s*: (.*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->LINE:Ljava/util/regex/Pattern;

    .line 118
    const-string v7, "CHI:I"

    const-string v8, "Unihal:I"

    const-string v1, "IntelligentPresenter:I"

    const-string v2, "SingleCaptureController:I"

    const-string v3, "TakePictureSequenceController:I"

    const-string v4, "CamDeviceImpl-0:I"

    const-string v5, "CamDeviceImpl-1:I"

    const-string v6, "AutoBeautyPhotoMaker:I"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->TAGS:[Ljava/lang/String;

    .line 120
    const-string v0, "startTakePictureSequence \\[sequenceId : ([0-9]{1,9})\\].*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->START:Ljava/util/regex/Pattern;

    .line 121
    const-string v0, "PicCaptureCallback onCapture(Progressed|Started|Completed) - session ([0-9a-f]{1,16}),(?:.* sequenceId ([0-9]{1,9}),)?.* frameNumber ([0-9]{1,9})\\b.*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->RESULT:Ljava/util/regex/Pattern;

    .line 123
    const-string v0, "handleTakePictureStopped\\b.*\\[sequenceId : ([0-9]{1,9})\\].*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->STOPPED:Ljava/util/regex/Pattern;

    .line 124
    const-string v0, "PicCaptureCallback onCaptureFailed - session .* sequenceId ([0-9]{1,9}),.* reason ([0-9]{1,3})\\b.*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->LOST:Ljava/util/regex/Pattern;

    .line 125
    const-string v0, "close E\\b.*|CameraDeviceStateCallbacks onDisconnected\\b.*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->CLOSED:Ljava/util/regex/Pattern;

    .line 126
    const-string v0, ".*Transmitting first .*\\(CAPTURE\\) buffer to FWK\\. : frameNumber=([0-9]{1,9})\\b.*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->SENT:Ljava/util/regex/Pattern;

    .line 127
    const-string v0, ".*onCaptureAvailable \\[sequence id : ([0-9]{1,9})\\].*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->RECEIVED:Ljava/util/regex/Pattern;

    .line 128
    const-string v0, "completeTakePictureSequence \\[sequenceId : ([0-9]{1,9})\\].*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->DONE:Ljava/util/regex/Pattern;

    .line 129
    const-string v0, ".*Enqueue Offline Request, frameNumber = ([0-9]{1,9})\\b.*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 130
    const-string v1, ".*Submitting Offline Request from Thread: frame_no = ([0-9]{1,9})\\b.*"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 131
    const-string v2, ".*Sending Basic snapshot framenum: ([0-9]{1,9})\\b.*"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 132
    const-string v3, ".*Sending Yuv2Jpeg snapshot frameNumber: ([0-9]{1,9})\\b.*"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->HAL:[Ljava/util/regex/Pattern;

    .line 133
    const-string v0, "snapshot"

    const-string v1, "jpeg"

    const-string v2, "queued"

    const-string v3, "submitted"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->HAL_STEPS:[Ljava/lang/String;

    .line 249
    const-string v0, "(K4CAUSE action=([A-Za-z0-9._:/@+,()#>$-]+) step=([A-Za-z0-9._:/@+,()#>$-]+) expected=([A-Za-z0-9._:/@+,()#>$-]+) got=([A-Za-z0-9._:/@+,()#>$-]+) waiting_on=([A-Za-z0-9._:/@+,()#>$-]+) since=([0-9]{1,15}|unknown) last_good=([A-Za-z0-9._:/@+,()#>$-]+) src=([a-z0-9_]{1,60}))"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->CAUSE:Ljava/util/regex/Pattern;

    .line 284
    const-string v0, "(?:.* )?boot_progress_([a-z_]+): ([0-9]{1,10})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->BOOT:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static appId(Ljava/lang/String;)I
    .registers 2

    .line 113
    const-string v0, "[0-9]{1,9}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const v0, 0x186a0

    rem-int/2addr p0, v0

    return p0

    .line 115
    :cond_11
    const-string v0, "shell"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    const-string v0, "[a-z]{2,6}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_22

    goto :goto_24

    :cond_22
    const/4 p0, 0x0

    goto :goto_25

    :cond_24
    :goto_24
    const/4 p0, -0x1

    :goto_25
    return p0
.end method

.method static boot(Ljava/io/BufferedReader;JJ)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/BufferedReader;",
            "JJ)",
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/ui/K4PathRun;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 287
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 288
    const/4 v1, 0x0

    .line 289
    :goto_6
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_bc

    .line 290
    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4PathLog;->BOOT:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 291
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-nez v3, :cond_19

    goto :goto_6

    .line 293
    :cond_19
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, 0x2

    sparse-switch v5, :sswitch_data_be

    :cond_26
    goto :goto_62

    :sswitch_27
    const-string v3, "enable_screen"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    const/4 v3, 0x5

    goto :goto_63

    :sswitch_31
    const-string v3, "system_run"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    move v3, v6

    goto :goto_63

    :sswitch_3b
    const-string v3, "start"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    const/4 v3, 0x0

    goto :goto_63

    :sswitch_45
    const-string v5, "preload_end"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_26

    goto :goto_63

    :sswitch_4e
    const-string v3, "ams_ready"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    const/4 v3, 0x4

    goto :goto_63

    :sswitch_58
    const-string v3, "pms_ready"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    const/4 v3, 0x3

    goto :goto_63

    :goto_62
    const/4 v3, -0x1

    :goto_63
    const-string v4, "started"

    packed-switch v3, :pswitch_data_d8

    .line 300
    goto :goto_6

    .line 299
    :pswitch_69
    const-string v3, "screen"

    goto :goto_79

    .line 298
    :pswitch_6c
    const-string v3, "activities"

    goto :goto_79

    .line 297
    :pswitch_6f
    const-string v3, "packages"

    goto :goto_79

    .line 296
    :pswitch_72
    const-string v3, "system"

    goto :goto_79

    .line 295
    :pswitch_75
    const-string v3, "preloaded"

    goto :goto_79

    .line 294
    :pswitch_78
    move-object v3, v4

    .line 302
    :goto_79
    invoke-virtual {v2, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 303
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b4

    new-instance v1, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "b"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "r"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p3, p4, v5, v6}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->order(JJ)J

    move-result-wide v7

    const-string v4, "boot"

    invoke-direct {v1, v4, v2, v7, v8}, Lcom/samsung/android/settings/extended/ui/K4PathRun;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    iput-wide p1, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 304
    :cond_b4
    if-eqz v1, :cond_ba

    add-long/2addr v5, p1

    invoke-virtual {v1, v3, v5, v6}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->step(Ljava/lang/String;J)Z

    .line 305
    :cond_ba
    goto/16 :goto_6

    .line 306
    :cond_bc
    return-object v0

    nop

    :sswitch_data_be
    .sparse-switch
        -0x7b3079c6 -> :sswitch_58
        -0x2b32fad5 -> :sswitch_4e
        -0x2637065b -> :sswitch_45
        0x68ac462 -> :sswitch_3b
        0x2656ac7b -> :sswitch_31
        0x4ad6eea8 -> :sswitch_27
    .end sparse-switch

    :pswitch_data_d8
    .packed-switch 0x0
        :pswitch_78
        :pswitch_75
        :pswitch_72
        :pswitch_6f
        :pswitch_6c
        :pswitch_69
    .end packed-switch
.end method

.method static camera(Ljava/io/BufferedReader;Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;JJI)Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;
    .registers 55
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    move-object/from16 v5, p1

    move/from16 v10, p6

    new-instance v11, Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;

    invoke-direct {v11}, Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;-><init>()V

    .line 141
    iget-object v12, v11, Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;->runs:Ljava/util/List;

    .line 142
    new-instance v13, Ljava/util/HashMap;

    invoke-direct {v13}, Ljava/util/HashMap;-><init>()V

    .line 143
    new-instance v14, Ljava/util/HashMap;

    invoke-direct {v14}, Ljava/util/HashMap;-><init>()V

    .line 144
    new-instance v15, Ljava/util/HashMap;

    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 145
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 146
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 147
    invoke-virtual/range {p1 .. p3}, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->part(J)I

    move-result v16

    .line 148
    nop

    .line 149
    move-wide/from16 v6, p2

    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    .line 150
    :goto_3e
    move-object/from16 v21, v0

    invoke-virtual/range {p0 .. p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v22, v1

    const-string v1, "none"

    move-object/from16 v23, v2

    const-string v2, "camera_closed"

    move-object/from16 v24, v3

    const-string v3, "unknown"

    const-wide/16 v25, 0x3e8

    if-eqz v0, :cond_573

    move-object/from16 v27, v4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    int-to-long v8, v4

    add-long v17, v17, v8

    const-wide/32 v8, 0x1000000

    cmp-long v4, v17, v8

    if-gtz v4, :cond_568

    .line 151
    sget-object v4, Lcom/samsung/android/settings/extended/ui/K4PathLog;->LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 152
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-nez v4, :cond_83

    move-object/from16 v29, v11

    move-object/from16 v45, v14

    move-object v1, v15

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    move-object/from16 v14, v23

    move-object/from16 v11, v24

    move-object/from16 v15, v27

    move-object/from16 v23, v12

    goto/16 :goto_556

    .line 153
    :cond_83
    const/4 v4, 0x3

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->appId(Ljava/lang/String;)I

    move-result v8

    .line 154
    const/4 v9, 0x4

    move-object/from16 v28, v1

    invoke-virtual {v0, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x5

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v29, v11

    const-string v11, "/"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v9, 0x6

    invoke-virtual {v0, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v30, v2

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    .line 155
    move-object/from16 v31, v11

    const-string v11, "CHI"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v32

    move-object/from16 v33, v3

    const-string v3, "Unihal"

    if-nez v32, :cond_e7

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v32

    if-eqz v32, :cond_d2

    goto :goto_e7

    :cond_d2
    if-ne v8, v10, :cond_d6

    if-gez v10, :cond_ed

    :cond_d6
    move-object/from16 v45, v14

    move-object v1, v15

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    move-object/from16 v14, v23

    move-object/from16 v11, v24

    move-object/from16 v15, v27

    move-object/from16 v23, v12

    goto/16 :goto_556

    :cond_e7
    :goto_e7
    invoke-static {v8}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->system(I)Z

    move-result v8

    if-eqz v8, :cond_547

    .line 157
    :cond_ed
    const/4 v8, 0x1

    invoke-virtual {v0, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v32

    invoke-static/range {v32 .. v32}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v34

    mul-long v34, v34, v25

    move/from16 v32, v8

    const/4 v8, 0x2

    invoke-virtual {v0, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    move-object/from16 v36, v9

    int-to-long v8, v0

    add-long v34, v34, v8

    .line 158
    const-wide/16 v8, -0x1

    move/from16 v0, v16

    :goto_10c
    iget-object v10, v5, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    move-object/from16 v37, v15

    if-ge v0, v10, :cond_172

    cmp-long v10, v8, v19

    if-gez v10, :cond_172

    .line 159
    iget-object v10, v5, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    invoke-interface {v10, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [J

    aget-wide v38, v10, v32

    sub-long v38, v34, v38

    add-int/lit8 v10, v0, 0x1

    const/16 v40, 0x0

    iget-object v15, v5, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    if-ge v10, v15, :cond_13d

    iget-object v15, v5, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    invoke-interface {v15, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [J

    aget-wide v41, v15, v40

    goto :goto_13f

    :cond_13d
    move-wide/from16 v41, p4

    .line 160
    :goto_13f
    const-wide/16 v43, 0x1388

    move-object/from16 v45, v14

    sub-long v14, v6, v43

    move/from16 v43, v10

    iget-object v10, v5, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->bases:Ljava/util/List;

    invoke-interface {v10, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [J

    aget-wide v46, v10, v40

    move-object v10, v4

    sub-long v4, v46, v25

    invoke-static {v14, v15, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    cmp-long v4, v38, v4

    if-ltz v4, :cond_166

    add-long v41, v41, v25

    cmp-long v4, v38, v41

    if-gtz v4, :cond_166

    move/from16 v16, v0

    move-wide/from16 v8, v38

    .line 158
    :cond_166
    move-object/from16 v5, p1

    move-object v4, v10

    move-object/from16 v15, v37

    move/from16 v0, v43

    move-object/from16 v14, v45

    move/from16 v10, p6

    goto :goto_10c

    :cond_172
    move-object v10, v4

    move-object/from16 v45, v14

    const/16 v40, 0x0

    .line 162
    cmp-long v0, v8, p2

    if-gez v0, :cond_191

    move-object/from16 v5, p1

    move/from16 v10, p6

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    move-object/from16 v2, v23

    move-object/from16 v3, v24

    move-object/from16 v4, v27

    move-object/from16 v11, v29

    move-object/from16 v15, v37

    move-object/from16 v14, v45

    goto/16 :goto_3e

    .line 163
    :cond_191
    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 165
    move-object/from16 v0, v36

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_244

    .line 166
    move/from16 v15, v40

    :goto_19f
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->HAL:[Ljava/util/regex/Pattern;

    array-length v0, v0

    if-ge v15, v0, :cond_232

    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->HAL:[Ljava/util/regex/Pattern;

    aget-object v0, v0, v15

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-eqz v3, :cond_21c

    .line 167
    move/from16 v3, v32

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, "f"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 168
    if-nez v15, :cond_200

    .line 169
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v3, v2

    move-object v2, v0

    const-string v0, "camera_hal"

    move-object/from16 v5, p1

    move-object v10, v3

    move-wide v3, v8

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    move-object/from16 v14, v23

    invoke-static/range {v0 .. v5}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->run(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/samsung/android/settings/extended/ui/K4PathLog$Clock;)Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-result-object v0

    .line 170
    move-wide v4, v3

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v14, v11, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_208

    .line 168
    :cond_200
    move-object v10, v2

    move-wide v4, v8

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    move-object/from16 v14, v23

    .line 172
    :goto_208
    invoke-interface {v14, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_224

    invoke-interface {v14, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    sget-object v2, Lcom/samsung/android/settings/extended/ui/K4PathLog;->HAL_STEPS:[Ljava/lang/String;

    aget-object v2, v2, v15

    invoke-static {v0, v2, v4, v5}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->step(Lcom/samsung/android/settings/extended/ui/K4PathRun;Ljava/lang/String;J)V

    goto :goto_224

    .line 166
    :cond_21c
    move-object v10, v2

    move-wide v4, v8

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    move-object/from16 v14, v23

    :cond_224
    :goto_224
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object v2, v10

    move-object/from16 v23, v14

    const/16 v32, 0x1

    move-wide v8, v4

    goto/16 :goto_19f

    :cond_232
    move-object/from16 v8, v21

    move-object/from16 v9, v22

    move-object/from16 v14, v23

    move-wide/from16 v21, v6

    move-object/from16 v23, v12

    move-object/from16 v11, v24

    move-object/from16 v15, v27

    move-object/from16 v1, v37

    goto/16 :goto_53b

    .line 174
    :cond_244
    move-wide v4, v8

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    move-object/from16 v14, v23

    move-object/from16 v11, v24

    move-object/from16 v15, v27

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_283

    .line 175
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->SENT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_27b

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v9, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_27b

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    const-string v1, "image_sent"

    invoke-static {v0, v1, v4, v5}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->step(Lcom/samsung/android/settings/extended/ui/K4PathRun;Ljava/lang/String;J)V

    :cond_27b
    move-wide/from16 v21, v6

    move-object/from16 v23, v12

    move-object/from16 v1, v37

    goto/16 :goto_53b

    .line 176
    :cond_283
    const-string v0, "handleTextScanButtonClicked"

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29a

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v13, v10, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-wide/from16 v21, v6

    move-object/from16 v23, v12

    move-object/from16 v1, v37

    goto/16 :goto_53b

    .line 177
    :cond_29a
    const-string v0, "requestSingleCapture : SINGLE"

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2e8

    .line 178
    invoke-interface {v13, v10}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/lang/Long;

    .line 179
    if-nez v10, :cond_2ae

    const-string v0, "photo"

    goto :goto_2b0

    :cond_2ae
    const-string v0, "text_scan"

    :goto_2b0
    const-string v2, ""

    move-wide v3, v4

    move-object/from16 v5, p1

    invoke-static/range {v0 .. v5}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->run(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/samsung/android/settings/extended/ui/K4PathLog$Clock;)Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-result-object v0

    .line 180
    move-wide v4, v3

    if-eqz v10, :cond_2c8

    const-string v2, "tap"

    move-wide/from16 v21, v6

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-static {v0, v2, v6, v7}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->step(Lcom/samsung/android/settings/extended/ui/K4PathRun;Ljava/lang/String;J)V

    goto :goto_2ca

    :cond_2c8
    move-wide/from16 v21, v6

    .line 181
    :goto_2ca
    const-string v2, "request"

    invoke-static {v0, v2, v4, v5}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->step(Lcom/samsung/android/settings/extended/ui/K4PathRun;Ljava/lang/String;J)V

    .line 182
    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    new-instance v2, Lcom/samsung/android/settings/extended/ui/K4PathLog$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/samsung/android/settings/extended/ui/K4PathLog$$ExternalSyntheticLambda0;-><init>()V

    move-object/from16 v10, v45

    invoke-interface {v10, v1, v2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    move-object/from16 v23, v12

    move-object/from16 v1, v37

    goto/16 :goto_53b

    :cond_2e8
    move-wide/from16 v21, v6

    move-object/from16 v10, v45

    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->START:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    const-string v6, "s"

    if-eqz v3, :cond_36b

    .line 185
    invoke-interface {v10, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 186
    if-nez v2, :cond_30a

    move-object/from16 v45, v10

    move-object/from16 v23, v12

    move-object/from16 v1, v37

    goto/16 :goto_53c

    .line 187
    :cond_30a
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v7, 0x1

    if-ne v3, v7, :cond_343

    invoke-virtual {v0, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move/from16 v1, v40

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-object/from16 v7, v37

    invoke-interface {v7, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    const-string v1, "sequence"

    invoke-static {v0, v1, v4, v5}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->step(Lcom/samsung/android/settings/extended/ui/K4PathRun;Ljava/lang/String;J)V

    goto :goto_364

    .line 189
    :cond_343
    move-object/from16 v7, v37

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_349
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_364

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    iget-wide v2, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    add-long/2addr v2, v4

    const-string v6, "id_missing"

    move-object/from16 v23, v0

    move-object/from16 v0, v33

    invoke-virtual {v1, v0, v6, v2, v3}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->close(Ljava/lang/String;Ljava/lang/String;J)Z

    move-object/from16 v0, v23

    goto :goto_349

    .line 190
    :cond_364
    :goto_364
    move-object v1, v7

    move-object/from16 v45, v10

    move-object/from16 v23, v12

    goto/16 :goto_53b

    :cond_36b
    move-object/from16 v0, v33

    move-object/from16 v7, v37

    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4PathLog;->RESULT:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v23

    if-eqz v23, :cond_428

    .line 192
    const/4 v0, 0x2

    invoke-virtual {v3, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v45, v10

    const/4 v2, 0x4

    invoke-virtual {v3, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v23, v12

    move-object/from16 v12, v31

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {v3, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    .line 193
    const/4 v10, 0x3

    invoke-virtual {v3, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_3b9

    invoke-interface {v8, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_3d6

    :cond_3b9
    invoke-virtual {v3, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v7, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_3d6
    check-cast v1, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    .line 194
    if-nez v1, :cond_3dd

    move-object v1, v7

    goto/16 :goto_53c

    .line 195
    :cond_3dd
    invoke-interface {v8, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    invoke-interface {v9, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    .line 198
    if-nez v0, :cond_3ee

    invoke-interface {v9, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3fe

    :cond_3ee
    if-eq v0, v1, :cond_3fe

    if-eqz v0, :cond_3f9

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v0

    if-nez v0, :cond_3f9

    goto :goto_3fe

    .line 199
    :cond_3f9
    const/4 v0, 0x0

    invoke-interface {v9, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_401

    .line 198
    :cond_3fe
    :goto_3fe
    invoke-interface {v9, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    :goto_401
    const-string v0, "Progressed"

    const/4 v2, 0x1

    invoke-virtual {v3, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_411

    const-string v0, "accepted"

    goto :goto_422

    :cond_411
    const-string v0, "Started"

    invoke-virtual {v3, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_420

    const-string v0, "capture_started"

    goto :goto_422

    :cond_420
    const-string v0, "captured"

    :goto_422
    invoke-static {v1, v0, v4, v5}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->step(Lcom/samsung/android/settings/extended/ui/K4PathRun;Ljava/lang/String;J)V

    .line 201
    move-object v1, v7

    goto/16 :goto_53b

    :cond_428
    move-object/from16 v45, v10

    move-object/from16 v23, v12

    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4PathLog;->RECEIVED:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-eqz v10, :cond_442

    move-object v2, v3

    const-string v3, "image_received"

    move-object v0, v7

    invoke-static/range {v0 .. v5}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->numbered(Ljava/util/Map;Ljava/lang/String;Ljava/util/regex/Matcher;Ljava/lang/String;J)V

    move-object v1, v0

    goto/16 :goto_53b

    .line 202
    :cond_442
    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4PathLog;->DONE:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-eqz v10, :cond_458

    move-object v2, v3

    const-string v3, "done"

    move-object v0, v7

    invoke-static/range {v0 .. v5}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->numbered(Ljava/util/Map;Ljava/lang/String;Ljava/util/regex/Matcher;Ljava/lang/String;J)V

    move-object v1, v0

    goto/16 :goto_53b

    .line 203
    :cond_458
    move-object v3, v1

    move-object v1, v7

    sget-object v7, Lcom/samsung/android/settings/extended/ui/K4PathLog;->STOPPED:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-eqz v10, :cond_49e

    .line 204
    const/4 v2, 0x1

    invoke-virtual {v7, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    .line 206
    if-eqz v2, :cond_49c

    invoke-virtual {v2}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v3

    if-eqz v3, :cond_49c

    invoke-interface {v15, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_49c

    iget-wide v6, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    add-long/2addr v6, v4

    move-object/from16 v3, v28

    invoke-virtual {v2, v0, v3, v6, v7}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->close(Ljava/lang/String;Ljava/lang/String;J)Z

    .line 207
    :cond_49c
    goto/16 :goto_53b

    :cond_49e
    sget-object v7, Lcom/samsung/android/settings/extended/ui/K4PathLog;->LOST:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-eqz v10, :cond_508

    .line 208
    const/4 v2, 0x1

    invoke-virtual {v7, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    .line 209
    if-eqz v2, :cond_53c

    invoke-virtual {v2}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v3

    if-eqz v3, :cond_53c

    invoke-interface {v15, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4d9

    goto :goto_53c

    .line 211
    :cond_4d9
    const-string v3, "0"

    const/4 v6, 0x2

    invoke-virtual {v7, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4f1

    iget-wide v6, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    add-long/2addr v6, v4

    const-string v0, "cancelled"

    move-object/from16 v10, v30

    invoke-virtual {v2, v0, v10, v6, v7}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->close(Ljava/lang/String;Ljava/lang/String;J)Z

    goto :goto_53a

    .line 212
    :cond_4f1
    move-object/from16 v10, v30

    invoke-interface {v11, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_500

    iget-wide v6, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    add-long/2addr v6, v4

    invoke-virtual {v2, v0, v10, v6, v7}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->close(Ljava/lang/String;Ljava/lang/String;J)Z

    goto :goto_53a

    .line 213
    :cond_500
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v15, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_53a

    .line 214
    :cond_508
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4PathLog;->CLOSED:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_53a

    .line 215
    invoke-interface/range {v23 .. v23}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_518
    :goto_518
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_53b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    invoke-virtual {v2}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v6

    if-eqz v6, :cond_518

    iget v6, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->pid:I

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    if-ne v6, v7, :cond_518

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v11, v2, v6}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_518

    .line 214
    :cond_53a
    :goto_53a
    nop

    .line 217
    :cond_53b
    :goto_53b
    nop

    .line 150
    :cond_53c
    :goto_53c
    move-object/from16 v5, p1

    move/from16 v10, p6

    move-object v0, v8

    move-object v3, v11

    move-object v2, v14

    move-object v4, v15

    move-wide/from16 v6, v21

    goto :goto_55e

    .line 155
    :cond_547
    move-object/from16 v45, v14

    move-object v1, v15

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    move-object/from16 v14, v23

    move-object/from16 v11, v24

    move-object/from16 v15, v27

    move-object/from16 v23, v12

    .line 150
    :goto_556
    move-object/from16 v5, p1

    move/from16 v10, p6

    move-object v0, v8

    move-object v3, v11

    move-object v2, v14

    move-object v4, v15

    :goto_55e
    move-object/from16 v12, v23

    move-object/from16 v11, v29

    move-object/from16 v14, v45

    move-object v15, v1

    move-object v1, v9

    goto/16 :goto_3e

    :cond_568
    move-object v10, v2

    move-object v0, v3

    move-object/from16 v29, v11

    move-object/from16 v23, v12

    move-object/from16 v11, v24

    move-object/from16 v15, v27

    goto :goto_57c

    :cond_573
    move-object v10, v2

    move-object v0, v3

    move-object v15, v4

    move-object/from16 v29, v11

    move-object/from16 v23, v12

    move-object/from16 v11, v24

    :goto_57c
    move-object v3, v1

    .line 218
    invoke-interface/range {v23 .. v23}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_581
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_616

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    .line 219
    invoke-interface {v11, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-interface {v15, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    .line 220
    if-eqz v5, :cond_5d3

    invoke-virtual {v2}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v6

    if-eqz v6, :cond_5d3

    .line 222
    if-eqz v4, :cond_5bb

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    sub-long/2addr v6, v8

    cmp-long v6, v6, v25

    if-gez v6, :cond_5bb

    iget-wide v6, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    add-long/2addr v6, v8

    invoke-virtual {v2, v0, v10, v6, v7}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->close(Ljava/lang/String;Ljava/lang/String;J)Z

    goto :goto_5d3

    .line 223
    :cond_5bb
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long v6, p4, v6

    cmp-long v6, v6, v25

    if-ltz v6, :cond_5d3

    iget-wide v6, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    add-long/2addr v6, v8

    const-string v5, "failed"

    const-string v8, "camera_error"

    invoke-virtual {v2, v5, v8, v6, v7}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->close(Ljava/lang/String;Ljava/lang/String;J)Z

    .line 225
    :cond_5d3
    :goto_5d3
    move-wide/from16 v8, p4

    move-wide/from16 v5, v19

    invoke-virtual {v2, v8, v9, v5, v6}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->look(JJ)V

    .line 226
    invoke-virtual {v2}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->overdue()Z

    move-result v7

    if-nez v7, :cond_5e3

    move-wide/from16 v19, v5

    goto :goto_581

    .line 228
    :cond_5e3
    if-eqz v4, :cond_60f

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    invoke-virtual {v2}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->seen()J

    move-result-wide v18

    sub-long v16, v16, v18

    invoke-virtual {v2}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->missing()Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    move-result-object v7

    iget-wide v5, v7, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->limit:J

    cmp-long v5, v16, v5

    if-gtz v5, :cond_60f

    iget-wide v5, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    move-wide/from16 v16, v5

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v2}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->seen()J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    add-long v5, v16, v4

    invoke-virtual {v2, v0, v10, v5, v6}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->close(Ljava/lang/String;Ljava/lang/String;J)Z

    goto :goto_612

    .line 229
    :cond_60f
    invoke-virtual {v2, v3}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->settle(Ljava/lang/String;)V

    .line 230
    :goto_612
    const-wide/16 v19, 0x0

    goto/16 :goto_581

    .line 231
    :cond_616
    move-wide/from16 v8, p4

    const-wide/16 v0, 0x7d0

    sub-long v0, v8, v0

    move-wide/from16 v6, p2

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    move-object/from16 v2, v29

    iput-wide v0, v2, Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;->next:J

    .line 232
    invoke-interface/range {v23 .. v23}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_62a
    :goto_62a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_64c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    invoke-virtual {v1}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v3

    if-nez v3, :cond_62a

    iget-wide v3, v2, Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;->next:J

    invoke-virtual {v1}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->seen()J

    move-result-wide v5

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iput-wide v3, v2, Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;->next:J

    goto :goto_62a

    .line 233
    :cond_64c
    invoke-interface/range {v23 .. v23}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_650
    :goto_650
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_672

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    invoke-virtual {v1}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v3

    if-eqz v3, :cond_650

    iget-wide v3, v2, Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;->next:J

    invoke-virtual {v1}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->begin()J

    move-result-wide v5

    iget-wide v7, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    sub-long/2addr v5, v7

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    iput-wide v3, v2, Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;->next:J

    goto :goto_650

    .line 234
    :cond_672
    invoke-interface {v13}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_67a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_693

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    iget-wide v5, v2, Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;->next:J

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    iput-wide v3, v2, Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;->next:J

    goto :goto_67a

    .line 235
    :cond_693
    return-object v2
.end method

.method static causes(Ljava/io/BufferedReader;I)Ljava/lang/String;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 254
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 255
    const/4 v1, 0x0

    move v2, v1

    .line 256
    :cond_7
    :goto_7
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    if-eqz v3, :cond_b7

    .line 257
    sget-object v5, Lcom/samsung/android/settings/extended/ui/K4PathLog;->LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 258
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-eqz v5, :cond_7

    const-string v5, "K4CAUSE"

    const/4 v6, 0x6

    invoke-virtual {v3, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_29

    goto :goto_7

    .line 259
    :cond_29
    const/4 v5, 0x3

    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->appId(Ljava/lang/String;)I

    move-result v5

    .line 260
    invoke-static {v5}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->system(I)Z

    move-result v7

    if-nez v7, :cond_3d

    if-ltz p1, :cond_3c

    if-eq v5, p1, :cond_3d

    :cond_3c
    goto :goto_7

    .line 261
    :cond_3d
    sget-object v5, Lcom/samsung/android/settings/extended/ui/K4PathLog;->CAUSE:Ljava/util/regex/Pattern;

    const/4 v7, 0x7

    invoke-virtual {v3, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 262
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-nez v5, :cond_4f

    goto :goto_7

    .line 263
    :cond_4f
    nop

    .line 264
    new-array v5, v6, [I

    fill-array-data v5, :array_102

    const/4 v7, 0x1

    move v8, v1

    move v9, v7

    :goto_58
    if-ge v8, v6, :cond_8e

    aget v10, v5, v8

    .line 265
    invoke-virtual {v3, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    .line 266
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    const/16 v13, 0x78

    if-gt v12, v13, :cond_8a

    const-string v12, "@"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_8a

    const-string v12, "+"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_8a

    const/16 v12, 0x8

    if-eq v10, v12, :cond_8b

    const-string v10, "sha256:[0-9a-f]+"

    invoke-virtual {v11, v10, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, ".*([0-9][-.():/]?){7,}.*|.*([0-9a-fA-F]{1,4}:){3,}.*|.*/(data|storage|sdcard)/.*"

    invoke-virtual {v10, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8b

    :cond_8a
    move v9, v1

    .line 264
    :cond_8b
    add-int/lit8 v8, v8, 0x1

    goto :goto_58

    .line 268
    :cond_8e
    if-nez v9, :cond_94

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_7

    .line 269
    :cond_94
    invoke-virtual {v3, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v3, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 270
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->size()I

    move-result v3

    const/16 v4, 0x14

    if-le v3, v4, :cond_b5

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    .line 271
    :cond_b5
    goto/16 :goto_7

    .line 272
    :cond_b7
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result p0

    const-string p1, "\n"

    if-eqz p0, :cond_c1

    move-object p0, v4

    goto :goto_d6

    :cond_c1
    invoke-static {p1, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_d6
    if-nez v2, :cond_d9

    goto :goto_f0

    :cond_d9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "left out because they may hold private data: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_f0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :array_102
    .array-data 4
        0x2
        0x3
        0x4
        0x5
        0x6
        0x8
    .end array-data
.end method

.method static journal(Ljava/lang/String;Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;JJ)Ljava/util/List;
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;",
            "JJ)",
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/ui/K4PathRun;",
            ">;"
        }
    .end annotation

    .line 63
    move-object/from16 v0, p1

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 64
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 65
    nop

    .line 66
    invoke-static/range {p0 .. p0}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->steps(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    :goto_19
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1ea

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/regex/Matcher;

    .line 67
    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    .line 68
    const/4 v14, 0x2

    invoke-virtual {v10, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    const-wide/16 v16, 0x0

    const/4 v4, 0x3

    invoke-virtual {v10, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    .line 69
    invoke-static {v6, v7, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 70
    const-string v5, "mark"

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v10, "unknown"

    const/16 v14, 0x24

    if-eqz v5, :cond_f8

    .line 71
    const-string v5, "begin_[0-9]{1,8}"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7b

    .line 73
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5a
    :goto_5a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_75

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    invoke-virtual {v5}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v11

    if-eqz v11, :cond_5a

    iget-wide v14, v5, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    add-long/2addr v14, v12

    const-string v11, "recorder_restart"

    invoke-virtual {v5, v10, v11, v14, v15}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->close(Ljava/lang/String;Ljava/lang/String;J)Z

    goto :goto_5a

    :cond_75
    move-object/from16 v19, v3

    move-wide/from16 v20, v6

    goto/16 :goto_1e4

    .line 74
    :cond_7b
    const-string v5, "stop"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b2

    .line 75
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_ac

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    sub-long v10, v8, v10

    invoke-virtual {v5, v12, v13, v10, v11}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->look(JJ)V

    const-string v10, "recorder_stopped"

    invoke-virtual {v5, v10}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->settle(Ljava/lang/String;)V

    goto :goto_8b

    :cond_ac
    move-object/from16 v19, v3

    move-wide/from16 v20, v6

    goto/16 :goto_1e4

    .line 76
    :cond_b2
    const-string v5, "user"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_df

    .line 77
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_c2
    :goto_c2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    invoke-virtual {v5}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->open()Z

    move-result v10

    if-eqz v10, :cond_c2

    const-string v10, "user_switch"

    iput-object v10, v5, Lcom/samsung/android/settings/extended/ui/K4PathRun;->mark:Ljava/lang/String;

    goto :goto_c2

    :cond_d9
    move-object/from16 v19, v3

    move-wide/from16 v20, v6

    goto/16 :goto_1e4

    .line 78
    :cond_df
    const-string v5, "sleep_[0-9a-z]{1,9}"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_f2

    const/4 v5, 0x6

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v14}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v8

    goto/16 :goto_19

    :cond_f2
    move-object/from16 v19, v3

    move-wide/from16 v20, v6

    goto/16 :goto_1e4

    .line 81
    :cond_f8
    const/16 v5, 0x5f

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 82
    sget-object v14, Lcom/samsung/android/settings/extended/ui/K4PathRun;->ACTIONS:Ljava/util/Map;

    invoke-interface {v14, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1e0

    if-ge v5, v11, :cond_10e

    move-object/from16 v19, v3

    move-wide/from16 v20, v6

    goto/16 :goto_1e4

    .line 83
    :cond_10e
    const/4 v11, 0x0

    invoke-virtual {v4, v11, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v14, " "

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 84
    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    .line 85
    if-nez v14, :cond_195

    .line 86
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v14

    move-object/from16 v19, v3

    const/4 v3, 0x7

    if-le v14, v3, :cond_145

    move-wide/from16 v20, v6

    goto/16 :goto_1e4

    .line 88
    :cond_145
    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4PathRun;->ACTIONS:Ljava/util/Map;

    invoke-interface {v3, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    invoke-virtual {v3, v4}, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->index(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_157

    move-wide/from16 v20, v6

    goto/16 :goto_1e4

    .line 89
    :cond_157
    new-instance v14, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-wide/from16 v20, v6

    iget-wide v6, v0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->count:J

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v10

    const-string v10, "b"

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "r"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-wide v6, v0, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->count:J

    const/16 v10, 0x24

    invoke-static {v11, v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v10

    invoke-static {v6, v7, v10, v11}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->order(JJ)J

    move-result-wide v6

    invoke-direct {v14, v15, v3, v6, v7}, Lcom/samsung/android/settings/extended/ui/K4PathRun;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    .line 90
    invoke-virtual {v0, v12, v13}, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->base(J)J

    move-result-wide v6

    iput-wide v6, v14, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    .line 91
    invoke-interface {v1, v5, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_19b

    .line 85
    :cond_195
    move-object/from16 v19, v3

    move-wide/from16 v20, v6

    move-object/from16 v22, v10

    .line 93
    :goto_19b
    const-string v3, "[xcu]_.*"

    invoke-virtual {v4, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    .line 94
    if-eqz v3, :cond_1d2

    .line 95
    const/4 v3, 0x2

    invoke-virtual {v4, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 96
    const-string v5, "x_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1b3

    const-string v10, "failed"

    goto :goto_1c0

    :cond_1b3
    const-string v5, "c_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1be

    const-string v10, "cancelled"

    goto :goto_1c0

    :cond_1be
    move-object/from16 v10, v22

    .line 97
    :goto_1c0
    const-string v4, "none|timeout|camera_error|disconnected|turned_off|hung_up|not_installed|replaced|no_connection|switched_off|camera_closed|sim_gone|new_call|recorder_restart|recorder_stopped|reboot|user_switch|id_missing"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1c9

    goto :goto_1cb

    :cond_1c9
    const-string v3, "none"

    :goto_1cb
    iget-wide v4, v14, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    add-long/2addr v4, v12

    .line 96
    invoke-virtual {v14, v10, v3, v4, v5}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->close(Ljava/lang/String;Ljava/lang/String;J)Z

    .line 98
    goto :goto_1d8

    :cond_1d2
    iget-wide v5, v14, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    add-long/2addr v5, v12

    invoke-virtual {v14, v4, v5, v6}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->step(Ljava/lang/String;J)Z

    .line 99
    :goto_1d8
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v14, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    goto :goto_1e4

    .line 82
    :cond_1e0
    move-object/from16 v19, v3

    move-wide/from16 v20, v6

    .line 66
    :goto_1e4
    move-object/from16 v3, v19

    move-wide/from16 v6, v20

    goto/16 :goto_19

    .line 101
    :cond_1ea
    const-wide/16 v16, 0x0

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1f4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_239

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    .line 102
    cmp-long v4, p2, v16

    if-gez v4, :cond_206

    move-wide v10, v6

    goto :goto_208

    :cond_206
    move-wide/from16 v10, p2

    :goto_208
    move-wide/from16 v12, p4

    if-gez v4, :cond_20e

    move-wide v14, v8

    goto :goto_212

    :cond_20e
    invoke-static {v8, v9, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    :goto_212
    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    sub-long v14, v14, v18

    invoke-virtual {v3, v10, v11, v14, v15}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->look(JJ)V

    .line 103
    if-gez v4, :cond_229

    const-string v4, "reboot"

    invoke-virtual {v3, v4}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->settle(Ljava/lang/String;)V

    goto :goto_238

    .line 104
    :cond_229
    iget-object v4, v3, Lcom/samsung/android/settings/extended/ui/K4PathRun;->mark:Ljava/lang/String;

    if-eqz v4, :cond_238

    invoke-virtual {v3}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->overdue()Z

    move-result v4

    if-eqz v4, :cond_238

    iget-object v4, v3, Lcom/samsung/android/settings/extended/ui/K4PathRun;->mark:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->settle(Ljava/lang/String;)V

    .line 105
    :cond_238
    :goto_238
    goto :goto_1f4

    .line 106
    :cond_239
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method static synthetic lambda$camera$0(Ljava/lang/String;)Ljava/util/List;
    .registers 1

    .line 183
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static numbered(Ljava/util/Map;Ljava/lang/String;Ljava/util/regex/Matcher;Ljava/lang/String;J)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/samsung/android/settings/extended/ui/K4PathRun;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/regex/Matcher;",
            "Ljava/lang/String;",
            "J)V"
        }
    .end annotation

    .line 244
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "s"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    .line 245
    if-eqz p0, :cond_27

    invoke-static {p0, p3, p4, p5}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->step(Lcom/samsung/android/settings/extended/ui/K4PathRun;Ljava/lang/String;J)V

    .line 246
    :cond_27
    return-void
.end method

.method static recordingSince(Ljava/lang/String;)J
    .registers 10

    .line 276
    nop

    .line 277
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4PathLog;->steps(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, -0x1

    move-wide v2, v0

    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_49

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/regex/Matcher;

    .line 278
    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "mark"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_35

    const/4 v5, 0x3

    invoke-virtual {v4, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    const-string v7, "stop"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_35

    move v5, v6

    goto :goto_36

    :cond_35
    const/4 v5, 0x0

    .line 279
    :goto_36
    if-eqz v5, :cond_3a

    move-wide v2, v0

    goto :goto_48

    :cond_3a
    const-wide/16 v7, 0x0

    cmp-long v5, v2, v7

    if-gez v5, :cond_48

    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 280
    :cond_48
    :goto_48
    goto :goto_c

    .line 281
    :cond_49
    return-wide v2
.end method

.method private static run(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/samsung/android/settings/extended/ui/K4PathLog$Clock;)Lcom/samsung/android/settings/extended/ui/K4PathRun;
    .registers 12

    .line 238
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;

    iget-wide v1, p5, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->count:J

    const/16 v3, 0x24

    invoke-static {p3, p4, v3}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "b"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "p"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "t"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-wide v1, p5, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->count:J

    invoke-static {v1, v2, p3, p4}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->order(JJ)J

    move-result-wide v1

    invoke-direct {v0, p0, p2, v1, v2}, Lcom/samsung/android/settings/extended/ui/K4PathRun;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    .line 239
    invoke-virtual {p5, p3, p4}, Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;->base(J)J

    move-result-wide p2

    iput-wide p2, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    .line 240
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->pid:I

    .line 241
    return-object v0
.end method

.method private static step(Lcom/samsung/android/settings/extended/ui/K4PathRun;Ljava/lang/String;J)V
    .registers 6

    .line 247
    iget-wide v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->base:J

    add-long/2addr v0, p2

    invoke-virtual {p0, p1, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->step(Ljava/lang/String;J)Z

    return-void
.end method

.method private static steps(Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/util/regex/Matcher;",
            ">;"
        }
    .end annotation

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 54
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
    if-ge v1, v2, :cond_28

    aget-object v3, p0, v1

    .line 55
    sget-object v4, Lcom/samsung/android/settings/extended/ui/K4PathLog;->STEP:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 56
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-eqz v4, :cond_25

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 58
    :cond_28
    return-object v0
.end method

.method static system(I)Z
    .registers 2

    .line 117
    if-ltz p0, :cond_c

    const/16 v0, 0x2710

    if-ge p0, v0, :cond_c

    const/16 v0, 0x7d0

    if-eq p0, v0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method
