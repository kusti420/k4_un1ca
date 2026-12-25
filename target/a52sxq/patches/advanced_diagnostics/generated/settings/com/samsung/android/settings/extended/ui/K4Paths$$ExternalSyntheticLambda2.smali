.class public final synthetic Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/samsung/android/settings/extended/ui/K4Paths$Lines;


# instance fields
.field public final synthetic f$0:Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;

.field public final synthetic f$1:J

.field public final synthetic f$2:J

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;JJI)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda2;->f$0:Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;

    iput-wide p2, p0, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda2;->f$1:J

    iput-wide p4, p0, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda2;->f$2:J

    iput p6, p0, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda2;->f$3:I

    return-void
.end method


# virtual methods
.method public final read(Ljava/io/BufferedReader;)Ljava/lang/Object;
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda2;->f$0:Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;

    iget-wide v1, p0, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda2;->f$1:J

    iget-wide v3, p0, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda2;->f$2:J

    iget v5, p0, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda2;->f$3:I

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lcom/samsung/android/settings/extended/ui/K4Paths;->lambda$update$0(Lcom/samsung/android/settings/extended/ui/K4PathLog$Clock;JJILjava/io/BufferedReader;)Lcom/samsung/android/settings/extended/ui/K4PathLog$Shots;

    move-result-object p1

    return-object p1
.end method
