.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys$1;
.super Landroid/database/ContentObserver;
.source "ShoalGridKeys.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->watch(Landroid/content/ContentResolver;Ljava/lang/Runnable;)Landroid/database/ContentObserver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$onChange:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 3

    .line 37
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys$1;->val$onChange:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 40
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys$1;->val$onChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 41
    return-void
.end method
