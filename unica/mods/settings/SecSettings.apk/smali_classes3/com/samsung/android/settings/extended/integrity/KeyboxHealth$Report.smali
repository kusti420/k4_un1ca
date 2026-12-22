.class final Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;
.super Ljava/lang/Object;
.source "KeyboxHealth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/integrity/KeyboxHealth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Report"
.end annotation


# instance fields
.field generatedEpoch:J

.field keyboxPath:Ljava/lang/String;

.field final keys:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Key;",
            ">;"
        }
    .end annotation
.end field

.field moduleActive:Z

.field moduleId:Ljava/lang/String;

.field provider:Ljava/lang/String;

.field result:Ljava/lang/String;

.field vendingTargeted:Z


# direct methods
.method constructor <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    const-string v0, ""

    iput-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->result:Ljava/lang/String;

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->keys:Ljava/util/List;

    return-void
.end method
