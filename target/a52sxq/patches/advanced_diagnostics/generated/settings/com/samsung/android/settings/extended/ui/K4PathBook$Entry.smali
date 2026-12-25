.class final Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;
.super Ljava/lang/Object;
.source "K4PathBook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/ui/K4PathBook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final bad:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/samsung/android/settings/extended/ui/K4PathRun;",
            ">;"
        }
    .end annotation
.end field

.field cancelled:I

.field final counted:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field failed:I

.field firstFailed:J

.field floor:J

.field good:I

.field goodRom:Ljava/lang/String;

.field lastGood:Lcom/samsung/android/settings/extended/ui/K4PathRun;

.field unknown:I


# direct methods
.method constructor <init>()V
    .registers 3

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->firstFailed:J

    iput-wide v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->floor:J

    .line 25
    const-string v0, "unknown"

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->goodRom:Ljava/lang/String;

    .line 27
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->bad:Ljava/util/ArrayDeque;

    .line 28
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->counted:Ljava/util/ArrayDeque;

    return-void
.end method
