.class final Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController$TickRunnable;
.super Ljava/lang/Object;
.source "ResolutionScalePreferenceController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TickRunnable"
.end annotation


# instance fields
.field public final f$0:Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController;


# direct methods
.method constructor <init>(Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController$TickRunnable;->f$0:Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController$TickRunnable;->f$0:Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController;

    invoke-virtual {p0}, Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController;->tick()V

    return-void
.end method
