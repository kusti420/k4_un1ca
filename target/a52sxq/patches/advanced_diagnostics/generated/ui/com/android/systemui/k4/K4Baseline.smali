.class final Lcom/android/systemui/k4/K4Baseline;
.super Ljava/lang/Object;
.source "K4Baseline.java"


# static fields
.field private static final BOOT:Ljava/lang/String; = "lab_boot"

.field private static final RADIOS:Ljava/lang/String; = "lab_radios"

.field private static final STATES:[[Ljava/lang/String;


# instance fields
.field private final boot:I

.field private final prefs:Landroid/content/SharedPreferences;

.field private radios:I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 11
    const-string v0, "wifi"

    const-string v1, "on"

    const-string v2, "off"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    const-string v3, "present"

    const-string v4, "absent"

    const-string v5, "sim"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "connected"

    const-string v5, "disconnected"

    const-string v6, "data"

    filled-new-array {v6, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "airplane"

    filled-new-array {v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v3, v4, v1}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/k4/K4Baseline;->STATES:[[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .registers 4

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p2, p0, Lcom/android/systemui/k4/K4Baseline;->prefs:Landroid/content/SharedPreferences;

    .line 23
    const/4 p2, -0x1

    :try_start_6
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "boot_count"

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p2
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_10} :catch_11

    goto :goto_12

    .line 24
    :catch_11
    move-exception p1

    :goto_12
    nop

    .line 25
    iput p2, p0, Lcom/android/systemui/k4/K4Baseline;->boot:I

    .line 26
    return-void
.end method

.method static erase(Landroid/content/SharedPreferences$Editor;)Landroid/content/SharedPreferences$Editor;
    .registers 2

    .line 30
    const-string v0, "lab_boot"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "lab_radios"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "slot_used"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "slot_boot"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "slot_done"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method observe(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 52
    iget v0, p0, Lcom/android/systemui/k4/K4Baseline;->boot:I

    if-gez v0, :cond_5

    return-void

    .line 53
    :cond_5
    const/4 v0, 0x0

    move v1, v0

    :goto_7
    const/4 v2, 0x4

    if-ge v1, v2, :cond_58

    .line 54
    sget-object v2, Lcom/android/systemui/k4/K4Baseline;->STATES:[[Ljava/lang/String;

    aget-object v2, v2, v1

    .line 55
    aget-object v3, v2, v0

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_19

    .line 53
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 56
    :cond_19
    const/4 p1, 0x1

    aget-object v3, v2, p1

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x2

    if-eqz v3, :cond_25

    move v0, p1

    goto :goto_2e

    :cond_25
    aget-object p1, v2, v4

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    move v0, v4

    .line 57
    :cond_2e
    :goto_2e
    iget p1, p0, Lcom/android/systemui/k4/K4Baseline;->radios:I

    mul-int/2addr v1, v4

    const/4 p2, 0x3

    shl-int/2addr p2, v1

    not-int p2, p2

    and-int/2addr p1, p2

    shl-int p2, v0, v1

    or-int/2addr p1, p2

    .line 58
    iget p2, p0, Lcom/android/systemui/k4/K4Baseline;->radios:I

    if-eq p1, p2, :cond_57

    .line 59
    iput p1, p0, Lcom/android/systemui/k4/K4Baseline;->radios:I

    .line 60
    iget-object p1, p0, Lcom/android/systemui/k4/K4Baseline;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "lab_boot"

    iget v0, p0, Lcom/android/systemui/k4/K4Baseline;->boot:I

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "lab_radios"

    iget v0, p0, Lcom/android/systemui/k4/K4Baseline;->radios:I

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 62
    :cond_57
    return-void

    .line 64
    :cond_58
    return-void
.end method

.method restore(Lcom/android/systemui/k4/K4Network$Sink;)V
    .registers 13

    .line 34
    iget-object v0, p0, Lcom/android/systemui/k4/K4Baseline;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "lab_boot"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/k4/K4Baseline;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "lab_radios"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 36
    iget-object v2, p0, Lcom/android/systemui/k4/K4Baseline;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-static {v2}, Lcom/android/systemui/k4/K4Baseline;->erase(Landroid/content/SharedPreferences$Editor;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 37
    if-ltz v0, :cond_8d

    iget v2, p0, Lcom/android/systemui/k4/K4Baseline;->boot:I

    if-lt v2, v0, :cond_8d

    iget v2, p0, Lcom/android/systemui/k4/K4Baseline;->boot:I

    sub-int/2addr v2, v0

    const/4 v4, 0x1

    if-gt v2, v4, :cond_8d

    if-lez v1, :cond_8d

    const/16 v2, 0xff

    if-le v1, v2, :cond_32

    goto :goto_8d

    .line 38
    :cond_32
    move v2, v3

    :goto_33
    const/4 v4, 0x4

    const/4 v5, 0x3

    if-ge v2, v4, :cond_42

    mul-int/lit8 v4, v2, 0x2

    shr-int v4, v1, v4

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_3f

    return-void

    :cond_3f
    add-int/lit8 v2, v2, 0x1

    goto :goto_33

    .line 39
    :cond_42
    const-string v2, "baseline"

    const-string v6, "begin"

    invoke-interface {p1, v2, v6}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    move v7, v3

    :goto_4a
    if-ge v7, v4, :cond_65

    .line 41
    mul-int/lit8 v8, v7, 0x2

    shr-int v8, v1, v8

    and-int/2addr v8, v5

    .line 42
    if-eqz v8, :cond_62

    sget-object v9, Lcom/android/systemui/k4/K4Baseline;->STATES:[[Ljava/lang/String;

    aget-object v9, v9, v7

    aget-object v9, v9, v3

    sget-object v10, Lcom/android/systemui/k4/K4Baseline;->STATES:[[Ljava/lang/String;

    aget-object v10, v10, v7

    aget-object v8, v10, v8

    invoke-interface {p1, v9, v8}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    :cond_62
    add-int/lit8 v7, v7, 0x1

    goto :goto_4a

    .line 44
    :cond_65
    iget v1, p0, Lcom/android/systemui/k4/K4Baseline;->boot:I

    const-string v4, "reboot"

    if-eq v1, v0, :cond_6e

    invoke-interface {p1, v4, v6}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    :cond_6e
    sget-object v1, Lcom/android/systemui/k4/K4Baseline;->STATES:[[Ljava/lang/String;

    array-length v5, v1

    move v6, v3

    :goto_72
    if-ge v6, v5, :cond_80

    aget-object v7, v1, v6

    aget-object v7, v7, v3

    const-string v8, "unknown"

    invoke-interface {p1, v7, v8}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_72

    .line 47
    :cond_80
    iget v1, p0, Lcom/android/systemui/k4/K4Baseline;->boot:I

    const-string v3, "end"

    if-eq v1, v0, :cond_89

    invoke-interface {p1, v4, v3}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    :cond_89
    invoke-interface {p1, v2, v3}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    return-void

    .line 37
    :cond_8d
    :goto_8d
    return-void
.end method
