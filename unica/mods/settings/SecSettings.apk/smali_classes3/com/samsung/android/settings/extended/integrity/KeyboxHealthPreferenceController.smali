.class public Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;
.super Lcom/android/settings/core/BasePreferenceController;
.source "KeyboxHealthPreferenceController.java"


# static fields
.field static final HELPER_RC:Ljava/io/File;

.field private static final HELPER_TIMEOUT_MS:J = 0x1770L

.field static final KEY_WARNING:Ljava/lang/String; = "sec_ext_kbhealth_warning"

.field private static final LIST_TTL_MS:J = 0x36ee80L

.field static final PROP_REQ:Ljava/lang/String; = "sys.k4.kbhealth.req"

.field static final PROP_RESULT:Ljava/lang/String; = "sys.k4.kbhealth.result"

.field static final PROP_ROM_KEYBOX:Ljava/lang/String; = "persist.sys.keystore_compat"

.field static final REPORT:Ljava/io/File;

.field static final REPORT_DIR:Ljava/io/File;

.field static final STATUS_URL:Ljava/lang/String; = "https://android.googleapis.com/attestation/status"

.field private static final TAG:Ljava/lang/String; = "KeyboxHealth"

.field private static sRevoked:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sRevokedAt:J


# instance fields
.field private mLastStart:J

.field private final mMain:Landroid/os/Handler;

.field private mPref:Landroidx/preference/Preference;

.field private mRunning:Z

.field private mWarning:Landroidx/preference/Preference;


# direct methods
.method public static synthetic $r8$lambda$QIzKUR_QgJRKvapCDepsp-1BjL0(Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;)V
    .registers 1

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->work()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 56
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/misc/k4"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->REPORT_DIR:Ljava/io/File;

    .line 57
    new-instance v1, Ljava/io/File;

    const-string v2, "kbhealth.json"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->REPORT:Ljava/io/File;

    .line 58
    new-instance v0, Ljava/io/File;

    const-string v1, "/system_ext/etc/init/kbhealth.rc"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->HELPER_RC:Ljava/io/File;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 75
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/BasePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 68
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mMain:Landroid/os/Handler;

    return-void
.end method

