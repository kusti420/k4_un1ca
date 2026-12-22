.class public final synthetic Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/samsung/android/settings/extended/kernel/KernelModel;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/android/settings/extended/kernel/KernelModel;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$$ExternalSyntheticLambda0;->f$0:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController$$ExternalSyntheticLambda0;->f$0:Lcom/samsung/android/settings/extended/kernel/KernelModel;

    invoke-static {p0}, Lcom/samsung/android/settings/extended/kernel/KernelPreferenceController;->lambda$refresh$0(Lcom/samsung/android/settings/extended/kernel/KernelModel;)V

    return-void
.end method
