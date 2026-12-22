.class final Lcom/samsung/android/settings/extended/ui/K4Boot$Console;
.super Ljava/lang/Object;
.source "K4Boot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/ui/K4Boot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Console"
.end annotation


# instance fields
.field final tag:Ljava/lang/String;

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 235
    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Boot$Console;->tag:Ljava/lang/String;

    .line 236
    iput-object p2, p0, Lcom/samsung/android/settings/extended/ui/K4Boot$Console;->text:Ljava/lang/String;

    .line 237
    return-void
.end method
