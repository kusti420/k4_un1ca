.class final Lcom/samsung/android/settings/extended/integrity/KeyboxHealth;
.super Ljava/lang/Object;
.source "KeyboxHealth.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;,
        Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;,
        Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Key;,
        Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;
    }
.end annotation


# static fields
.field static final EXPIRED:I = 0x3

.field static final NO_KEYBOX:I = 0x1

.field static final PIF_LOCKED_OFF:I = 0x2

.field static final PIF_NORMAL:I = 0x0

.field static final PIF_WARN_DOUBLE:I = 0x1

.field static final REVOKED:I = 0x2

.field static final SOFTWARE:I = 0x4

.field static final UNAVAILABLE:I = 0x0

.field static final UNCHECKED:I = 0x6

.field static final UNREADABLE:I = 0x5

.field static final VALID:I = 0x7

.field static final WARN_DOUBLE_PIF:I = 0x2

.field static final WARN_VENDING_NOT_TARGETED:I = 0x1


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static evaluate(Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;Ljava/util/Map;ZLjava/lang/String;)Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;Z",
            "Ljava/lang/String;",
            ")",
            "Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;"
        }
    .end annotation

    .line 86
    new-instance v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;

    invoke-direct {v0}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;-><init>()V

    if-eqz p0, :cond_114

    .line 87
    const-string v1, "error"

    iget-object v2, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->result:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    goto/16 :goto_114

    .line 88
    :cond_13
    iget-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->provider:Ljava/lang/String;

    iput-object v1, v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->provider:Ljava/lang/String;

    .line 89
    iget-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->keyboxPath:Ljava/lang/String;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_31

    iget-object v1, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->keyboxPath:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_31

    const-string v1, "nokeybox"

    iget-object v4, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->result:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_31

    move v1, v2

    goto :goto_32

    :cond_31
    move v1, v3

    .line 90
    :goto_32
    iget-boolean v4, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->moduleActive:Z

    const/4 v5, 0x2

    if-eqz v4, :cond_42

    if-eqz p2, :cond_42

    iget-object p2, v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->warnings:Ljava/util/List;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_42
    if-nez v1, :cond_47

    .line 92
    iput v2, v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->kind:I

    return-object v0

    .line 95
    :cond_47
    iget-boolean p2, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->vendingTargeted:Z

    if-nez p2, :cond_54

    iget-object p2, v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->warnings:Ljava/util/List;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v3, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 101
    :cond_54
    iget-object p0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->keys:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-string p2, ""

    move-object v1, p2

    move v4, v3

    move v6, v4

    :cond_5f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_ee

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Key;

    .line 102
    const-string v8, "aosp_software"

    iget-object v9, v7, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Key;->rootKind:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_76

    move v4, v2

    .line 103
    :cond_76
    iget-object v7, v7, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Key;->certs:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_7c
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5f

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;

    if-nez p1, :cond_8c

    const/4 v8, 0x0

    goto :goto_98

    .line 105
    :cond_8c
    iget-object v8, v6, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;->serial:Ljava/lang/String;

    invoke-static {v8}, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth;->normalizeSerial(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {p1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    :goto_98
    if-eqz v8, :cond_b1

    .line 106
    iget v9, v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->kind:I

    if-eq v9, v5, :cond_b1

    .line 107
    iput v5, v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->kind:I

    .line 108
    const-string v9, "REVOKED"

    aget-object v10, v8, v3

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ad

    aget-object v8, v8, v2

    goto :goto_af

    :cond_ad
    aget-object v8, v8, v3

    :goto_af
    iput-object v8, v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->reason:Ljava/lang/String;

    .line 110
    :cond_b1
    iget-object v8, v6, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;->notAfter:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_bb

    :cond_b9
    :goto_b9
    move v6, v2

    goto :goto_7c

    .line 111
    :cond_bb
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_c9

    iget-object v8, v6, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;->notAfter:Ljava/lang/String;

    invoke-virtual {v8, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v8

    if-gez v8, :cond_cb

    :cond_c9
    iget-object v1, v6, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;->notAfter:Ljava/lang/String;

    .line 112
    :cond_cb
    iget-boolean v8, v6, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;->expired:Z

    if-nez v8, :cond_dd

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_b9

    iget-object v8, v6, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;->notAfter:Ljava/lang/String;

    invoke-virtual {v8, p3}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v8

    if-gez v8, :cond_b9

    .line 113
    :cond_dd
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_eb

    iget-object v8, v6, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;->notAfter:Ljava/lang/String;

    invoke-virtual {v8, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v8

    if-gez v8, :cond_b9

    .line 114
    :cond_eb
    iget-object p2, v6, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Cert;->notAfter:Ljava/lang/String;

    goto :goto_b9

    .line 118
    :cond_ee
    iget p0, v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->kind:I

    if-ne p0, v5, :cond_f3

    goto :goto_114

    .line 119
    :cond_f3
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_ff

    const/4 p0, 0x3

    .line 120
    iput p0, v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->kind:I

    .line 121
    iput-object p2, v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->date:Ljava/lang/String;

    return-object v0

    :cond_ff
    if-eqz v4, :cond_105

    const/4 p0, 0x4

    .line 123
    iput p0, v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->kind:I

    return-object v0

    :cond_105
    if-nez v6, :cond_10b

    const/4 p0, 0x5

    .line 125
    iput p0, v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->kind:I

    return-object v0

    :cond_10b
    if-nez p1, :cond_10f

    const/4 p0, 0x6

    goto :goto_110

    :cond_10f
    const/4 p0, 0x7

    .line 127
    :goto_110
    iput p0, v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->kind:I

    .line 128
    iput-object v1, v0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Verdict;->date:Ljava/lang/String;

    :cond_114
    :goto_114
    return-object v0
.end method

.method static normalizeSerial(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 69
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 70
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 71
    const-string v1, "0x"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1c

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 72
    :cond_1c
    const-string v1, ":"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 74
    :goto_23
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_36

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x30

    if-ne v1, v2, :cond_36

    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    .line 75
    :cond_36
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static pifSwitchState(Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;Z)I
    .registers 2

    if-eqz p0, :cond_d

    .line 139
    iget-boolean p0, p0, Lcom/samsung/android/settings/extended/integrity/KeyboxHealth$Report;->moduleActive:Z

    if-nez p0, :cond_7

    goto :goto_d

    :cond_7
    if-eqz p1, :cond_b

    const/4 p0, 0x1

    return p0

    :cond_b
    const/4 p0, 0x2

    return p0

    :cond_d
    :goto_d
    const/4 p0, 0x0

    return p0
.end method
