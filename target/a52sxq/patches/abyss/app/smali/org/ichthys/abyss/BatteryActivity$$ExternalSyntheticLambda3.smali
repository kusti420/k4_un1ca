.class public final synthetic Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/BatteryActivity;

.field public final synthetic f$1:Lorg/ichthys/abyss/BatteryPeriod;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/BatteryActivity;Lorg/ichthys/abyss/BatteryPeriod;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda3;->f$0:Lorg/ichthys/abyss/BatteryActivity;

    iput-object p2, p0, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda3;->f$1:Lorg/ichthys/abyss/BatteryPeriod;

    iput-boolean p3, p0, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda3;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda3;->f$0:Lorg/ichthys/abyss/BatteryActivity;

    iget-object v1, p0, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda3;->f$1:Lorg/ichthys/abyss/BatteryPeriod;

    iget-boolean p0, p0, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda3;->f$2:Z

    invoke-static {v0, v1, p0}, Lorg/ichthys/abyss/BatteryActivity;->$r8$lambda$cqY4rqx3WfX2xxY9iyTTs_1B8ZA(Lorg/ichthys/abyss/BatteryActivity;Lorg/ichthys/abyss/BatteryPeriod;Z)V

    return-void
.end method
