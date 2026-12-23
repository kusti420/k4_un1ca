.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;
.super Ljava/lang/Object;
.source "ShoalNotesStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SavedDraft"
.end annotation


# instance fields
.field lockScreen:Z

.field newer:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;"
        }
    .end annotation
.end field

.field original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field pinned:Z

.field text:Ljava/lang/String;

.field tint:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 217
    const-string v0, ""

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->text:Ljava/lang/String;

    return-void
.end method
