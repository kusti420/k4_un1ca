.class final Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;
.super Ljava/lang/Object;
.source "K4PathRun.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/ui/K4PathRun;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Action"
.end annotation


# instance fields
.field final detail:Z

.field final name:Ljava/lang/String;

.field final source:Ljava/lang/String;

.field final steps:[Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 6

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-string v0, "\\|"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 24
    const/4 v0, 0x0

    aget-object v1, p1, v0

    iput-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->name:Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v1, p1, v1

    iput-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->source:Ljava/lang/String;

    const/4 v1, 0x2

    aget-object v1, p1, v1

    const-string v2, "detail"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->detail:Z

    .line 25
    const/4 v1, 0x3

    aget-object p1, p1, v1

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 26
    array-length v1, p1

    new-array v1, v1, [Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    iput-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->steps:[Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    .line 27
    nop

    :goto_2d
    array-length v1, p1

    if-ge v0, v1, :cond_3e

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->steps:[Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    new-instance v2, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    aget-object v3, p1, v0

    invoke-direct {v2, v3}, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;-><init>(Ljava/lang/String;)V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2d

    .line 28
    :cond_3e
    return-void
.end method


# virtual methods
.method index(Ljava/lang/String;)I
    .registers 4

    .line 30
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->steps:[Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    array-length v1, v1

    if-ge v0, v1, :cond_16

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->steps:[Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    return v0

    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 31
    :cond_16
    const/4 p1, -0x1

    return p1
.end method
