.class final Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;
.super Ljava/lang/Object;
.source "K4Wake.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/ui/K4Wake;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Snapshot"
.end annotation


# instance fields
.field at:J

.field boot:I

.field closed:I

.field elapsed:J

.field fail:Ljava/lang/String;

.field ok:Ljava/lang/String;

.field readable:I

.field final sources:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;"
        }
    .end annotation
.end field

.field uptime:J


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    const-string v0, "u"

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->ok:Ljava/lang/String;

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->fail:Ljava/lang/String;

    .line 117
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;->sources:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/android/settings/extended/ui/K4Wake-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake$Snapshot;-><init>()V

    return-void
.end method
