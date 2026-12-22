.class final Lcom/android/systemui/recents/slim/SlimSidebar$Entry;
.super Ljava/lang/Object;
.source "SlimSidebar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimSidebar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field component:Landroid/content/ComponentName;

.field icon:Landroid/graphics/drawable/Drawable;

.field label:Ljava/lang/CharSequence;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/recents/slim/SlimSidebar-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimSidebar$Entry;-><init>()V

    return-void
.end method
