.class final Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;
.super Ljava/lang/Object;
.source "K4PathRun.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/ui/K4PathRun;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Step"
.end annotation


# instance fields
.field final limit:J

.field final name:Ljava/lang/String;

.field final optional:Z

.field final who:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 6

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 17
    const/4 v0, 0x0

    aget-object v1, p1, v0

    iput-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->name:Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v2, p1, v1

    iput-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->who:Ljava/lang/String;

    const/4 v2, 0x2

    aget-object v2, p1, v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->limit:J

    array-length p1, p1

    const/4 v2, 0x3

    if-le p1, v2, :cond_21

    move v0, v1

    :cond_21
    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->optional:Z

    .line 18
    return-void
.end method
