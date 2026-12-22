.class final Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;
.super Ljava/lang/Object;
.source "KernelModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/kernel/KernelModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final absentKey:Ljava/lang/String;

.field final absentValue:Ljava/lang/String;

.field final backups:Ljava/lang/String;

.field final enabled:Z

.field final experimental:Z

.field final id:Ljava/lang/String;

.field final isDefault:Z

.field final label:Ljava/lang/String;

.field final markerKey:Ljava/lang/String;

.field final markerValue:Ljava/lang/String;

.field final notes:Ljava/lang/String;

.field final pkg:Ljava/lang/String;

.field final preferred:Z

.field final sha256:Ljava/lang/String;

.field final size:J

.field final uname:Ljava/util/regex/Pattern;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    .line 153
    const-string v0, "label"

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->label:Ljava/lang/String;

    .line 154
    const-string p1, "default"

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->isDefault:Z

    .line 155
    const-string p1, "experimental"

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->experimental:Z

    .line 156
    const-string p1, "preferred"

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->preferred:Z

    .line 157
    const-string p1, "notes"

    const-string v1, ""

    invoke-interface {p2, p1, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->notes:Ljava/lang/String;

    const/4 p1, 0x0

    .line 160
    :try_start_42
    const-string v2, "uname"

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_56

    .line 161
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_56

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1
    :try_end_56
    .catch Ljava/util/regex/PatternSyntaxException; {:try_start_42 .. :try_end_56} :catch_56

    .line 164
    :catch_56
    :cond_56
    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->uname:Ljava/util/regex/Pattern;

    .line 165
    const-string p1, "marker"

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->marker(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    .line 166
    aget-object v3, p1, v2

    iput-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->markerKey:Ljava/lang/String;

    const/4 v3, 0x1

    .line 167
    aget-object p1, p1, v3

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->markerValue:Ljava/lang/String;

    .line 168
    const-string p1, "marker_absent"

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->marker(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 169
    aget-object v4, p1, v2

    iput-object v4, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->absentKey:Ljava/lang/String;

    .line 170
    aget-object p1, p1, v3

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->absentValue:Ljava/lang/String;

    .line 171
    const-string p1, "backups"

    invoke-interface {p2, p1, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 172
    invoke-static {}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->-$$Nest$sfgetDIRNAME()Ljava/util/regex/Pattern;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-eqz v4, :cond_99

    goto :goto_9a

    :cond_99
    move-object p1, v1

    :goto_9a
    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->backups:Ljava/lang/String;

    .line 173
    const-string p1, "package"

    invoke-interface {p2, p1, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-wide/16 v4, 0x0

    .line 176
    :try_start_a6
    const-string v6, "size"

    const-string v7, "0"

    invoke-interface {p2, v6, v7}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_b4
    .catch Ljava/lang/NumberFormatException; {:try_start_a6 .. :try_end_b4} :catch_b5

    goto :goto_b6

    :catch_b5
    move-wide v6, v4

    .line 180
    :goto_b6
    const-string v8, "sha256"

    invoke-interface {p2, v8, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 181
    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->pkg:Ljava/lang/String;

    .line 182
    iput-wide v6, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->size:J

    .line 183
    iput-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->sha256:Ljava/lang/String;

    .line 185
    const-string v8, "enabled"

    invoke-interface {p2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_f1

    invoke-static {}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->-$$Nest$sfgetFILE()Ljava/util/regex/Pattern;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    if-eqz p1, :cond_f1

    cmp-long p1, v6, v4

    if-lez p1, :cond_f1

    invoke-static {}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->-$$Nest$sfgetSHA()Ljava/util/regex/Pattern;

    move-result-object p1

    .line 186
    invoke-virtual {p1, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    if-eqz p1, :cond_f1

    move v2, v3

    :cond_f1
    iput-boolean v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->enabled:Z

    return-void
.end method

.method private static marker(Ljava/lang/String;)[Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_8

    .line 191
    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_8
    const/16 v1, 0x3d

    .line 192
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_3b

    .line 193
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_3b

    invoke-static {}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->-$$Nest$sfgetMARKER()Ljava/util/regex/Pattern;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-nez v2, :cond_2c

    goto :goto_3b

    .line 194
    :cond_2c
    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 193
    :cond_3b
    :goto_3b
    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method markerSet(Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;)Z
    .registers 3

    .line 203
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->markerKey:Ljava/lang/String;

    if-eqz v0, :cond_14

    if-eqz p1, :cond_14

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->markerValue:Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method matches(Ljava/lang/String;)Z
    .registers 2

    .line 198
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->uname:Ljava/util/regex/Pattern;

    if-eqz p0, :cond_12

    if-eqz p1, :cond_12

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method ruledOut(Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;)Z
    .registers 3

    .line 208
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->absentKey:Ljava/lang/String;

    if-eqz v0, :cond_14

    if-eqz p1, :cond_14

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->absentValue:Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method
