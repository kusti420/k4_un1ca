.class final Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;
.super Ljava/lang/Object;
.source "K4Anr.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/ui/K4Anr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Trace"
.end annotation


# instance fields
.field final byTid:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;",
            ">;"
        }
    .end annotation
.end field

.field inputCut:Z

.field linesCut:Z

.field main:Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;

.field readError:Z

.field threadsCut:Z


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;->byTid:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/samsung/android/settings/extended/ui/K4Anr-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4Anr$Trace;-><init>()V

    return-void
.end method
