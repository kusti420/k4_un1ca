.class final Lcom/android/systemui/recents/slim/SlimPanel$Swipes;
.super Ljava/lang/Object;
.source "SlimPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Swipes"
.end annotation


# instance fields
.field pending:I

.field final refused:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1704
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1706
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$Swipes;->refused:Ljava/util/Set;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimPanel$Swipes;-><init>()V

    return-void
.end method
