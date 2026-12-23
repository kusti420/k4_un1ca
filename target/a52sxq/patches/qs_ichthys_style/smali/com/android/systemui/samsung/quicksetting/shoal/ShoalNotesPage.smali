.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;
.super Landroid/widget/LinearLayout;
.source "ShoalNotesPage.java"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Ring;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;
    }
.end annotation


# static fields
.field private static final ACTION:F = 44.0f

.field private static final A_COPY:I = 0x1

.field private static final A_DELETE:I = 0x4

.field private static final A_ON_LOCK:I = 0x3

.field private static final A_PIN:I = 0x0

.field private static final A_SHARE:I = 0x2

.field private static final BAR_HEIGHT:F = 9.0f

.field private static final CARD_GAP:F = 10.0f

.field private static final CARD_PAD_H:F = 16.0f

.field private static final CARD_PAD_V:F = 13.0f

.field private static final CARD_RADIUS:F = 20.0f

.field private static final CARD_TITLE_SP:F = 15.0f

.field private static final CHECK_BOX:F = 16.0f

.field private static final ITEM_HEIGHT:F = 28.0f

.field private static final LABEL_SP:F = 11.0f

.field private static final PILL_HEIGHT:F = 46.0f

.field static final PREF_ACTIONS:Ljava/lang/String; = "qs_notes_actions"

.field static final PREF_CLIPBOARD:Ljava/lang/String; = "qs_notes_clipboard"

.field static final PREF_COLOURS:Ljava/lang/String; = "qs_notes_colours"

.field static final PREF_LAYOUT:Ljava/lang/String; = "qs_notes_layout"

.field static final PREF_LOCKED:Ljava/lang/String; = "qs_notes_locked"

.field static final PREF_PAGE:Ljava/lang/String; = "qs_notes_page"

.field static final PREF_TICKED:Ljava/lang/String; = "qs_notes_ticked"

.field static final PREF_TIME:Ljava/lang/String; = "qs_notes_time"

.field private static final TEXT_SP:F = 14.5f

.field private static final TITLE_SP:F = 18.0f

.field private static final sByUser:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;",
            ">;"
        }
    .end annotation
.end field

.field private static sOpenNotesUntil:J

.field private static sOpenOwner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;


# instance fields
.field private actions:Z

.field private clip:Ljava/lang/String;

.field private clipStamp:J

.field private clipboardOn:Z

.field private colours:Z

.field private final composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

.field private copiedId:J

.field private final count:Landroid/widget/TextView;

.field private final density:F

.field private dismissedClip:Ljava/lang/String;

.field private dismissedStamp:J

.field private drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

.field private final emptyMsg:Landroid/widget/TextView;

.field private final emptyView:Landroid/widget/LinearLayout;

.field private final foot:Landroid/widget/LinearLayout;

.field private grid:Z

.field private heldId:J

.field private final list:Landroid/widget/LinearLayout;

.field private final listScroll:Landroid/widget/ScrollView;

.field private final lockGlyph:Landroid/view/View;

.field private lockKnown:Z

.field private lockReceiver:Landroid/content/BroadcastReceiver;

.field private locked:Z

.field private lockedPref:I

.field private lockedSaved:Z

.field private final main:Landroid/os/Handler;

.field private notes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;"
        }
    .end annotation
.end field

.field private owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field private pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field private pendingAt:J

.field private prefsContext:Landroid/content/Context;

.field private prefsObserver:Landroid/database/ContentObserver;

.field private ready:Z

.field private released:Z

.field private restoring:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field private showing:Z

.field private final store:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

.field private t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

.field private ticked:I

.field private time:Z

