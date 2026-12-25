.class final Lorg/ichthys/cause/Cause$Said;
.super Ljava/lang/Object;
.source "Cause.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/cause/Cause;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Said"
.end annotation


# static fields
.field static final AT:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field static final COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

.field static volatile hour:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 18
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lorg/ichthys/cause/Cause$Said;->AT:Ljava/util/concurrent/ConcurrentHashMap;

    .line 19
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lorg/ichthys/cause/Cause$Said;->COUNT:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 20
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sput-wide v0, Lorg/ichthys/cause/Cause$Said;->hour:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
