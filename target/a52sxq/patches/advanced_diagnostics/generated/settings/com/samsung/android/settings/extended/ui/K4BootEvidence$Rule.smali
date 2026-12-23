.class final Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;
.super Ljava/lang/Object;
.source "K4BootEvidence.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/ui/K4BootEvidence;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Rule"
.end annotation


# instance fields
.field final headline:Z

.field final out:Ljava/lang/String;

.field final pattern:Ljava/util/regex/Pattern;


# direct methods
.method constructor <init>(ZLjava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    iput-boolean p1, p0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->headline:Z

    .line 103
    invoke-static {p2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->pattern:Ljava/util/regex/Pattern;

    .line 104
    iput-object p3, p0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->out:Ljava/lang/String;

    .line 105
    return-void
.end method
