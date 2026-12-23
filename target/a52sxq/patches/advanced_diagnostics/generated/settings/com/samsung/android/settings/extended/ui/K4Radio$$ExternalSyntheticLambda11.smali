.class public final synthetic Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/samsung/android/settings/extended/ui/K4Radio$Read;


# instance fields
.field public final synthetic f$0:Landroid/telephony/TelephonyManager;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/telephony/TelephonyManager;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda11;->f$0:Landroid/telephony/TelephonyManager;

    iput p2, p0, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda11;->f$1:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/String;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda11;->f$0:Landroid/telephony/TelephonyManager;

    iget v1, p0, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda11;->f$1:I

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Radio;->lambda$snapshot$5(Landroid/telephony/TelephonyManager;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
