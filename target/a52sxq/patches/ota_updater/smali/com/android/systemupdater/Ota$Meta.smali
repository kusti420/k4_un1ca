.class final Lcom/android/systemupdater/Ota$Meta;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemupdater/Ota;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Meta"
.end annotation


# instance fields
.field changelog:Ljava/lang/String;

.field file:Ljava/lang/String;

.field private json:Ljava/lang/String;

.field sha256:Ljava/lang/String;

.field size:J

.field uploaded:Ljava/lang/String;

.field variant:Ljava/lang/String;

.field version:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static parse(Ljava/lang/String;)Lcom/android/systemupdater/Ota$Meta;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/android/systemupdater/Ota$Meta;

    invoke-direct {v1}, Lcom/android/systemupdater/Ota$Meta;-><init>()V

    iput-object p0, v1, Lcom/android/systemupdater/Ota$Meta;->json:Ljava/lang/String;

    const-string p0, "version"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    const-string p0, "variant"

    const-string v2, ""

    invoke-virtual {v0, p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/android/systemupdater/Ota$Meta;->variant:Ljava/lang/String;

    const-string p0, "file"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/android/systemupdater/Ota$Meta;->file:Ljava/lang/String;

    const-string p0, "size"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, v1, Lcom/android/systemupdater/Ota$Meta;->size:J

    const-string p0, "sha256"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    const-string p0, "uploaded"

    invoke-virtual {v0, p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/android/systemupdater/Ota$Meta;->uploaded:Ljava/lang/String;

    const-string p0, "changelog"

    invoke-virtual {v0, p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/android/systemupdater/Ota$Meta;->changelog:Ljava/lang/String;

    iget-object p0, v1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->validVersion(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_6f

    iget-object p0, v1, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    const-string v0, "[0-9a-f]{64}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_6f

    iget-wide v2, v1, Lcom/android/systemupdater/Ota$Meta;->size:J

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-lez p0, :cond_6f

    iget-object p0, v1, Lcom/android/systemupdater/Ota$Meta;->file:Ljava/lang/String;

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_6f

    return-object v1

    :cond_6f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "bad ota.json"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method identity()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    iget-wide v1, p0, Lcom/android/systemupdater/Ota$Meta;->size:J

    iget-object p0, p0, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "|"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method offerable()Z
    .registers 2

    invoke-virtual {p0}, Lcom/android/systemupdater/Ota$Meta;->sameVariant()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object p0, p0, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-static {}, Lcom/android/systemupdater/Ota;->currentVersion()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/systemupdater/Ota;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method publish(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "meta"

    iget-object p0, p0, Lcom/android/systemupdater/Ota$Meta;->json:Ljava/lang/String;

    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "checked"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method sameVariant()Z
    .registers 2

    iget-object p0, p0, Lcom/android/systemupdater/Ota$Meta;->variant:Ljava/lang/String;

    sget-object v0, Lcom/android/systemupdater/Ota;->VARIANT:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method url()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/android/systemupdater/Ota;->BASE_URL:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/systemupdater/Ota$Meta;->file:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
