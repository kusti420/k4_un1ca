.class public final synthetic Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/samsung/android/settings/extended/ui/K4Paths$Lines;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda1;->f$0:I

    return-void
.end method


# virtual methods
.method public final read(Ljava/io/BufferedReader;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget v0, p0, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda1;->f$0:I

    invoke-static {v0, p1}, Lcom/samsung/android/settings/extended/ui/K4Paths;->lambda$causes$0(ILjava/io/BufferedReader;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
