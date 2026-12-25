.class public final synthetic Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda13;->f$0:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda13;->f$0:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Steps;->lambda$journal$0(Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method
