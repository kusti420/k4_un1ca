.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;
.super Ljava/lang/Object;
.source "ShoalNotesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Drafts"
.end annotation


# instance fields
.field active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

.field activeLocked:Z

.field loaded:Z

.field loading:Z

.field owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

.field page:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;",
            ">;"
        }
    .end annotation
.end field

.field pinStamp:J

.field pinned:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field pinnedStamp:J

.field pinning:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

.field final stashed:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->NONE:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->owner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    .line 123
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->page:Ljava/lang/ref/WeakReference;

    .line 131
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    invoke-direct {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage-IA;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    .line 137
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->stashed:Ljava/util/ArrayDeque;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;-><init>()V

    return-void
.end method


# virtual methods
.method replacement(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;
    .registers 4

    .line 126
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->page:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    .line 128
    if-eqz v0, :cond_2b

    if-eq v0, p1, :cond_2b

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetreleased(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result p1

    if-nez p1, :cond_2b

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object p1

    if-ne p1, p0, :cond_2b

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetowner(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object p1

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2b

    goto :goto_2c

    :cond_2b
    const/4 v0, 0x0

    .line 127
    :goto_2c
    return-object v0
.end method
