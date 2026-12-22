.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;
.super Ljava/lang/Object;
.source "ShoalHeaderTime.java"


# instance fields
.field private final calendar:Ljava/util/Calendar;

.field date:Ljava/lang/String;

.field private final dateFormat:Ljava/text/SimpleDateFormat;

.field description:Ljava/lang/String;

.field private lastDay:I

.field private lastMinute:I

.field private lastSecond:J

.field private final minuteTail:Ljava/lang/String;

.field private final secondLabels:[Ljava/lang/String;

.field seconds:Ljava/lang/String;

.field time:Ljava/lang/String;

.field private final timeFormat:Ljava/text/SimpleDateFormat;

.field private final use24:Z


# direct methods
.method constructor <init>(ZLjava/text/SimpleDateFormat;Ljava/text/SimpleDateFormat;[Ljava/lang/String;)V
    .registers 7

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->lastSecond:J

    .line 19
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->lastDay:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->lastMinute:I

    .line 21
    const-string v0, ""

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->time:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->seconds:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->date:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->description:Ljava/lang/String;

    .line 25
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->secondLabels:[Ljava/lang/String;

    .line 26
    if-nez p2, :cond_1b

    goto :goto_20

    :cond_1b
    const/4 p4, 0x0

    invoke-static {p2, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->minutePart(Ljava/text/SimpleDateFormat;Z)Ljava/lang/String;

    move-result-object v0

    :goto_20
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->minuteTail:Ljava/lang/String;

    .line 27
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->use24:Z

    .line 28
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->timeFormat:Ljava/text/SimpleDateFormat;

    .line 29
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->dateFormat:Ljava/text/SimpleDateFormat;

    .line 31
    if-eqz p2, :cond_2b

    goto :goto_2c

    :cond_2b
    move-object p2, p3

    .line 32
    :goto_2c
    if-eqz p2, :cond_33

    invoke-virtual {p2}, Ljava/text/SimpleDateFormat;->getCalendar()Ljava/util/Calendar;

    move-result-object p1

    goto :goto_37

    :cond_33
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    :goto_37
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->calendar:Ljava/util/Calendar;

    .line 33
    return-void
.end method

.method private fallback(II)Ljava/lang/String;
    .registers 4

    .line 110
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->use24:Z

    if-eqz v0, :cond_9

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->two(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_13

    :cond_9
    add-int/lit8 p1, p1, 0xb

    rem-int/lit8 p1, p1, 0xc

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    :goto_13
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->two(I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static minutePart(Ljava/text/SimpleDateFormat;Z)Ljava/lang/String;
    .registers 6

    .line 36
    new-instance v0, Ljava/text/FieldPosition;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Ljava/text/FieldPosition;-><init>(I)V

    .line 37
    new-instance v1, Ljava/util/Date;

    const-wide/16 v2, 0x0

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0, v1, v2, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    move-result-object p0

    .line 38
    if-eqz p1, :cond_22

    const/4 p1, 0x0

    invoke-virtual {v0}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Ljava/lang/StringBuffer;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_2a

    :cond_22
    invoke-virtual {v0}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->substring(I)Ljava/lang/String;

    move-result-object p0

    :goto_2a
    return-object p0
.end method

.method static secondLabels(Ljava/text/SimpleDateFormat;Ljava/lang/String;Ljava/lang/String;Ljava/util/Locale;)[Ljava/lang/String;
    .registers 12

    .line 43
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p1, p3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 44
    const-string p1, "UTC"

    invoke-static {p1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p1

    .line 45
    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 46
    if-nez p0, :cond_12

    const/4 p0, 0x0

    goto :goto_1c

    :cond_12
    new-instance v1, Ljava/text/SimpleDateFormat;

    invoke-virtual {p0}, Ljava/text/SimpleDateFormat;->toPattern()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, p3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    move-object p0, v1

    .line 47
    :goto_1c
    if-eqz p0, :cond_21

    invoke-virtual {p0, p1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 48
    :cond_21
    if-eqz p0, :cond_32

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->minutePart(Ljava/text/SimpleDateFormat;Z)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->minutePart(Ljava/text/SimpleDateFormat;Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_37

    .line 51
    :cond_32
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p2, p3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 53
    :cond_37
    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 54
    new-instance p0, Ljava/text/FieldPosition;

    const/4 p1, 0x6

    invoke-direct {p0, p1}, Ljava/text/FieldPosition;-><init>(I)V

    .line 55
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    .line 56
    new-instance p2, Ljava/util/Date;

    const-wide/16 v1, 0x0

    invoke-direct {p2, v1, v2}, Ljava/util/Date;-><init>(J)V

    .line 57
    const/16 p3, 0x3c

    new-array v1, p3, [Ljava/lang/String;

    .line 58
    const/4 v2, 0x0

    move v3, v2

    :goto_52
    if-ge v3, p3, :cond_7e

    .line 59
    int-to-long v4, v3

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    invoke-virtual {p2, v4, v5}, Ljava/util/Date;->setTime(J)V

    .line 60
    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 61
    invoke-virtual {v0, p2, p1, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;

    .line 62
    invoke-virtual {p0}, Ljava/text/FieldPosition;->getEndIndex()I

    move-result v4

    .line 63
    if-eqz v4, :cond_76

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    if-ge v4, v5, :cond_76

    .line 66
    invoke-virtual {p1, v4}, Ljava/lang/StringBuffer;->substring(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    .line 58
    add-int/lit8 v3, v3, 0x1

    goto :goto_52

    .line 64
    :cond_76
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Expected minutes followed by seconds"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 68
    :cond_7e
    return-object v1
.end method

.method private static two(I)Ljava/lang/String;
    .registers 3

    .line 114
    const/16 v0, 0xa

    if-ge p0, v0, :cond_18

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1c

    :cond_18
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    :goto_1c
    return-object p0
.end method


# virtual methods
.method secondsAt(I)Ljava/lang/String;
    .registers 3

    .line 72
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->secondLabels:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method update(J)V
    .registers 11

    .line 76
    const-string v0, ""

    const-wide/16 v1, 0x3e8

    invoke-static {p1, p2, v1, v2}, Ljava/lang/Math;->floorDiv(JJ)J

    move-result-wide v1

    .line 77
    iget-wide v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->lastSecond:J

    cmp-long v3, v1, v3

    if-nez v3, :cond_f

    return-void

    .line 78
    :cond_f
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->calendar:Ljava/util/Calendar;

    invoke-virtual {v3, p1, p2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 79
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->calendar:Ljava/util/Calendar;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    mul-int/lit16 v3, v3, 0x3e8

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->calendar:Ljava/util/Calendar;

    const/4 v5, 0x6

    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    add-int/2addr v3, v4

    .line 80
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->calendar:Ljava/util/Calendar;

    const/16 v5, 0xb

    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    .line 81
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->calendar:Ljava/util/Calendar;

    const/16 v6, 0xc

    invoke-virtual {v5, v6}, Ljava/util/Calendar;->get(I)I

    move-result v5

    .line 82
    mul-int/lit8 v6, v4, 0x3c

    add-int/2addr v6, v5

    .line 83
    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->lastDay:I

    if-ne v3, v7, :cond_40

    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->lastMinute:I

    if-eq v6, v7, :cond_bd

    .line 84
    :cond_40
    new-instance v7, Ljava/util/Date;

    invoke-direct {v7, p1, p2}, Ljava/util/Date;-><init>(J)V

    .line 85
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->lastDay:I

    if-eq v3, p1, :cond_5b

    .line 87
    :try_start_49
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->dateFormat:Ljava/text/SimpleDateFormat;

    if-nez p1, :cond_4f

    move-object p1, v0

    goto :goto_55

    :cond_4f
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->dateFormat:Ljava/text/SimpleDateFormat;

    invoke-virtual {p1, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    :goto_55
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->date:Ljava/lang/String;
    :try_end_57
    .catchall {:try_start_49 .. :try_end_57} :catchall_58

    .line 90
    goto :goto_5b

    .line 88
    :catchall_58
    move-exception p1

    .line 89
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->date:Ljava/lang/String;

    .line 93
    :cond_5b
    :goto_5b
    :try_start_5b
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->timeFormat:Ljava/text/SimpleDateFormat;

    if-nez p1, :cond_64

    invoke-direct {p0, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->fallback(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_6a

    :cond_64
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->timeFormat:Ljava/text/SimpleDateFormat;

    invoke-virtual {p1, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    :goto_6a
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->time:Ljava/lang/String;
    :try_end_6c
    .catchall {:try_start_5b .. :try_end_6c} :catchall_6d

    .line 96
    goto :goto_74

    .line 94
    :catchall_6d
    move-exception p1

    .line 95
    invoke-direct {p0, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->fallback(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->time:Ljava/lang/String;

    .line 97
    :goto_74
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->time:Ljava/lang/String;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->date:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->description:Ljava/lang/String;

    .line 99
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->minuteTail:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_b9

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->time:Ljava/lang/String;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->minuteTail:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b9

    .line 100
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->time:Ljava/lang/String;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->time:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->minuteTail:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p2, v0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->time:Ljava/lang/String;

    .line 102
    :cond_b9
    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->lastDay:I

    .line 103
    iput v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->lastMinute:I

    .line 105
    :cond_bd
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->calendar:Ljava/util/Calendar;

    const/16 p2, 0xd

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->secondsAt(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->seconds:Ljava/lang/String;

    .line 106
    iput-wide v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderTime;->lastSecond:J

    .line 107
    return-void
.end method
