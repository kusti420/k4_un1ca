.class final Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;
.super Ljava/lang/Object;
.source "K4Anr.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/ui/K4Anr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Frames"
.end annotation


# instance fields
.field binderCall:Ljava/lang/String;

.field cut:Z

.field frames:I

.field holder:I

.field final lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field locks:I

.field final name:Ljava/lang/String;

.field final state:Ljava/lang/String;

.field final tid:I

.field transact:Z


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 5

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->lines:Ljava/util/List;

    .line 77
    const/4 v0, -0x1

    iput v0, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->holder:I

    .line 82
    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->name:Ljava/lang/String;

    .line 83
    iput p2, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->tid:I

    .line 84
    iput-object p3, p0, Lcom/samsung/android/settings/extended/ui/K4Anr$Frames;->state:Ljava/lang/String;

    .line 85
    return-void
.end method
