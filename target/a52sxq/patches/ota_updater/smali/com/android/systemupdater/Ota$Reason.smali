.class final Lcom/android/systemupdater/Ota$Reason;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemupdater/Ota;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Reason"
.end annotation


# static fields
.field static final DAMAGED:Lcom/android/systemupdater/Ota$Reason;

.field static final METERED:Lcom/android/systemupdater/Ota$Reason;

.field static final NETWORK:Lcom/android/systemupdater/Ota$Reason;

.field static final OTHER:Lcom/android/systemupdater/Ota$Reason;

.field static final QUEUED:Lcom/android/systemupdater/Ota$Reason;

.field static final REPLACED:Lcom/android/systemupdater/Ota$Reason;

.field static final TIME_LIMIT:Lcom/android/systemupdater/Ota$Reason;


# instance fields
.field private final args:[Ljava/lang/Object;

.field final failed:Z

.field final key:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lcom/android/systemupdater/Ota$Reason;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "STR_DM_CONNECT_FAIL"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v2}, Lcom/android/systemupdater/Ota$Reason;-><init>(Ljava/lang/String;Z[Ljava/lang/Object;)V

    sput-object v0, Lcom/android/systemupdater/Ota$Reason;->NETWORK:Lcom/android/systemupdater/Ota$Reason;

    new-instance v0, Lcom/android/systemupdater/Ota$Reason;

    const-string v2, "ota_fail_damaged"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-direct {v0, v2, v4, v3}, Lcom/android/systemupdater/Ota$Reason;-><init>(Ljava/lang/String;Z[Ljava/lang/Object;)V

    sput-object v0, Lcom/android/systemupdater/Ota$Reason;->DAMAGED:Lcom/android/systemupdater/Ota$Reason;

    new-instance v0, Lcom/android/systemupdater/Ota$Reason;

    const-string v2, "ota_fail_replaced"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-direct {v0, v2, v4, v3}, Lcom/android/systemupdater/Ota$Reason;-><init>(Ljava/lang/String;Z[Ljava/lang/Object;)V

    sput-object v0, Lcom/android/systemupdater/Ota$Reason;->REPLACED:Lcom/android/systemupdater/Ota$Reason;

    new-instance v0, Lcom/android/systemupdater/Ota$Reason;

    const-string v2, "ota_fail_metered"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-direct {v0, v2, v4, v3}, Lcom/android/systemupdater/Ota$Reason;-><init>(Ljava/lang/String;Z[Ljava/lang/Object;)V

    sput-object v0, Lcom/android/systemupdater/Ota$Reason;->METERED:Lcom/android/systemupdater/Ota$Reason;

    new-instance v0, Lcom/android/systemupdater/Ota$Reason;

    const-string v2, "ota_fail_queued"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-direct {v0, v2, v4, v3}, Lcom/android/systemupdater/Ota$Reason;-><init>(Ljava/lang/String;Z[Ljava/lang/Object;)V

    sput-object v0, Lcom/android/systemupdater/Ota$Reason;->QUEUED:Lcom/android/systemupdater/Ota$Reason;

    new-instance v0, Lcom/android/systemupdater/Ota$Reason;

    const-string v2, "ota_fail_other"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-direct {v0, v2, v4, v3}, Lcom/android/systemupdater/Ota$Reason;-><init>(Ljava/lang/String;Z[Ljava/lang/Object;)V

    sput-object v0, Lcom/android/systemupdater/Ota$Reason;->OTHER:Lcom/android/systemupdater/Ota$Reason;

    new-instance v0, Lcom/android/systemupdater/Ota$Reason;

    const-string v2, "ota_pause_time_limit"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-direct {v0, v2, v1, v3}, Lcom/android/systemupdater/Ota$Reason;-><init>(Ljava/lang/String;Z[Ljava/lang/Object;)V

    sput-object v0, Lcom/android/systemupdater/Ota$Reason;->TIME_LIMIT:Lcom/android/systemupdater/Ota$Reason;

    return-void
.end method

.method private varargs constructor <init>(Ljava/lang/String;Z[Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/Ota$Reason;->key:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/android/systemupdater/Ota$Reason;->failed:Z

    iput-object p3, p0, Lcom/android/systemupdater/Ota$Reason;->args:[Ljava/lang/Object;

    return-void
.end method

.method static full(J)Lcom/android/systemupdater/Ota$Reason;
    .registers 4

    new-instance v0, Lcom/android/systemupdater/Ota$Reason;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "ota_fail_storage"

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1, p0}, Lcom/android/systemupdater/Ota$Reason;-><init>(Ljava/lang/String;Z[Ljava/lang/Object;)V

    return-object v0
.end method

.method static space(JJJ)Lcom/android/systemupdater/Ota$Reason;
    .registers 7

    new-instance v0, Lcom/android/systemupdater/Ota$Reason;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "ota_alert_space"

    const/4 p2, 0x1

    invoke-direct {v0, p1, p2, p0}, Lcom/android/systemupdater/Ota$Reason;-><init>(Ljava/lang/String;Z[Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method text(Landroid/content/Context;)Ljava/lang/String;
    .registers 6

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemupdater/Ota$Reason;->key:Ljava/lang/String;

    const-string v2, "string"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iget-object p0, p0, Lcom/android/systemupdater/Ota$Reason;->args:[Ljava/lang/Object;

    invoke-virtual {p1, v0, p0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/android/systemupdater/Ota$Reason;->args:[Ljava/lang/Object;

    array-length v1, v0

    iget-object p0, p0, Lcom/android/systemupdater/Ota$Reason;->key:Ljava/lang/String;

    if-nez v1, :cond_8

    return-object p0

    :cond_8
    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
