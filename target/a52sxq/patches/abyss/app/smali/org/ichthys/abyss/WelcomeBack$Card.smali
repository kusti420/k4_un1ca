.class final Lorg/ichthys/abyss/WelcomeBack$Card;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/WelcomeBack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Card"
.end annotation


# instance fields
.field chargingMs:J

.field crashed:Z

.field durationMs:J

.field endMs:J

.field estHi:Ljava/lang/Double;

.field estHours:Ljava/lang/Double;

.field estLo:Ljava/lang/Double;

.field estMa:Ljava/lang/Double;

.field estMode:Ljava/lang/String;

.field levelEnd:Ljava/lang/Integer;

.field levelStart:Ljava/lang/Integer;

.field measuredMah:Ljava/lang/Double;

.field noPace:Lorg/ichthys/abyss/WelcomeBack$NoPace;

.field paceHours:Ljava/lang/Double;

.field startMs:J


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
