.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;
.super Landroid/text/style/ClickableSpan;
.source "ShoalNotesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->entityText(Landroid/content/Context;Ljava/util/List;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

.field final synthetic val$e:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

.field final synthetic val$mark:I

.field final synthetic val$n:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 823
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;->val$e:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;->val$n:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iput p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;->val$mark:I

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onClick$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$3(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V
    .registers 5

    .line 826
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mact(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 826
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;->val$e:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;->val$n:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 827
    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .registers 3

    .line 831
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;->val$mark:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 832
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    .line 833
    return-void
.end method
