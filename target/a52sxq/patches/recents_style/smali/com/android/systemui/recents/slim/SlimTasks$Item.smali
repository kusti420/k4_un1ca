.class final Lcom/android/systemui/recents/slim/SlimTasks$Item;
.super Ljava/lang/Object;
.source "SlimTasks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimTasks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field color:I

.field dockable:Z

.field favorite:Z

.field icon:Landroid/graphics/drawable/Drawable;

.field identifier:Ljava/lang/String;

.field intent:Landroid/content/Intent;

.field label:Ljava/lang/CharSequence;

.field media:Z

.field owner:I

.field persistentId:I

.field pkg:Ljava/lang/String;

.field redacted:Z

.field state:I

.field top:Z

.field userId:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->owner:I

    .line 42
    iput v0, p0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->userId:I

    .line 59
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->dockable:Z

    return-void
.end method
