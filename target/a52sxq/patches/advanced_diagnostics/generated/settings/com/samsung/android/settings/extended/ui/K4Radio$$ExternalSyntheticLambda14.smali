.class public final synthetic Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/samsung/android/settings/extended/ui/K4Radio$Read;


# instance fields
.field public final synthetic f$0:Landroid/telephony/TelephonyManager;


# direct methods
.method public synthetic constructor <init>(Landroid/telephony/TelephonyManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda14;->f$0:Landroid/telephony/TelephonyManager;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/String;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Radio$$ExternalSyntheticLambda14;->f$0:Landroid/telephony/TelephonyManager;

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->lambda$snapshot$8(Landroid/telephony/TelephonyManager;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
