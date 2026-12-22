.class public final synthetic Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/k4/K4Audio$Sample;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda0;->f$0:I

    return-void
.end method


# virtual methods
.method public final read()Ljava/lang/String;
    .registers 2

    .line 0
    iget v0, p0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda0;->f$0:I

    invoke-static {v0}, Lcom/android/systemui/k4/K4Audio$Session;->lambda$register$1(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
