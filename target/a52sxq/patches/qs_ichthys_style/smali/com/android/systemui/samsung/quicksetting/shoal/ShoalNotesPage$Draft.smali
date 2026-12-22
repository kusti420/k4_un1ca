.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;
.super Ljava/lang/Object;
.source "ShoalNotesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Draft"
.end annotation


# instance fields
.field editingCreatedAt:J

.field editingId:J

.field editingOnLock:Z

.field lastSaved:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field pinned:Z

.field submitting:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field text:Ljava/lang/String;

.field tint:I


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    const-string v0, ""

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    .line 98
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;-><init>()V

    return-void
.end method


# virtual methods
.method hasChanges()Z
    .registers 4

    .line 107
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    const/4 v1, 0x1

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v1

    return v0

    .line 108
    :cond_d
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->pinned:Z

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-boolean v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    if-ne v0, v2, :cond_2b

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->tint:I

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    if-eq v0, v2, :cond_2a

    goto :goto_2b

    :cond_2a
    const/4 v1, 0x0

    :cond_2b
    :goto_2b
    return v1
.end method

.method isEmpty()Z
    .registers 5

    .line 112
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return v0
.end method
