.class public final Lcom/android/providers/settings/K4ReadGate;
.super Ljava/lang/Object;
.source "K4ReadGate.java"


# static fields
.field static final EXACT:[Ljava/lang/String;

.field private static final EXACT_SET:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final FIRST_APPLICATION_UID:I = 0x2710

.field public static final HISTORY_KEY:Ljava/lang/String; = "settings_change_history"

.field private static final MAX_NOTES:I = 0x40

.field static final PER_USER_RANGE:I = 0x186a0

.field static final PREFIXES:[Ljava/lang/String;

.field static final PREF_EXACT:[Ljava/lang/String;

.field static final PREF_PREFIXES:[Ljava/lang/String;

.field private static final sNoted:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sUntrusted:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 21
    const-string v0, "ichthys_"

    const-string v1, "qs_notes_"

    const-string v2, "k4_"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/providers/settings/K4ReadGate;->PREFIXES:[Ljava/lang/String;

    .line 27
    const-string v9, "qs_show_brightness_slider"

    const-string v10, "qs_brightness_slider_position"

    const-string v1, "qqs_tiles_rows"

    const-string v2, "qs_tile_haptic"

    const-string v3, "qs_brightness_slider_haptic"

    const-string v4, "qs_brightness_slider_shape"

    const-string v5, "qs_footer_show_edit"

    const-string v6, "auto_brightness_min_floor"

    const-string v7, "auto_brightness_min_floor_enabled"

    const-string v8, "qs_show_auto_brightness"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/providers/settings/K4ReadGate;->EXACT:[Ljava/lang/String;

    .line 33
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/android/providers/settings/K4ReadGate;->EXACT_SET:Ljava/util/Set;

    .line 35
    sget-object v0, Lcom/android/providers/settings/K4ReadGate;->EXACT:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_31
    if-ge v2, v1, :cond_3d

    aget-object v3, v0, v2

    .line 36
    sget-object v4, Lcom/android/providers/settings/K4ReadGate;->EXACT_SET:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 35
    add-int/lit8 v2, v2, 0x1

    goto :goto_31

    .line 83
    :cond_3d
    const-string v0, "abyss_"

    const-string v1, "shoal_"

    const-string v2, "sec_ext_"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/providers/settings/K4ReadGate;->PREF_PREFIXES:[Ljava/lang/String;

    .line 84
    const-string v0, "top_level_extended"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/providers/settings/K4ReadGate;->PREF_EXACT:[Ljava/lang/String;

    .line 171
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/android/providers/settings/K4ReadGate;->sUntrusted:Ljava/lang/ThreadLocal;

    .line 203
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/android/providers/settings/K4ReadGate;->sNoted:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static begin(Z)V
    .registers 2

    .line 174
    if-eqz p0, :cond_a

    .line 175
    sget-object p0, Lcom/android/providers/settings/K4ReadGate;->sUntrusted:Ljava/lang/ThreadLocal;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    goto :goto_f

    .line 177
    :cond_a
    sget-object p0, Lcom/android/providers/settings/K4ReadGate;->sUntrusted:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    .line 179
    :goto_f
    return-void
.end method

.method public static cursorValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 162
    sget-object v0, Lcom/android/providers/settings/K4ReadGate;->sUntrusted:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-static {p0}, Lcom/android/providers/settings/K4ReadGate;->isHistoryKey(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_f

    goto :goto_14

    .line 165
    :cond_f
    invoke-static {p1}, Lcom/android/providers/settings/K4ReadGate;->scrubHistory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 163
    :cond_14
    :goto_14
    return-object p1
.end method

.method public static end()V
    .registers 1

    .line 182
    sget-object v0, Lcom/android/providers/settings/K4ReadGate;->sUntrusted:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 183
    return-void
.end method

.method public static filterNames(Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 187
    if-eqz p0, :cond_2e

    sget-object v0, Lcom/android/providers/settings/K4ReadGate;->sUntrusted:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_b

    goto :goto_2e

    .line 190
    :cond_b
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 191
    const/4 v1, 0x0

    :goto_15
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2d

    .line 192
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 193
    invoke-static {v2}, Lcom/android/providers/settings/K4ReadGate;->isGated(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2a

    .line 194
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 191
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    .line 197
    :cond_2d
    return-object v0

    .line 188
    :cond_2e
    :goto_2e
    return-object p0
.end method

.method public static hides(Ljava/lang/String;Z)Z
    .registers 2

    .line 72
    if-eqz p1, :cond_a

    invoke-static {p0}, Lcom/android/providers/settings/K4ReadGate;->isGated(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method public static isGated(Ljava/lang/String;)Z
    .registers 5

    .line 46
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 47
    return v0

    .line 49
    :cond_4
    sget-object v1, Lcom/android/providers/settings/K4ReadGate;->PREFIXES:[Ljava/lang/String;

    array-length v2, v1

    :goto_7
    if-ge v0, v2, :cond_16

    aget-object v3, v1, v0

    .line 50
    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_13

    .line 51
    const/4 p0, 0x1

    return p0

    .line 49
    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 54
    :cond_16
    sget-object v0, Lcom/android/providers/settings/K4ReadGate;->EXACT_SET:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isHistoryKey(Ljava/lang/String;)Z
    .registers 2

    .line 87
    const-string v0, "settings_change_history"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isPrivilegedUid(I)Z
    .registers 2

    .line 62
    if-ltz p0, :cond_c

    const v0, 0x186a0

    rem-int/2addr p0, v0

    const/16 v0, 0x2710

    if-ge p0, v0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private static isRomEntry(Ljava/lang/String;II)Z
    .registers 4

    .line 149
    const/16 v0, 0x7c

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    .line 150
    if-ltz p1, :cond_22

    if-lt p1, p2, :cond_b

    goto :goto_22

    .line 153
    :cond_b
    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    .line 154
    if-ltz v0, :cond_18

    if-lt v0, p2, :cond_16

    goto :goto_18

    :cond_16
    move p2, v0

    goto :goto_19

    .line 155
    :cond_18
    :goto_18
    nop

    .line 157
    :goto_19
    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/providers/settings/K4ReadGate;->isRomPreferenceKey(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 151
    :cond_22
    :goto_22
    const/4 p0, 0x0

    return p0
.end method

.method public static isRomPreferenceKey(Ljava/lang/String;)Z
    .registers 7

    .line 92
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 93
    return v0

    .line 95
    :cond_4
    invoke-static {p0}, Lcom/android/providers/settings/K4ReadGate;->isGated(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_c

    .line 96
    return v2

    .line 98
    :cond_c
    sget-object v1, Lcom/android/providers/settings/K4ReadGate;->PREF_PREFIXES:[Ljava/lang/String;

    array-length v3, v1

    move v4, v0

    :goto_10
    if-ge v4, v3, :cond_1e

    aget-object v5, v1, v4

    .line 99
    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1b

    .line 100
    return v2

    .line 98
    :cond_1b
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    .line 103
    :cond_1e
    sget-object v1, Lcom/android/providers/settings/K4ReadGate;->PREF_EXACT:[Ljava/lang/String;

    array-length v3, v1

    move v4, v0

    :goto_22
    if-ge v4, v3, :cond_30

    aget-object v5, v1, v4

    .line 104
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2d

    .line 105
    return v2

    .line 103
    :cond_2d
    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    .line 108
    :cond_30
    return v0
.end method

.method public static isUntrusted(IZZ)Z
    .registers 3

    .line 67
    invoke-static {p0}, Lcom/android/providers/settings/K4ReadGate;->isPrivilegedUid(I)Z

    move-result p0

    if-nez p0, :cond_c

    if-nez p1, :cond_c

    if-nez p2, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method public static note(Ljava/lang/String;I)V
    .registers 6

    .line 208
    :try_start_0
    sget-object v0, Lcom/android/providers/settings/K4ReadGate;->sNoted:Ljava/util/Set;

    monitor-enter v0
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_56

    .line 209
    :try_start_3
    sget-object v1, Lcom/android/providers/settings/K4ReadGate;->sNoted:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    const/16 v2, 0x40

    if-ge v1, v2, :cond_51

    sget-object v1, Lcom/android/providers/settings/K4ReadGate;->sNoted:Ljava/util/Set;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    goto :goto_51

    .line 212
    :cond_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_53

    .line 213
    :try_start_2e
    const-string v0, "K4ReadGate"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " from uid "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_50
    .catch Ljava/lang/RuntimeException; {:try_start_2e .. :try_end_50} :catch_56

    .line 216
    goto :goto_57

    .line 210
    :cond_51
    :goto_51
    :try_start_51
    monitor-exit v0

    return-void

    .line 212
    :catchall_53
    move-exception p0

    monitor-exit v0
    :try_end_55
    .catchall {:try_start_51 .. :try_end_55} :catchall_53

    :try_start_55
    throw p0
    :try_end_56
    .catch Ljava/lang/RuntimeException; {:try_start_55 .. :try_end_56} :catch_56

    .line 214
    :catch_56
    move-exception p0

    .line 217
    :goto_57
    return-void
.end method

.method public static scrubHistory(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 117
    if-eqz p0, :cond_52

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_52

    .line 120
    :cond_9
    nop

    .line 121
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 122
    nop

    .line 123
    nop

    .line 124
    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v1

    move v4, v3

    move v5, v4

    :goto_15
    if-gt v3, v0, :cond_4a

    .line 125
    const/16 v6, 0x3b

    if-eq v3, v0, :cond_22

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-eq v7, v6, :cond_22

    .line 126
    goto :goto_47

    .line 128
    :cond_22
    invoke-static {p0, v4, v3}, Lcom/android/providers/settings/K4ReadGate;->isRomEntry(Ljava/lang/String;II)Z

    move-result v7

    if-eqz v7, :cond_39

    .line 129
    if-nez v2, :cond_45

    .line 131
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 132
    if-lez v4, :cond_34

    add-int/lit8 v4, v4, -0x1

    goto :goto_35

    :cond_34
    move v4, v1

    :goto_35
    invoke-virtual {v2, p0, v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    goto :goto_45

    .line 135
    :cond_39
    if-eqz v2, :cond_43

    .line 136
    if-lez v5, :cond_40

    .line 137
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 139
    :cond_40
    invoke-virtual {v2, p0, v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 141
    :cond_43
    add-int/lit8 v5, v5, 0x1

    .line 143
    :cond_45
    :goto_45
    add-int/lit8 v4, v3, 0x1

    .line 124
    :goto_47
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 145
    :cond_4a
    if-nez v2, :cond_4d

    goto :goto_51

    :cond_4d
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_51
    return-object p0

    .line 118
    :cond_52
    :goto_52
    return-object p0
.end method
