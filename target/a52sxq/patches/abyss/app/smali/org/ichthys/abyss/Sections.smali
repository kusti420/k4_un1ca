.class final Lorg/ichthys/abyss/Sections;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/Sections$Section;
    }
.end annotation


# static fields
.field static final BRIGHTNESS_DEFAULT:I = 0xa0

.field static final BRIGHTNESS_MAX:I = 0x1e6

.field static final BRIGHTNESS_MIN:I = 0x1

.field static final BT_CODEC:Lorg/ichthys/abyss/Page$Choice;

.field static final BT_LDAC_QUALITY:Lorg/ichthys/abyss/Page$Choice;

.field static final NET_FORMAT:Lorg/ichthys/abyss/Page$Choice;

.field static final NET_MODE:Lorg/ichthys/abyss/Page$Choice;

.field static final NET_RAT:Lorg/ichthys/abyss/Page$Choice;

.field static final NET_WINDOW:Lorg/ichthys/abyss/Page$Choice;

.field static final OTHER:[Lorg/ichthys/abyss/Sections$Section;

.field static final PROP_BRIGHTNESS:Ljava/lang/String; = "persist.abyss.brightness"

.field static final PROP_BT_OFFLOAD:Ljava/lang/String; = "persist.abyss.bt.offload"

.field static final PROP_SUSPEND:Ljava/lang/String; = "persist.abyss.suspend"

.field static final SCREEN_TIMEOUT:Lorg/ichthys/abyss/Page$Choice;

.field static final SYSTEM:[Lorg/ichthys/abyss/Sections$Section;

.field private static final TUNING:[Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$1dQzsGQoul32lqf1eRbkgG5V1TE(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 1

    invoke-static {p0}, Lorg/ichthys/abyss/Sections;->screenSummary(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ZIdFE020uG1coO2JMSq987pPHcE(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 1

    invoke-static {p0}, Lorg/ichthys/abyss/Sections;->navigationSummary(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hgEcoN9H4zTyp1UP15BEIVWu_xk(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 1

    invoke-static {p0}, Lorg/ichthys/abyss/Sections;->audioSummary(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$wVYnjoErz9ZQKiwy6opJtpX3XCk(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 1

    invoke-static {p0}, Lorg/ichthys/abyss/Sections;->advancedSummary(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yHvmTYlhOdTZm-nsq8CRR4wM_1g(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 1

    invoke-static {p0}, Lorg/ichthys/abyss/Sections;->internetSummary(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 25

    const/16 v0, 0x3c

    const/16 v1, 0xa

    const/16 v2, 0xf

    const/16 v3, 0x1e

    filled-new-array {v1, v2, v3, v0}, [I

    move-result-object v5

    const/16 v9, 0x78

    const v10, 0x7f0400b5

    const-string v4, "persist.abyss.screen_timeout_s"

    const v6, 0x7f0400cd

    const/16 v7, 0xf

    const/4 v8, 0x5

    invoke-static/range {v4 .. v10}, Lorg/ichthys/abyss/Page$Choice;->ints(Ljava/lang/String;[IIIIII)Lorg/ichthys/abyss/Page$Choice;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/Sections;->SCREEN_TIMEOUT:Lorg/ichthys/abyss/Page$Choice;

    new-instance v0, Lorg/ichthys/abyss/Page$Choice;

    const-string v1, "aac"

    const-string v2, "sbc"

    const-string v4, "ldac"

    filled-new-array {v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f040018

    const v5, 0x7f04001a

    const v6, 0x7f040019

    filled-new-array {v6, v2, v5}, [I

    move-result-object v2

    const-string v5, "persist.abyss.bt.codec"

    invoke-direct {v0, v5, v1, v2, v4}, Lorg/ichthys/abyss/Page$Choice;-><init>(Ljava/lang/String;[Ljava/lang/String;[ILjava/lang/String;)V

    sput-object v0, Lorg/ichthys/abyss/Sections;->BT_CODEC:Lorg/ichthys/abyss/Page$Choice;

    new-instance v0, Lorg/ichthys/abyss/Page$Choice;

    const-string v1, "330"

    const-string v2, "abr"

    const-string v4, "990"

    const-string v5, "660"

    filled-new-array {v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f040024

    const v5, 0x7f040027

    const v6, 0x7f040026

    const v7, 0x7f040025

    filled-new-array {v6, v7, v2, v5}, [I

    move-result-object v2

    const-string v5, "persist.abyss.bt.ldac_quality"

    invoke-direct {v0, v5, v1, v2, v4}, Lorg/ichthys/abyss/Page$Choice;-><init>(Ljava/lang/String;[Ljava/lang/String;[ILjava/lang/String;)V

    sput-object v0, Lorg/ichthys/abyss/Sections;->BT_LDAC_QUALITY:Lorg/ichthys/abyss/Page$Choice;

    new-instance v0, Lorg/ichthys/abyss/Page$Choice;

    const-string v1, "wifi"

    const-string v2, "mobile"

    const-string v4, "wifi_mobile"

    filled-new-array {v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0400a6

    const v5, 0x7f0400a3

    const v6, 0x7f0400a7

    filled-new-array {v6, v2, v5}, [I

    move-result-object v2

    const-string v5, "persist.abyss.net.mode"

    invoke-direct {v0, v5, v1, v2, v4}, Lorg/ichthys/abyss/Page$Choice;-><init>(Ljava/lang/String;[Ljava/lang/String;[ILjava/lang/String;)V

    sput-object v0, Lorg/ichthys/abyss/Sections;->NET_MODE:Lorg/ichthys/abyss/Page$Choice;

    new-instance v0, Lorg/ichthys/abyss/Page$Choice;

    const-string v1, "mp3-128"

    const-string v2, "same"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    const v4, 0x7f04009e

    const v5, 0x7f0400a0

    filled-new-array {v4, v5}, [I

    move-result-object v4

    const-string v5, "persist.abyss.net.mobile_format"

    invoke-direct {v0, v5, v1, v4, v2}, Lorg/ichthys/abyss/Page$Choice;-><init>(Ljava/lang/String;[Ljava/lang/String;[ILjava/lang/String;)V

    sput-object v0, Lorg/ichthys/abyss/Sections;->NET_FORMAT:Lorg/ichthys/abyss/Page$Choice;

    new-instance v0, Lorg/ichthys/abyss/Page$Choice;

    const-string v1, "nr"

    const-string v2, "lte"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    const v4, 0x7f0400a8

    const v5, 0x7f0400a9

    filled-new-array {v4, v5}, [I

    move-result-object v4

    const-string v5, "persist.abyss.mobile.rat"

    invoke-direct {v0, v5, v1, v4, v2}, Lorg/ichthys/abyss/Page$Choice;-><init>(Ljava/lang/String;[Ljava/lang/String;[ILjava/lang/String;)V

    sput-object v0, Lorg/ichthys/abyss/Sections;->NET_RAT:Lorg/ichthys/abyss/Page$Choice;

    const/16 v0, 0x5a

    const/4 v1, 0x0

    filled-new-array {v0, v3, v1}, [I

    move-result-object v5

    const v0, 0x7f0400ac

    const v2, 0x7f0400ae

    const v3, 0x7f0400ad

    filled-new-array {v3, v0, v2}, [I

    move-result-object v6

    const/16 v9, 0x258

    const-string v4, "persist.abyss.net.switch_window_s"

    const/16 v7, 0x5a

    const/4 v8, 0x0

    invoke-static/range {v4 .. v10}, Lorg/ichthys/abyss/Page$Choice;->ints(Ljava/lang/String;[I[IIIII)Lorg/ichthys/abyss/Page$Choice;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/Sections;->NET_WINDOW:Lorg/ichthys/abyss/Page$Choice;

    const-string v23, "persist.abyss.mobile.dormant"

    const-string v24, "persist.abyss.mobile.call_linger_max_s"

    const-string v2, "persist.abyss.audio.card"

    const-string v3, "persist.abyss.audio.device"

    const-string v4, "persist.abyss.audio.paths"

    const-string v5, "persist.abyss.audio.mixer_xml"

    const-string v6, "persist.abyss.audio.offload"

    const-string v7, "persist.abyss.audio.offload_device"

    const-string v8, "persist.abyss.audio.offload_paths"

    const-string v9, "persist.abyss.audio.offload_frags"

    const-string v10, "persist.abyss.audio.bt_paths"

    const-string v11, "persist.abyss.audio.bt_offload_paths"

    const-string v12, "persist.abyss.bt.ldac_abr_map"

    const-string v13, "persist.abyss.bt.aac_fmt_flag"

    const-string v14, "persist.abyss.bt.abr_pcm"

    const-string v15, "persist.abyss.wifi.linger_s"

    const-string v16, "persist.abyss.wifi.linger_max_s"

    const-string v17, "persist.abyss.wifi.mac"

    const-string v18, "persist.abyss.wifi.test_url"

    const-string v19, "persist.abyss.net.wifi_retry_s"

    const-string v20, "persist.abyss.mobile.linger_s"

    const-string v21, "persist.abyss.mobile.linger_max_s"

    const-string v22, "persist.abyss.mobile.idle_s"

    filled-new-array/range {v2 .. v24}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/Sections;->TUNING:[Ljava/lang/String;

    const/4 v0, 0x5

    new-array v0, v0, [Lorg/ichthys/abyss/Sections$Section;

    new-instance v2, Lorg/ichthys/abyss/Sections$Section;

    new-instance v3, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda11;

    invoke-direct {v3}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda11;-><init>()V

    new-instance v4, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda16;

    invoke-direct {v4}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda16;-><init>()V

    const-string v5, "audio"

    const v6, 0x7f0400bd

    invoke-direct {v2, v5, v6, v3, v4}, Lorg/ichthys/abyss/Sections$Section;-><init>(Ljava/lang/String;ILjava/util/function/Function;Ljava/util/function/Consumer;)V

    aput-object v2, v0, v1

    new-instance v2, Lorg/ichthys/abyss/Sections$Section;

    new-instance v3, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda17;

    invoke-direct {v3}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda17;-><init>()V

    new-instance v4, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda18;

    invoke-direct {v4}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda18;-><init>()V

    const-string v5, "internet"

    const v6, 0x7f0400c3

    invoke-direct {v2, v5, v6, v3, v4}, Lorg/ichthys/abyss/Sections$Section;-><init>(Ljava/lang/String;ILjava/util/function/Function;Ljava/util/function/Consumer;)V

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-instance v2, Lorg/ichthys/abyss/Sections$Section;

    new-instance v4, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda19;

    invoke-direct {v4}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda19;-><init>()V

    new-instance v5, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda20;

    invoke-direct {v5}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda20;-><init>()V

    const-string v6, "navigation"

    const v7, 0x7f0400c5

    invoke-direct {v2, v6, v7, v4, v5}, Lorg/ichthys/abyss/Sections$Section;-><init>(Ljava/lang/String;ILjava/util/function/Function;Ljava/util/function/Consumer;)V

    const/4 v4, 0x2

    aput-object v2, v0, v4

    new-instance v2, Lorg/ichthys/abyss/Sections$Section;

    new-instance v5, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda21;

    invoke-direct {v5}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda21;-><init>()V

    new-instance v6, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda22;

    invoke-direct {v6}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda22;-><init>()V

    const-string v7, "screen"

    const v8, 0x7f0400c8

    invoke-direct {v2, v7, v8, v5, v6}, Lorg/ichthys/abyss/Sections$Section;-><init>(Ljava/lang/String;ILjava/util/function/Function;Ljava/util/function/Consumer;)V

    const/4 v5, 0x3

    aput-object v2, v0, v5

    new-instance v2, Lorg/ichthys/abyss/Sections$Section;

    new-instance v5, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda23;

    invoke-direct {v5}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda23;-><init>()V

    new-instance v6, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda24;

    invoke-direct {v6}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda24;-><init>()V

    const-string v7, "advanced"

    const v8, 0x7f0400b9

    invoke-direct {v2, v7, v8, v5, v6}, Lorg/ichthys/abyss/Sections$Section;-><init>(Ljava/lang/String;ILjava/util/function/Function;Ljava/util/function/Consumer;)V

    const/4 v5, 0x4

    aput-object v2, v0, v5

    sput-object v0, Lorg/ichthys/abyss/Sections;->SYSTEM:[Lorg/ichthys/abyss/Sections$Section;

    new-array v0, v4, [Lorg/ichthys/abyss/Sections$Section;

    new-instance v2, Lorg/ichthys/abyss/Sections$Section;

    new-instance v4, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda12;

    invoke-direct {v4}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda12;-><init>()V

    new-instance v5, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda13;

    invoke-direct {v5}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda13;-><init>()V

    const-string v6, "music"

    const v7, 0x7f040009

    invoke-direct {v2, v6, v7, v4, v5}, Lorg/ichthys/abyss/Sections$Section;-><init>(Ljava/lang/String;ILjava/util/function/Function;Ljava/util/function/Consumer;)V

    aput-object v2, v0, v1

    new-instance v1, Lorg/ichthys/abyss/Sections$Section;

    new-instance v2, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda14;

    invoke-direct {v2}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda14;-><init>()V

    new-instance v4, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda15;

    invoke-direct {v4}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda15;-><init>()V

    const-string v5, "before"

    const v6, 0x7f0400be

    invoke-direct {v1, v5, v6, v2, v4}, Lorg/ichthys/abyss/Sections$Section;-><init>(Ljava/lang/String;ILjava/util/function/Function;Ljava/util/function/Consumer;)V

    aput-object v1, v0, v3

    sput-object v0, Lorg/ichthys/abyss/Sections;->OTHER:[Lorg/ichthys/abyss/Sections$Section;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static advanced(Lorg/ichthys/abyss/Page;)V
    .registers 9

    const v0, 0x7f0400c2

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v0

    const v1, 0x7f040003

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda3;

    invoke-direct {v3, v1, p0}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda3;-><init>(Landroid/widget/TextView;Lorg/ichthys/abyss/Page;)V

    invoke-virtual {p0, v3}, Lorg/ichthys/abyss/Page;->onRefresh(Ljava/lang/Runnable;)V

    const v1, 0x7f040007

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0, p0}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda4;-><init>(Landroid/widget/TextView;Lorg/ichthys/abyss/Page;)V

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/Page;->onRefresh(Ljava/lang/Runnable;)V

    new-instance v0, Lorg/ichthys/abyss/CapturesRows;

    new-instance v1, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda5;-><init>()V

    const/4 v2, 0x1

    invoke-direct {v0, p0, v1, v2}, Lorg/ichthys/abyss/CapturesRows;-><init>(Lorg/ichthys/abyss/Page;Ljava/util/function/Supplier;Z)V

    iget-object v1, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v2, 0x7f040002

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/CapturesRows;->build(Ljava/lang/CharSequence;)V

    const v0, 0x7f0400c1

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v2

    const v6, 0x7f04004d

    const v7, 0x7f04004c

    const v3, 0x7f0400ca

    const-string v4, "v1.1"

    const v5, 0x7f0400b8

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lorg/ichthys/abyss/ComingNext;->add(Lorg/ichthys/abyss/Page;Lorg/ichthys/abyss/Page$Group;ILjava/lang/String;III)V

    const v6, 0x7f040049

    const v7, 0x7f04004b

    const v3, 0x7f0400bc

    const-string v4, "v1.2"

    const v5, 0x7f04000d

    invoke-static/range {v1 .. v7}, Lorg/ichthys/abyss/ComingNext;->add(Lorg/ichthys/abyss/Page;Lorg/ichthys/abyss/Page$Group;ILjava/lang/String;III)V

    return-void
.end method

.method private static advancedSummary(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 7

    sget-object v0, Lorg/ichthys/abyss/Sections;->TUNING:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v2, v1, :cond_1a

    aget-object v4, v0, v2

    const-string v5, ""

    invoke-static {v4, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_17

    add-int/lit8 v3, v3, 0x1

    :cond_17
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_1a
    if-nez v3, :cond_24

    const v0, 0x7f0400ba

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_24
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f040004

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static apps(Lorg/ichthys/abyss/Page;)V
    .registers 3

    const v0, 0x7f0400bb

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v0

    new-instance v1, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda25;

    invoke-direct {v1, v0, p0}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda25;-><init>(Lorg/ichthys/abyss/Page$Group;Lorg/ichthys/abyss/Page;)V

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/Page;->onRefresh(Ljava/lang/Runnable;)V

    return-void
.end method

.method static audio(Lorg/ichthys/abyss/Page;)V
    .registers 8

    iget-object v0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v1, 0x7f0400b1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->intro(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    new-instance v0, Lorg/ichthys/abyss/BluetoothRows;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/BluetoothRows;-><init>(Lorg/ichthys/abyss/Page;)V

    const v1, 0x7f04002b

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/BluetoothRows;->build(Lorg/ichthys/abyss/Page$Group;)V

    const v0, 0x7f0400c0

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v1

    const v0, 0x7f04001b

    sget-object v2, Lorg/ichthys/abyss/Sections;->BT_CODEC:Lorg/ichthys/abyss/Page$Choice;

    const v3, 0x7f04001c

    invoke-virtual {v1, v3, v0, v2}, Lorg/ichthys/abyss/Page$Group;->choice(IILorg/ichthys/abyss/Page$Choice;)Landroid/widget/LinearLayout;

    const v0, 0x7f040028

    sget-object v2, Lorg/ichthys/abyss/Sections;->BT_LDAC_QUALITY:Lorg/ichthys/abyss/Page$Choice;

    const v3, 0x7f040029

    invoke-virtual {v1, v3, v0, v2}, Lorg/ichthys/abyss/Page$Group;->choice(IILorg/ichthys/abyss/Page$Choice;)Landroid/widget/LinearLayout;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const v2, 0x7f040022

    const v3, 0x7f040021

    const-string v4, "persist.abyss.bt.offload"

    invoke-virtual/range {v1 .. v6}, Lorg/ichthys/abyss/Page$Group;->toggle(IILjava/lang/String;ZZ)Landroid/widget/LinearLayout;

    const v0, 0x7f0400cc

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object p0

    const v0, 0x7f0400e5

    const v1, 0x7f0400e4

    invoke-virtual {p0, v0, v1}, Lorg/ichthys/abyss/Page$Group;->info(II)Landroid/widget/LinearLayout;

    return-void
.end method

.method private static audioSummary(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lorg/ichthys/abyss/BluetoothRows;->lastName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_e

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_e
    sget-object v1, Lorg/ichthys/abyss/Sections;->BT_CODEC:Lorg/ichthys/abyss/Page$Choice;

    invoke-virtual {v1, p0}, Lorg/ichthys/abyss/Page$Choice;->current(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, Lorg/ichthys/abyss/Page$Choice;->prop:Ljava/lang/String;

    const-string v4, ""

    invoke-static {v3, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/ichthys/abyss/Page$Choice;->resolve(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_44

    sget-object v1, Lorg/ichthys/abyss/Sections;->BT_LDAC_QUALITY:Lorg/ichthys/abyss/Page$Choice;

    invoke-virtual {v1, p0}, Lorg/ichthys/abyss/Page$Choice;->current(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_44
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "persist.abyss.bt.offload"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_5a

    const v1, 0x7f040020

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5a
    const-string p0, " \u00b7 "

    invoke-static {p0, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static before(Lorg/ichthys/abyss/Page;)V
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v1

    iget-object v2, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v3, 0x7f040048

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    iget-object v2, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v3, 0x7f0400dd

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f0400de

    invoke-virtual {v1, v3, v2}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    iget-object v2, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v3, 0x7f040056

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f040057

    invoke-virtual {v1, v3, v2}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    iget-object v2, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v3, 0x7f040010

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f040011

    invoke-virtual {v1, v3, v2}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v2, 0x7f040058

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    return-void
.end method

.method static brightness(Lorg/ichthys/abyss/Page$Group;)V
    .registers 9

    iget-object v0, p0, Lorg/ichthys/abyss/Page$Group;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v7, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda1;

    invoke-direct {v7, v0}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;)V

    const v2, 0x7f040016

    const-string v3, "persist.abyss.brightness"

    const/4 v4, 0x1

    const/16 v5, 0x1e6

    const/16 v6, 0xa0

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lorg/ichthys/abyss/Page$Group;->slider(ILjava/lang/String;IIILjava/util/function/IntFunction;)Landroid/widget/LinearLayout;

    return-void
.end method

.method private static clampBrightness(I)I
    .registers 2

    const/16 v0, 0x1e6

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static find(Ljava/lang/String;)Lorg/ichthys/abyss/Sections$Section;
    .registers 10

    const/4 v0, 0x2

    new-array v1, v0, [[Lorg/ichthys/abyss/Sections$Section;

    sget-object v2, Lorg/ichthys/abyss/Sections;->SYSTEM:[Lorg/ichthys/abyss/Sections$Section;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    sget-object v4, Lorg/ichthys/abyss/Sections;->OTHER:[Lorg/ichthys/abyss/Sections$Section;

    aput-object v4, v1, v2

    move v2, v3

    :goto_e
    if-ge v2, v0, :cond_27

    aget-object v4, v1, v2

    array-length v5, v4

    move v6, v3

    :goto_14
    if-ge v6, v5, :cond_24

    aget-object v7, v4, v6

    iget-object v8, v7, Lorg/ichthys/abyss/Sections$Section;->id:Ljava/lang/String;

    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_21

    return-object v7

    :cond_21
    add-int/lit8 v6, v6, 0x1

    goto :goto_14

    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_27
    const/4 p0, 0x0

    return-object p0
.end method

.method private static installedIds()Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    :try_start_5
    new-instance v1, Lorg/ichthys/abyss/ModuleStore;

    new-instance v2, Ljava/io/File;

    const-string v3, "/data/misc/abyss"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/ichthys/abyss/ModuleStore;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Lorg/ichthys/abyss/ModuleStore;->list()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object v2, v2, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2a
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_2a} :catch_2b

    goto :goto_19

    :catch_2b
    :cond_2b
    return-object v0
.end method

.method static internet(Lorg/ichthys/abyss/Page;)V
    .registers 4

    iget-object v0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v1, 0x7f0400b1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->intro(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object p0

    const v0, 0x7f0400a4

    sget-object v1, Lorg/ichthys/abyss/Sections;->NET_MODE:Lorg/ichthys/abyss/Page$Choice;

    const v2, 0x7f0400a5

    invoke-virtual {p0, v2, v0, v1}, Lorg/ichthys/abyss/Page$Group;->choice(IILorg/ichthys/abyss/Page$Choice;)Landroid/widget/LinearLayout;

    const v0, 0x7f0400a1

    sget-object v1, Lorg/ichthys/abyss/Sections;->NET_FORMAT:Lorg/ichthys/abyss/Page$Choice;

    const v2, 0x7f0400a2

    invoke-virtual {p0, v2, v0, v1}, Lorg/ichthys/abyss/Page$Group;->choice(IILorg/ichthys/abyss/Page$Choice;)Landroid/widget/LinearLayout;

    const v0, 0x7f0400aa

    sget-object v1, Lorg/ichthys/abyss/Sections;->NET_RAT:Lorg/ichthys/abyss/Page$Choice;

    const v2, 0x7f0400ab

    invoke-virtual {p0, v2, v0, v1}, Lorg/ichthys/abyss/Page$Group;->choice(IILorg/ichthys/abyss/Page$Choice;)Landroid/widget/LinearLayout;

    const v0, 0x7f0400af

    sget-object v1, Lorg/ichthys/abyss/Sections;->NET_WINDOW:Lorg/ichthys/abyss/Page$Choice;

    const v2, 0x7f0400b0

    invoke-virtual {p0, v2, v0, v1}, Lorg/ichthys/abyss/Page$Group;->choice(IILorg/ichthys/abyss/Page$Choice;)Landroid/widget/LinearLayout;

    return-void
.end method

.method private static internetSummary(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 4

    sget-object v0, Lorg/ichthys/abyss/Sections;->NET_MODE:Lorg/ichthys/abyss/Page$Choice;

    invoke-virtual {v0, p0}, Lorg/ichthys/abyss/Page$Choice;->current(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lorg/ichthys/abyss/Sections;->NET_FORMAT:Lorg/ichthys/abyss/Page$Choice;

    invoke-virtual {v1, p0}, Lorg/ichthys/abyss/Page$Choice;->current(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f04009f

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$advanced$0(Landroid/widget/TextView;Lorg/ichthys/abyss/Page;)V
    .registers 4

    const-string v0, "sys.abyss.state"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_17

    iget-object p1, p1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v0, 0x7f0400b2

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_17
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$advanced$1(Landroid/widget/TextView;Lorg/ichthys/abyss/Page;)V
    .registers 2

    iget-object p1, p1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-static {p1}, Lorg/ichthys/abyss/Sections;->tuningText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$advanced$2()Ljava/util/function/Predicate;
    .registers 2

    invoke-static {}, Lorg/ichthys/abyss/Sections;->installedIds()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda9;

    invoke-direct {v1, v0}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda9;-><init>(Ljava/util/Set;)V

    return-object v1
.end method

.method static synthetic lambda$advanced$3(Ljava/util/Set;Lorg/ichthys/abyss/Captures$Item;)Z
    .registers 4

    const-string v0, "builtin:music"

    iget-object v1, p1, Lorg/ichthys/abyss/Captures$Item;->owner:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    iget-object p1, p1, Lorg/ichthys/abyss/Captures$Item;->owner:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$apps$0(Lorg/ichthys/abyss/Page$Group;Lorg/ichthys/abyss/Page;)V
    .registers 9

    invoke-virtual {p0}, Lorg/ichthys/abyss/Page$Group;->clear()V

    new-instance v0, Lorg/ichthys/abyss/ModuleStore;

    new-instance v1, Ljava/io/File;

    const-string v2, "/data/misc/abyss"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/ModuleStore;-><init>(Ljava/io/File;)V

    :try_start_f
    invoke-virtual {v0}, Lorg/ichthys/abyss/ModuleStore;->list()Ljava/util/List;

    move-result-object v1
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_13} :catch_14

    goto :goto_19

    :catch_14
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_19
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "builtin:music"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_27
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_39

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/ichthys/abyss/ModuleStore$Installed;

    iget-object v5, v5, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_27

    :cond_39
    invoke-static {v2}, Lorg/ichthys/abyss/Captures;->counts(Ljava/util/List;)Ljava/util/Map;

    move-result-object v2

    const-string v4, "music"

    invoke-static {v4}, Lorg/ichthys/abyss/Sections;->find(Ljava/lang/String;)Lorg/ichthys/abyss/Sections$Section;

    move-result-object v4

    iget-object v5, p1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    iget v6, v4, Lorg/ichthys/abyss/Sections$Section;->title:I

    invoke-virtual {v5, v6}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v6, v4, v3}, Lorg/ichthys/abyss/Sections;->musicSummary(Landroid/content/Context;Lorg/ichthys/abyss/Sections$Section;I)Ljava/lang/CharSequence;

    move-result-object v3

    new-instance v6, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda6;

    invoke-direct {v6, p1, v4}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda6;-><init>(Lorg/ichthys/abyss/Page;Lorg/ichthys/abyss/Sections$Section;)V

    invoke-virtual {p0, v5, v3, v6}, Lorg/ichthys/abyss/Page$Group;->link(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_67
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_92

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-virtual {v3}, Lorg/ichthys/abyss/ModuleStore$Installed;->name()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    iget-object v6, v3, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v5, v0, v3, v6}, Lorg/ichthys/abyss/Sections;->moduleSummary(Landroid/content/Context;Lorg/ichthys/abyss/ModuleStore;Lorg/ichthys/abyss/ModuleStore$Installed;I)Ljava/lang/CharSequence;

    move-result-object v5

    new-instance v6, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda7;

    invoke-direct {v6, p1, v3}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda7;-><init>(Lorg/ichthys/abyss/Page;Lorg/ichthys/abyss/ModuleStore$Installed;)V

    invoke-virtual {p0, v4, v5, v6}, Lorg/ichthys/abyss/Page$Group;->link(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    goto :goto_67

    :cond_92
    iget-object v0, p1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v1, 0x7f04000e

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v2, 0x7f04000f

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda8;

    invoke-direct {v2, p1}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda8;-><init>(Lorg/ichthys/abyss/Page;)V

    invoke-virtual {p0, v0, v1, v2}, Lorg/ichthys/abyss/Page$Group;->link(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    return-void
.end method

.method static synthetic lambda$apps$1(Lorg/ichthys/abyss/Page;Lorg/ichthys/abyss/Sections$Section;)V
    .registers 3

    iget-object v0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    iget-object p1, p1, Lorg/ichthys/abyss/Sections$Section;->id:Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/ichthys/abyss/SectionActivity;->intent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/Page;->start(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$apps$2(Lorg/ichthys/abyss/Page;Lorg/ichthys/abyss/ModuleStore$Installed;)V
    .registers 5

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const-class v2, Lorg/ichthys/abyss/ModuleSettingsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "org.ichthys.abyss.extra.MODULE_ID"

    iget-object p1, p1, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/Page;->start(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$apps$3(Lorg/ichthys/abyss/Page;)V
    .registers 4

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const-class v2, Lorg/ichthys/abyss/ModulesActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->start(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$brightness$0(Landroid/content/Context;I)Ljava/lang/CharSequence;
    .registers 3

    const/16 v0, 0xa0

    if-ne p1, v0, :cond_14

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const v0, 0x7f040015

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_14
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const v0, 0x7f040017

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$music$0(Landroid/widget/TextView;Lorg/ichthys/abyss/Page;)V
    .registers 2

    iget-object p1, p1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-static {p1}, Lorg/ichthys/abyss/Status;->musicNow(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$screen$0(Landroid/widget/TextView;Lorg/ichthys/abyss/Page;)V
    .registers 2

    iget-object p1, p1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-static {p1}, Lorg/ichthys/abyss/Status;->batteryDetail(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$static$0(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 2

    const v0, 0x7f040098

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$static$1(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 2

    const v0, 0x7f0400bf

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$system$0(Lorg/ichthys/abyss/Sections$Section;Lorg/ichthys/abyss/Page;)Ljava/lang/CharSequence;
    .registers 2

    iget-object p0, p0, Lorg/ichthys/abyss/Sections$Section;->summary:Ljava/util/function/Function;

    iget-object p1, p1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-interface {p0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method private static moduleSummary(Landroid/content/Context;Lorg/ichthys/abyss/ModuleStore;Lorg/ichthys/abyss/ModuleStore$Installed;I)Ljava/lang/CharSequence;
    .registers 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2}, Lorg/ichthys/abyss/ModuleStore$Installed;->version()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {p1, p2}, Lorg/ichthys/abyss/ModulesActivity;->needsSetup(Lorg/ichthys/abyss/ModuleStore;Lorg/ichthys/abyss/ModuleStore$Installed;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1c

    const p1, 0x7f040074

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1c
    if-lez p3, :cond_30

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const p2, 0x7f040035

    invoke-virtual {p0, p2, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_30
    const-string p0, " \u00b7 "

    invoke-static {p0, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static music(Lorg/ichthys/abyss/Page;)V
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v1

    const v2, 0x7f040097

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2, p0}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;Lorg/ichthys/abyss/Page;)V

    invoke-virtual {p0, v3}, Lorg/ichthys/abyss/Page;->onRefresh(Ljava/lang/Runnable;)V

    iget-object v2, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v3, 0x7f040099

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f04009a

    invoke-virtual {v1, v3, v2}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    new-instance v1, Lorg/ichthys/abyss/CapturesRows;

    const-string v2, "builtin:music"

    invoke-static {v2}, Lorg/ichthys/abyss/CapturesRows;->of(Ljava/lang/String;)Ljava/util/function/Predicate;

    move-result-object v2

    invoke-direct {v1, p0, v2, v0}, Lorg/ichthys/abyss/CapturesRows;-><init>(Lorg/ichthys/abyss/Page;Ljava/util/function/Predicate;Z)V

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v0, 0x7f040008

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lorg/ichthys/abyss/CapturesRows;->build(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static musicSummary(Landroid/content/Context;Lorg/ichthys/abyss/Sections$Section;I)Ljava/lang/CharSequence;
    .registers 4

    iget-object p1, p1, Lorg/ichthys/abyss/Sections$Section;->summary:Ljava/util/function/Function;

    invoke-interface {p1, p0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    if-nez p2, :cond_b

    return-object p1

    :cond_b
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const v0, 0x7f040035

    invoke-virtual {p0, v0, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u00b7 "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static navigation(Lorg/ichthys/abyss/Page;)V
    .registers 4

    const v0, 0x7f0400c4

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v0

    iget-object v1, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v2, 0x7f04009b

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v1, 0x7f040010

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    return-void
.end method

.method private static navigationSummary(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 2

    const v0, 0x7f04009c

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static quick(Lorg/ichthys/abyss/Page;)V
    .registers 4

    const v0, 0x7f0400c7

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object p0

    const/4 v0, 0x0

    sget-object v1, Lorg/ichthys/abyss/Sections;->NET_MODE:Lorg/ichthys/abyss/Page$Choice;

    const v2, 0x7f0400a5

    invoke-virtual {p0, v2, v0, v1}, Lorg/ichthys/abyss/Page$Group;->choice(IILorg/ichthys/abyss/Page$Choice;)Landroid/widget/LinearLayout;

    invoke-static {p0}, Lorg/ichthys/abyss/Sections;->brightness(Lorg/ichthys/abyss/Page$Group;)V

    return-void
.end method

.method static screen(Lorg/ichthys/abyss/Page;)V
    .registers 8

    iget-object v0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v1, 0x7f0400b1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->intro(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    const v0, 0x7f0400c9

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/Sections;->brightness(Lorg/ichthys/abyss/Page$Group;)V

    const v1, 0x7f0400b6

    sget-object v2, Lorg/ichthys/abyss/Sections;->SCREEN_TIMEOUT:Lorg/ichthys/abyss/Page$Choice;

    const v3, 0x7f0400b7

    invoke-virtual {v0, v3, v1, v2}, Lorg/ichthys/abyss/Page$Group;->choice(IILorg/ichthys/abyss/Page$Choice;)Landroid/widget/LinearLayout;

    const v0, 0x7f0400c6

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const v2, 0x7f0400e2

    const v3, 0x7f0400e1

    const-string v4, "persist.abyss.suspend"

    invoke-virtual/range {v1 .. v6}, Lorg/ichthys/abyss/Page$Group;->toggle(IILjava/lang/String;ZZ)Landroid/widget/LinearLayout;

    const v0, 0x7f040014

    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v2, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0, p0}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda2;-><init>(Landroid/widget/TextView;Lorg/ichthys/abyss/Page;)V

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/Page;->onRefresh(Ljava/lang/Runnable;)V

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v0, 0x7f040058

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {v1, v0, p0}, Lorg/ichthys/abyss/Page$Group;->paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;

    return-void
.end method

.method private static screenSummary(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 5

    sget-object v0, Lorg/ichthys/abyss/Sections;->SCREEN_TIMEOUT:Lorg/ichthys/abyss/Page$Choice;

    invoke-virtual {v0, p0}, Lorg/ichthys/abyss/Page$Choice;->current(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, "persist.abyss.brightness"

    const/16 v2, 0xa0

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Lorg/ichthys/abyss/Sections;->clampBrightness(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "persist.abyss.suspend"

    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_23

    const v2, 0x7f0400e0

    goto :goto_26

    :cond_23
    const v2, 0x7f0400df

    :goto_26
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f0400b4

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static system(Lorg/ichthys/abyss/Page;)V
    .registers 9

    const v0, 0x7f0400cb

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->group(I)Lorg/ichthys/abyss/Page$Group;

    move-result-object v0

    sget-object v1, Lorg/ichthys/abyss/Sections;->SYSTEM:[Lorg/ichthys/abyss/Sections$Section;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_21

    aget-object v4, v1, v3

    iget v5, v4, Lorg/ichthys/abyss/Sections$Section;->title:I

    new-instance v6, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda10;

    invoke-direct {v6, v4, p0}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda10;-><init>(Lorg/ichthys/abyss/Sections$Section;Lorg/ichthys/abyss/Page;)V

    new-instance v7, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda6;

    invoke-direct {v7, p0, v4}, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda6;-><init>(Lorg/ichthys/abyss/Page;Lorg/ichthys/abyss/Sections$Section;)V

    invoke-virtual {v0, v5, v6, v7}, Lorg/ichthys/abyss/Page$Group;->nav(ILjava/util/function/Supplier;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_21
    return-void
.end method

.method private static tuningText(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lorg/ichthys/abyss/Sections;->TUNING:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v2, :cond_38

    aget-object v4, v1, v3

    const-string v5, ""

    invoke-static {v4, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_35

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_24

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_24
    const/16 v6, 0xe

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_35
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_38
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_46

    const v0, 0x7f040006

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_46
    const v1, 0x7f040005

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n\n"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
