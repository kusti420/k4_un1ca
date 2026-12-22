.class final Lcom/android/systemui/recents/slim/SlimPanel$Pending;
.super Ljava/lang/Object;
.source "SlimPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pending"
.end annotation


# instance fields
.field consumer:Ljava/lang/Runnable;

.field done:Z

.field favoritesValue:Ljava/lang/String;

.field labelVersion:J

.field removalVersion:J

.field removing:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field result:Lcom/android/systemui/recents/slim/SlimTasks$Result;

.field settingsVersion:J

.field started:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 1200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel$Pending;-><init>()V

    return-void
.end method
