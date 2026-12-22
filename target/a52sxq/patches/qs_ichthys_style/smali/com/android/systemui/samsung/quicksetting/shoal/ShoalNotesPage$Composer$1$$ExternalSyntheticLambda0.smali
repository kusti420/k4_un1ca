.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;

.field public final synthetic f$1:Landroid/text/Editable;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;Landroid/text/Editable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1$$ExternalSyntheticLambda0;->f$1:Landroid/text/Editable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1$$ExternalSyntheticLambda0;->f$1:Landroid/text/Editable;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;->lambda$afterTextChanged$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer$1(Landroid/text/Editable;)V

    return-void
.end method
