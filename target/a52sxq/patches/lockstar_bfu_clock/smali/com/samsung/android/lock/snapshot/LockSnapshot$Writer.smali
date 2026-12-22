.class final Lcom/samsung/android/lock/snapshot/LockSnapshot$Writer;
.super Ljava/lang/Object;
.source "LockSnapshot.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/lock/snapshot/LockSnapshot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Writer"
.end annotation


# instance fields
.field private final blacklist mApp:Landroid/content/Context;


# direct methods
.method constructor blacklist <init>(Landroid/content/Context;)V
    .registers 2

    .line 444
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 445
    iput-object p1, p0, Lcom/samsung/android/lock/snapshot/LockSnapshot$Writer;->mApp:Landroid/content/Context;

    .line 446
    return-void
.end method


# virtual methods
.method public blacklist run()V
    .registers 2

    .line 450
    iget-object v0, p0, Lcom/samsung/android/lock/snapshot/LockSnapshot$Writer;->mApp:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->write(Landroid/content/Context;)V

    .line 451
    return-void
.end method
