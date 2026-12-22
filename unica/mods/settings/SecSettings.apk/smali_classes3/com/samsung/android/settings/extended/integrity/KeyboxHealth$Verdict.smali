.class final Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;
.super Ljava/lang/Object;
.source "KeyboxHealth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/integrity/KeyboxHealth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Verdict"
.end annotation


# instance fields
.field date:Ljava/lang/String;

.field kind:I

.field provider:Ljava/lang/String;

.field reason:Ljava/lang/String;

.field final warnings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->kind:I

    .line 57
    const-string v0, ""

    iput-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->date:Ljava/lang/String;

    .line 59
    iput-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->reason:Ljava/lang/String;

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->warnings:Ljava/util/List;

    return-void
.end method
