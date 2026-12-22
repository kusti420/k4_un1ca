.class final Landroid/app/VolumePosition$PositionEditor;
.super Ljava/lang/Object;
.source "VolumePosition.java"

# interfaces
.implements Landroid/content/SharedPreferences$Editor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/VolumePosition;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PositionEditor"
.end annotation


# instance fields
.field private final delegate:Landroid/content/SharedPreferences$Editor;

.field final synthetic this$0:Landroid/app/VolumePosition;


# direct methods
.method constructor <init>(Landroid/app/VolumePosition;Landroid/content/SharedPreferences$Editor;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 85
    iput-object p1, p0, Landroid/app/VolumePosition$PositionEditor;->this$0:Landroid/app/VolumePosition;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Landroid/app/VolumePosition$PositionEditor;->delegate:Landroid/content/SharedPreferences$Editor;

    return-void
.end method


# virtual methods
.method public apply()V
    .registers 3

    .line 107
    const-class v0, Landroid/app/VolumePosition;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Landroid/app/VolumePosition$PositionEditor;->delegate:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public clear()Landroid/content/SharedPreferences$Editor;
    .registers 2

    .line 100
    iget-object v0, p0, Landroid/app/VolumePosition$PositionEditor;->delegate:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    return-object p0
.end method

.method public commit()Z
    .registers 3

    .line 106
    const-class v0, Landroid/app/VolumePosition;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Landroid/app/VolumePosition$PositionEditor;->delegate:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    .registers 4

    .line 101
    iget-object v0, p0, Landroid/app/VolumePosition$PositionEditor;->delegate:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-object p0
.end method

.method public putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    .registers 4

    .line 102
    iget-object v0, p0, Landroid/app/VolumePosition$PositionEditor;->delegate:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    return-object p0
.end method

.method public putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    .registers 8

    .line 87
    const-string v0, "VolumeStarYLocation"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 88
    iget-object v0, p0, Landroid/app/VolumePosition$PositionEditor;->this$0:Landroid/app/VolumePosition;

    invoke-static {v0}, Landroid/app/VolumePosition;->-$$Nest$mheight(Landroid/app/VolumePosition;)I

    move-result v0

    .line 89
    const-string v1, "k4.volumestar.origin.v1"

    if-lez p2, :cond_1e

    if-ge p2, v0, :cond_1e

    iget-object v2, p0, Landroid/app/VolumePosition$PositionEditor;->delegate:Landroid/content/SharedPreferences$Editor;

    invoke-static {p2, v0}, Landroid/app/VolumePosition;->-$$Nest$smorigin(II)J

    move-result-wide v3

    invoke-interface {v2, v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_23

    .line 90
    :cond_1e
    iget-object v0, p0, Landroid/app/VolumePosition$PositionEditor;->delegate:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 92
    :cond_23
    :goto_23
    iget-object v0, p0, Landroid/app/VolumePosition$PositionEditor;->delegate:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 93
    return-object p0
.end method

.method public putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    .registers 5

    .line 103
    iget-object v0, p0, Landroid/app/VolumePosition$PositionEditor;->delegate:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    return-object p0
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    .registers 4

    .line 104
    iget-object v0, p0, Landroid/app/VolumePosition$PositionEditor;->delegate:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-object p0
.end method

.method public putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/content/SharedPreferences$Editor;"
        }
    .end annotation

    .line 105
    iget-object v0, p0, Landroid/app/VolumePosition$PositionEditor;->delegate:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    return-object p0
.end method

.method public remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    .registers 4

    .line 96
    const-string v0, "VolumeStarYLocation"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Landroid/app/VolumePosition$PositionEditor;->delegate:Landroid/content/SharedPreferences$Editor;

    const-string v1, "k4.volumestar.origin.v1"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 97
    :cond_f
    iget-object v0, p0, Landroid/app/VolumePosition$PositionEditor;->delegate:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 98
    return-object p0
.end method
