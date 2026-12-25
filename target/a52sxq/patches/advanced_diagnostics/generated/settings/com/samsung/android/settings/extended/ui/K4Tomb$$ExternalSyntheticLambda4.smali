.class public final synthetic Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/samsung/android/settings/extended/ui/K4Tomb$Field;


# instance fields
.field public final synthetic f$0:[I

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>([ILjava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda4;->f$0:[I

    iput-object p2, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda4;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final at(IJ[B)V
    .registers 11

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda4;->f$0:[I

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4Tomb$$ExternalSyntheticLambda4;->f$1:Ljava/util/List;

    move v2, p1

    move-wide v3, p2

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/samsung/android/settings/extended/ui/K4Tomb;->lambda$parse$3([ILjava/util/List;IJ[B)V

    return-void
.end method
