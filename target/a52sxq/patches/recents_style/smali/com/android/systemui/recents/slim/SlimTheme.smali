.class final Lcom/android/systemui/recents/slim/SlimTheme;
.super Ljava/lang/Object;
.source "SlimTheme.java"


# static fields
.field static final ACCENT:I = 0x3

.field static final CARD:I = 0x0

.field static final NAMES:[Ljava/lang/String;

.field static final SUB:I = 0x2

.field private static final TAG:Ljava/lang/String; = "SlimRecents"

.field static final TITLE:I = 0x1


# instance fields
.field accent:I

.field card:I

.field night:Z

.field scrim:I

.field sub:I

.field title:I


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 16
    const-string v6, "sesl_control_activated_color"

    const-string v7, "sesl_control_activated_color"

    const-string v0, "sesl_dialog_window_background_color_material_light"

    const-string v1, "sesl_dialog_window_background_color_material_dark"

    const-string v2, "sesl_dialog_title_text_color_light"

    const-string v3, "sesl_dialog_title_text_color_dark"

    const-string v4, "sesl_dialog_sub_text_color_material_light"

    const-string v5, "sesl_dialog_sub_text_color_material_dark"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/recents/slim/SlimTheme;->NAMES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private color(Landroid/content/Context;IIII)I
    .registers 10

    .line 45
    const-string v0, "SlimRecents"

    sget-object v1, Lcom/android/systemui/recents/slim/SlimTheme;->NAMES:[Ljava/lang/String;

    mul-int/lit8 p2, p2, 0x2

    iget-boolean v2, p0, Lcom/android/systemui/recents/slim/SlimTheme;->night:Z

    add-int/2addr p2, v2

    aget-object p2, v1, p2

    .line 47
    :try_start_b
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "color"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p2, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 48
    if-eqz v1, :cond_20

    invoke-virtual {p1, v1}, Landroid/content/Context;->getColor(I)I

    move-result p1

    return p1

    .line 49
    :cond_20
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SystemUI colour missing: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_36
    .catchall {:try_start_b .. :try_end_36} :catchall_37

    .line 52
    goto :goto_4e

    .line 50
    :catchall_37
    move-exception v1

    .line 51
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "colour "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 54
    :goto_4e
    :try_start_4e
    iget-boolean p2, p0, Lcom/android/systemui/recents/slim/SlimTheme;->night:Z

    if-eqz p2, :cond_53

    move p3, p4

    :cond_53
    invoke-virtual {p1, p3}, Landroid/content/Context;->getColor(I)I

    move-result p1
    :try_end_57
    .catchall {:try_start_4e .. :try_end_57} :catchall_58

    return p1

    .line 55
    :catchall_58
    move-exception p1

    .line 56
    return p5
.end method


# virtual methods
.method load(Landroid/content/Context;)V
    .registers 10

    .line 31
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimTheme;->night:Z

    .line 33
    nop

    .line 34
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimTheme;->night:Z

    const v1, -0xdadadb

    if-eqz v0, :cond_1f

    move v7, v1

    goto :goto_23

    :cond_1f
    const v0, -0x30304

    move v7, v0

    .line 33
    :goto_23
    const/4 v4, 0x0

    const v5, 0x1060071

    const v6, 0x106009c

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/recents/slim/SlimTheme;->color(Landroid/content/Context;IIII)I

    move-result p1

    iput p1, v2, Lcom/android/systemui/recents/slim/SlimTheme;->card:I

    .line 35
    nop

    .line 36
    iget-boolean p1, v2, Lcom/android/systemui/recents/slim/SlimTheme;->night:Z

    if-eqz p1, :cond_3a

    const v1, -0x50506

    :cond_3a
    move v7, v1

    .line 35
    const/4 v4, 0x1

    const v5, 0x106006d

    const v6, 0x1060098

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/recents/slim/SlimTheme;->color(Landroid/content/Context;IIII)I

    move-result p1

    iput p1, v2, Lcom/android/systemui/recents/slim/SlimTheme;->title:I

    .line 37
    nop

    .line 38
    iget-boolean p1, v2, Lcom/android/systemui/recents/slim/SlimTheme;->night:Z

    if-eqz p1, :cond_51

    const p1, -0x666667

    goto :goto_54

    :cond_51
    const p1, -0x737374

    :goto_54
    move v7, p1

    .line 37
    const/4 v4, 0x2

    const v5, 0x1060076

    const v6, 0x10600a1

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/recents/slim/SlimTheme;->color(Landroid/content/Context;IIII)I

    move-result p1

    iput p1, v2, Lcom/android/systemui/recents/slim/SlimTheme;->sub:I

    .line 39
    const v6, 0x106008b

    const v7, -0xc78501

    const/4 v4, 0x3

    const v5, 0x1060060

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/recents/slim/SlimTheme;->color(Landroid/content/Context;IIII)I

    move-result p1

    iput p1, v2, Lcom/android/systemui/recents/slim/SlimTheme;->accent:I

    .line 40
    iget p1, v2, Lcom/android/systemui/recents/slim/SlimTheme;->card:I

    const/high16 v0, -0x1000000

    or-int/2addr p1, v0

    iput p1, v2, Lcom/android/systemui/recents/slim/SlimTheme;->card:I

    .line 41
    const/high16 p1, -0x80000000

    iput p1, v2, Lcom/android/systemui/recents/slim/SlimTheme;->scrim:I

    .line 42
    return-void
.end method