.method private static date(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 342
    const-string v0, "UTC"

    :try_start_2
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd"

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 343
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    const/4 v2, 0x2

    .line 344
    invoke-static {v2}, Ljava/text/DateFormat;->getDateInstance(I)Ljava/text/DateFormat;

    move-result-object v2

    .line 345
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 346
    invoke-virtual {v1, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0
    :try_end_26
    .catch Ljava/text/ParseException; {:try_start_2 .. :try_end_26} :catch_26
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_26} :catch_26

    :catch_26
    return-object p0
.end method

.method private defaultSummaryColor()I
    .registers 3

    const v0, -0x777778

    .line 362
    :try_start_3
    iget-object p0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    const v1, 0x1010038

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    const/4 v1, 0x0

    .line 364
    invoke-virtual {p0, v1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    .line 365
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_18} :catch_19

    return v1

    :catch_19
    return v0
.end method

.method static parse(Ljava/lang/String;)Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 168
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 169
    new-instance p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;-><init>()V

    .line 170
    const-string v1, "generated_epoch"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->generatedEpoch:J

    .line 171
    const-string v1, "keybox_provider"

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->provider:Ljava/lang/String;

    .line 172
    const-string v1, "keybox_path"

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->keyboxPath:Ljava/lang/String;

    .line 173
    const-string v1, "keys"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_2c
    if-eqz v1, :cond_95

    .line 174
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_95

    .line 175
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_3b

    goto :goto_92

    .line 177
    :cond_3b
    new-instance v5, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Key;

    invoke-direct {v5}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Key;-><init>()V

    .line 178
    const-string v6, "algorithm"

    const-string v7, ""

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Key;->algorithm:Ljava/lang/String;

    .line 179
    const-string v6, "root_kind"

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Key;->rootKind:Ljava/lang/String;

    .line 180
    const-string v6, "certs"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    move v6, v2

    :goto_59
    if-eqz v4, :cond_8d

    .line 181
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v6, v8, :cond_8d

    .line 182
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_68

    goto :goto_8a

    .line 184
    :cond_68
    new-instance v9, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;

    invoke-direct {v9}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;-><init>()V

    .line 185
    const-string v10, "serial"

    invoke-virtual {v8, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;->serial:Ljava/lang/String;

    .line 186
    const-string v10, "not_after"

    invoke-virtual {v8, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;->notAfter:Ljava/lang/String;

    .line 187
    const-string v10, "expired"

    invoke-virtual {v8, v10, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    iput-boolean v8, v9, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;->expired:Z

    .line 188
    iget-object v8, v5, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Key;->certs:Ljava/util/List;

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_8a
    add-int/lit8 v6, v6, 0x1

    goto :goto_59

    .line 190
    :cond_8d
    iget-object v4, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->keys:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_92
    add-int/lit8 v3, v3, 0x1

    goto :goto_2c

    .line 192
    :cond_95
    const-string v1, "pif"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_b5

    .line 194
    const-string v1, "module_active"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->moduleActive:Z

    .line 195
    const-string v1, "module_id"

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->moduleId:Ljava/lang/String;

    .line 196
    const-string v1, "vending_targeted"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->vendingTargeted:Z

    :cond_b5
    return-object p0
.end method

.method private primaryColor()I
    .registers 4

    .line 354
    :try_start_0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    const-string v1, "color"

    const-string v2, "sec_widget_color_primary"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_e} :catch_f

    return p0

    .line 356
    :catch_f
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->defaultSummaryColor()I

    move-result p0

    return p0
.end method

.method private static providerName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_1f

    .line 327
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1f

    .line 328
    :cond_9
    const-string v0, "teesim"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string p0, "TEESimulator"

    return-object p0

    .line 329
    :cond_14
    const-string v0, "trickystore"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string p0, "Tricky Store"

    :cond_1e
    return-object p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readAll(Ljava/io/InputStream;I)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 247
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x4000

    .line 248
    new-array v1, v1, [B

    .line 250
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_22

    const/4 v3, 0x0

    .line 251
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 252
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    if-gt v2, p1, :cond_1a

    goto :goto_9

    :cond_1a
    new-instance p1, Ljava/io/IOException;

    const-string v0, "too large"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 254
    :cond_22
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_2c

    if-eqz p0, :cond_2b

    .line 255
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_2b
    return-object p1

    :catchall_2c
    move-exception p1

    if-eqz p0, :cond_37

    .line 246
    :try_start_2f
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    goto :goto_37

    :catchall_33
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_37
    :goto_37
    throw p1
.end method

.method private static requestReport()Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;
    .registers 9

    .line 137
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 140
    const-string v2, "sys.k4.kbhealth.result"

    const-string v3, ""

    invoke-static {v2, v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_18

    invoke-static {v2, v3}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    :cond_18
    const-string v4, "sys.k4.kbhealth.req"

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const-wide/16 v6, 0x1770

    add-long/2addr v4, v6

    move-object v6, v3

    .line 144
    :goto_29
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_41

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    cmp-long v7, v7, v4

    if-gez v7, :cond_41

    const-wide/16 v6, 0x64

    .line 145
    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V

    .line 146
    invoke-static {v2, v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_29

    .line 148
    :cond_41
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    const-string v4, "KeyboxHealth"

    if-eqz v2, :cond_50

    .line 149
    const-string v0, "helper did not answer"

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 153
    :cond_50
    :try_start_50
    new-instance v2, Ljava/lang/String;

    new-instance v5, Ljava/io/FileInputStream;

    sget-object v7, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->REPORT:Ljava/io/File;

    invoke-direct {v5, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v7, 0x100000

    invoke-static {v5, v7}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v5

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v5, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v2}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->parse(Ljava/lang/String;)Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;

    move-result-object v2

    .line 155
    iput-object v6, v2, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->result:Ljava/lang/String;

    .line 156
    iget-wide v5, v2, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->generatedEpoch:J

    const-wide/16 v7, 0x2

    add-long/2addr v5, v7

    cmp-long v0, v5, v0

    if-gez v0, :cond_79

    .line 157
    const-string v0, "stale report"

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_78
    .catch Ljava/io/IOException; {:try_start_50 .. :try_end_78} :catch_7a
    .catch Lorg/json/JSONException; {:try_start_50 .. :try_end_78} :catch_7a

    return-object v3

    :cond_79
    return-object v2

    :catch_7a
    move-exception v0

    .line 162
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "report unreadable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3
.end method

.method private static declared-synchronized revocations()Ljava/util/Map;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "revocation list: HTTP "

    const-class v1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;

    monitor-enter v1

    .line 207
    :try_start_5
    sget-object v2, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->sRevoked:Ljava/util/Map;

    if-eqz v2, :cond_1b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sget-wide v4, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->sRevokedAt:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x36ee80

    cmp-long v2, v2, v4

    if-gez v2, :cond_1b

    sget-object v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->sRevoked:Ljava/util/Map;
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_114

    monitor-exit v1

    return-object v0

    :cond_1b
    const/4 v2, 0x0

    .line 210
    :try_start_1c
    new-instance v3, Ljava/net/URL;

    const-string v4, "https://android.googleapis.com/attestation/status"

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_29} :catch_e9
    .catch Lorg/json/JSONException; {:try_start_1c .. :try_end_29} :catch_e9
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_29} :catch_e9
    .catchall {:try_start_1c .. :try_end_29} :catchall_e7

    const/16 v4, 0x1f40

    .line 211
    :try_start_2b
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v4, 0x2710

    .line 212
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v4, 0x0

    .line 213
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const/4 v4, 0x1

    .line 214
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 216
    const-string v4, "User-Agent"

    const-string v5, "Mozilla/5.0"

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    const-string v4, "Accept"

    const-string v5, "application/json"

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    const-string v4, "Accept-Encoding"

    const-string v5, "identity"

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    const-string v4, "Cache-Control"

    const-string v5, "no-cache"

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0xc8

    if-eq v4, v5, :cond_7b

    .line 221
    const-string v4, "KeyboxHealth"

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_74
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_74} :catch_e5
    .catch Lorg/json/JSONException; {:try_start_2b .. :try_end_74} :catch_e5
    .catch Ljava/lang/RuntimeException; {:try_start_2b .. :try_end_74} :catch_e5
    .catchall {:try_start_2b .. :try_end_74} :catchall_10c

    if-eqz v3, :cond_79

    .line 241
    :try_start_76
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_79
    .catchall {:try_start_76 .. :try_end_79} :catchall_114

    .line 222
    :cond_79
    monitor-exit v1

    return-object v2

    .line 224
    :cond_7b
    :try_start_7b
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    const/high16 v5, 0x1000000

    invoke-static {v4, v5}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->readAll(Ljava/io/InputStream;I)[B

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v4, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 225
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "entries"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 226
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 227
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    :goto_a0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d6

    .line 228
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 229
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_b5

    .line 230
    const-string v8, "REVOKED"

    goto :goto_bd

    :cond_b5
    const-string v8, "status"

    const-string v9, "REVOKED"

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_bd
    if-nez v7, :cond_c2

    .line 231
    const-string v7, ""

    goto :goto_ca

    :cond_c2
    const-string v9, "reason"

    const-string v10, ""

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 232
    :goto_ca
    invoke-static {v6}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth;->normalizeSerial(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v8, v7}, [Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a0

    .line 234
    :cond_d6
    sput-object v4, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->sRevoked:Ljava/util/Map;

    .line 235
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sput-wide v5, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->sRevokedAt:J
    :try_end_de
    .catch Ljava/io/IOException; {:try_start_7b .. :try_end_de} :catch_e5
    .catch Lorg/json/JSONException; {:try_start_7b .. :try_end_de} :catch_e5
    .catch Ljava/lang/RuntimeException; {:try_start_7b .. :try_end_de} :catch_e5
    .catchall {:try_start_7b .. :try_end_de} :catchall_10c

    if-eqz v3, :cond_e3

    .line 241
    :try_start_e0
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_e3
    .catchall {:try_start_e0 .. :try_end_e3} :catchall_114

    .line 236
    :cond_e3
    monitor-exit v1

    return-object v4

    :catch_e5
    move-exception v0

    goto :goto_eb

    :catchall_e7
    move-exception v0

    goto :goto_10e

    :catch_e9
    move-exception v0

    move-object v3, v2

    .line 238
    :goto_eb
    :try_start_eb
    const-string v4, "KeyboxHealth"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "revocation list: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_105
    .catchall {:try_start_eb .. :try_end_105} :catchall_10c

    if-eqz v3, :cond_10a

    .line 241
    :try_start_107
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_10a
    .catchall {:try_start_107 .. :try_end_10a} :catchall_114

    .line 239
    :cond_10a
    monitor-exit v1

    return-object v2

    :catchall_10c
    move-exception v0

    move-object v2, v3

    :goto_10e
    if-eqz v2, :cond_113

    .line 241
    :try_start_110
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 242
    :cond_113
    throw v0

    :catchall_114
    move-exception v0

    monitor-exit v1
    :try_end_116
    .catchall {:try_start_110 .. :try_end_116} :catchall_114

    throw v0
.end method

.method private show(Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;)V
    .registers 10

    .line 259
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mPref:Landroidx/preference/Preference;

    if-nez v0, :cond_6

    goto/16 :goto_134

    .line 261
    :cond_6
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->defaultSummaryColor()I

    move-result v0

    .line 262
    iget v1, p1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->kind:I

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_196

    .line 300
    iget-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    const-string v3, "sec_ext_kbhealth_unavailable"

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {v1, v3, v4}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_1a
    move-object v7, v1

    move v1, v0

    move-object v0, v7

    goto/16 :goto_f5

    .line 296
    :pswitch_1f
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    iget-object v1, p1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->date:Ljava/lang/String;

    invoke-static {v1}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->date(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "sec_ext_kbhealth_valid"

    invoke-static {v0, v3, v1}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 297
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->primaryColor()I

    move-result v1

    goto/16 :goto_f5

    .line 292
    :pswitch_37
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    iget-object v1, p1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->date:Ljava/lang/String;

    invoke-static {v1}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->date(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "sec_ext_kbhealth_unchecked"

    invoke-static {v0, v3, v1}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 293
    iget-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/samsung/android/settings/extended/integrity/SummaryColors;->pending(Landroid/content/Context;)I

    move-result v1

    goto/16 :goto_f5

    .line 288
    :pswitch_51
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    const-string v1, "sec_ext_kbhealth_unreadable"

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v3}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 289
    iget-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/samsung/android/settings/extended/integrity/SummaryColors;->bad(Landroid/content/Context;)I

    move-result v1

    goto/16 :goto_f5

    .line 284
    :pswitch_63
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    const-string v1, "sec_ext_kbhealth_software"

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v3}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 285
    iget-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/samsung/android/settings/extended/integrity/SummaryColors;->bad(Landroid/content/Context;)I

    move-result v1

    goto/16 :goto_f5

    .line 280
    :pswitch_75
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    iget-object v1, p1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->date:Ljava/lang/String;

    invoke-static {v1}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->date(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "sec_ext_kbhealth_expired"

    invoke-static {v0, v3, v1}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 281
    iget-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/samsung/android/settings/extended/integrity/SummaryColors;->bad(Landroid/content/Context;)I

    move-result v1

    goto :goto_f5

    .line 268
    :pswitch_8e
    const-string v0, "KEY_COMPROMISE"

    iget-object v1, p1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->reason:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a3

    .line 269
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    const-string v1, "sec_ext_kbhealth_revoked"

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v3}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d7

    .line 270
    :cond_a3
    const-string v0, "SOFTWARE_FLAW"

    iget-object v1, p1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->reason:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b8

    .line 271
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    const-string v1, "sec_ext_kbhealth_revoked_flaw"

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v3}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d7

    .line 272
    :cond_b8
    const-string v0, "SUSPENDED"

    iget-object v1, p1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->reason:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cd

    .line 273
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    const-string v1, "sec_ext_kbhealth_suspended"

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v3}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d7

    .line 275
    :cond_cd
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    const-string v1, "sec_ext_kbhealth_revoked_other"

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v3}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 277
    :goto_d7
    iget-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/samsung/android/settings/extended/integrity/SummaryColors;->bad(Landroid/content/Context;)I

    move-result v1

    goto :goto_f5

    .line 264
    :pswitch_de
    iget-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    const-string v3, "persist.sys.keystore_compat"

    invoke-static {v3, v2}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_eb

    .line 265
    const-string v3, "sec_ext_kbhealth_none_rom"

    goto :goto_ed

    :cond_eb
    const-string v3, "sec_ext_kbhealth_none"

    :goto_ed
    new-array v4, v2, [Ljava/lang/Object;

    .line 264
    invoke-static {v1, v3, v4}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_1a

    .line 303
    :goto_f5
    iget-object v3, p1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->provider:Ljava/lang/String;

    invoke-static {v3}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->providerName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_126

    .line 304
    iget v5, p1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->kind:I

    if-eq v5, v4, :cond_126

    iget v5, p1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->kind:I

    if-eqz v5, :cond_126

    .line 305
    iget-object v5, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    const-string v6, "sec_ext_kbhealth_source"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v5, v6, v3}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 307
    :cond_126
    iget-object v3, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mPref:Landroidx/preference/Preference;

    invoke-virtual {v3, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 308
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mPref:Landroidx/preference/Preference;

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->seslSetSummaryColor(I)V

    .line 310
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mWarning:Landroidx/preference/Preference;

    if-nez v0, :cond_135

    :goto_134
    return-void

    .line 311
    :cond_135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 312
    iget-object p1, p1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->warnings:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_140
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 313
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_15b

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 314
    :cond_15b
    iget-object v3, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    const/4 v5, 0x2

    if-ne v1, v5, :cond_163

    .line 315
    const-string v1, "sec_ext_kbhealth_warn_double_pif"

    goto :goto_165

    :cond_163
    const-string v1, "sec_ext_kbhealth_warn_vending"

    :goto_165
    new-array v5, v2, [Ljava/lang/Object;

    .line 314
    invoke-static {v3, v1, v5}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_140

    .line 317
    :cond_16f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_17b

    .line 318
    iget-object p0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mWarning:Landroidx/preference/Preference;

    invoke-virtual {p0, v2}, Landroidx/preference/Preference;->setVisible(Z)V

    return-void

    .line 321
    :cond_17b
    iget-object p1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mWarning:Landroidx/preference/Preference;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 322
    iget-object p1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mWarning:Landroidx/preference/Preference;

    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/settings/extended/integrity/SummaryColors;->bad(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/preference/Preference;->seslSetSummaryColor(I)V

    .line 323
    iget-object p0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mWarning:Landroidx/preference/Preference;

    invoke-virtual {p0, v4}, Landroidx/preference/Preference;->setVisible(Z)V

    return-void

    nop

    :pswitch_data_196
    .packed-switch 0x1
        :pswitch_de
        :pswitch_8e
        :pswitch_75
        :pswitch_63
        :pswitch_51
        :pswitch_37
        :pswitch_1f
    .end packed-switch
.end method

.method private start()V
    .registers 5

    .line 110
    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mRunning:Z

    if-nez v0, :cond_40

    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mPref:Landroidx/preference/Preference;

    if-eqz v0, :cond_40

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->getAvailabilityStatus()I

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_40

    :cond_f
    const/4 v0, 0x1

    .line 111
    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mRunning:Z

    .line 112
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mLastStart:J

    .line 113
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mPref:Landroidx/preference/Preference;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "sec_ext_kbhealth_checking"

    invoke-static {v1, v3, v2}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 114
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mPref:Landroidx/preference/Preference;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->defaultSummaryColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->seslSetSummaryColor(I)V

    .line 115
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController$$ExternalSyntheticLambda1;-><init>(Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;)V

    const-string p0, "KeyboxHealth"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_40
    :goto_40
    return-void
.end method

.method private static str(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 202
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    invoke-virtual {p0, p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static varargs string(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 373
    const-string v0, "string"

    invoke-static {v0, p1}, Lcom/samsung/android/settings/extended/utils/Utils;->getResourceId(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static todayUtc()Ljava/lang/String;
    .registers 3

    .line 334
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 335
    const-string v1, "UTC"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 336
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private work()V
    .registers 6

    const/4 v0, 0x0

    .line 122
    :try_start_1
    invoke-static {}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->requestReport()Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;

    move-result-object v1
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_5} :catch_12

    if-eqz v1, :cond_1b

    .line 123
    :try_start_7
    iget-object v2, v1, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->keyboxPath:Ljava/lang/String;

    if-eqz v2, :cond_1b

    invoke-static {}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->revocations()Ljava/util/Map;

    move-result-object v0
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_f} :catch_10

    goto :goto_1b

    :catch_10
    move-exception v2

    goto :goto_14

    :catch_12
    move-exception v2

    move-object v1, v0

    .line 125
    :goto_14
    const-string v3, "KeyboxHealth"

    const-string v4, "check failed"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1b
    :goto_1b
    const/4 v2, 0x0

    .line 128
    invoke-static {}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->todayUtc()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v0, v2, v3}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth;->evaluate(Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;Ljava/util/Map;ZLjava/lang/String;)Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;

    move-result-object v0

    .line 129
    iget-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mMain:Landroid/os/Handler;

    new-instance v2, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController$$ExternalSyntheticLambda0;-><init>(Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public displayPreference(Landroidx/preference/PreferenceScreen;)V
    .registers 3

    .line 88
    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->displayPreference(Landroidx/preference/PreferenceScreen;)V

    .line 89
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->getPreferenceKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mPref:Landroidx/preference/Preference;

    .line 90
    const-string v0, "sec_ext_kbhealth_warning"

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mWarning:Landroidx/preference/Preference;

    if-eqz p1, :cond_1b

    const/4 v0, 0x0

    .line 91
    invoke-virtual {p1, v0}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 92
    :cond_1b
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->getAvailabilityStatus()I

    move-result p1

    if-nez p1, :cond_24

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->start()V

    :cond_24
    return-void
.end method

.method public getAvailabilityStatus()I
    .registers 1

    .line 80
    iget-object p0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x4

    return p0

    .line 83
    :cond_a
    sget-object p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->HELPER_RC:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x0

    return p0

    :cond_14
    const/4 p0, 0x3

    return p0
.end method

.method public getBackgroundWorkerClass()Ljava/lang/Class;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public getIntentFilter()Landroid/content/IntentFilter;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getLaunchIntent()Landroid/content/Intent;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getSliceHighlightMenuRes()I
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method public getStatusText()Ljava/lang/String;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public getValue()Lcom/samsung/android/settings/cube/ControlValue;
    .registers 1

    const/4 p0, 0x0

    return-object p0
.end method

.method public handlePreferenceTreeClick(Landroidx/preference/Preference;)Z
    .registers 3

    if-eqz p1, :cond_16

    .line 104
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->getPreferenceKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroidx/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_16

    .line 105
    :cond_11
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->start()V

    const/4 p0, 0x1

    return p0

    :cond_16
    :goto_16
    const/4 p0, 0x0

    return p0
.end method

.method public hasAsyncUpdate()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method public ignoreUserInteraction()V
    .registers 1

    return-void
.end method

.method public isControllable()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method public isPublicSlice()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method public isSliceable()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method synthetic lambda$work$0$com-samsung-android-settings-extended-integrity-KeyboxHealthPreferenceController(Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;)V
    .registers 3

    .line 0
    const/4 v0, 0x0

    .line 130
    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mRunning:Z

    .line 131
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->show(Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;)V

    return-void
.end method

.method public needUserInteraction(Ljava/lang/Object;)Lcom/samsung/android/settings/cube/Controllable$ControllableType;
    .registers 2

    .line 390
    sget-object p0, Lcom/samsung/android/settings/cube/Controllable$ControllableType;->NO_INTERACTION:Lcom/samsung/android/settings/cube/Controllable$ControllableType;

    return-object p0
.end method

.method public runDefaultAction()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method public setValue(Lcom/samsung/android/settings/cube/ControlValue;)Lcom/samsung/android/settings/cube/ControlResult;
    .registers 2

    const/4 p0, 0x0

    return-object p0
.end method

.method public updateState(Landroidx/preference/Preference;)V
    .registers 6

    .line 97
    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->updateState(Landroidx/preference/Preference;)V

    .line 99
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->mLastStart:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long p1, v0, v2

    if-lez p1, :cond_13

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->start()V

    :cond_13
    return-void
.end method

.method public useDynamicSliceSummary()Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method
