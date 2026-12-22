.class public final Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;
.super Landroid/os/AsyncTask;
.source "AbyssBatteryRow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Lcom/samsung/android/sm/battery/entity/AppUsageEntity;",
        ">;",
        "Landroid/view/View$OnClickListener;"
    }
.end annotation


# static fields
.field private static final DAY:I = 0x64

.field private static final PACKAGE:Ljava/lang/String; = "org.ichthys.abyss"

.field private static final SINCE_CHARGE:I = 0x66

.field private static final TAG:Ljava/lang/String; = "AbyssBatteryRow"

.field private static final TWO_HOURS:I = 0x65


# instance fields
.field private final date:Ljava/util/Calendar;

.field private final owner:Luc/v;

.field private final period:Landroid/os/Bundle;

.field private final refillSummary:Z

.field private final rows:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/samsung/android/sm/battery/entity/AppUsageEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final stockRate:D

.field private final summaryPool:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/samsung/android/sm/battery/entity/AppUsageEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final type:I


# direct methods
.method private constructor <init>(Luc/v;Ljava/util/Calendar;I[JLkc/i;Ljava/util/ArrayList;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Luc/v;",
            "Ljava/util/Calendar;",
            "I[J",
            "Lkc/i;",
            "Ljava/util/ArrayList<",
            "Lcom/samsung/android/sm/battery/entity/AppUsageEntity;",
            ">;)V"
        }
    .end annotation

    .line 80
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 40
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->period:Landroid/os/Bundle;

    .line 81
    iput-object p1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->owner:Luc/v;

    .line 82
    iput-object p2, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->date:Ljava/util/Calendar;

    .line 83
    iput p3, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->type:I

    .line 84
    new-instance p2, Ljava/util/ArrayList;

    invoke-virtual {p6}, Ljava/util/ArrayList;->size()I

    move-result p3

    const/4 v0, 0x1

    add-int/2addr p3, v0

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    .line 85
    invoke-virtual {p6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_21
    :goto_21
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;

    if-eqz p3, :cond_21

    invoke-static {p3}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->abyss(Lcom/samsung/android/sm/battery/entity/AppUsageEntity;)Z

    move-result v1

    if-nez v1, :cond_21

    iget-object v1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-virtual {v1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_21

    .line 86
    :cond_3b
    iget-object p2, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-virtual {p6}, Ljava/util/ArrayList;->size()I

    move-result p3

    const/4 p6, 0x0

    if-ge p2, p3, :cond_4a

    move p2, v0

    goto :goto_4b

    :cond_4a
    move p2, p6

    :goto_4b
    iput-boolean p2, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->refillSummary:Z

    .line 87
    iget-object p2, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->period:Landroid/os/Bundle;

    const-string p3, "start_ms"

    aget-wide v1, p4, p6

    invoke-virtual {p2, p3, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 88
    iget-object p2, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->period:Landroid/os/Bundle;

    const-string p3, "end_ms"

    aget-wide v0, p4, v0

    invoke-virtual {p2, p3, v0, v1}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 93
    instance-of p1, p1, Luc/b0;

    if-eqz p1, :cond_71

    if-eqz p5, :cond_71

    .line 94
    new-instance p1, Ljava/util/ArrayList;

    iget-object p2, p5, Lkc/i;->e:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_72

    :cond_71
    const/4 p1, 0x0

    :goto_72
    iput-object p1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->summaryPool:Ljava/util/ArrayList;

    .line 96
    const-wide/16 p1, 0x0

    if-eqz p5, :cond_8c

    iget p3, p5, Lkc/i;->a:I

    if-lez p3, :cond_8c

    iget-wide p3, p5, Lkc/i;->b:D

    cmpl-double p3, p3, p1

    if-lez p3, :cond_8c

    .line 97
    iget p1, p5, Lkc/i;->a:I

    int-to-double p1, p1

    const-wide/high16 p3, 0x4024000000000000L    # 10.0

    div-double/2addr p1, p3

    iget-wide p3, p5, Lkc/i;->b:D

    div-double/2addr p1, p3

    goto :goto_8d

    :cond_8c
    nop

    :goto_8d
    iput-wide p1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->stockRate:D

    .line 98
    return-void
.end method

.method private static abyss(Lcom/samsung/android/sm/battery/entity/AppUsageEntity;)Z
    .registers 2

    .line 76
    iget v0, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->a:I

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->b:Lcom/samsung/android/sm/core/data/PkgUid;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->b:Lcom/samsung/android/sm/core/data/PkgUid;

    iget v0, v0, Lcom/samsung/android/sm/core/data/PkgUid;->b:I

    if-nez v0, :cond_1c

    iget-object p0, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->b:Lcom/samsung/android/sm/core/data/PkgUid;

    iget-object p0, p0, Lcom/samsung/android/sm/core/data/PkgUid;->a:Ljava/lang/String;

    const-string v0, "org.ichthys.abyss"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1c

    const/4 p0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 p0, 0x0

    :goto_1d
    return p0
.end method

.method public static bind(Landroid/view/View;Lcom/samsung/android/sm/battery/entity/AppUsageEntity;)V
    .registers 3

    .line 282
    iget-object v0, p1, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->abyssClick:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_9

    iget-object p1, p1, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->abyssClick:Landroid/view/View$OnClickListener;

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 283
    :cond_9
    return-void
.end method

.method static bounds(JLjava/time/ZoneId;IIIJ)[J
    .registers 14

    .line 65
    const/16 v0, 0x66

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ne p3, v0, :cond_e

    new-array p2, v2, [J

    aput-wide p6, p2, v3

    aput-wide p0, p2, v1

    return-object p2

    .line 66
    :cond_e
    invoke-static {p0, p1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object p6

    invoke-virtual {p6, p2}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object p6

    invoke-virtual {p6}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object p6

    add-int/lit8 p4, p4, -0x6

    int-to-long v4, p4

    .line 67
    invoke-virtual {p6, v4, v5}, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;

    move-result-object p4

    .line 68
    const/16 p6, 0x64

    if-ne p3, p6, :cond_26

    move p5, v3

    :cond_26
    invoke-virtual {p4, p5, v3}, Ljava/time/LocalDate;->atTime(II)Ljava/time/LocalDateTime;

    move-result-object p4

    .line 70
    if-ne p3, p6, :cond_2f

    const-wide/16 p5, 0x18

    goto :goto_31

    :cond_2f
    const-wide/16 p5, 0x2

    :goto_31
    invoke-virtual {p4, p5, p6}, Ljava/time/LocalDateTime;->plusHours(J)Ljava/time/LocalDateTime;

    move-result-object p3

    .line 71
    invoke-virtual {p4, p2}, Ljava/time/LocalDateTime;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object p4

    invoke-virtual {p4}, Ljava/time/ZonedDateTime;->toInstant()Ljava/time/Instant;

    move-result-object p4

    invoke-virtual {p4}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide p4

    .line 72
    invoke-virtual {p3, p2}, Ljava/time/LocalDateTime;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object p2

    invoke-virtual {p2}, Ljava/time/ZonedDateTime;->toInstant()Ljava/time/Instant;

    move-result-object p2

    invoke-virtual {p2}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide p2

    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    new-array p2, v2, [J

    aput-wide p4, p2, v3

    aput-wide p0, p2, v1

    .line 71
    return-object p2
.end method

.method public static charge(Luc/v;Lkc/h;)V
    .registers 4

    .line 47
    iget-wide v0, p1, Lkc/h;->b:J

    iput-wide v0, p0, Luc/v;->abyssCharge:J

    .line 48
    return-void
.end method

.method private static destination(Landroid/content/Context;)Landroid/content/Intent;
    .registers 5

    .line 143
    invoke-static {}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->enabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 144
    :cond_8
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v2, "org.ichthys.abyss"

    const-string v3, "org.ichthys.abyss.BatteryActivity"

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 145
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object p0

    .line 148
    if-eqz p0, :cond_37

    iget-object v2, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v2, :cond_37

    iget-object v2, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :cond_37

    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p0, p0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    if-ne p0, v2, :cond_37

    move-object v1, v0

    .line 146
    :cond_37
    return-object v1
.end method

.method private static displayCopy(Lcom/samsung/android/sm/battery/entity/AppUsageEntity;I)Lcom/samsung/android/sm/battery/entity/AppUsageEntity;
    .registers 7

    .line 187
    new-instance v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;

    iget v1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->a:I

    invoke-direct {v0, v1}, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;-><init>(I)V

    .line 188
    iget-object v1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->b:Lcom/samsung/android/sm/core/data/PkgUid;

    iput-object v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->b:Lcom/samsung/android/sm/core/data/PkgUid;

    .line 189
    iget-object v1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->c:Ljava/lang/String;

    iput-object v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->c:Ljava/lang/String;

    .line 190
    iget-wide v1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->d:D

    iput-wide v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->d:D

    .line 191
    int-to-double v1, p1

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    div-double/2addr v1, v3

    iput-wide v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->t:D

    .line 192
    iget p1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->u:I

    iput p1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->u:I

    .line 193
    iget-wide v1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->v:J

    iput-wide v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->v:J

    .line 194
    iget-wide v1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->w:J

    iput-wide v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->w:J

    .line 195
    iget p1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->x:I

    iput p1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->x:I

    .line 196
    iget-wide v1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->y:J

    iput-wide v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->y:J

    .line 197
    iget-wide v1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->z:J

    iput-wide v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->z:J

    .line 198
    iget-wide v1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->A:J

    iput-wide v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->A:J

    .line 199
    iget-wide v1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->B:J

    iput-wide v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->B:J

    .line 200
    iget-wide v1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->C:J

    iput-wide v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->C:J

    .line 201
    iget-wide v1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->D:J

    iput-wide v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->D:J

    .line 202
    iget p1, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->E:I

    iput p1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->E:I

    .line 203
    iget-object p0, p0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->F:Lcom/samsung/android/sm/battery/entity/AnomalyInfo;

    iput-object p0, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->F:Lcom/samsung/android/sm/battery/entity/AnomalyInfo;

    .line 204
    return-object v0
.end method

.method private static enabled()Z
    .registers 2

    .line 138
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_18

    .line 139
    const-string v0, "persist.abyss.enabled"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    .line 138
    :goto_19
    return v0
.end method

.method private normalize(Lcom/samsung/android/sm/battery/entity/AppUsageEntity;Ljava/util/Comparator;)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/samsung/android/sm/battery/entity/AppUsageEntity;",
            "Ljava/util/Comparator<",
            "Lcom/samsung/android/sm/battery/entity/AppUsageEntity;",
            ">;)V"
        }
    .end annotation

    .line 216
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->period:Landroid/os/Bundle;

    const-string v3, "share_capped"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 217
    iget-wide v5, v1, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->t:D

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    .line 218
    iget-object v2, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->summaryPool:Ljava/util/ArrayList;

    const-wide/16 v9, 0x3e8

    if-eqz v2, :cond_61

    iget-boolean v2, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->refillSummary:Z

    if-nez v2, :cond_2b

    iget-object v2, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->summaryPool:Ljava/util/ArrayList;

    invoke-static {v2}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->tenths(Ljava/util/ArrayList;)J

    move-result-wide v11

    sub-long v11, v9, v11

    cmp-long v2, v5, v11

    if-lez v2, :cond_61

    .line 219
    :cond_2b
    iget-object v2, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 220
    iget-object v2, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->summaryPool:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_36
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_5a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;

    .line 221
    if-eqz v11, :cond_59

    invoke-static {v11}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->abyss(Lcom/samsung/android/sm/battery/entity/AppUsageEntity;)Z

    move-result v12

    if-nez v12, :cond_59

    iget-object v12, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->owner:Luc/v;

    iget-object v12, v12, Luc/v;->c:Landroid/content/Context;

    invoke-static {v12, v11}, Lad/n;->a(Landroid/content/Context;Lcom/samsung/android/sm/battery/entity/AppUsageEntity;)Z

    move-result v12

    if-eqz v12, :cond_59

    iget-object v12, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 222
    :cond_59
    goto :goto_36

    .line 223
    :cond_5a
    iget-object v2, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    move-object/from16 v11, p2

    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 225
    :cond_61
    iget-object v2, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-static {v2}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->tenths(Ljava/util/ArrayList;)J

    move-result-wide v11

    .line 226
    sub-long/2addr v9, v11

    cmp-long v2, v5, v9

    if-gtz v2, :cond_6d

    return-void

    .line 230
    :cond_6d
    iget-object v2, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->period:Landroid/os/Bundle;

    const-string v5, "percent_per_mah"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v9

    .line 231
    long-to-double v13, v11

    div-double/2addr v13, v7

    move-wide v15, v7

    iget-wide v7, v1, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->d:D

    mul-double/2addr v7, v9

    add-double/2addr v13, v7

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    div-double/2addr v6, v13

    mul-double/2addr v9, v6

    .line 232
    iget-object v2, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->period:Landroid/os/Bundle;

    invoke-virtual {v2, v5, v9, v10}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 233
    iget-object v2, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->period:Landroid/os/Bundle;

    const/4 v5, 0x1

    invoke-virtual {v2, v3, v5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 234
    iget-wide v2, v1, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->d:D

    mul-double/2addr v9, v2

    mul-double/2addr v9, v15

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    .line 235
    int-to-double v6, v2

    div-double/2addr v6, v15

    iput-wide v6, v1, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->t:D

    .line 236
    const-wide/16 v6, 0x0

    cmp-long v1, v11, v6

    if-nez v1, :cond_9f

    return-void

    .line 240
    :cond_9f
    rsub-int v1, v2, 0x3e8

    .line 241
    nop

    .line 242
    iget-object v2, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v3, v2, [J

    .line 243
    iget-object v6, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    new-array v6, v6, [I

    .line 244
    move v8, v1

    move v7, v4

    :goto_b4
    iget-object v9, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v7, v9, :cond_db

    .line 245
    iget-object v9, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;

    iget-wide v9, v9, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->t:D

    mul-double/2addr v9, v15

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v9

    int-to-long v13, v1

    mul-long/2addr v9, v13

    .line 246
    div-long v13, v9, v11

    long-to-int v13, v13

    aput v13, v6, v7

    .line 247
    rem-long/2addr v9, v11

    aput-wide v9, v3, v7

    .line 248
    aget v9, v6, v7

    sub-int/2addr v8, v9

    .line 244
    add-int/lit8 v7, v7, 0x1

    goto :goto_b4

    .line 250
    :cond_db
    :goto_db
    add-int/lit8 v1, v8, -0x1

    if-lez v8, :cond_fb

    .line 251
    nop

    .line 252
    move v8, v4

    move v7, v5

    :goto_e2
    if-ge v7, v2, :cond_f0

    .line 253
    aget-wide v9, v3, v7

    aget-wide v11, v3, v8

    cmp-long v9, v9, v11

    if-lez v9, :cond_ed

    move v8, v7

    .line 252
    :cond_ed
    add-int/lit8 v7, v7, 0x1

    goto :goto_e2

    .line 255
    :cond_f0
    aget v7, v6, v8

    add-int/2addr v7, v5

    aput v7, v6, v8

    .line 256
    const-wide/16 v9, -0x1

    aput-wide v9, v3, v8

    .line 257
    move v8, v1

    goto :goto_db

    .line 258
    :cond_fb
    nop

    :goto_fc
    iget-object v1, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v4, v1, :cond_11a

    iget-object v1, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    iget-object v2, v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;

    aget v3, v6, v4

    invoke-static {v2, v3}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->displayCopy(Lcom/samsung/android/sm/battery/entity/AppUsageEntity;I)Lcom/samsung/android/sm/battery/entity/AppUsageEntity;

    move-result-object v2

    invoke-virtual {v1, v4, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_fc

    .line 259
    :cond_11a
    return-void
.end method

.method public static resume(Luc/v;)V
    .registers 5

    .line 103
    iget-object v0, p0, Luc/v;->abyssSelection:[I

    .line 104
    if-eqz v0, :cond_1a

    iget-object v1, p0, Luc/v;->abyssRequest:Ljava/lang/Object;

    if-nez v1, :cond_e

    invoke-static {}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->enabled()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 105
    :cond_e
    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v2, v0, v2

    const/4 v3, 0x2

    aget v0, v0, v3

    invoke-virtual {p0, v1, v2, v0}, Luc/v;->g(III)V

    .line 107
    :cond_1a
    return-void
.end method

.method private static stats(Luc/v;III)Lkc/i;
    .registers 6

    .line 53
    instance-of v0, p0, Luc/b0;

    const/16 v1, 0x66

    if-eqz v0, :cond_1a

    .line 54
    check-cast p0, Luc/b0;

    .line 55
    if-ne p1, v1, :cond_d

    iget-object p0, p0, Luc/b0;->i:Lkc/i;

    goto :goto_19

    :cond_d
    iget-object p0, p0, Luc/b0;->h:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkc/i;

    :goto_19
    return-object p0

    .line 57
    :cond_1a
    check-cast p0, Luc/y;

    .line 58
    if-ne p1, v1, :cond_21

    iget-object p0, p0, Luc/y;->j:Lkc/i;

    return-object p0

    .line 59
    :cond_21
    const/16 v0, 0x64

    if-ne p1, v0, :cond_32

    iget-object p0, p0, Luc/y;->i:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkc/i;

    return-object p0

    .line 60
    :cond_32
    iget-object p0, p0, Luc/y;->h:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    .line 61
    if-nez p0, :cond_42

    const/4 p0, 0x0

    goto :goto_4c

    :cond_42
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkc/i;

    :goto_4c
    return-object p0
.end method

.method private static tenths(Ljava/util/ArrayList;)J
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/samsung/android/sm/battery/entity/AppUsageEntity;",
            ">;)J"
        }
    .end annotation

    .line 208
    nop

    .line 209
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :goto_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;

    .line 210
    if-eqz v2, :cond_2d

    iget-wide v3, v2, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->t:D

    const-wide/16 v5, 0x0

    cmpl-double v3, v3, v5

    if-lez v3, :cond_2d

    invoke-static {v2}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->abyss(Lcom/samsung/android/sm/battery/entity/AppUsageEntity;)Z

    move-result v3

    if-nez v3, :cond_2d

    iget-wide v2, v2, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->t:D

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    mul-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    add-long/2addr v0, v2

    .line 211
    :cond_2d
    goto :goto_7

    .line 212
    :cond_2e
    return-wide v0
.end method

.method public static update(Luc/v;Ljava/util/Calendar;I[ILjava/util/ArrayList;)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Luc/v;",
            "Ljava/util/Calendar;",
            "I[I",
            "Ljava/util/ArrayList<",
            "Lcom/samsung/android/sm/battery/entity/AppUsageEntity;",
            ">;)V"
        }
    .end annotation

    .line 111
    move-object/from16 v1, p0

    move-object/from16 v0, p3

    iput-object v0, v1, Luc/v;->abyssSelection:[I

    .line 112
    iget-object v2, v1, Luc/v;->abyssRequest:Ljava/lang/Object;

    const/4 v7, 0x0

    if-eqz v2, :cond_35

    .line 113
    iget-object v2, v1, Luc/v;->abyssRequest:Ljava/lang/Object;

    check-cast v2, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;

    .line 114
    invoke-virtual {v2, v7}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->cancel(Z)Z

    .line 115
    const/4 v3, 0x0

    iput-object v3, v1, Luc/v;->abyssRequest:Ljava/lang/Object;

    .line 117
    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_35

    iget-object v3, v1, Luc/v;->g:Luc/u;

    if-eqz v3, :cond_35

    iget-object v3, v1, Luc/v;->g:Luc/u;

    iget-object v3, v3, Luc/u;->v:Ljava/util/ArrayList;

    iget-object v2, v2, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    if-ne v3, v2, :cond_35

    .line 118
    iget-object v2, v1, Luc/v;->g:Luc/u;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Luc/u;->v:Ljava/util/ArrayList;

    .line 119
    iget-object v2, v1, Luc/v;->g:Luc/u;

    invoke-virtual {v2}, Luc/u;->f()V

    .line 123
    :cond_35
    :try_start_35
    invoke-static {}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->enabled()Z

    move-result v2

    if-nez v2, :cond_3c

    return-void

    .line 124
    :cond_3c
    const/4 v2, 0x1

    aget v12, v0, v2

    const/4 v3, 0x2

    aget v13, v0, v3

    .line 125
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual/range {p1 .. p1}, Ljava/util/Calendar;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/TimeZone;->toZoneId()Ljava/time/ZoneId;

    move-result-object v10

    iget-wide v14, v1, Luc/v;->abyssCharge:J

    move/from16 v11, p2

    invoke-static/range {v8 .. v15}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->bounds(JLjava/time/ZoneId;IIIJ)[J

    move-result-object v4

    .line 127
    aget-wide v5, v4, v7

    const-wide/16 v8, 0x0

    cmp-long v0, v5, v8

    if-lez v0, :cond_81

    aget-wide v5, v4, v7

    aget-wide v2, v4, v2

    cmp-long v0, v5, v2

    if-ltz v0, :cond_67

    goto :goto_81

    .line 128
    :cond_67
    new-instance v0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;

    .line 129
    move/from16 v11, p2

    invoke-static {v1, v11, v12, v13}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->stats(Luc/v;III)Lkc/i;

    move-result-object v5

    move-object/from16 v2, p1

    move-object/from16 v6, p4

    move v3, v11

    invoke-direct/range {v0 .. v6}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;-><init>(Luc/v;Ljava/util/Calendar;I[JLkc/i;Ljava/util/ArrayList;)V

    .line 130
    iput-object v0, v1, Luc/v;->abyssRequest:Ljava/lang/Object;

    .line 131
    sget-object v1, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v2, v7, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_80
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_80} :catch_82
    .catch Ljava/lang/LinkageError; {:try_start_35 .. :try_end_80} :catch_82

    .line 134
    goto :goto_8a

    .line 127
    :cond_81
    :goto_81
    return-void

    .line 132
    :catch_82
    move-exception v0

    .line 133
    const-string v1, "AbyssBatteryRow"

    const-string v2, "Cannot select battery usage"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 135
    :goto_8a
    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Lcom/samsung/android/sm/battery/entity/AppUsageEntity;
    .registers 12

    .line 153
    const/4 p1, 0x0

    :try_start_1
    invoke-virtual {p0}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_be

    iget-object v0, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->owner:Luc/v;

    iget-object v0, v0, Luc/v;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->destination(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_13

    goto/16 :goto_be

    .line 154
    :cond_13
    iget-wide v0, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->stockRate:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_27

    iget-wide v4, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->stockRate:D

    cmpg-double v0, v4, v1

    if-gtz v0, :cond_25

    goto :goto_27

    :cond_25
    move v0, v3

    goto :goto_28

    :cond_27
    :goto_27
    const/4 v0, 0x1

    .line 156
    :goto_28
    if-eqz v0, :cond_30

    const-wide v4, 0x3f96c16c16c16c17L    # 0.022222222222222223

    goto :goto_32

    :cond_30
    iget-wide v4, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->stockRate:D

    .line 157
    :goto_32
    iget-object v6, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->period:Landroid/os/Bundle;

    const-string v7, "design_estimate"

    invoke-virtual {v6, v7, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 158
    iget-object v0, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->period:Landroid/os/Bundle;

    const-string v6, "percent_per_mah"

    invoke-virtual {v0, v6, v4, v5}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 159
    iget-object v0, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->owner:Luc/v;

    iget-object v0, v0, Luc/v;->c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v6, "content://org.ichthys.abyss.energy"

    .line 160
    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    const-string v7, "usage"

    iget-object v8, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->period:Landroid/os/Bundle;

    .line 159
    invoke-virtual {v0, v6, v7, p1, v8}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 161
    if-eqz v0, :cond_bd

    invoke-virtual {p0}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->isCancelled()Z

    move-result v6

    if-eqz v6, :cond_5f

    goto :goto_bd

    .line 162
    :cond_5f
    const-string v6, "mah"

    invoke-virtual {v0, v6}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    .line 163
    const-string v8, "duration_ms"

    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 164
    invoke-static {v6, v7}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_bc

    cmpg-double v0, v6, v1

    if-lez v0, :cond_bc

    const-wide/16 v0, 0x0

    cmp-long v0, v8, v0

    if-gtz v0, :cond_7c

    goto :goto_bc

    .line 166
    :cond_7c
    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-nez v0, :cond_84

    return-object p1

    .line 167
    :cond_84
    iget-object v0, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->period:Landroid/os/Bundle;

    const-string v1, "expected_mah"

    invoke-virtual {v0, v1, v6, v7}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 168
    iget-object v0, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->period:Landroid/os/Bundle;

    const-string v1, "expected_duration_ms"

    invoke-virtual {v0, v1, v8, v9}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 169
    new-instance v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;

    invoke-direct {v0, v3}, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;-><init>(I)V

    .line 170
    new-instance v1, Lcom/samsung/android/sm/core/data/PkgUid;

    const-string v2, "org.ichthys.abyss"

    invoke-direct {v1, v2, v3}, Lcom/samsung/android/sm/core/data/PkgUid;-><init>(Ljava/lang/String;I)V

    iput-object v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->b:Lcom/samsung/android/sm/core/data/PkgUid;

    .line 171
    const-string v1, "Abyss"

    iput-object v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->c:Ljava/lang/String;

    .line 172
    iput-wide v6, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->d:D

    .line 173
    const-wide/high16 v1, 0x4024000000000000L    # 10.0

    mul-double/2addr v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-double v3, v3

    div-double/2addr v3, v1

    iput-wide v3, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->t:D

    .line 174
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    iput v1, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->u:I

    .line 175
    iput-wide v8, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->v:J

    .line 176
    iput-object p0, v0, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;->abyssClick:Landroid/view/View$OnClickListener;
    :try_end_bb
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_bb} :catch_bf
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_bb} :catch_bf

    .line 177
    return-object v0

    .line 164
    :cond_bc
    :goto_bc
    return-object p1

    .line 161
    :cond_bd
    :goto_bd
    return-object p1

    .line 153
    :cond_be
    :goto_be
    return-object p1

    .line 178
    :catch_bf
    move-exception v0

    .line 179
    const-string v1, "AbyssBatteryRow"

    const-string v2, "Cannot load battery usage"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 180
    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 30
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->doInBackground([Ljava/lang/Void;)Lcom/samsung/android/sm/battery/entity/AppUsageEntity;

    move-result-object p1

    return-object p1
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 287
    :try_start_0
    iget-object v0, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->owner:Luc/v;

    iget-object v0, v0, Luc/v;->abyssRequest:Ljava/lang/Object;

    if-eq v0, p0, :cond_7

    return-void

    .line 288
    :cond_7
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 289
    invoke-static {p1}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->destination(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    .line 290
    if-eqz v0, :cond_1a

    iget-object v1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->period:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1a
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1a} :catch_1b
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_1a} :catch_1b

    .line 293
    :cond_1a
    goto :goto_23

    .line 291
    :catch_1b
    move-exception p1

    .line 292
    const-string v0, "AbyssBatteryRow"

    const-string v1, "Cannot open battery usage"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 294
    :goto_23
    return-void
.end method

.method protected onPostExecute(Lcom/samsung/android/sm/battery/entity/AppUsageEntity;)V
    .registers 4

    .line 263
    iget-object v0, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->owner:Luc/v;

    iget-object v0, v0, Luc/v;->abyssRequest:Ljava/lang/Object;

    if-ne v0, p0, :cond_7f

    if-eqz p1, :cond_7f

    invoke-static {}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->enabled()Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_7f

    .line 265
    :cond_f
    :try_start_f
    new-instance v0, Ll7/c;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Ll7/c;-><init>(I)V

    iget-object v0, v0, Ll7/c;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/Comparator;

    .line 266
    invoke-direct {p0, p1, v0}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->normalize(Lcom/samsung/android/sm/battery/entity/AppUsageEntity;Ljava/util/Comparator;)V

    .line 267
    iget-object v1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 268
    iget-object p1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 269
    iget-object p1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->owner:Luc/v;

    instance-of p1, p1, Luc/b0;

    if-eqz p1, :cond_45

    iget-object p1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v0, 0x3

    if-le p1, v0, :cond_45

    iget-object p1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 270
    :cond_45
    iget-object p1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->owner:Luc/v;

    iget-object p1, p1, Luc/v;->g:Luc/u;

    iget-object v0, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->date:Ljava/util/Calendar;

    iput-object v0, p1, Luc/u;->u:Ljava/util/Calendar;

    .line 271
    iget-object p1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->owner:Luc/v;

    iget-object p1, p1, Luc/v;->g:Luc/u;

    iget v0, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->type:I

    iput v0, p1, Luc/u;->t:I

    .line 272
    iget-object p1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->owner:Luc/v;

    iget-object p1, p1, Luc/v;->g:Luc/u;

    iget-object v0, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->rows:Ljava/util/ArrayList;

    iput-object v0, p1, Luc/u;->v:Ljava/util/ArrayList;

    .line 273
    iget-object p1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->owner:Luc/v;

    iget-object p1, p1, Luc/v;->a:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 274
    iget-object p1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->owner:Luc/v;

    iget-object p1, p1, Luc/v;->b:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 275
    iget-object p1, p0, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->owner:Luc/v;

    iget-object p1, p1, Luc/v;->g:Luc/u;

    invoke-virtual {p1}, Luc/u;->f()V
    :try_end_75
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_75} :catch_76
    .catch Ljava/lang/LinkageError; {:try_start_f .. :try_end_75} :catch_76

    .line 278
    goto :goto_7e

    .line 276
    :catch_76
    move-exception p1

    .line 277
    const-string v0, "AbyssBatteryRow"

    const-string v1, "Cannot display battery usage"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 279
    :goto_7e
    return-void

    .line 263
    :cond_7f
    :goto_7f
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 30
    check-cast p1, Lcom/samsung/android/sm/battery/entity/AppUsageEntity;

    invoke-virtual {p0, p1}, Lcom/samsung/android/sm/battery/ui/graph/AbyssBatteryRow;->onPostExecute(Lcom/samsung/android/sm/battery/entity/AppUsageEntity;)V

    return-void
.end method
