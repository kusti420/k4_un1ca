.class final Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;
.super Ljava/lang/Object;
.source "LockSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/lock/snapshot/LockSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Reads"
.end annotation


# static fields
.field static final blacklist BY_KEY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field blacklist accepted:J

.field blacklist active:I

.field blacklist issued:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 68
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->BY_KEY:Ljava/util/Map;

    return-void
.end method

.method constructor blacklist <init>()V
    .registers 1

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