.field private tints:[I

.field private final title:Landroid/widget/TextView;

.field private undoFailed:Z

.field private final undoTimeout:Ljava/lang/Runnable;

.field private userContext:Landroid/content/Context;

.field private watchingPrefs:Z


# direct methods
.method public static synthetic $r8$lambda$5-Gj719PQqaVXhD_gCaFBO312O4(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pinClip(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vIgv58-tkc_72nTxunziGZ2Miqs(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->unlockToOpen()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetcolours(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->colours:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcomposer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcopiedId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)J
    .registers 3

    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->copiedId:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)F
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->density:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetgrid(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->grid:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetheldId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)J
    .registers 3

    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->heldId:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetlockReceiver(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Landroid/content/BroadcastReceiver;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockReceiver:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlocked(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetowner(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpending(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpendingAt(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)J
    .registers 3

    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pendingAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetprefsObserver(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Landroid/database/ContentObserver;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->prefsObserver:Landroid/database/ContentObserver;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetreleased(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->released:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetstore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->store:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetticked(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->ticked:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettime(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->time:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetundoFailed(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->undoFailed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetwatchingPrefs(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->watchingPrefs:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputheldId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;J)V
    .registers 3

    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->heldId:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlockedSaved(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockedSaved:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mact(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->act(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mactionsRow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Landroid/view/View;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->actionsRow(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcLine(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->cLine()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcMuted(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->cMuted()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcText(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->cText()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcurrentCard(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->currentCard(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mdotParams(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Landroid/widget/LinearLayout$LayoutParams;
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->dotParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$medit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->edit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mentityText(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Ljava/util/List;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Landroid/widget/TextView;
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->entityText(Landroid/content/Context;Ljava/util/List;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mitemRow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;I)Landroid/view/View;
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->itemRow(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mmark(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->mark(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mpersist(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->persist(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpill(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pill(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mreadLocked(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->readLocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadPrefs(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->readPrefs()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrender(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->render()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrestore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->restore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msurface(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;IF)Landroid/graphics/drawable/GradientDrawable;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->surface(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mtext(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->text(Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mtintDot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;I)Landroid/view/View;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->tintDot(Landroid/content/Context;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 141
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sByUser:Ljava/util/Map;

    .line 148
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->NONE:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sOpenOwner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 21

    .line 185
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    invoke-direct/range {p0 .. p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 142
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage-IA;)V

    iput-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    .line 143
    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->NONE:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iput-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    .line 153
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->main:Landroid/os/Handler;

    .line 166
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->notes:Ljava/util/List;

    .line 169
    const-wide/16 v3, -0x1

    iput-wide v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->heldId:J

    iput-wide v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->copiedId:J

    .line 177
    const/4 v6, 0x1

    iput-boolean v6, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->actions:Z

    iput-boolean v6, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clipboardOn:Z

    iput-boolean v6, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->colours:Z

    .line 1193
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda26;

    invoke-direct {v3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda26;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    iput-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->undoTimeout:Ljava/lang/Runnable;

    .line 186
    iput-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 187
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->get(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    move-result-object v3

    iput-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->store:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    .line 188
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    iput v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->density:F

    .line 189
    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iput-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 190
    invoke-virtual {v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setOrientation(I)V

    .line 194
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 195
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 196
    const/16 v0, 0x10

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 197
    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v3

    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {v1, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v4

    invoke-direct {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v0

    invoke-direct {v1, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v5

    invoke-virtual {v7, v3, v4, v0, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 198
    const-string v0, "Notes"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v3, 0x41900000    # 18.0f

    const/16 v4, 0x2bc

    invoke-direct {v1, v2, v0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->text(Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->title:Landroid/widget/TextView;

    .line 199
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->title:Landroid/widget/TextView;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 200
    const-string v0, ""

    const/high16 v3, 0x41400000    # 12.0f

    const/16 v10, 0x190

    invoke-direct {v1, v2, v0, v3, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->text(Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->count:Landroid/widget/TextView;

    .line 201
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->count:Landroid/widget/TextView;

    invoke-static {v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 202
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v0, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 203
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 204
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->count:Landroid/widget/TextView;

    invoke-virtual {v7, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v3, v8, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda27;

    invoke-direct {v5, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda27;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    const/4 v3, 0x1

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;IFLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;)V

    iput-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockGlyph:Landroid/view/View;

    .line 207
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockGlyph:Landroid/view/View;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x41600000    # 14.0f

    invoke-direct {v1, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v4

    invoke-direct {v1, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    invoke-virtual {v1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->addView(Landroid/view/View;)V

    .line 210
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->listScroll:Landroid/widget/ScrollView;

    .line 211
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->listScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v8}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 212
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->listScroll:Landroid/widget/ScrollView;

    const/4 v7, 0x2

    invoke-virtual {v0, v7}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 213
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->list:Landroid/widget/LinearLayout;

    .line 214
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 215
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->listScroll:Landroid/widget/ScrollView;

    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->list:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v4, v14, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    new-instance v15, Landroid/widget/FrameLayout;

    invoke-direct {v15, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 219
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->listScroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyView:Landroid/widget/LinearLayout;

    .line 224
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 225
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyView:Landroid/widget/LinearLayout;

    const/16 v3, 0x11

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 226
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyView:Landroid/widget/LinearLayout;

    const/high16 v4, 0x42200000    # 40.0f

    invoke-direct {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v4

    invoke-virtual {v0, v8, v8, v8, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 227
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyView:Landroid/widget/LinearLayout;

    move-object v4, v0

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda28;

    invoke-direct {v5, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda28;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    move/from16 v16, v3

    const/4 v3, 0x0

    move-object/from16 v17, v4

    const/high16 v4, 0x41e00000    # 28.0f

    move/from16 v6, v16

    move-object/from16 v9, v17

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;IFLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 228
    invoke-direct {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v5

    invoke-direct {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 227
    invoke-virtual {v9, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    const-string v0, "Notes you pin here stay one swipe away, on every screen."

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0, v13, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->text(Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyMsg:Landroid/widget/TextView;

    .line 230
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyMsg:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 231
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyMsg:Landroid/widget/TextView;

    const/high16 v3, 0x43660000    # 230.0f

    invoke-direct {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 232
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyMsg:Landroid/widget/TextView;

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v0, v7, v3}, Landroid/widget/TextView;->setLineHeight(IF)V

    .line 233
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 234
    invoke-direct {v1, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 235
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyView:Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyMsg:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyView:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 237
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyView:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 238
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v15, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->foot:Landroid/widget/LinearLayout;

    .line 241
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->foot:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 242
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->foot:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v3

    invoke-virtual {v0, v8, v8, v8, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 243
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->foot:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;)V

    iput-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    .line 245
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->restyle()V

    .line 246
    return-void
.end method

.method private act(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V
    .registers 6

    .line 1212
    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->currentCard(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1213
    :cond_7
    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->kind:I

    packed-switch v0, :pswitch_data_98

    .line 1224
    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->value:Ljava/lang/String;

    iget-wide v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    invoke-direct {p0, p1, v0, v1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->copy(Ljava/lang/String;JLandroid/view/View;)V

    .line 1225
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->render()V

    goto/16 :goto_97

    .line 1221
    :pswitch_18
    new-instance p2, Landroid/content/Intent;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->value:Ljava/lang/String;

    const-string p3, " "

    const-string v0, ""

    invoke-virtual {p1, p3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "tel:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string p3, "android.intent.action.DIAL"

    invoke-direct {p2, p3, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->start(Landroid/content/Intent;)V

    .line 1222
    goto :goto_97

    .line 1218
    :pswitch_44
    new-instance p2, Landroid/content/Intent;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->value:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mailto:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string p3, "android.intent.action.SENDTO"

    invoke-direct {p2, p3, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->start(Landroid/content/Intent;)V

    .line 1219
    goto :goto_97

    .line 1215
    :pswitch_68
    new-instance p2, Landroid/content/Intent;

    iget-object p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->value:Ljava/lang/String;

    const-string v0, "://"

    invoke-virtual {p3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->value:Ljava/lang/String;

    if-eqz p3, :cond_77

    goto :goto_8a

    :cond_77
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "https://"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_8a
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string p3, "android.intent.action.VIEW"

    invoke-direct {p2, p3, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->start(Landroid/content/Intent;)V

    .line 1216
    nop

    .line 1228
    :goto_97
    return-void

    :pswitch_data_98
    .packed-switch 0x0
        :pswitch_68
        :pswitch_44
        :pswitch_18
    .end packed-switch
.end method

.method private actionsRow(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Landroid/view/View;
    .registers 20

    .line 890
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v6, p2

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 891
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 892
    filled-new-array {v8, v8}, [I

    move-result-object v0

    const/4 v9, 0x1

    const/4 v10, 0x3

    filled-new-array {v9, v10}, [I

    move-result-object v3

    const/4 v11, 0x2

    const/4 v4, 0x4

    filled-new-array {v11, v4}, [I

    move-result-object v5

    filled-new-array {v10, v11}, [I

    move-result-object v12

    const/4 v13, 0x5

    filled-new-array {v4, v13}, [I

    move-result-object v4

    filled-new-array {v0, v3, v5, v12, v4}, [[I

    move-result-object v12

    .line 896
    nop

    .line 897
    iget-boolean v0, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    if-eqz v0, :cond_34

    const-string v0, "Unpin"

    goto :goto_36

    :cond_34
    const-string v0, "Pin"

    :goto_36
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 898
    const-string v3, "Copy"

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Share"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 899
    iget-boolean v5, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    if-eqz v5, :cond_4d

    const-string v5, "Hide locked"

    goto :goto_4f

    :cond_4d
    const-string v5, "On lock"

    :goto_4f
    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 900
    const-string v14, "Delete"

    invoke-static {v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    filled-new-array {v0, v3, v4, v5, v14}, [Ljava/lang/String;

    move-result-object v14

    .line 902
    move v15, v8

    :goto_5e
    if-ge v15, v13, :cond_143

    .line 903
    aget-object v0, v12, v15

    aget v0, v0, v8

    .line 904
    if-nez v0, :cond_6a

    iget-boolean v3, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    if-nez v3, :cond_70

    :cond_6a
    if-ne v0, v10, :cond_72

    iget-boolean v3, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    if-eqz v3, :cond_72

    :cond_70
    move v3, v9

    goto :goto_73

    :cond_72
    move v3, v8

    .line 905
    :goto_73
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 906
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 907
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 908
    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v10

    invoke-direct {v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v5

    invoke-virtual {v4, v8, v10, v8, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 909
    new-instance v10, Landroid/widget/FrameLayout;

    invoke-direct {v10, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 910
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 911
    invoke-virtual {v5, v9}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 912
    iget-object v13, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    if-eqz v3, :cond_9f

    iget v13, v13, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->accent:I

    goto :goto_a1

    :cond_9f
    iget v13, v13, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->track:I

    :goto_a1
    invoke-virtual {v5, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 913
    const/high16 v13, 0x3f800000    # 1.0f

    if-nez v3, :cond_b7

    invoke-direct {v1, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v8

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    iget-object v13, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v13, v13, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->hairline:I

    invoke-virtual {v5, v8, v13}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 914
    :cond_b7
    invoke-virtual {v10, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 915
    aget-object v5, v12, v15

    aget v5, v5, v9

    .line 916
    move v8, v0

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;

    move v13, v5

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda21;

    invoke-direct {v5, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda21;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Z)V

    move-object v3, v4

    const/high16 v4, 0x41880000    # 17.0f

    move/from16 v16, v13

    move-object v13, v3

    move/from16 v3, v16

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;IFLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 917
    invoke-direct {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v5

    invoke-direct {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v4

    const/16 v9, 0x11

    invoke-direct {v3, v5, v4, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 916
    invoke-virtual {v10, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 918
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42300000    # 44.0f

    invoke-direct {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v4

    invoke-direct {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v3

    invoke-direct {v0, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 919
    aget-object v0, v14, v15

    const/high16 v3, 0x41300000    # 11.0f

    const/16 v4, 0x190

    invoke-direct {v1, v2, v0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->text(Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 920
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->body:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 921
    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 922
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 923
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 924
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 925
    const/high16 v9, 0x40a00000    # 5.0f

    invoke-direct {v1, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 926
    invoke-virtual {v13, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 927
    aget-object v0, v14, v15

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 928
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda22;

    invoke-direct {v0, v1, v6, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda22;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;I)V

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 929
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-direct {v0, v8, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 902
    add-int/lit8 v15, v15, 0x1

    move v9, v3

    const/4 v10, 0x3

    const/4 v13, 0x5

    goto/16 :goto_5e

    .line 931
    :cond_143
    return-object v7
.end method

.method private addCard(Landroid/widget/LinearLayout;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V
    .registers 6

    .line 598
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    invoke-static {p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->readable(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Z)Z

    move-result v0

    if-eqz v0, :cond_12

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    goto :goto_16

    :cond_12
    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockedCard(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Landroid/view/View;

    move-result-object v0

    .line 599
    :goto_16
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 600
    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 601
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 602
    return-void
.end method

.method private adopt(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;",
            ">;)V"
        }
    .end annotation

    .line 468
    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->loading:Z

    .line 469
    if-eqz p2, :cond_af

    iget-boolean v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->loaded:Z

    if-eqz v1, :cond_b

    goto/16 :goto_af

    .line 470
    :cond_b
    const/4 v1, 0x1

    iput-boolean v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->loaded:Z

    .line 471
    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->page:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    .line 472
    const/4 v3, 0x0

    if-eqz v2, :cond_22

    iget-boolean v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->released:Z

    if-nez v4, :cond_21

    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    if-eq v4, p1, :cond_22

    :cond_21
    move-object v2, v3

    .line 473
    :cond_22
    if-eqz v2, :cond_27

    invoke-direct {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->readLocked()V

    .line 474
    :cond_27
    if-eqz v2, :cond_2e

    iget-boolean v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-nez v4, :cond_2e

    goto :goto_2f

    :cond_2e
    move v1, v0

    .line 475
    :goto_2f
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_33
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_83

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;

    .line 476
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    invoke-direct {v5, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage-IA;)V

    .line 477
    iget-object v6, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->text:Ljava/lang/String;

    iput-object v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    .line 478
    iget v6, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->tint:I

    iput v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->tint:I

    .line 479
    iget-boolean v6, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->pinned:Z

    iput-boolean v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->pinned:Z

    .line 480
    iget-object v6, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iput-object v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 481
    iget-object v6, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-eqz v6, :cond_6a

    .line 482
    iget-object v6, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-wide v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    iput-wide v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    .line 483
    iget-object v6, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-wide v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->createdAt:J

    iput-wide v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingCreatedAt:J

    .line 484
    iget-object v6, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-boolean v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    iput-boolean v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingOnLock:Z

    .line 486
    :cond_6a
    iget-boolean v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->lockScreen:Z

    if-eqz v4, :cond_7d

    iget-object v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_7d

    .line 487
    iput-object v5, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    .line 488
    xor-int/lit8 v4, v1, 0x1

    iput-boolean v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->activeLocked:Z

    goto :goto_82

    .line 490
    :cond_7d
    iget-object v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->stashed:Ljava/util/ArrayDeque;

    invoke-virtual {v4, v5}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 492
    :goto_82
    goto :goto_33

    .line 493
    :cond_83
    if-eqz v1, :cond_a1

    iget-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_a1

    iget-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->stashed:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_a1

    .line 494
    iget-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->stashed:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iput-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    .line 495
    iput-boolean v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->activeLocked:Z

    .line 497
    :cond_a1
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->persist(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;)V

    .line 498
    if-eqz v2, :cond_ae

    .line 499
    iget-object p1, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->load()V

    .line 500
    invoke-direct {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->render()V

    .line 502
    :cond_ae
    return-void

    .line 469
    :cond_af
    :goto_af
    return-void
.end method

.method private cLine()I
    .registers 2

    .line 1389
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->onCard()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->notesCardHairline:I

    goto :goto_f

    :cond_b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->hairline:I

    :goto_f
    return v0
.end method

.method private cMuted()I
    .registers 2

    .line 1385
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->onCard()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->notesCardMuted:I

    goto :goto_f

    :cond_b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    :goto_f
    return v0
.end method

.method private cText()I
    .registers 2

    .line 1381
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->onCard()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->notesCardText:I

    goto :goto_f

    :cond_b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text:I

    :goto_f
    return v0
.end method

.method private cardAction(Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;I)V
    .registers 8

    .line 935
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-nez v0, :cond_7b

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->currentCard(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_7b

    .line 936
    :cond_b
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->heldId:J

    .line 937
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 938
    packed-switch p3, :pswitch_data_7c

    .line 955
    const/16 p3, 0xd

    invoke-virtual {p1, p3}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 956
    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->remove(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    goto :goto_77

    .line 952
    :pswitch_1f
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->store:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget-wide v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda34;

    invoke-direct {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda34;-><init>()V

    invoke-virtual {p1, p3, v0, v1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->update(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;JLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Update;)V

    .line 953
    goto :goto_77

    .line 947
    :pswitch_2e
    new-instance p1, Landroid/content/Intent;

    const-string p3, "android.intent.action.SEND"

    invoke-direct {p1, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p3, "text/plain"

    invoke-virtual {p1, p3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string p3, "android.intent.extra.TEXT"

    iget-object v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-virtual {p1, p3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 948
    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->title()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_52

    const-string p3, "android.intent.extra.SUBJECT"

    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->title()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 949
    :cond_52
    const/4 p2, 0x0

    invoke-static {p1, p2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->start(Landroid/content/Intent;)V

    .line 950
    goto :goto_77

    .line 944
    :pswitch_5b
    iget-object p3, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    iget-wide v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    invoke-direct {p0, p3, v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->copy(Ljava/lang/String;JLandroid/view/View;)V

    .line 945
    goto :goto_77

    .line 940
    :pswitch_63
    const/16 p3, 0x15

    invoke-virtual {p1, p3}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 941
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->store:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget-wide v2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda33;

    invoke-direct {p2, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda33;-><init>(J)V

    invoke-virtual {p1, p3, v2, v3, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->update(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;JLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Update;)V

    .line 942
    nop

    .line 959
    :goto_77
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->render()V

    .line 960
    return-void

    .line 935
    :cond_7b
    :goto_7b
    return-void

    :pswitch_data_7c
    .packed-switch 0x0
        :pswitch_63
        :pswitch_5b
        :pswitch_2e
        :pswitch_1f
    .end packed-switch
.end method

.method private clipRow(Landroid/content/Context;)Landroid/view/View;
    .registers 15

    .line 993
    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$4;

    invoke-direct {v6, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;)V

    .line 1009
    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setWillNotDraw(Z)V

    .line 1010
    const/16 v0, 0x10

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1011
    const/high16 v8, 0x41800000    # 16.0f

    invoke-direct {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v0

    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v4

    invoke-direct {p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v5

    invoke-virtual {v6, v0, v3, v4, v5}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    .line 1012
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda16;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1013
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda17;

    invoke-direct {v5, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda17;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    const/16 v3, 0x8

    const/high16 v4, 0x41900000    # 18.0f

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;IFLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 1014
    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1013
    invoke-virtual {v6, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1015
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1016
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1017
    const-string v4, "Clipboard"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41300000    # 11.0f

    const/16 v10, 0x190

    invoke-direct {p0, p1, v4, v5, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->text(Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v4

    .line 1018
    invoke-static {v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1019
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1020
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clip:Ljava/lang/String;

    const/16 v11, 0xa

    const/16 v12, 0x20

    invoke-virtual {v5, v11, v12}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    const/high16 v11, 0x41600000    # 14.0f

    invoke-direct {p0, p1, v5, v11, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->text(Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v5

    .line 1021
    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v10, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->body:I

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1022
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1023
    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1024
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1025
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1026
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v4, v7, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1027
    invoke-direct {p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1028
    invoke-direct {p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1029
    invoke-virtual {v6, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1030
    const-string v0, "Pin"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pill(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v0

    .line 1031
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda18;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1032
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42000000    # 32.0f

    invoke-direct {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v4

    invoke-direct {v3, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1033
    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1034
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda19;

    invoke-direct {v5, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda19;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    const/16 v3, 0xa

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;IFLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 1035
    invoke-direct {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v3

    invoke-direct {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v4

    const/16 v5, 0x11

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1034
    invoke-virtual {v9, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1036
    const-string v0, "Dismiss"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1037
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda20;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    invoke-virtual {v9, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1043
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v2

    invoke-direct {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1044
    return-object v6
.end method

.method static consumeOpenNotes()Z
    .registers 4

    .line 1354
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sOpenNotesUntil:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_14

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sOpenOwner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->isCurrent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 1355
    :goto_15
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->NONE:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sOpenOwner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    .line 1356
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sOpenNotesUntil:J

    .line 1357
    return v0
.end method

.method private copied(J)V
    .registers 6

    .line 1201
    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->copiedId:J

    .line 1202
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    .line 1203
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->main:Landroid/os/Handler;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;J)V

    const-wide/16 p1, 0x4b0

    invoke-virtual {v1, v2, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1209
    return-void
.end method

.method private copy(Ljava/lang/String;JLandroid/view/View;)V
    .registers 7

    .line 1244
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->copiedId:J

    .line 1246
    :try_start_4
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-ltz v0, :cond_3b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_3b

    .line 1247
    :cond_1b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->userContext:Landroid/content/Context;

    const-class v1, Landroid/content/ClipboardManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1248
    if-nez v0, :cond_28

    return-void

    .line 1249
    :cond_28
    const-string v1, "note"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    :try_end_31
    .catchall {:try_start_4 .. :try_end_31} :catchall_3c

    .line 1253
    nop

    .line 1254
    const/16 p1, 0x10

    invoke-virtual {p4, p1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 1255
    invoke-direct {p0, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->copied(J)V

    .line 1256
    return-void

    .line 1246
    :cond_3b
    :goto_3b
    return-void

    .line 1250
    :catchall_3c
    move-exception p1

    .line 1251
    const-string p2, "ShoalQs"

    const-string p3, "notes: copy"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1252
    return-void
.end method

.method private currentCard(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Z
    .registers 5

    .line 1122
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->released:Z

    const/4 v1, 0x0

    if-nez v0, :cond_47

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->showing:Z

    if-eqz v0, :cond_47

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockKnown:Z

    if-eqz v0, :cond_47

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockedPref:I

    invoke-static {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->hidePage(ZI)Z

    move-result v0

    if-nez v0, :cond_47

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    .line 1123
    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->readable(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Z)Z

    move-result v0

    if-eqz v0, :cond_47

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    goto :goto_47

    .line 1125
    :cond_30
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->notes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-ne v2, p1, :cond_36

    const/4 p1, 0x1

    return p1

    .line 1126
    :cond_46
    return v1

    .line 1124
    :cond_47
    :goto_47
    return v1
.end method

.method private dotParams()Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .line 787
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 788
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 789
    return-object v0
.end method

.method private edit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V
    .registers 6

    .line 1130
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-nez v0, :cond_68

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->currentCard(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_68

    .line 1132
    :cond_b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->hasChanges()Z

    move-result v0

    if-nez v0, :cond_51

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_51

    .line 1138
    :cond_22
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage-IA;)V

    .line 1139
    iput-object p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 1140
    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    .line 1141
    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->tint:I

    .line 1142
    iget-boolean v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    iput-boolean v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->pinned:Z

    .line 1143
    iget-wide v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    iput-wide v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    .line 1144
    iget-wide v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->createdAt:J

    iput-wide v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingCreatedAt:J

    .line 1145
    iget-boolean p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    iput-boolean p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingOnLock:Z

    .line 1146
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iput-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    .line 1147
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->load()V

    .line 1148
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->focus()V

    .line 1149
    return-void

    .line 1133
    :cond_51
    :goto_51
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->focus()V

    .line 1135
    iget-wide v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-wide v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    cmp-long p1, v0, v2

    if-eqz p1, :cond_67

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->unfinished()V

    .line 1136
    :cond_67
    return-void

    .line 1130
    :cond_68
    :goto_68
    return-void
.end method

.method private entityText(Landroid/content/Context;Ljava/util/List;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Landroid/widget/TextView;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ")",
            "Landroid/widget/TextView;"
        }
    .end annotation

    .line 803
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 804
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 805
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 806
    const/4 v3, 0x0

    move v4, v3

    :goto_11
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    if-ge v4, v5, :cond_61

    .line 807
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    .line 808
    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 809
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 810
    iget-boolean v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->actions:Z

    if-eqz v8, :cond_52

    .line 811
    sget-object v8, Landroid/util/Patterns;->WEB_URL:Ljava/util/regex/Pattern;

    sget-object v9, Landroid/util/Patterns;->EMAIL_ADDRESS:Ljava/util/regex/Pattern;

    invoke-static {v7, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->detect(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/regex/Pattern;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_35
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_52

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

    .line 812
    iget v9, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->start:I

    add-int/2addr v9, v5

    iget v10, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->end:I

    add-int/2addr v10, v5

    filled-new-array {v9, v10}, [I

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 813
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 814
    goto :goto_35

    .line 816
    :cond_52
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v6

    if-ge v4, v5, :cond_5e

    const/16 v5, 0xa

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 806
    :cond_5e
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    .line 818
    :cond_61
    new-instance p2, Landroid/text/SpannableString;

    invoke-direct {p2, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 819
    move v0, v3

    :goto_67
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v0, v4, :cond_ac

    .line 820
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

    .line 821
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    .line 822
    iget v7, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->kind:I

    const/4 v8, 0x3

    if-eq v7, v8, :cond_86

    iget v7, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->kind:I

    const/4 v8, 0x2

    if-ne v7, v8, :cond_84

    goto :goto_86

    :cond_84
    move v7, v3

    goto :goto_87

    :cond_86
    :goto_86
    move v7, v6

    .line 823
    :goto_87
    new-instance v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;

    invoke-direct {v8, p0, v4, p4, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;I)V

    aget v4, v5, v3

    aget v9, v5, v6

    const/16 v10, 0x21

    invoke-virtual {p2, v8, v4, v9, v10}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 835
    if-eqz v7, :cond_a9

    new-instance v4, Landroid/text/style/TypefaceSpan;

    const/16 v7, 0x1f4

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-direct {v4, v7}, Landroid/text/style/TypefaceSpan;-><init>(Landroid/graphics/Typeface;)V

    aget v7, v5, v3

    aget v5, v5, v6

    invoke-virtual {p2, v4, v7, v5, v10}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 819
    :cond_a9
    add-int/lit8 v0, v0, 0x1

    goto :goto_67

    .line 837
    :cond_ac
    iget-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->grid:Z

    if-eqz p3, :cond_b3

    const/high16 p3, 0x41580000    # 13.5f

    goto :goto_b5

    :cond_b3
    const/high16 p3, 0x41680000    # 14.5f

    :goto_b5
    const/16 p4, 0x190

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->text(Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 838
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->body:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 839
    const/4 p2, 0x0

    const p3, 0x3f99999a    # 1.2f

    invoke-virtual {p1, p2, p3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 840
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->grid:Z

    if-eqz p2, :cond_cf

    const/4 p2, 0x4

    goto :goto_d0

    :cond_cf
    const/4 p2, 0x6

    :goto_d0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 841
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 843
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda23;

    invoke-direct {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda23;-><init>()V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 844
    return-object p1
.end method

.method private footAdd(Landroid/view/View;)V
    .registers 5

    .line 644
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 645
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->foot:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v1

    .line 646
    if-lez v1, :cond_19

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 647
    :cond_19
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->foot:Landroid/widget/LinearLayout;

    invoke-virtual {v2, p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 648
    return-void
.end method

.method private itemRow(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;I)Landroid/view/View;
    .registers 10

    .line 867
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 868
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 869
    const/high16 v2, 0x41e00000    # 28.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 870
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;

    iget-boolean v4, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->done:Z

    invoke-direct {v3, p0, p1, v4, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;ZI)V

    .line 871
    const-string p4, "Tick"

    invoke-static {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 872
    new-instance p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda35;

    invoke-direct {p4, p0, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda35;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;)V

    invoke-virtual {v3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 877
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result p4

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v2

    invoke-direct {p2, p4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 878
    iget-object p2, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->text:Ljava/lang/String;

    iget-boolean p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->grid:Z

    if-eqz p4, :cond_44

    const/high16 p4, 0x41580000    # 13.5f

    goto :goto_46

    :cond_44
    const/high16 p4, 0x41680000    # 14.5f

    :goto_46
    const/16 v2, 0x190

    invoke-direct {p0, p1, p2, p4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->text(Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 879
    iget-boolean p2, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->done:Z

    if-eqz p2, :cond_55

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    goto :goto_59

    :cond_55
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->body:I

    :goto_59
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 880
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 881
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 882
    iget-boolean p2, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->done:Z

    if-eqz p2, :cond_71

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result p2

    or-int/2addr p2, v1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setPaintFlags(I)V

    .line 883
    :cond_71
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    const/high16 p4, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-direct {p2, v1, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 884
    iget-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->grid:Z

    if-eqz p3, :cond_81

    const/high16 p3, 0x41000000    # 8.0f

    goto :goto_83

    :cond_81
    const/high16 p3, 0x41200000    # 10.0f

    :goto_83
    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 885
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 886
    return-object v0
.end method

.method private static keep(Ljava/util/List;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;",
            ">;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;",
            "Z)V"
        }
    .end annotation

    .line 514
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_33

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->hasChanges()Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->submitting:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-nez v0, :cond_11

    goto :goto_33

    .line 515
    :cond_11
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;-><init>()V

    .line 516
    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->text:Ljava/lang/String;

    .line 517
    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->tint:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->tint:I

    .line 518
    iget-boolean v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->pinned:Z

    iput-boolean v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->pinned:Z

    .line 519
    iput-boolean p2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->lockScreen:Z

    .line 520
    iget-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iput-object p2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 521
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda14;

    invoke-direct {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda14;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;)V

    iput-object p2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$SavedDraft;->newer:Ljava/util/function/Supplier;

    .line 522
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 523
    return-void

    .line 514
    :cond_33
    :goto_33
    return-void
.end method

.method static synthetic lambda$cardAction$0(JLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;
    .registers 4

    .line 941
    iget-boolean v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->withPinned(ZJ)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$cardAction$1(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;
    .registers 2

    .line 952
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->withOnLock(Z)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$entityText$0(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 2

    .line 843
    check-cast p0, Landroid/widget/TextView;

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->spanTouch(Landroid/widget/TextView;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$itemRow$2(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;
    .registers 5

    .line 875
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->line:I

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->done:Z

    xor-int/lit8 p0, p0, 0x1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v0, p0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->withItemDone(IZJ)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$keep$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;
    .registers 1

    .line 521
    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->lastSaved:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    return-object p0
.end method

.method static synthetic lambda$lockedCard$1(I)I
    .registers 1

    .line 981
    return p0
.end method

.method static synthetic lambda$pinClip$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Ljava/util/List;)Ljava/util/List;
    .registers 2

    .line 1299
    invoke-static {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->insert(Ljava/util/List;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$pinClip$2(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V
    .registers 3

    .line 1308
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->pinned:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-ne v0, p1, :cond_7

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->pinned:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 1309
    :cond_7
    return-void
.end method

.method static synthetic lambda$readLocked$1(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;
    .registers 2

    .line 418
    new-instance p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage-IA;)V

    return-object p0
.end method

.method private loadDrafts()V
    .registers 5

    .line 460
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    .line 461
    iget-boolean v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->loaded:Z

    if-nez v1, :cond_21

    iget-boolean v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->loading:Z

    if-nez v1, :cond_21

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-gez v1, :cond_11

    goto :goto_21

    .line 462
    :cond_11
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->loading:Z

    .line 463
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->store:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda29;

    invoke-direct {v3, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda29;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;)V

    invoke-virtual {v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->loadDrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$DraftsLoaded;)V

    .line 464
    return-void

    .line 461
    :cond_21
    :goto_21
    return-void
.end method

.method private lockedCard(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Landroid/view/View;
    .registers 16

    .line 963
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 964
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 965
    const/4 v0, 0x1

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 966
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->hairline:I

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->surface(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 967
    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v1

    const/high16 v3, 0x41700000    # 15.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v4

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v0

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v3

    invoke-virtual {v6, v1, v4, v0, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 968
    const-string v0, "Note, unlock to read"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 969
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda24;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 970
    iget-wide v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->lockedBars(J)[F

    move-result-object v7

    .line 971
    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->mark(I)I

    move-result v0

    const v1, 0x3f19999a    # 0.6f

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->withAlpha(IF)I

    move-result v8

    .line 972
    const/4 v9, 0x0

    move v10, v9

    :goto_57
    array-length v0, v7

    if-ge v10, v0, :cond_d6

    .line 973
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 974
    const/16 v0, 0x10

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 975
    if-nez v10, :cond_79

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->colours:Z

    if-eqz v0, :cond_79

    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    if-lez v0, :cond_79

    invoke-direct {p0, v2, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->tintDot(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->dotParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v11, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 976
    :cond_79
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;

    aget v1, v7, v10

    invoke-direct {v0, p0, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Bar;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;F)V

    .line 977
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x41100000    # 9.0f

    invoke-direct {p0, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v9, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 978
    if-nez v10, :cond_c0

    iget-boolean v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    if-eqz v0, :cond_c0

    .line 979
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v0, 0x41500000    # 13.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v1

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v0

    invoke-direct {v13, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 980
    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 981
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda25;

    invoke-direct {v5, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda25;-><init>(I)V

    const/4 v3, 0x0

    const/high16 v4, 0x41500000    # 13.0f

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;IFLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;)V

    invoke-virtual {v11, v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_c1

    .line 978
    :cond_c0
    move-object v1, p0

    .line 983
    :goto_c1
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 984
    if-lez v10, :cond_d0

    invoke-direct {p0, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 985
    :cond_d0
    invoke-virtual {v6, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 972
    add-int/lit8 v10, v10, 0x1

    goto :goto_57

    .line 987
    :cond_d6
    return-object v6
.end method

.method private mark(I)I
    .registers 3

    .line 271
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->colours:Z

    if-eqz v0, :cond_20

    if-lez p1, :cond_20

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->tints:[I

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->tints:[I

    array-length v0, v0

    if-ge p1, v0, :cond_20

    .line 272
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->tints:[I

    aget p1, v0, p1

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->container:I

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalContrast;->forGraphic(I[I)I

    move-result p1

    return p1

    .line 274
    :cond_20
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->shoalAccentGraphic:I

    return p1
.end method

.method private observePrefs()V
    .registers 10

    .line 363
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->watchingPrefs:Z

    if-eqz v0, :cond_58

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->prefsContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->userContext:Landroid/content/Context;

    if-ne v0, v1, :cond_b

    goto :goto_58

    .line 364
    :cond_b
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->stopObservingPrefs()V

    .line 365
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->userContext:Landroid/content/Context;

    if-nez v0, :cond_13

    return-void

    .line 366
    :cond_13
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->userContext:Landroid/content/Context;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->prefsContext:Landroid/content/Context;

    .line 367
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$2;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->main:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->prefsObserver:Landroid/database/ContentObserver;

    .line 378
    :try_start_20
    const-string v2, "qs_notes_layout"

    const-string v3, "qs_notes_actions"

    const-string v4, "qs_notes_clipboard"

    const-string v5, "qs_notes_ticked"

    const-string v6, "qs_notes_locked"

    const-string v7, "qs_notes_time"

    const-string v8, "qs_notes_colours"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_34
    const/4 v3, 0x7

    if-ge v2, v3, :cond_4b

    aget-object v3, v0, v2

    .line 380
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->prefsContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v3}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->prefsObserver:Landroid/database/ContentObserver;

    invoke-virtual {v4, v3, v1, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_48
    .catchall {:try_start_20 .. :try_end_48} :catchall_4c

    .line 378
    add-int/lit8 v2, v2, 0x1

    goto :goto_34

    .line 385
    :cond_4b
    goto :goto_57

    .line 382
    :catchall_4c
    move-exception v0

    .line 383
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->stopObservingPrefs()V

    .line 384
    const-string v1, "ShoalQs"

    const-string v2, "notes: observe preferences"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 386
    :goto_57
    return-void

    .line 363
    :cond_58
    :goto_58
    return-void
.end method

.method private onCard()Z
    .registers 2

    .line 1377
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    iget-boolean v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->expanded:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private persist(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;)V
    .registers 6

    .line 506
    iget-boolean v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->loaded:Z

    if-nez v0, :cond_5

    return-void

    .line 507
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 508
    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->stashed:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->descendingIterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->keep(Ljava/util/List;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Z)V

    goto :goto_10

    .line 509
    :cond_21
    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-boolean v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->activeLocked:Z

    invoke-static {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->keep(Ljava/util/List;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Z)V

    .line 510
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->store:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-virtual {v1, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->saveDrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;)V

    .line 511
    return-void
.end method

.method private pill(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/TextView;
    .registers 6

    .line 1048
    const/high16 v0, 0x41500000    # 13.0f

    const/16 v1, 0x258

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->text(Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 1049
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1050
    const/high16 p2, 0x41600000    # 14.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result p2

    invoke-virtual {p1, v0, v1, p2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1051
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1052
    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1053
    if-eqz p3, :cond_3b

    .line 1054
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget p3, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->accent:I

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1055
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget p3, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->onAccentToken:I

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_54

    .line 1057
    :cond_3b
    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result p3

    const/4 v0, 0x1

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->shoalAccentGraphic:I

    invoke-virtual {p2, p3, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1058
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget p3, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->shoalAccentGraphic:I

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1060
    :goto_54
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1061
    return-object p1
.end method

.method private pinClip(Landroid/view/View;)V
    .registers 16

    .line 1289
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->released:Z

    if-nez v0, :cond_65

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-nez v0, :cond_65

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->showing:Z

    if-eqz v0, :cond_65

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_65

    .line 1290
    :cond_1d
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clip:Ljava/lang/String;

    .line 1291
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    .line 1292
    iget-wide v12, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clipStamp:J

    .line 1293
    if-eqz v4, :cond_64

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->pinning:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-eqz v1, :cond_3a

    iget-wide v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->pinStamp:J

    cmp-long v1, v12, v1

    if-nez v1, :cond_3a

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->pinning:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    .line 1294
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    goto :goto_64

    .line 1295
    :cond_3a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1296
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-wide v8, v2

    move-wide v10, v2

    invoke-direct/range {v1 .. v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;-><init>(JLjava/lang/String;ZIZJJ)V

    .line 1297
    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->pinning:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 1298
    iput-wide v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->pinStamp:J

    .line 1299
    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->store:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    new-instance v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda2;

    invoke-direct {v11, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    move-object v7, v4

    move-object v4, v1

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda3;

    move-object v2, p0

    move-object v8, p1

    move-object v3, v0

    move-wide v5, v12

    invoke-direct/range {v1 .. v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;JLjava/lang/String;Landroid/view/View;)V

    invoke-virtual {v9, v10, v11, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->submit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V

    .line 1328
    return-void

    .line 1294
    :cond_64
    :goto_64
    return-void

    .line 1289
    :cond_65
    :goto_65
    return-void
.end method

.method private px(F)I
    .registers 3

    .line 249
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private readLocked()V
    .registers 11

    .line 409
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v0

    .line 410
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_19

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->userContext:Landroid/content/Context;

    if-nez v1, :cond_17

    goto :goto_19

    :cond_17
    move v1, v3

    goto :goto_1a

    :cond_19
    :goto_19
    move v1, v2

    .line 411
    :goto_1a
    const-wide/16 v4, -0x1

    const/4 v6, 0x0

    if-eqz v1, :cond_99

    .line 412
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget v7, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-ltz v7, :cond_2a

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->dropFocus()V

    .line 413
    :cond_2a
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->userContext(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Landroid/content/Context;

    move-result-object v7

    iput-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->userContext:Landroid/content/Context;

    .line 414
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->userContext:Landroid/content/Context;

    if-eqz v7, :cond_39

    goto :goto_3b

    :cond_39
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->NONE:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    :goto_3b
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    .line 415
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-ltz v0, :cond_51

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sByUser:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    new-instance v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda8;

    invoke-direct {v7, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    invoke-interface {v0, v7}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    .line 416
    :cond_51
    iput-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->restoring:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 417
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->undoFailed:Z

    .line 418
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-gez v0, :cond_61

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    invoke-direct {v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage-IA;)V

    goto :goto_70

    :cond_61
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sByUser:Ljava/util/Map;

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    new-instance v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda9;

    invoke-direct {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda9;-><init>()V

    invoke-interface {v0, v7, v8}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    :goto_70
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    .line 419
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iput-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    .line 420
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    new-instance v7, Ljava/lang/ref/WeakReference;

    invoke-direct {v7, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->page:Ljava/lang/ref/WeakReference;

    .line 421
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->notes:Ljava/util/List;

    .line 422
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockedSaved:Z

    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->ready:Z

    .line 423
    iput-wide v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->copiedId:J

    iput-wide v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->heldId:J

    .line 424
    iput-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 425
    iput-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->dismissedClip:Ljava/lang/String;

    iput-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clip:Ljava/lang/String;

    .line 426
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->readPrefs()V

    .line 429
    :cond_99
    nop

    .line 430
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockKnown:Z

    .line 432
    :try_start_9c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->userContext:Landroid/content/Context;

    if-nez v0, :cond_a2

    move-object v0, v6

    goto :goto_ac

    :cond_a2
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->userContext:Landroid/content/Context;

    const-class v3, Landroid/app/KeyguardManager;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 433
    :goto_ac
    if-eqz v0, :cond_b8

    .line 434
    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0
    :try_end_b2
    .catchall {:try_start_9c .. :try_end_b2} :catchall_b9

    .line 435
    :try_start_b2
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockKnown:Z
    :try_end_b4
    .catchall {:try_start_b2 .. :try_end_b4} :catchall_b6

    move v2, v0

    goto :goto_b8

    .line 437
    :catchall_b6
    move-exception v2

    goto :goto_bd

    .line 439
    :cond_b8
    :goto_b8
    goto :goto_c5

    .line 437
    :catchall_b9
    move-exception v0

    move v9, v2

    move-object v2, v0

    move v0, v9

    .line 438
    :goto_bd
    const-string v3, "ShoalQs"

    const-string v7, "notes: keyguard unavailable"

    invoke-static {v3, v7, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v2, v0

    .line 441
    :goto_c5
    if-nez v1, :cond_e2

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-ne v2, v0, :cond_e2

    if-nez v2, :cond_e1

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->stashed:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e1

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e2

    :cond_e1
    return-void

    .line 442
    :cond_e2
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    .line 443
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-eqz v0, :cond_10b

    .line 444
    iput-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 445
    iput-wide v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->heldId:J

    .line 446
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12d

    .line 447
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->stashed:Ljava/util/ArrayDeque;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 448
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    invoke-direct {v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage-IA;)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    goto :goto_12d

    .line 450
    :cond_10b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->stashed:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12d

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12d

    .line 451
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->stashed:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    .line 453
    :cond_12d
    :goto_12d
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    iput-boolean v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->activeLocked:Z

    .line 454
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->load()V

    .line 455
    return-void
.end method

.method private readPrefs()V
    .registers 4

    .line 397
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->observePrefs()V

    .line 398
    const-string v0, "qs_notes_layout"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sys(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_f

    move v0, v2

    goto :goto_10

    :cond_f
    move v0, v1

    :goto_10
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->grid:Z

    .line 399
    const-string v0, "qs_notes_actions"

    invoke-direct {p0, v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sys(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_1c

    move v0, v2

    goto :goto_1d

    :cond_1c
    move v0, v1

    :goto_1d
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->actions:Z

    .line 400
    const-string v0, "qs_notes_clipboard"

    invoke-direct {p0, v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sys(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_29

    move v0, v2

    goto :goto_2a

    :cond_29
    move v0, v1

    :goto_2a
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clipboardOn:Z

    .line 401
    const-string v0, "qs_notes_ticked"

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sys(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->ticked:I

    .line 402
    const-string v0, "qs_notes_locked"

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sys(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockedPref:I

    .line 403
    const-string v0, "qs_notes_time"

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sys(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_46

    move v0, v2

    goto :goto_47

    :cond_46
    move v0, v1

    :goto_47
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->time:Z

    .line 404
    const-string v0, "qs_notes_colours"

    invoke-direct {p0, v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sys(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_52

    move v1, v2

    :cond_52
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->colours:Z

    .line 405
    return-void
.end method

.method private refreshClip()V
    .registers 9

    .line 1260
    nop

    .line 1262
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-ltz v1, :cond_ca

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    goto/16 :goto_ca

    .line 1263
    :cond_1a
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->userContext:Landroid/content/Context;

    const-class v2, Landroid/content/ClipboardManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    .line 1264
    if-eqz v1, :cond_2b

    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClipDescription()Landroid/content/ClipDescription;

    move-result-object v2

    goto :goto_2c

    :cond_2b
    move-object v2, v0

    .line 1265
    :goto_2c
    const/4 v3, 0x0

    if-eqz v2, :cond_43

    invoke-virtual {v2}, Landroid/content/ClipDescription;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v4

    if-eqz v4, :cond_43

    .line 1266
    invoke-virtual {v2}, Landroid/content/ClipDescription;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v4

    const-string v5, "android.content.extra.IS_SENSITIVE"

    invoke-virtual {v4, v5, v3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_43

    const/4 v4, 0x1

    goto :goto_44

    :cond_43
    move v4, v3

    .line 1267
    :goto_44
    if-eqz v2, :cond_c9

    if-nez v4, :cond_c9

    const-string v4, "text/plain"

    invoke-virtual {v2, v4}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c9

    .line 1268
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2}, Landroid/content/ClipDescription;->getTimestamp()J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide/32 v6, 0x1d4c0

    cmp-long v4, v4, v6

    if-gez v4, :cond_c9

    .line 1269
    invoke-virtual {v1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v1

    .line 1270
    if-eqz v1, :cond_c9

    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    move-result v4

    if-lez v4, :cond_c9

    .line 1271
    invoke-virtual {v1, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v1

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->userContext:Landroid/content/Context;

    invoke-virtual {v1, v3}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 1272
    if-eqz v1, :cond_81

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    goto :goto_82

    :cond_81
    move-object v1, v0

    .line 1273
    :goto_82
    if-eqz v1, :cond_c9

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c9

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x7d0

    if-gt v3, v4, :cond_c9

    .line 1274
    invoke-virtual {v2}, Landroid/content/ClipDescription;->getTimestamp()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->dismissedStamp:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_a4

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->dismissedClip:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c9

    :cond_a4
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->pinned:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-eqz v3, :cond_c2

    .line 1275
    invoke-virtual {v2}, Landroid/content/ClipDescription;->getTimestamp()J

    move-result-wide v3

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-wide v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->pinnedStamp:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_c2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->pinned:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    .line 1276
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c9

    .line 1277
    :cond_c2
    invoke-virtual {v2}, Landroid/content/ClipDescription;->getTimestamp()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clipStamp:J
    :try_end_c8
    .catchall {:try_start_2 .. :try_end_c8} :catchall_cb

    .line 1278
    move-object v0, v1

    .line 1284
    :cond_c9
    goto :goto_d3

    .line 1262
    :cond_ca
    :goto_ca
    return-void

    .line 1282
    :catchall_cb
    move-exception v1

    .line 1283
    const-string v2, "ShoalQs"

    const-string v3, "notes: clipboard"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1285
    :goto_d3
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clip:Ljava/lang/String;

    .line 1286
    return-void
.end method

.method private remove(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V
    .registers 12

    .line 1153
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    .line 1154
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    .line 1155
    iget-object v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    .line 1156
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->store:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget-wide v8, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda13;

    move-object v1, p0

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda13;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Ljava/lang/String;)V

    invoke-virtual {v6, v7, v8, v9, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->remove(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;JLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V

    .line 1171
    return-void
.end method

.method private render()V
    .registers 6

    .line 539
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->released:Z

    if-eqz v0, :cond_5

    return-void

    .line 541
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->count:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->notes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v1, ""

    goto :goto_1c

    :cond_12
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->notes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_1c
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 542
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->count:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockKnown:Z

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-eqz v1, :cond_3d

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockedPref:I

    invoke-static {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->hidePage(ZI)Z

    move-result v1

    if-nez v1, :cond_3d

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->notes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3b

    goto :goto_3d

    :cond_3b
    move v1, v2

    goto :goto_3e

    :cond_3d
    :goto_3d
    move v1, v3

    :goto_3e
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 543
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockGlyph:Landroid/view/View;

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-eqz v1, :cond_48

    goto :goto_49

    :cond_48
    move v2, v3

    :goto_49
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 544
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->renderList()V

    .line 545
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->renderFoot()V
    :try_end_52
    .catchall {:try_start_5 .. :try_end_52} :catchall_53

    .line 548
    goto :goto_5b

    .line 546
    :catchall_53
    move-exception v0

    .line 547
    const-string v1, "ShoalQs"

    const-string v2, "notes: render"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 549
    :goto_5b
    return-void
.end method

.method private renderFoot()V
    .registers 9

    .line 614
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->foot:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_8
    if-ltz v0, :cond_1c

    .line 615
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->foot:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    if-eq v2, v3, :cond_19

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->foot:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 614
    :cond_19
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 617
    :cond_1c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_32

    .line 618
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->foot:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 620
    :cond_32
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 621
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockKnown:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_48

    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockedPref:I

    invoke-static {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->hidePage(ZI)Z

    move-result v2

    if-eqz v2, :cond_46

    goto :goto_48

    :cond_46
    move v2, v3

    goto :goto_49

    :cond_48
    :goto_48
    move v2, v1

    .line 622
    :goto_49
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clip:Ljava/lang/String;

    if-eqz v4, :cond_5e

    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-nez v4, :cond_5e

    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clipboardOn:Z

    if-eqz v4, :cond_5e

    if-nez v2, :cond_5e

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clipRow(Landroid/content/Context;)Landroid/view/View;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->footAdd(Landroid/view/View;)V

    .line 623
    :cond_5e
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-eqz v4, :cond_7b

    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-nez v4, :cond_7b

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pendingAt:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x1388

    cmp-long v4, v4, v6

    if-gez v4, :cond_7b

    .line 624
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;

    invoke-direct {v4, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$UndoStrip;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;)V

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->footAdd(Landroid/view/View;)V

    .line 626
    :cond_7b
    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockedSaved:Z

    if-eqz v4, :cond_a3

    .line 627
    const-string v4, "Pinned \u00b7 unlock to read"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41400000    # 12.0f

    const/16 v6, 0x190

    invoke-direct {p0, v0, v4, v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->text(Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v4

    .line 628
    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 629
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 630
    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 631
    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->footAdd(Landroid/view/View;)V

    .line 633
    :cond_a3
    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-eqz v4, :cond_ae

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->unlockPill(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->footAdd(Landroid/view/View;)V

    .line 634
    :cond_ae
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->ready:Z

    if-eqz v0, :cond_b6

    if-nez v2, :cond_b6

    move v0, v1

    goto :goto_b7

    :cond_b6
    move v0, v3

    .line 635
    :goto_b7
    if-nez v0, :cond_be

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->dropFocus()V

    .line 636
    :cond_be
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    if-eqz v0, :cond_c4

    move v0, v3

    goto :goto_c6

    :cond_c4
    const/16 v0, 0x8

    :goto_c6
    invoke-virtual {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->setVisibility(I)V

    .line 637
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 638
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->foot:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-le v2, v1, :cond_df

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v3

    :cond_df
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 639
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 640
    return-void
.end method

.method private renderList()V
    .registers 11

    .line 552
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 553
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyView:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 554
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockKnown:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1f

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockedPref:I

    invoke-static {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->hidePage(ZI)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_1f

    :cond_1d
    move v0, v3

    goto :goto_20

    :cond_1f
    :goto_1f
    move v0, v2

    .line 555
    :goto_20
    if-nez v0, :cond_101

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-eqz v0, :cond_2c

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->ready:Z

    if-nez v0, :cond_2c

    goto/16 :goto_101

    .line 556
    :cond_2c
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 557
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->notes:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_73

    .line 560
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->ready:Z

    if-eqz v1, :cond_64

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-nez v1, :cond_64

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->sharesStorage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Z

    move-result v1

    if-eqz v1, :cond_64

    .line 561
    nop

    .line 562
    const-string v1, "Older notes stay separate if we can\u2019t verify who owns them."

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 561
    const/high16 v2, 0x41600000    # 14.0f

    const/16 v3, 0x190

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->text(Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 563
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 564
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 565
    return-void

    .line 567
    :cond_64
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyMsg:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 568
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->emptyView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 569
    return-void

    .line 571
    :cond_73
    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->grid:Z

    if-eqz v4, :cond_e8

    .line 572
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 573
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 574
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 575
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 576
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 577
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v0, v3, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 578
    const/high16 v8, 0x40a00000    # 5.0f

    invoke-direct {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v9

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 579
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v3, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 580
    invoke-direct {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 581
    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 582
    invoke-virtual {v4, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 584
    nop

    .line 585
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->notes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v3

    :goto_ba
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_e2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 586
    invoke-virtual {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->lines()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    invoke-static {v8, v1}, Ljava/lang/Math;->min(II)I

    move-result v8

    add-int/lit8 v8, v8, 0x2

    .line 587
    if-gt v3, v2, :cond_d8

    move-object v9, v5

    goto :goto_d9

    :cond_d8
    move-object v9, v6

    .line 588
    :goto_d9
    if-ne v9, v5, :cond_dd

    add-int/2addr v3, v8

    goto :goto_de

    :cond_dd
    add-int/2addr v2, v8

    .line 589
    :goto_de
    invoke-direct {p0, v9, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->addCard(Landroid/widget/LinearLayout;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    .line 590
    goto :goto_ba

    .line 591
    :cond_e2
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 592
    goto :goto_100

    .line 593
    :cond_e8
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->notes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_ee
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_100

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->list:Landroid/widget/LinearLayout;

    invoke-direct {p0, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->addCard(Landroid/widget/LinearLayout;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    goto :goto_ee

    .line 595
    :cond_100
    :goto_100
    return-void

    .line 555
    :cond_101
    :goto_101
    return-void
.end method

.method private restore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V
    .registers 6

    .line 1174
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->released:Z

    if-nez v0, :cond_27

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-ne v0, p1, :cond_27

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->restoring:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-ne v0, p1, :cond_11

    goto :goto_27

    .line 1175
    :cond_11
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->restoring:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 1176
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->undoTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1177
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->store:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V

    invoke-virtual {v0, v1, p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->insert(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V

    .line 1191
    return-void

    .line 1174
    :cond_27
    :goto_27
    return-void
.end method

.method private static spanTouch(Landroid/widget/TextView;Landroid/view/MotionEvent;)Z
    .registers 9

    .line 848
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 849
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_b

    if-eqz v0, :cond_b

    return v1

    .line 850
    :cond_b
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v3

    .line 851
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    .line 852
    if-eqz v3, :cond_73

    instance-of v5, v4, Landroid/text/Spanned;

    if-nez v5, :cond_1a

    goto :goto_73

    .line 853
    :cond_1a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {p0}, Landroid/widget/TextView;->getTotalPaddingLeft()I

    move-result v6

    sub-int/2addr v5, v6

    invoke-virtual {p0}, Landroid/widget/TextView;->getScrollX()I

    move-result v6

    add-int/2addr v5, v6

    .line 854
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0}, Landroid/widget/TextView;->getTotalPaddingTop()I

    move-result v6

    sub-int/2addr p1, v6

    invoke-virtual {p0}, Landroid/widget/TextView;->getScrollY()I

    move-result v6

    add-int/2addr p1, v6

    .line 855
    if-ltz p1, :cond_72

    invoke-virtual {v3}, Landroid/text/Layout;->getHeight()I

    move-result v6

    if-lt p1, v6, :cond_41

    goto :goto_72

    .line 856
    :cond_41
    invoke-virtual {v3, p1}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result p1

    .line 858
    int-to-float v5, v5

    invoke-virtual {v3, p1}, Landroid/text/Layout;->getLineLeft(I)F

    move-result v6

    cmpg-float v6, v5, v6

    if-ltz v6, :cond_71

    invoke-virtual {v3, p1}, Landroid/text/Layout;->getLineRight(I)F

    move-result v6

    cmpl-float v6, v5, v6

    if-lez v6, :cond_57

    goto :goto_71

    .line 859
    :cond_57
    invoke-virtual {v3, p1, v5}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    .line 860
    check-cast v4, Landroid/text/Spanned;

    const-class v3, Landroid/text/style/ClickableSpan;

    invoke-interface {v4, p1, p1, v3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/text/style/ClickableSpan;

    .line 861
    array-length v3, p1

    if-nez v3, :cond_69

    return v1

    .line 862
    :cond_69
    if-ne v0, v2, :cond_70

    aget-object p1, p1, v1

    invoke-virtual {p1, p0}, Landroid/text/style/ClickableSpan;->onClick(Landroid/view/View;)V

    .line 863
    :cond_70
    return v2

    .line 858
    :cond_71
    :goto_71
    return v1

    .line 855
    :cond_72
    :goto_72
    return v1

    .line 852
    :cond_73
    :goto_73
    return v1
.end method

.method private start(Landroid/content/Intent;)V
    .registers 4

    .line 1233
    const/4 v0, 0x0

    :try_start_1
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->starter(Lcom/android/systemui/plugins/qs/QSTile;)Lcom/android/systemui/plugins/ActivityStarter;

    move-result-object v0

    .line 1234
    const/high16 v1, 0x10000000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1235
    if-eqz v0, :cond_11

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/content/Intent;I)V

    goto :goto_16

    .line 1236
    :cond_11
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->userContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_17

    .line 1239
    :goto_16
    goto :goto_1f

    .line 1237
    :catchall_17
    move-exception p1

    .line 1238
    const-string v0, "ShoalQs"

    const-string v1, "notes: open"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1240
    :goto_1f
    return-void
.end method

.method private stopObservingPrefs()V
    .registers 4

    .line 350
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->prefsObserver:Landroid/database/ContentObserver;

    .line 351
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->prefsContext:Landroid/content/Context;

    .line 352
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->prefsObserver:Landroid/database/ContentObserver;

    .line 353
    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->prefsContext:Landroid/content/Context;

    .line 355
    if-eqz v0, :cond_1c

    :try_start_b
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_12
    .catchall {:try_start_b .. :try_end_12} :catchall_13

    goto :goto_1c

    .line 356
    :catchall_13
    move-exception v0

    .line 357
    const-string v1, "ShoalQs"

    const-string v2, "notes: unregister preferences"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1d

    .line 358
    :cond_1c
    :goto_1c
    nop

    .line 359
    :goto_1d
    return-void
.end method

.method private surface(IF)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 605
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 606
    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 607
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->track:I

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 608
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result p2

    const/4 v1, 0x1

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {v0, p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 609
    return-object v0
.end method

.method private sys(Ljava/lang/String;I)I
    .registers 4

    .line 390
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->userContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p1, p2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    return p1

    .line 391
    :catchall_b
    move-exception p1

    .line 392
    return p2
.end method

.method private text(Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;
    .registers 6

    .line 253
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 254
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 255
    const/4 p1, 0x2

    invoke-virtual {v0, p1, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 256
    invoke-static {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 257
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 258
    return-object v0
.end method

.method private tintDot(Landroid/content/Context;I)Landroid/view/View;
    .registers 5

    .line 793
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 794
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 795
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 796
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 797
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 798
    return-object v0
.end method

.method private unlockPill(Landroid/content/Context;)Landroid/view/View;
    .registers 12

    .line 1101
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1102
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1103
    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 1104
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1105
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1106
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->hairline:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1107
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1108
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;

    new-instance v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda31;

    invoke-direct {v9, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda31;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    const/4 v7, 0x1

    const/high16 v8, 0x41600000    # 14.0f

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v4 .. v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;IFLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v1

    invoke-direct {p1, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1109
    const-string p1, "Unlock to read"

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/high16 v1, 0x41500000    # 13.0f

    const/16 v2, 0x258

    invoke-direct {p0, v6, p1, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->text(Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 1110
    iget-object v1, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->body:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1111
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1112
    const/high16 v2, 0x41100000    # 9.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->px(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1113
    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1114
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda32;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda32;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1115
    return-object v0
.end method

.method private unlockToOpen()V
    .registers 6

    .line 1335
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    .line 1336
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->isCurrent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Z

    move-result v1

    if-nez v1, :cond_9

    return-void

    .line 1337
    :cond_9
    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sOpenOwner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    .line 1338
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x1388

    add-long/2addr v1, v3

    sput-wide v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sOpenNotesUntil:J

    .line 1340
    const/4 v1, 0x0

    :try_start_15
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->starter(Lcom/android/systemui/plugins/qs/QSTile;)Lcom/android/systemui/plugins/ActivityStarter;

    move-result-object v1

    .line 1341
    if-eqz v1, :cond_23

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V

    invoke-interface {v1, v2}, Lcom/android/systemui/plugins/ActivityStarter;->postQSRunnableDismissingKeyguard(Ljava/lang/Runnable;)V
    :try_end_23
    .catchall {:try_start_15 .. :try_end_23} :catchall_24

    .line 1349
    :cond_23
    goto :goto_2c

    .line 1347
    :catchall_24
    move-exception v0

    .line 1348
    const-string v1, "ShoalQs"

    const-string v2, "notes: unlock"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1350
    :goto_2c
    return-void
.end method

.method private watch(Z)V
    .registers 6

    .line 317
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->watchingPrefs:Z

    .line 318
    if-nez p1, :cond_7

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->stopObservingPrefs()V

    .line 319
    :cond_7
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 321
    const/4 v1, 0x0

    if-eqz p1, :cond_3d

    :try_start_e
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockReceiver:Landroid/content/BroadcastReceiver;

    if-nez v2, :cond_3d

    .line 322
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockReceiver:Landroid/content/BroadcastReceiver;

    .line 333
    new-instance p1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.USER_PRESENT"

    invoke-direct {p1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 334
    const-string v2, "android.intent.action.USER_SWITCHED"

    invoke-virtual {p1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 335
    const-string v2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 336
    const-string v2, "android.intent.action.SCREEN_ON"

    invoke-virtual {p1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 337
    const-string v2, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {p1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 338
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockReceiver:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x4

    invoke-virtual {v0, v2, p1, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_55

    .line 343
    :catchall_3b
    move-exception p1

    goto :goto_4b

    .line 339
    :cond_3d
    if-nez p1, :cond_55

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockReceiver:Landroid/content/BroadcastReceiver;

    if-eqz p1, :cond_55

    .line 340
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 341
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockReceiver:Landroid/content/BroadcastReceiver;
    :try_end_4a
    .catchall {:try_start_e .. :try_end_4a} :catchall_3b

    goto :goto_56

    .line 344
    :goto_4b
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->lockReceiver:Landroid/content/BroadcastReceiver;

    .line 345
    const-string v0, "ShoalQs"

    const-string v1, "notes: lock receiver"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_57

    .line 339
    :cond_55
    :goto_55
    nop

    .line 346
    :goto_56
    nop

    .line 347
    :goto_57
    return-void
.end method


# virtual methods
.method synthetic lambda$actionsRow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Z)I
    .registers 2

    .line 916
    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->onAccentToken:I

    goto :goto_b

    :cond_7
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text:I

    :goto_b
    return p1
.end method

.method synthetic lambda$actionsRow$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;ILandroid/view/View;)V
    .registers 5

    .line 928
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p3, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;I)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$actionsRow$2$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;I)V
    .registers 4

    .line 928
    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->cardAction(Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;I)V

    return-void
.end method

.method synthetic lambda$clipRow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Landroid/view/View;)V
    .registers 2

    .line 1012
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pinClip(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$clipRow$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage()I
    .registers 2

    .line 1013
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->shoalAccentGraphic:I

    return v0
.end method

.method synthetic lambda$clipRow$2$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage()I
    .registers 2

    .line 1034
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    return v0
.end method

.method synthetic lambda$clipRow$3$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Landroid/view/View;)V
    .registers 2

    .line 1037
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$clipRow$4$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage()V
    .registers 3

    .line 1038
    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clipStamp:J

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->dismissedStamp:J

    .line 1039
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clip:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->dismissedClip:Ljava/lang/String;

    .line 1040
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clip:Ljava/lang/String;

    .line 1041
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->render()V

    .line 1042
    return-void
.end method

.method synthetic lambda$copied$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;J)V
    .registers 5

    .line 1203
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda36;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda36;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;J)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$copied$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;J)V
    .registers 6

    .line 1204
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->copiedId:J

    cmp-long p1, v0, p2

    if-nez p1, :cond_15

    .line 1205
    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->copiedId:J

    .line 1206
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->render()V

    .line 1208
    :cond_15
    return-void
.end method

.method synthetic lambda$itemRow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;Landroid/view/View;)V
    .registers 5

    .line 872
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0, p1, p3, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda15;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$itemRow$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;)V
    .registers 7

    .line 873
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->currentCard(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 874
    :cond_7
    iget-boolean v0, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->done:Z

    if-eqz v0, :cond_e

    const/16 v0, 0x16

    goto :goto_10

    :cond_e
    const/16 v0, 0x15

    :goto_10
    invoke-virtual {p2, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 875
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->store:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget-wide v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda12;

    invoke-direct {p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;)V

    invoke-virtual {p2, v0, v1, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->update(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;JLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Update;)V

    .line 876
    return-void
.end method

.method synthetic lambda$loadDrafts$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Ljava/util/List;)V
    .registers 3

    .line 463
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->adopt(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Ljava/util/List;)V

    return-void
.end method

.method synthetic lambda$lockedCard$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Landroid/view/View;)V
    .registers 2

    .line 969
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage()I
    .registers 2

    .line 206
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    return v0
.end method

.method synthetic lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage()I
    .registers 2

    .line 227
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dotInactive:I

    return v0
.end method

.method synthetic lambda$new$2$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage()V
    .registers 2

    .line 1193
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$3$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage()V
    .registers 5

    .line 1194
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-eqz v0, :cond_17

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pendingAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-ltz v0, :cond_17

    .line 1195
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 1196
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->render()V

    .line 1198
    :cond_17
    return-void
.end method

.method synthetic lambda$pinClip$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;JLjava/lang/String;Landroid/view/View;Z)V
    .registers 13

    .line 1300
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->pinning:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-eq v0, p2, :cond_5

    return-void

    .line 1301
    :cond_5
    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->pinning:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 1302
    if-eqz p7, :cond_22

    .line 1305
    iput-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->pinned:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 1306
    iput-wide p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->pinnedStamp:J

    .line 1307
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda4;

    invoke-direct {v2, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    const-wide/32 v3, 0x1d4c0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1311
    :cond_22
    if-eqz p7, :cond_29

    invoke-virtual {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->replacement(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    move-result-object p2

    goto :goto_2a

    :cond_29
    move-object p2, v0

    .line 1312
    :goto_2a
    if-eqz p2, :cond_43

    iget-wide v1, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clipStamp:J

    cmp-long v1, v1, p3

    if-nez v1, :cond_43

    iget-object v1, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clip:Ljava/lang/String;

    invoke-virtual {p5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_43

    .line 1313
    iput-wide p3, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->dismissedStamp:J

    .line 1314
    iput-object p5, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->dismissedClip:Ljava/lang/String;

    .line 1315
    iput-object v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clip:Ljava/lang/String;

    .line 1316
    invoke-direct {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->render()V

    .line 1318
    :cond_43
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->released:Z

    if-nez p2, :cond_83

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    if-ne p2, p1, :cond_83

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_83

    iget-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clipStamp:J

    cmp-long p1, p3, p1

    if-nez p1, :cond_83

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clip:Ljava/lang/String;

    .line 1319
    invoke-virtual {p5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6a

    goto :goto_83

    .line 1320
    :cond_6a
    if-eqz p7, :cond_7f

    .line 1321
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->showing:Z

    if-eqz p1, :cond_79

    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-nez p1, :cond_79

    const/16 p1, 0x10

    invoke-virtual {p6, p1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 1322
    :cond_79
    iput-wide p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->dismissedStamp:J

    .line 1323
    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->dismissedClip:Ljava/lang/String;

    .line 1324
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clip:Ljava/lang/String;

    .line 1326
    :cond_7f
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->render()V

    .line 1327
    return-void

    .line 1319
    :cond_83
    :goto_83
    return-void
.end method

.method synthetic lambda$readLocked$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Z
    .registers 4

    .line 415
    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-ne v0, v1, :cond_12

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method

.method synthetic lambda$remove$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Ljava/lang/String;Z)V
    .registers 10

    .line 1157
    if-eqz p5, :cond_5c

    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    if-ne p1, p5, :cond_5c

    iget-boolean p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-eqz p5, :cond_b

    goto :goto_5c

    .line 1158
    :cond_b
    iget-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    iget-object p5, p5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    if-ne p5, p2, :cond_33

    iget-wide v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    iget-wide v2, p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    cmp-long p5, v0, v2

    if-nez p5, :cond_33

    iget-object p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_33

    .line 1159
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    new-instance p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    const/4 p5, 0x0

    invoke-direct {p4, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage-IA;)V

    iput-object p4, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    .line 1160
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->load()V

    .line 1161
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->persist(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;)V

    .line 1163
    :cond_33
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->released:Z

    if-nez p1, :cond_5b

    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-eqz p1, :cond_3c

    goto :goto_5b

    .line 1164
    :cond_3c
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 1165
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->undoFailed:Z

    .line 1166
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pendingAt:J

    .line 1167
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->undoTimeout:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1168
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->undoTimeout:Ljava/lang/Runnable;

    const-wide/16 p3, 0x1388

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1169
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->render()V

    .line 1170
    return-void

    .line 1163
    :cond_5b
    :goto_5b
    return-void

    .line 1157
    :cond_5c
    :goto_5c
    return-void
.end method

.method synthetic lambda$restore$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;Z)V
    .registers 6

    .line 1178
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->restoring:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-eq v0, p1, :cond_5

    return-void

    .line 1179
    :cond_5
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->restoring:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 1180
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->released:Z

    if-nez v1, :cond_35

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-nez v1, :cond_35

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-eq v1, p1, :cond_15

    goto :goto_35

    .line 1181
    :cond_15
    if-eqz p3, :cond_1f

    .line 1182
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 1183
    const/16 p1, 0x10

    invoke-virtual {p2, p1}, Landroid/view/View;->performHapticFeedback(I)Z

    goto :goto_31

    .line 1185
    :cond_1f
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->undoFailed:Z

    .line 1186
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->pendingAt:J

    .line 1187
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->undoTimeout:Ljava/lang/Runnable;

    const-wide/16 v0, 0x1388

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1189
    :goto_31
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->render()V

    .line 1190
    return-void

    .line 1180
    :cond_35
    :goto_35
    return-void
.end method

.method synthetic lambda$unlockPill$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage()I
    .registers 2

    .line 1108
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->body:I

    return v0
.end method

.method synthetic lambda$unlockPill$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Landroid/view/View;)V
    .registers 2

    .line 1114
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$unlockToOpen$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V
    .registers 3

    .line 1341
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda30;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$$ExternalSyntheticLambda30;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$unlockToOpen$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V
    .registers 6

    .line 1342
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->isCurrent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1343
    :cond_7
    sput-object p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sOpenOwner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    .line 1344
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1388

    add-long/2addr v0, v2

    sput-wide v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->sOpenNotesUntil:J

    .line 1345
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->showNotesPage(Z)V

    .line 1346
    return-void
.end method

.method public onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 8

    .line 1364
    :try_start_0
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    .line 1365
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Insets;->bottom:I

    .line 1366
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getPaddingLeft()I

    move-result v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getPaddingTop()I

    move-result v3

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getPaddingRight()I

    move-result v4

    const/4 v5, 0x0

    sub-int/2addr v0, v1

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v2, v3, v4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setPadding(IIII)V
    :try_end_29
    .catchall {:try_start_0 .. :try_end_29} :catchall_2a

    .line 1368
    goto :goto_2b

    .line 1367
    :catchall_2a
    move-exception v0

    .line 1369
    :goto_2b
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method

.method public onNotes(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;Z)V"
        }
    .end annotation

    .line 527
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->readLocked()V

    .line 528
    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-ltz v0, :cond_18

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    .line 529
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->notes:Ljava/util/List;

    .line 530
    iput-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->ready:Z

    .line 531
    if-eqz p3, :cond_18

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->loadDrafts()V

    .line 533
    :cond_18
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->render()V

    .line 534
    return-void
.end method

.method release()V
    .registers 3

    .line 296
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->released:Z

    .line 297
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setListening(Z)V

    .line 298
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 299
    return-void
.end method

.method restyle()V
    .registers 3

    .line 262
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 263
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->accent:I

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->tints(I)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->tints:[I

    .line 264
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 265
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->count:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->t:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 266
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->restyle()V

    .line 267
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->render()V

    .line 268
    return-void
.end method

.method setListening(Z)V
    .registers 2

    .line 281
    if-eqz p1, :cond_17

    .line 282
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->readLocked()V

    .line 283
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->watch(Z)V

    .line 284
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->readPrefs()V

    .line 285
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->store:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    invoke-virtual {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->addListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Listener;)V

    .line 286
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->store:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->start()V

    goto :goto_28

    .line 288
    :cond_17
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->store:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    invoke-virtual {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->removeListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Listener;)V

    .line 289
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->watch(Z)V

    .line 290
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setShowing(Z)V

    .line 291
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->persist(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;)V

    .line 293
    :goto_28
    return-void
.end method

.method setShowing(Z)V
    .registers 4

    .line 303
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->showing:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 304
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->showing:Z

    .line 305
    if-nez p1, :cond_18

    .line 306
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->heldId:J

    .line 307
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->composer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->dropFocus()V

    .line 308
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->drafts:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->persist(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;)V

    goto :goto_26

    .line 310
    :cond_18
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->readLocked()V

    .line 311
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->locked:Z

    if-nez p1, :cond_26

    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->clipboardOn:Z

    if-eqz p1, :cond_26

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->refreshClip()V

    .line 313
    :cond_26
    :goto_26
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->render()V

    .line 314
    return-void
.end method
