.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;
.super Ljava/lang/Object;
.source "ShoalNotes.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;
    }
.end annotation


# static fields
.field static final CLIP_FRESH_MILLIS:J = 0x1d4c0L

.field static final CLIP_MAX_CHARS:I = 0x7d0

.field private static final DIGIT_CODE:Ljava/util/regex/Pattern;

.field static final DONE:Ljava/lang/String; = "[x] "

.field static final E_CODE:I = 0x3

.field static final E_EMAIL:I = 0x1

.field static final E_LINK:I = 0x0

.field static final E_PHONE:I = 0x2

.field static final GRID_MAX_BODY_LINES:I = 0x4

.field static final GRID_MAX_ITEMS:I = 0x4

.field private static final GROUPED_CODE:Ljava/util/regex/Pattern;

.field private static final KEYWORD_CODE:Ljava/util/regex/Pattern;

.field static final MAX_BODY_LINES:I = 0x6

.field static final MAX_ITEMS:I = 0x6

.field static final MAX_NOTES:I = 0xc8

.field static final MAX_TEXT_CHARS:I = 0xfa0

.field static final OPEN:Ljava/lang/String; = "[ ] "

.field private static final PHONE:Ljava/util/regex/Pattern;

.field static final TICKED_HIDE:I = 0x2

.field static final TICKED_SINK:I = 0x0

.field static final TICKED_STAY:I = 0x1

.field static final TINT_COUNT:I = 0x5

.field static final TITLE_MAX_CHARS:I = 0x30

