.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;
.super Ljava/lang/Object;
.source "ShoalNotesPage.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private at:I

.field private ch:C

.field final synthetic this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1497
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1498
    const/4 p1, -0x1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->at:I

    .line 1497
    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 3

    .line 1512
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->-$$Nest$fgetsyncing(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 1513
    :cond_9
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;Landroid/text/Editable;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 1527
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 1502
    return-void
.end method

.method synthetic lambda$afterTextChanged$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer$1(Landroid/text/Editable;)V
    .registers 5

    .line 1514
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->at:I

    if-ltz v0, :cond_1f

    .line 1515
    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->at:I

    iget-char v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->ch:C

    invoke-static {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->afterInsert(Ljava/lang/String;IC)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;

    move-result-object v0

    .line 1516
    const/4 v1, -0x1

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->at:I

    .line 1517
    if-eqz v0, :cond_1f

    .line 1518
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;->text:Ljava/lang/String;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;->cursor:I

    invoke-static {p1, v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->-$$Nest$msetField(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Ljava/lang/String;I)V

    .line 1519
    return-void

    .line 1522
    :cond_1f
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v0

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    .line 1523
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->-$$Nest$fputunfinished(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Z)V

    invoke-static {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->-$$Nest$fputsaveFailed(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Z)V

    .line 1524
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->-$$Nest$mglyphs(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Landroid/text/Editable;)V

    .line 1525
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->-$$Nest$msync(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)V

    .line 1526
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    .line 1506
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->-$$Nest$fgetsyncing(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)Z

    move-result v0

    if-nez v0, :cond_f

    if-nez p3, :cond_f

    const/4 p3, 0x1

    if-ne p4, p3, :cond_f

    move p3, p2

    goto :goto_10

    :cond_f
    const/4 p3, -0x1

    :goto_10
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->at:I

    .line 1507
    iget p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->at:I

    if-ltz p3, :cond_1b

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    goto :goto_1c

    :cond_1b
    const/4 p1, 0x0

    :goto_1c
    iput-char p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->ch:C

    .line 1508
    return-void
.end method
