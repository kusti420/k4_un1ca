.class public final synthetic Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;

.field public final synthetic f$1:Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController$$ExternalSyntheticLambda0;->f$0:Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController$$ExternalSyntheticLambda0;->f$1:Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController$$ExternalSyntheticLambda0;->f$0:Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController$$ExternalSyntheticLambda0;->f$1:Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;

    invoke-virtual {v0, p0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController;->lambda$work$0$com-samsung-android-settings-extended-integrity-KeyboxHealthPreferenceController(Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;)V

    return-void
.end method
