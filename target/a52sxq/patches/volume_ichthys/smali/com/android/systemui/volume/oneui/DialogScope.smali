.class final Lcom/android/systemui/volume/oneui/DialogScope;
.super Ljava/lang/Object;
.source "DialogScope.java"


# instance fields
.field private disposed:Z

.field private final disposers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 2

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/DialogScope;->disposers:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method add(Ljava/lang/Runnable;)V
    .registers 3

    .line 14
    if-nez p1, :cond_3

    return-void

    .line 15
    :cond_3
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/DialogScope;->disposed:Z

    if-eqz v0, :cond_b

    .line 16
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_10

    .line 18
    :cond_b
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/DialogScope;->disposers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 20
    :goto_10
    return-void
.end method

.method dispose()V
    .registers 4

    .line 27
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/DialogScope;->disposed:Z

    if-eqz v0, :cond_5

    return-void

    .line 28
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/DialogScope;->disposed:Z

    .line 29
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/DialogScope;->disposers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v0

    :goto_f
    if-ltz v1, :cond_26

    .line 31
    :try_start_11
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/DialogScope;->disposers:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_1c
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_1c} :catch_1d

    .line 34
    goto :goto_23

    .line 32
    :catch_1d
    move-exception v0

    .line 33
    const-string v2, "dispose"

    invoke-static {v2, v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 29
    :goto_23
    add-int/lit8 v1, v1, -0x1

    goto :goto_f

    .line 36
    :cond_26
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/DialogScope;->disposers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 37
    return-void
.end method

.method isActive()Z
    .registers 2

    .line 23
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/DialogScope;->disposed:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