.field static final UNDO_MILLIS:J = 0x1388L


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 404
    const-string v0, "(?<![\\w.])(\\+?\\d[\\d ()./-]{5,}\\d)(?![\\w])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->PHONE:Ljava/util/regex/Pattern;

    .line 405
    const-string v0, "(?<![\\w.-])(\\d{4,16}(?:[ -]\\d{2,})*)(?![\\w.-])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->DIGIT_CODE:Ljava/util/regex/Pattern;

    .line 406
    const-string v0, "\\b([A-Z]{1,3} ?\\d{3,}(?:[ -]\\d{2,})*(?: ?[A-Z]{1,3})?)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->GROUPED_CODE:Ljava/util/regex/Pattern;

    .line 407
    nop

    .line 408
    const-string v0, "(?i)\\b(?:pw|pwd|pass|password|passcode|pin|code|key|otp)\\s*[:=]?\\s+(\\S{3,})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->KEYWORD_CODE:Ljava/util/regex/Pattern;

    .line 407
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static afterInsert(Ljava/lang/String;IC)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;
    .registers 8

    .line 368
    const/4 v0, 0x0

    if-ltz p1, :cond_cb

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge p1, v1, :cond_cb

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-eq v1, p2, :cond_11

    goto/16 :goto_cb

    .line 369
    :cond_11
    const/16 v1, 0xa

    const/4 v2, 0x0

    if-nez p1, :cond_18

    move v3, v2

    goto :goto_20

    :cond_18
    add-int/lit8 v3, p1, -0x1

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    .line 370
    :goto_20
    const-string v4, "[ ] "

    if-ne p2, v1, :cond_88

    .line 371
    invoke-virtual {p0, v3, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 372
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->itemPrefixLength(Ljava/lang/String;)I

    move-result v1

    .line 373
    if-nez v1, :cond_2f

    return-object v0

    .line 374
    :cond_2f
    invoke-virtual {p2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5e

    .line 375
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;-><init>(Ljava/lang/String;I)V

    return-object p2

    .line 377
    :cond_5e
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr p1, v0

    invoke-direct {p2, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;-><init>(Ljava/lang/String;I)V

    return-object p2

    .line 379
    :cond_88
    const/16 v1, 0x20

    if-ne p2, v1, :cond_ca

    .line 380
    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, v3, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 381
    const-string v1, "- "

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a2

    const-string v1, "* "

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_ca

    .line 382
    :cond_a2
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v3, p1

    invoke-direct {p2, p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;-><init>(Ljava/lang/String;I)V

    return-object p2

    .line 385
    :cond_ca
    return-object v0

    .line 368
    :cond_cb
    :goto_cb
    return-object v0
.end method

.method static composerExpanded(ZIZ)Z
    .registers 3

    .line 519
    if-nez p0, :cond_9

    if-gtz p1, :cond_9

    if-eqz p2, :cond_7

    goto :goto_9

    :cond_7
    const/4 p0, 0x0

    goto :goto_a

    :cond_9
    :goto_9
    const/4 p0, 0x1

    :goto_a
    return p0
.end method

.method static detect(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/util/regex/Pattern;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/regex/Pattern;",
            "Ljava/util/regex/Pattern;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;",
            ">;"
        }
    .end annotation

    .line 427
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 428
    if-eqz p0, :cond_1ac

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    goto/16 :goto_1ac

    .line 429
    :cond_13
    const/4 v1, 0x0

    if-eqz p1, :cond_52

    .line 430
    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 431
    :cond_1a
    :goto_1a
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_52

    .line 432
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v2

    .line 433
    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1a

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_33

    goto :goto_1a

    .line 434
    :cond_33
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->start()I

    move-result v3

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->end()I

    move-result v4

    invoke-static {v0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->free(Ljava/util/List;II)Z

    move-result v3

    if-eqz v3, :cond_51

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->start()I

    move-result v4

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->end()I

    move-result v5

    invoke-direct {v3, v1, v4, v5, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 435
    :cond_51
    goto :goto_1a

    .line 437
    :cond_52
    const/4 p1, 0x1

    if-eqz p2, :cond_a9

    .line 438
    invoke-virtual {p2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    .line 439
    :goto_59
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_a9

    .line 440
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->start()I

    move-result v2

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->end()I

    move-result v3

    invoke-static {v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->free(Ljava/util/List;II)Z

    move-result v2

    if-nez v2, :cond_94

    .line 441
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, p1

    :goto_72
    if-ltz v2, :cond_94

    .line 442
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

    .line 443
    iget v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->kind:I

    if-nez v4, :cond_91

    iget v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->start:I

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->start()I

    move-result v5

    if-gt v4, v5, :cond_91

    iget v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->end:I

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->end()I

    move-result v4

    if-lt v3, v4, :cond_91

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 441
    :cond_91
    add-int/lit8 v2, v2, -0x1

    goto :goto_72

    .line 446
    :cond_94
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->start()I

    move-result v3

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->end()I

    move-result v4

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, p1, v3, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_59

    .line 449
    :cond_a9
    sget-object p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->PHONE:Ljava/util/regex/Pattern;

    invoke-virtual {p2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    .line 450
    :goto_af
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_e8

    .line 451
    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->digits(Ljava/lang/String;)I

    move-result v2

    .line 452
    const/4 v3, 0x7

    if-lt v2, v3, :cond_e7

    const/16 v3, 0xf

    if-gt v2, v3, :cond_e7

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->start(I)I

    move-result v2

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->end(I)I

    move-result v3

    invoke-static {v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->free(Ljava/util/List;II)Z

    move-result v2

    if-eqz v2, :cond_e7

    .line 453
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->start(I)I

    move-result v3

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->end(I)I

    move-result v4

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    invoke-direct {v2, v6, v3, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 455
    :cond_e7
    goto :goto_af

    .line 456
    :cond_e8
    sget-object p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->DIGIT_CODE:Ljava/util/regex/Pattern;

    invoke-virtual {p2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    .line 457
    :cond_ee
    :goto_ee
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const/4 v3, 0x3

    if-eqz v2, :cond_118

    .line 458
    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->start(I)I

    move-result v2

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->end(I)I

    move-result v4

    invoke-static {v0, v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->free(Ljava/util/List;II)Z

    move-result v2

    if-eqz v2, :cond_ee

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->start(I)I

    move-result v4

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->end(I)I

    move-result v5

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ee

    .line 460
    :cond_118
    sget-object p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->GROUPED_CODE:Ljava/util/regex/Pattern;

    invoke-virtual {p2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    .line 461
    :cond_11e
    :goto_11e
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_152

    .line 462
    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->digits(Ljava/lang/String;)I

    move-result v2

    const/4 v4, 0x4

    if-lt v2, v4, :cond_11e

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->start(I)I

    move-result v2

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->end(I)I

    move-result v4

    invoke-static {v0, v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->free(Ljava/util/List;II)Z

    move-result v2

    if-eqz v2, :cond_11e

    .line 463
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->start(I)I

    move-result v4

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->end(I)I

    move-result v5

    invoke-virtual {p2, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11e

    .line 466
    :cond_152
    sget-object p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->KEYWORD_CODE:Ljava/util/regex/Pattern;

    invoke-virtual {p2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 467
    :goto_158
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p2

    if-eqz p2, :cond_1a3

    .line 468
    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p2

    .line 469
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    .line 470
    :goto_166
    if-lez v2, :cond_179

    add-int/lit8 v4, v2, -0x1

    invoke-virtual {p2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const-string v5, ",.;)"

    invoke-virtual {v5, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ltz v4, :cond_179

    add-int/lit8 v2, v2, -0x1

    goto :goto_166

    .line 471
    :cond_179
    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 472
    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->start(I)I

    move-result v2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v2, v4

    .line 473
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1a2

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->start(I)I

    move-result v4

    invoke-static {v0, v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->free(Ljava/util/List;II)Z

    move-result v4

    if-eqz v4, :cond_1a2

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->start(I)I

    move-result v5

    invoke-direct {v4, v3, v5, v2, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 474
    :cond_1a2
    goto :goto_158

    .line 475
    :cond_1a3
    new-instance p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 476
    return-object v0

    .line 428
    :cond_1ac
    :goto_1ac
    return-object v0
.end method

.method private static digits(Ljava/lang/String;)I
    .registers 4

    .line 416
    nop

    .line 417
    const/4 v0, 0x0

    move v1, v0

    :goto_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_18

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    move-result v2

    if-eqz v2, :cond_15

    add-int/lit8 v1, v1, 0x1

    :cond_15
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 418
    :cond_18
    return v1
.end method

.method static find(Ljava/util/List;J)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;J)",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;"
        }
    .end annotation

    .line 274
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-wide v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    cmp-long v1, v1, p1

    if-nez v1, :cond_4

    return-object v0

    .line 275
    :cond_17
    const/4 p0, 0x0

    return-object p0
.end method

.method static fitItems(II)I
    .registers 2

    .line 302
    if-le p0, p1, :cond_4

    add-int/lit8 p0, p1, -0x1

    :cond_4
    return p0
.end method

.method private static free(Ljava/util/List;II)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;",
            ">;II)Z"
        }
    .end annotation

    .line 411
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;

    iget v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->end:I

    if-ge p1, v1, :cond_4

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->start:I

    if-le p2, v0, :cond_4

    const/4 p0, 0x0

    return p0

    .line 412
    :cond_1a
    const/4 p0, 0x1

    return p0
.end method

.method static hidePage(ZI)Z
    .registers 2

    .line 318
    if-eqz p0, :cond_6

    const/4 p0, 0x1

    if-ne p1, p0, :cond_6

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method static hsvToRgb(FFF)I
    .registers 7

    .line 503
    mul-float/2addr p1, p2

    const/high16 v0, 0x42700000    # 60.0f

    div-float v1, p0, v0

    const/high16 v2, 0x40000000    # 2.0f

    rem-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    sub-float/2addr v2, v1

    mul-float/2addr v2, p1

    sub-float/2addr p2, p1

    .line 505
    cmpg-float v0, p0, v0

    const/4 v1, 0x0

    if-gez v0, :cond_1b

    move v3, v2

    move v2, v1

    move v1, v3

    goto :goto_46

    .line 506
    :cond_1b
    const/high16 v0, 0x42f00000    # 120.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_26

    move v3, v1

    move v1, p1

    move p1, v2

    move v2, v3

    goto :goto_46

    .line 507
    :cond_26
    const/high16 v0, 0x43340000    # 180.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_30

    move v3, v1

    move v1, p1

    move p1, v3

    goto :goto_46

    .line 508
    :cond_30
    const/high16 v0, 0x43700000    # 240.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_3b

    move v3, v2

    move v2, p1

    move p1, v1

    move v1, v3

    goto :goto_46

    .line 509
    :cond_3b
    const/high16 v0, 0x43960000    # 300.0f

    cmpg-float p0, p0, v0

    if-gez p0, :cond_45

    move v3, v2

    move v2, p1

    move p1, v3

    goto :goto_46

    .line 510
    :cond_45
    nop

    .line 511
    :goto_46
    add-float/2addr p1, p2

    const/high16 p0, 0x437f0000    # 255.0f

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    shl-int/lit8 p1, p1, 0x10

    const/high16 v0, -0x1000000

    or-int/2addr p1, v0

    add-float/2addr v1, p2

    mul-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p1, v0

    add-float/2addr v2, p2

    mul-float/2addr v2, p0

    .line 512
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    or-int/2addr p0, p1

    .line 511
    return p0
.end method

.method static insert(Ljava/util/List;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/util/List;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;"
        }
    .end annotation

    .line 194
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0xc8

    if-lt v2, v3, :cond_e

    const/4 v0, 0x0

    return-object v0

    .line 195
    :cond_e
    iget-wide v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    move-wide v7, v2

    .line 196
    :goto_17
    invoke-static {v0, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->find(Ljava/util/List;J)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    move-result-object v2

    if-eqz v2, :cond_2c

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v2, v7, v2

    if-nez v2, :cond_28

    move-wide v7, v4

    goto :goto_17

    :cond_28
    const-wide/16 v2, 0x1

    add-long/2addr v7, v2

    goto :goto_17

    .line 197
    :cond_2c
    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-object v9, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    iget-boolean v10, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    iget v11, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    iget-boolean v12, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    iget-wide v13, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->createdAt:J

    iget-wide v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->updatedAt:J

    move-wide v15, v1

    invoke-direct/range {v6 .. v16}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;-><init>(JLjava/lang/String;ZIZJJ)V

    invoke-static {v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->save(Ljava/util/List;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method static itemLine(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 3

    .line 177
    if-eqz p1, :cond_5

    const-string p1, "[x] "

    goto :goto_7

    :cond_5
    const-string p1, "[ ] "

    :goto_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static itemPrefixLength(Ljava/lang/String;)I
    .registers 7

    .line 341
    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "[x] "

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result p0

    if-nez p0, :cond_42

    const-string p0, "[ ] "

    invoke-virtual {v0, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_16

    goto :goto_42

    .line 342
    :cond_16
    const/4 v4, 0x0

    const/4 v5, 0x3

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "[x]"

    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result p0

    const/4 v1, 0x3

    if-nez p0, :cond_41

    const-string p0, "[ ]"

    invoke-virtual {v0, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2c

    goto :goto_41

    .line 343
    :cond_2c
    const-string p0, "[] "

    invoke-virtual {v0, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_35

    return v1

    .line 344
    :cond_35
    const-string p0, "[]"

    invoke-virtual {v0, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3f

    const/4 p0, 0x2

    return p0

    .line 345
    :cond_3f
    const/4 p0, 0x0

    return p0

    .line 342
    :cond_41
    :goto_41
    return v1

    .line 341
    :cond_42
    :goto_42
    const/4 p0, 0x4

    return p0
.end method

.method static synthetic lambda$detect$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;)I
    .registers 2

    .line 475
    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->start:I

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->start:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$sorted$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)I
    .registers 4

    .line 186
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    iget-boolean v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    if-eq v0, v1, :cond_e

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    if-eqz p0, :cond_c

    const/4 p0, -0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x1

    :goto_d
    return p0

    .line 187
    :cond_e
    iget-wide v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->updatedAt:J

    iget-wide p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->updatedAt:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static lockedBars(J)[F
    .registers 7

    .line 307
    const-wide/16 v0, 0x3

    rem-long/2addr p0, v0

    long-to-int p0, p0

    .line 308
    if-gez p0, :cond_8

    add-int/lit8 p0, p0, 0x3

    .line 309
    :cond_8
    const/4 p1, 0x3

    new-array v0, p1, [F

    fill-array-data v0, :array_24

    .line 310
    if-nez p0, :cond_12

    const/4 v1, 0x2

    goto :goto_13

    :cond_12
    const/4 v1, 0x1

    .line 311
    :goto_13
    new-array v2, v1, [F

    .line 312
    const/4 v3, 0x0

    :goto_16
    if-ge v3, v1, :cond_22

    add-int v4, v3, p0

    rem-int/2addr v4, p1

    aget v4, v0, v4

    aput v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 313
    :cond_22
    return-object v2

    nop

    :array_24
    .array-data 4
        0x3f51eb85    # 0.82f
        0x3f147ae1    # 0.58f
        0x3ecccccd    # 0.4f
    .end array-data
.end method

.method private static mergeTicks(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/lang/String;
    .registers 12

    .line 214
    iget-object v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object p0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    return-object p0

    .line 215
    :cond_11
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11d

    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    iget-object v1, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    goto/16 :goto_11d

    .line 216
    :cond_27
    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->lines()Ljava/util/List;

    move-result-object v0

    .line 217
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 218
    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->items()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_38
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    .line 219
    iget-object v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->text:Ljava/lang/String;

    iget v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->line:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_5c

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->text:Ljava/lang/String;

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    :cond_5c
    goto :goto_38

    .line 222
    :cond_5d
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->ticks(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/util/Map;

    move-result-object p0

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->ticks(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/util/Map;

    move-result-object p2

    .line 223
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->ticks(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_71
    :goto_71
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_116

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 224
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 227
    const/4 v5, 0x0

    if-nez v3, :cond_9f

    .line 228
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_71

    return-object v5

    .line 231
    :cond_9f
    invoke-interface {v3, v4}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a6

    goto :goto_71

    .line 232
    :cond_a6
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 233
    if-eqz v2, :cond_115

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ltz v6, :cond_115

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v6, 0x1

    if-ne v3, v6, :cond_115

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    if-eq v3, v6, :cond_c6

    goto :goto_115

    .line 234
    :cond_c6
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 235
    const/16 v5, 0x5b

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 236
    const/16 v7, 0x5d

    invoke-virtual {v3, v7, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v7

    .line 237
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v8, 0x0

    invoke-virtual {v3, v8, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_f4

    const-string v4, "[x]"

    goto :goto_f6

    :cond_f4
    const-string v4, "[ ]"

    :goto_f6
    add-int/2addr v7, v6

    invoke-virtual {v3, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 238
    goto/16 :goto_71

    .line 233
    :cond_115
    :goto_115
    return-object v5

    .line 239
    :cond_116
    const-string p0, "\n"

    invoke-static {p0, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 215
    :cond_11d
    :goto_11d
    iget-object p0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    return-object p0
.end method

.method static notesFraction(F)F
    .registers 2

    .line 526
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static parseItem(ILjava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;
    .registers 8

    .line 163
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->stripStart(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 164
    const/4 v4, 0x0

    const/4 v5, 0x3

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "[x]"

    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result p1

    const/4 v1, 0x3

    if-eqz p1, :cond_20

    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p1, p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;-><init>(ILjava/lang/String;Z)V

    return-object p1

    .line 165
    :cond_20
    const-string p1, "[ ]"

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_37

    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p0, v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;-><init>(ILjava/lang/String;Z)V

    return-object p1

    .line 166
    :cond_37
    const-string p1, "[]"

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4e

    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p0, v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;-><init>(ILjava/lang/String;Z)V

    return-object p1

    .line 167
    :cond_4e
    const/4 p0, 0x0

    return-object p0
.end method

.method static readable(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Z)Z
    .registers 2

    .line 323
    if-eqz p1, :cond_9

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    if-eqz p0, :cond_7

    goto :goto_9

    :cond_7
    const/4 p0, 0x0

    goto :goto_a

    :cond_9
    :goto_9
    const/4 p0, 0x1

    :goto_a
    return p0
.end method

.method static remove(Ljava/util/List;J)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;J)",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;"
        }
    .end annotation

    .line 268
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 269
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9
    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-wide v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    cmp-long v2, v2, p1

    if-eqz v2, :cond_9

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 270
    :cond_1f
    return-object v0
.end method

.method static rgbToHsv(I)[F
    .registers 8

    .line 491
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    div-float/2addr v2, v1

    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    div-float/2addr p0, v1

    .line 492
    invoke-static {v2, p0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v2, p0}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    sub-float v3, v1, v3

    .line 494
    const/4 v4, 0x0

    cmpl-float v5, v3, v4

    if-nez v5, :cond_2b

    move v2, v4

    goto :goto_4b

    .line 495
    :cond_2b
    cmpl-float v5, v1, v0

    const/high16 v6, 0x42700000    # 60.0f

    if-nez v5, :cond_38

    sub-float/2addr v2, p0

    div-float/2addr v2, v3

    const/high16 p0, 0x40c00000    # 6.0f

    rem-float/2addr v2, p0

    mul-float/2addr v2, v6

    goto :goto_4b

    .line 496
    :cond_38
    cmpl-float v5, v1, v2

    if-nez v5, :cond_44

    sub-float/2addr p0, v0

    div-float/2addr p0, v3

    const/high16 v0, 0x40000000    # 2.0f

    add-float/2addr p0, v0

    mul-float v2, p0, v6

    goto :goto_4b

    .line 497
    :cond_44
    sub-float/2addr v0, v2

    div-float/2addr v0, v3

    const/high16 p0, 0x40800000    # 4.0f

    add-float/2addr v0, p0

    mul-float v2, v0, v6

    .line 498
    :goto_4b
    cmpg-float p0, v2, v4

    if-gez p0, :cond_52

    const/high16 p0, 0x43b40000    # 360.0f

    add-float/2addr v2, p0

    .line 499
    :cond_52
    cmpl-float p0, v1, v4

    if-nez p0, :cond_57

    goto :goto_59

    :cond_57
    div-float v4, v3, v1

    :goto_59
    const/4 p0, 0x3

    new-array p0, p0, [F

    const/4 v0, 0x0

    aput v2, p0, v0

    const/4 v0, 0x1

    aput v4, p0, v0

    const/4 v0, 0x2

    aput v1, p0, v0

    return-object p0
.end method

.method static ringerAlpha(F)F
    .registers 2

    .line 531
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->notesFraction(F)F

    move-result p0

    sub-float/2addr v0, p0

    return v0
.end method

.method static ringerHidden(F)Z
    .registers 2

    .line 535
    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method static save(Ljava/util/List;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;"
        }
    .end annotation

    .line 257
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xfa0

    const/4 v2, 0x0

    if-le v0, v1, :cond_c

    return-object v2

    .line 258
    :cond_c
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->stripEnd(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 259
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 260
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1b
    :goto_1b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_33

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-wide v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    iget-wide v6, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    cmp-long v4, v4, v6

    if-eqz v4, :cond_1b

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    .line 261
    :cond_33
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_42

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->sorted(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 262
    :cond_42
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/16 v3, 0xc8

    if-lt p0, v3, :cond_4b

    return-object v2

    .line 263
    :cond_4b
    iget-wide v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->updatedAt:J

    invoke-virtual {p1, v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->withText(Ljava/lang/String;J)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 264
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->sorted(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static saveEdit(Ljava/util/List;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/util/List;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;"
        }
    .end annotation

    .line 244
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-wide v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    invoke-static {v0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->find(Ljava/util/List;J)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    move-result-object v3

    .line 245
    const/4 v4, 0x0

    if-eqz v3, :cond_54

    if-eqz v1, :cond_54

    iget-wide v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    iget-wide v7, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    cmp-long v5, v5, v7

    if-nez v5, :cond_54

    iget-wide v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->createdAt:J

    iget-wide v7, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->createdAt:J

    cmp-long v5, v5, v7

    if-eqz v5, :cond_22

    goto :goto_54

    .line 247
    :cond_22
    invoke-static {v1, v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->mergeTicks(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/lang/String;

    move-result-object v9

    .line 248
    if-nez v9, :cond_29

    return-object v4

    .line 249
    :cond_29
    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-wide v7, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    .line 250
    iget-boolean v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    iget-boolean v5, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    if-ne v4, v5, :cond_36

    iget-boolean v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    goto :goto_38

    :cond_36
    iget-boolean v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    :goto_38
    move v10, v4

    .line 251
    iget v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    if-ne v4, v1, :cond_42

    iget v1, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    goto :goto_44

    :cond_42
    iget v1, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    :goto_44
    move v11, v1

    iget-boolean v12, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    iget-wide v13, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->createdAt:J

    iget-wide v1, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->updatedAt:J

    move-wide v15, v1

    invoke-direct/range {v6 .. v16}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;-><init>(JLjava/lang/String;ZIZJJ)V

    .line 249
    invoke-static {v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->save(Ljava/util/List;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 246
    :cond_54
    :goto_54
    return-object v4
.end method

.method static settleOnNotes(FFF)Z
    .registers 5

    .line 540
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float p2, v0, p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lez p2, :cond_12

    const/4 p0, 0x0

    cmpl-float p0, p1, p0

    if-lez p0, :cond_10

    goto :goto_11

    :cond_10
    move v0, v1

    :goto_11
    return v0

    .line 541
    :cond_12
    const/high16 p1, 0x3f000000    # 0.5f

    cmpl-float p0, p0, p1

    if-ltz p0, :cond_19

    goto :goto_1a

    :cond_19
    move v0, v1

    :goto_1a
    return v0
.end method

.method static shownItems(Ljava/util/List;I)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;",
            ">;I)",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;",
            ">;"
        }
    .end annotation

    .line 288
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 289
    const/4 v1, 0x2

    if-ne p1, v1, :cond_20

    .line 290
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_57

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    iget-boolean v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->done:Z

    if-nez v1, :cond_c

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 291
    :cond_20
    const/4 v1, 0x1

    if-ne p1, v1, :cond_27

    .line 292
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_57

    .line 294
    :cond_27
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2b
    :goto_2b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    iget-boolean v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->done:Z

    if-nez v2, :cond_2b

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2b

    .line 295
    :cond_3f
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_43
    :goto_43
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_57

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    iget-boolean v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->done:Z

    if-eqz v1, :cond_43

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_43

    .line 297
    :cond_57
    :goto_57
    return-object v0
.end method

.method static sorted(Ljava/util/List;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;"
        }
    .end annotation

    .line 184
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 185
    new-instance p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 189
    return-object v0
.end method

.method static startsPaging(ZIFFFZ)Z
    .registers 7

    .line 546
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float p4, v0, p4

    const/4 v0, 0x0

    if-lez p4, :cond_2b

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p4

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpg-float p3, p4, p3

    if-gtz p3, :cond_16

    goto :goto_2b

    .line 547
    :cond_16
    if-eqz p5, :cond_19

    neg-float p2, p2

    .line 548
    :cond_19
    const/4 p3, 0x1

    const/4 p4, 0x0

    if-eqz p0, :cond_23

    cmpg-float p0, p2, p4

    if-gez p0, :cond_2a

    :goto_21
    move v0, p3

    goto :goto_2a

    :cond_23
    if-nez p1, :cond_2a

    cmpl-float p0, p2, p4

    if-lez p0, :cond_2a

    goto :goto_21

    :cond_2a
    :goto_2a
    return v0

    .line 546
    :cond_2b
    :goto_2b
    return v0
.end method

.method private static stripEnd(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 279
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 280
    :goto_4
    if-lez v0, :cond_15

    add-int/lit8 v1, v0, -0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v1

    if-eqz v1, :cond_15

    add-int/lit8 v0, v0, -0x1

    goto :goto_4

    .line 281
    :cond_15
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static stripStart(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 171
    const/4 v0, 0x0

    .line 172
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_14

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v1

    if-eqz v1, :cond_14

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 173
    :cond_14
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ticks(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation

    .line 202
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 203
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->items()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    .line 204
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->text:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 205
    if-nez v2, :cond_2e

    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->text:Ljava/lang/String;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, v3

    .line 206
    :cond_2e
    iget-boolean v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->done:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 207
    goto :goto_d

    .line 208
    :cond_38
    return-object v0
.end method

.method static tints(I)[I
    .registers 9

    .line 483
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->rgbToHsv(I)[F

    move-result-object p0

    .line 484
    const/4 v0, 0x1

    aget v0, p0, v0

    const v1, 0x3f0ccccd    # 0.55f

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v1, 0x2

    aget v1, p0, v1

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 485
    const/4 v2, 0x6

    new-array v2, v2, [I

    .line 486
    const/4 v3, 0x0

    move v4, v3

    :goto_1c
    const/4 v5, 0x5

    if-ge v4, v5, :cond_33

    add-int/lit8 v5, v4, 0x1

    aget v6, p0, v3

    const/high16 v7, 0x42900000    # 72.0f

    int-to-float v4, v4

    mul-float/2addr v4, v7

    add-float/2addr v6, v4

    const/high16 v4, 0x43b40000    # 360.0f

    rem-float/2addr v6, v4

    invoke-static {v6, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->hsvToRgb(FFF)I

    move-result v4

    aput v4, v2, v5

    move v4, v5

    goto :goto_1c

    .line 487
    :cond_33
    return-object v2
.end method

.method static toggleItem(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;
    .registers 7

    .line 350
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 351
    const/16 v1, 0xa

    if-nez p1, :cond_13

    move v2, v0

    goto :goto_1b

    :cond_13
    add-int/lit8 v2, p1, -0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 352
    :goto_1b
    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 353
    if-gez v1, :cond_25

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 354
    :cond_25
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 355
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->itemPrefixLength(Ljava/lang/String;)I

    move-result v1

    .line 356
    if-lez v1, :cond_55

    .line 357
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    add-int v4, v2, v1

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sub-int/2addr p1, v1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {v3, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;-><init>(Ljava/lang/String;I)V

    return-object v3

    .line 359
    :cond_55
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "[ ] "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr p1, v0

    invoke-direct {v1, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;-><init>(Ljava/lang/String;I)V

    return-object v1
.end method
