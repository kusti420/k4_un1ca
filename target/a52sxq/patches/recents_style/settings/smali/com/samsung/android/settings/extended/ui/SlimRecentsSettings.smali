.class final Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;
.super Ljava/lang/Object;
.source "SlimRecentsSettings.java"


# static fields
.field static final ANIMATION:Ljava/lang/String; = "slim_recent_enter_exit_animation"

.field static final APPS:I = 0x4

.field static final AUTO_COLOR:I = 0xffffff

.field static final BLACKLIST:Ljava/lang/String; = "slim_recents_blacklist_values"

.field static final CHOICE:I = 0x2

.field static final COLOR:I = 0x3

.field static final EXPANDED:Ljava/lang/String; = "recent_panel_expanded_mode"

.field static final GRAVITY:Ljava/lang/String; = "recent_panel_gravity"

.field static final ICONS:Ljava/lang/String; = "slim_recents_icon_pack"

.field static final ICON_PACK:I = 0x5

.field static final ICON_PACK_ACTIONS:[Ljava/lang/String;

.field static final MAX_APPS:Ljava/lang/String; = "recents_max_apps"

.field static final MEM:Ljava/lang/String; = "slim_recents_mem_display"

.field static final MEM_BAR:Ljava/lang/String; = "slim_mem_bar_color"

.field static final MEM_CLEAR:Ljava/lang/String; = "slim_recents_mem_display_long_click_clear"

.field static final MEM_TEXT:Ljava/lang/String; = "slim_mem_text_color"

.field static final NONE:I = 0x0

.field static final RADIUS:Ljava/lang/String; = "slim_recents_corner_radius"

.field static final SCALE:Ljava/lang/String; = "recent_panel_scale_factor"

.field static final SIDEBAR:Ljava/lang/String; = "use_recent_app_sidebar"

.field static final SIDEBAR_BG:Ljava/lang/String; = "recent_app_sidebar_bg_color"

.field static final SIDEBAR_CONTENT:Ljava/lang/String; = "recent_app_sidebar_content"

.field static final SIDEBAR_NO_LABELS:Ljava/lang/String; = "recent_app_sidebar_disable_labels"

.field static final SIDEBAR_SCALE:Ljava/lang/String; = "recent_app_sidebar_scale_factor"

.field static final SIDEBAR_SIMULTANEOUS:Ljava/lang/String; = "recent_app_sidebar_open_simultaneously"

.field static final SIDEBAR_TEXT:Ljava/lang/String; = "recent_app_sidebar_text_color"

.field static final SWITCH:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const-string v0, "com.novalauncher.THEME"

    const-string v1, "com.teslacoilsw.launcher.THEME"

    const-string v2, "org.adw.launcher.THEMES"

    const-string v3, "com.gau.go.launcherex.theme"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->ICON_PACK_ACTIONS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static choiceLabel(Ljava/util/Locale;Ljava/lang/String;I)Ljava/lang/String;
    .locals 9

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x3

    const/4 v3, 0x1

    const/4 v4, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "slim_recent_enter_exit_animation"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x6

    goto :goto_0

    :sswitch_1
    const-string v0, "recent_panel_gravity"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x5

    goto :goto_0

    :sswitch_2
    const-string v0, "recent_panel_expanded_mode"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v4, 0x4

    goto :goto_0

    :sswitch_3
    const-string v0, "recents_max_apps"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    move v4, v2

    goto :goto_0

    :sswitch_4
    const-string v0, "recent_panel_scale_factor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    move v4, v1

    goto :goto_0

    :sswitch_5
    const-string v0, "slim_recents_corner_radius"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    move v4, v3

    goto :goto_0

    :sswitch_6
    const-string v0, "recent_app_sidebar_scale_factor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    :cond_6
    const/4 v4, 0x0

    :goto_0
    packed-switch v4, :pswitch_data_0

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    if-ne p2, v3, :cond_7

    const-string v7, "\u00d6l\u00e7eklendir ve soldur"

    const-string v8, "Zoom et fondu"

    const-string v1, "Scale and fade"

    const-string v2, "\u062a\u063a\u064a\u064a\u0631 \u0627\u0644\u062d\u062c\u0645 \u0648\u0627\u0644\u062a\u0644\u0627\u0634\u064a"

    const-string v3, "Skalieren und \u00fcberblenden"

    const-string v4, "Cambiar tama\u00f1o y fundir"

    const-string v5, "\u62e1\u5927\u7e2e\u5c0f\u3068\u30d5\u30a7\u30fc\u30c9"

    const-string v6, "\u041c\u0430\u0441\u0448\u0442\u0430\u0431\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u0435 \u0438 \u0437\u0430\u0442\u0443\u0445\u0430\u043d\u0438\u0435"

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    move-object v0, p0

    const-string v7, "Ekran kenar\u0131ndan kayd\u0131r"

    const-string v8, "Glissement depuis le bord de l\'\u00e9cran"

    const-string v1, "Slide from the screen edge"

    const-string v2, "\u0627\u0646\u0632\u0644\u0627\u0642 \u0645\u0646 \u062d\u0627\u0641\u0629 \u0627\u0644\u0634\u0627\u0634\u0629"

    const-string v3, "Vom Bildschirmrand einschieben"

    const-string v4, "Deslizar desde el borde de la pantalla"

    const-string v5, "\u753b\u9762\u306e\u7aef\u304b\u3089\u30b9\u30e9\u30a4\u30c9"

    const-string v6, "\u0421\u0434\u0432\u0438\u0433 \u043e\u0442 \u043a\u0440\u0430\u044f \u044d\u043a\u0440\u0430\u043d\u0430"

    invoke-static/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1
    move-object v0, p0

    const p0, 0x800003

    if-eq p2, p0, :cond_9

    if-ne p2, v2, :cond_8

    goto :goto_1

    :cond_8
    const-string v7, "Sa\u011f"

    const-string v8, "Droite"

    const-string v1, "Right"

    const-string v2, "\u064a\u0645\u064a\u0646"

    const-string v3, "Rechts"

    const-string v4, "Derecha"

    const-string v5, "\u53f3"

    const-string v6, "\u0421\u043f\u0440\u0430\u0432\u0430"

    invoke-static/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_9
    :goto_1
    const-string v7, "Sol"

    const-string v8, "Gauche"

    const-string v1, "Left"

    const-string v2, "\u064a\u0633\u0627\u0631"

    const-string v3, "Links"

    const-string v4, "Izquierda"

    const-string v5, "\u5de6"

    const-string v6, "\u0421\u043b\u0435\u0432\u0430"

    invoke-static/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_2
    move-object v0, p0

    if-eq p2, v3, :cond_c

    if-eq p2, v1, :cond_b

    if-eq p2, v2, :cond_a

    const-string v7, "Otomatik"

    const-string v8, "Automatique"

    const-string v1, "Automatic"

    const-string v2, "\u062a\u0644\u0642\u0627\u0626\u064a"

    const-string v3, "Automatisch"

    const-string v4, "Autom\u00e1tico"

    const-string v5, "\u81ea\u52d5"

    const-string v6, "\u0410\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438"

    invoke-static/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a
    const-string v7, "Kapal\u0131 (\u00f6nizleme yok)"

    const-string v8, "D\u00e9sactiv\u00e9s (sans aper\u00e7u)"

    const-string v1, "Disabled (no previews)"

    const-string v2, "\u0645\u0639\u0637\u0651\u0644 (\u0628\u062f\u0648\u0646 \u0645\u0639\u0627\u064a\u0646\u0627\u062a)"

    const-string v3, "Deaktiviert (keine Vorschau)"

    const-string v4, "Desactivadas (sin vistas previas)"

    const-string v5, "\u7121\u52b9\uff08\u30d7\u30ec\u30d3\u30e5\u30fc\u306a\u3057\uff09"

    const-string v6, "\u041e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u043e (\u0431\u0435\u0437 \u043c\u0438\u043d\u0438\u0430\u0442\u044e\u0440)"

    invoke-static/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    const-string v7, "Asla geni\u015fletme"

    const-string v8, "Jamais d\u00e9velopp\u00e9s"

    const-string v1, "Never expanded"

    const-string v2, "\u0639\u062f\u0645 \u0627\u0644\u062a\u0648\u0633\u064a\u0639 \u0645\u0637\u0644\u0642\u064b\u0627"

    const-string v3, "Nie erweitert"

    const-string v4, "Nunca expandidas"

    const-string v5, "\u5e38\u306b\u6298\u308a\u305f\u305f\u3080"

    const-string v6, "\u041d\u0438\u043a\u043e\u0433\u0434\u0430 \u043d\u0435 \u0440\u0430\u0437\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0442\u044c"

    invoke-static/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_c
    const-string v7, "Her zaman geni\u015flet"

    const-string v8, "Toujours d\u00e9velopp\u00e9s"

    const-string v1, "Always expanded"

    const-string v2, "\u062a\u0648\u0633\u064a\u0639 \u062f\u0627\u0626\u0645\u064b\u0627"

    const-string v3, "Immer erweitert"

    const-string v4, "Siempre expandidas"

    const-string v5, "\u5e38\u306b\u5c55\u958b"

    const-string v6, "\u0412\u0441\u0435\u0433\u0434\u0430 \u0440\u0430\u0437\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0442\u044c"

    invoke-static/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_3
    move-object v0, p0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_4
    move-object v0, p0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d dp"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_5
    move-object v0, p0

    const-string p0, "en"

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " %"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_d
    invoke-static {v0}, Ljava/text/NumberFormat;->getPercentInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object p0

    int-to-double p1, p2

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    div-double/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x784ffd57 -> :sswitch_6
        -0x61630e4d -> :sswitch_5
        -0xd3bff5d -> :sswitch_4
        -0x66010ac -> :sswitch_3
        0x442d6e8a -> :sswitch_2
        0x60283c2f -> :sswitch_1
        0x6ffce14c -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_5
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static choiceValues(Ljava/lang/String;)[I
    .locals 7

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "slim_recent_enter_exit_animation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v6, 0x6

    goto :goto_0

    :sswitch_1
    const-string v0, "recent_panel_gravity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move v6, v1

    goto :goto_0

    :sswitch_2
    const-string v0, "recent_panel_expanded_mode"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v6, 0x4

    goto :goto_0

    :sswitch_3
    const-string v0, "recents_max_apps"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    move v6, v3

    goto :goto_0

    :sswitch_4
    const-string v0, "recent_panel_scale_factor"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    move v6, v2

    goto :goto_0

    :sswitch_5
    const-string v0, "slim_recents_corner_radius"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    move v6, v4

    goto :goto_0

    :sswitch_6
    const-string v0, "recent_app_sidebar_scale_factor"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    move v6, v5

    :goto_0
    const/16 p0, 0xf

    const/16 v0, 0x96

    packed-switch v6, :pswitch_data_0

    new-array p0, v5, [I

    return-object p0

    :pswitch_0
    filled-new-array {v5, v4}, [I

    move-result-object p0

    return-object p0

    :pswitch_1
    const p0, 0x800003

    const v0, 0x800005

    filled-new-array {p0, v0}, [I

    move-result-object p0

    return-object p0

    :pswitch_2
    filled-new-array {v5, v4, v2, v3}, [I

    move-result-object p0

    return-object p0

    :pswitch_3
    invoke-static {v3, p0, v4}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->range(III)[I

    move-result-object p0

    return-object p0

    :pswitch_4
    const/16 p0, 0x3c

    invoke-static {p0, v0, v1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->range(III)[I

    move-result-object p0

    return-object p0

    :pswitch_5
    invoke-static {v5, p0, v4}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->range(III)[I

    move-result-object p0

    return-object p0

    :pswitch_6
    const/16 p0, 0x32

    const/16 v1, 0xa

    invoke-static {p0, v0, v1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->range(III)[I

    move-result-object p0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x784ffd57 -> :sswitch_6
        -0x61630e4d -> :sswitch_5
        -0xd3bff5d -> :sswitch_4
        -0x66010ac -> :sswitch_3
        0x442d6e8a -> :sswitch_2
        0x60283c2f -> :sswitch_1
        0x6ffce14c -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static chooseColor(Ljava/util/Locale;)Ljava/lang/String;
    .locals 9

    const-string v7, "Renk se\u00e7"

    const-string v8, "Choisir une couleur"

    const-string v1, "Choose a color"

    const-string v2, "\u0627\u062e\u062a\u064a\u0627\u0631 \u0644\u0648\u0646"

    const-string v3, "Farbe ausw\u00e4hlen"

    const-string v4, "Elegir un color"

    const-string v5, "\u8272\u3092\u9078\u629e"

    const-string v6, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0446\u0432\u0435\u0442"

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static colorLabel(Ljava/util/Locale;I)Ljava/lang/String;
    .locals 10

    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->isAuto(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v8, "Otomatik (tema)"

    const-string v9, "Automatique (th\u00e8me)"

    const-string v2, "Automatic (theme)"

    const-string v3, "\u062a\u0644\u0642\u0627\u0626\u064a (\u0627\u0644\u0633\u0645\u0629)"

    const-string v4, "Automatisch (Design)"

    const-string v5, "Autom\u00e1tico (tema)"

    const-string v6, "\u81ea\u52d5\uff08\u30c6\u30fc\u30de\uff09"

    const-string v7, "\u0410\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438 (\u0442\u0435\u043c\u0430)"

    move-object v1, p0

    invoke-static/range {v1 .. v9}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const v0, 0xffffff

    and-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "#%06X"

    invoke-static {p0, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static defaultIcons(Ljava/util/Locale;)Ljava/lang/String;
    .locals 9

    const-string v7, "Uygulama simgeleri (simge paketi yok)"

    const-string v8, "Ic\u00f4nes des applications (sans pack d\'ic\u00f4nes)"

    const-string v1, "App icons (no icon pack)"

    const-string v2, "\u0623\u064a\u0642\u0648\u0646\u0627\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a (\u0628\u062f\u0648\u0646 \u062d\u0632\u0645\u0629 \u0623\u064a\u0642\u0648\u0646\u0627\u062a)"

    const-string v3, "App-Symbole (ohne Symbolpaket)"

    const-string v4, "Iconos de las aplicaciones (sin paquete de iconos)"

    const-string v5, "\u30a2\u30d7\u30ea\u30a2\u30a4\u30b3\u30f3\uff08\u30a2\u30a4\u30b3\u30f3\u30d1\u30c3\u30af\u306a\u3057\uff09"

    const-string v6, "\u0417\u043d\u0430\u0447\u043a\u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439 (\u0431\u0435\u0437 \u043d\u0430\u0431\u043e\u0440\u0430 \u0437\u043d\u0430\u0447\u043a\u043e\u0432)"

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static defaultValue(Ljava/lang/String;)I
    .locals 5

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "recent_panel_gravity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v4, 0xc

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "recent_app_sidebar_bg_color"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v4, 0xb

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "slim_recents_mem_display"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v4, 0xa

    goto/16 :goto_0

    :sswitch_3
    const-string v0, "slim_mem_text_color"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v4, 0x9

    goto/16 :goto_0

    :sswitch_4
    const-string v0, "use_recent_app_sidebar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v4, 0x8

    goto/16 :goto_0

    :sswitch_5
    const-string v0, "slim_recents_mem_display_long_click_clear"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v4, 0x7

    goto :goto_0

    :sswitch_6
    const-string v0, "recents_max_apps"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v4, 0x6

    goto :goto_0

    :sswitch_7
    const-string v0, "recent_panel_scale_factor"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_0

    :cond_7
    move v4, v1

    goto :goto_0

    :sswitch_8
    const-string v0, "recent_app_sidebar_text_color"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_0

    :cond_8
    const/4 v4, 0x4

    goto :goto_0

    :sswitch_9
    const-string v0, "slim_mem_bar_color"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_0

    :cond_9
    const/4 v4, 0x3

    goto :goto_0

    :sswitch_a
    const-string v0, "slim_recents_corner_radius"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    goto :goto_0

    :cond_a
    const/4 v4, 0x2

    goto :goto_0

    :sswitch_b
    const-string v0, "recent_app_sidebar_scale_factor"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    goto :goto_0

    :cond_b
    move v4, v2

    goto :goto_0

    :sswitch_c
    const-string v0, "recent_app_sidebar_open_simultaneously"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    goto :goto_0

    :cond_c
    move v4, v3

    :goto_0
    packed-switch v4, :pswitch_data_0

    return v3

    :pswitch_0
    const p0, 0x800005

    return p0

    :pswitch_1
    const/16 p0, 0xf

    return p0

    :pswitch_2
    const/16 p0, 0x73

    return p0

    :pswitch_3
    const p0, 0xffffff

    return p0

    :pswitch_4
    return v1

    :pswitch_5
    const/16 p0, 0x64

    return p0

    :pswitch_6
    return v2

    :sswitch_data_0
    .sparse-switch
        -0x78542088 -> :sswitch_c
        -0x784ffd57 -> :sswitch_b
        -0x61630e4d -> :sswitch_a
        -0x19f02535 -> :sswitch_9
        -0xe2ed42a -> :sswitch_8
        -0xd3bff5d -> :sswitch_7
        -0x66010ac -> :sswitch_6
        0x84e9fc3 -> :sswitch_5
        0x1108dd12 -> :sswitch_4
        0x18d5edbd -> :sswitch_3
        0x2094a60f -> :sswitch_2
        0x5fbbfe2e -> :sswitch_1
        0x60283c2f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_6
        :pswitch_6
        :pswitch_3
        :pswitch_6
        :pswitch_3
        :pswitch_0
    .end packed-switch
.end method

.method static indexOf([II)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    aget v1, p0, v0

    if-ne v1, p1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method static isAuto(I)Z
    .locals 0

    ushr-int/lit8 p0, p0, 0x18

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static kind(Ljava/lang/String;)I
    .locals 8

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x5

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, -0x1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "slim_recent_enter_exit_animation"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v7, 0x12

    goto/16 :goto_0

    :sswitch_1
    const-string v1, "recent_panel_gravity"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v7, 0x11

    goto/16 :goto_0

    :sswitch_2
    const-string v1, "recent_app_sidebar_bg_color"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v7, 0x10

    goto/16 :goto_0

    :sswitch_3
    const-string v1, "slim_recents_blacklist_values"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v7, 0xf

    goto/16 :goto_0

    :sswitch_4
    const-string v1, "recent_panel_expanded_mode"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v7, 0xe

    goto/16 :goto_0

    :sswitch_5
    const-string v1, "slim_recents_icon_pack"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto/16 :goto_0

    :cond_6
    const/16 v7, 0xd

    goto/16 :goto_0

    :sswitch_6
    const-string v1, "slim_recents_mem_display"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto/16 :goto_0

    :cond_7
    const/16 v7, 0xc

    goto/16 :goto_0

    :sswitch_7
    const-string v1, "slim_mem_text_color"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto/16 :goto_0

    :cond_8
    const/16 v7, 0xb

    goto/16 :goto_0

    :sswitch_8
    const-string v1, "use_recent_app_sidebar"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto/16 :goto_0

    :cond_9
    const/16 v7, 0xa

    goto/16 :goto_0

    :sswitch_9
    const-string v1, "slim_recents_mem_display_long_click_clear"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    goto/16 :goto_0

    :cond_a
    const/16 v7, 0x9

    goto/16 :goto_0

    :sswitch_a
    const-string v1, "recents_max_apps"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    goto/16 :goto_0

    :cond_b
    const/16 v7, 0x8

    goto/16 :goto_0

    :sswitch_b
    const-string v1, "recent_panel_scale_factor"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    goto/16 :goto_0

    :cond_c
    const/4 v7, 0x7

    goto :goto_0

    :sswitch_c
    const-string v1, "recent_app_sidebar_text_color"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d

    goto :goto_0

    :cond_d
    const/4 v7, 0x6

    goto :goto_0

    :sswitch_d
    const-string v1, "slim_mem_bar_color"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    goto :goto_0

    :cond_e
    move v7, v2

    goto :goto_0

    :sswitch_e
    const-string v1, "recent_app_sidebar_disable_labels"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f

    goto :goto_0

    :cond_f
    move v7, v3

    goto :goto_0

    :sswitch_f
    const-string v1, "recent_app_sidebar_content"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_10

    goto :goto_0

    :cond_10
    move v7, v4

    goto :goto_0

    :sswitch_10
    const-string v1, "slim_recents_corner_radius"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_11

    goto :goto_0

    :cond_11
    move v7, v5

    goto :goto_0

    :sswitch_11
    const-string v1, "recent_app_sidebar_scale_factor"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    goto :goto_0

    :cond_12
    move v7, v6

    goto :goto_0

    :sswitch_12
    const-string v1, "recent_app_sidebar_open_simultaneously"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_13

    goto :goto_0

    :cond_13
    move v7, v0

    :goto_0
    packed-switch v7, :pswitch_data_0

    return v0

    :pswitch_0
    return v2

    :pswitch_1
    return v4

    :pswitch_2
    return v3

    :pswitch_3
    return v5

    :pswitch_4
    return v6

    nop

    :sswitch_data_0
    .sparse-switch
        -0x78542088 -> :sswitch_12
        -0x784ffd57 -> :sswitch_11
        -0x61630e4d -> :sswitch_10
        -0x5668af6c -> :sswitch_f
        -0x3d4f3b45 -> :sswitch_e
        -0x19f02535 -> :sswitch_d
        -0xe2ed42a -> :sswitch_c
        -0xd3bff5d -> :sswitch_b
        -0x66010ac -> :sswitch_a
        0x84e9fc3 -> :sswitch_9
        0x1108dd12 -> :sswitch_8
        0x18d5edbd -> :sswitch_7
        0x2094a60f -> :sswitch_6
        0x3a1ca996 -> :sswitch_5
        0x442d6e8a -> :sswitch_4
        0x5d7e7b2d -> :sswitch_3
        0x5fbbfe2e -> :sswitch_2
        0x60283c2f -> :sswitch_1
        0x6ffce14c -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_4
        :pswitch_1
        :pswitch_1
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_4
        :pswitch_1
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_3
        :pswitch_3
    .end packed-switch
.end method

.method static listSummary(Ljava/util/Locale;Ljava/util/List;)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Locale;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v8, "Yok"

    const-string v9, "Aucune"

    const-string v2, "None"

    const-string v3, "\u0628\u062f\u0648\u0646"

    const-string v4, "Keine"

    const-string v5, "Ninguna"

    const-string v6, "\u306a\u3057"

    const-string v7, "\u041d\u0435\u0442"

    move-object v1, p0

    invoke-static/range {v1 .. v9}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    move-object v0, p0

    const-string v7, ", "

    const-string v8, ", "

    const-string v1, ", "

    const-string v2, "\u060c "

    const-string v3, ", "

    const-string v4, ", "

    const-string v5, "\u3001"

    const-string v6, ", "

    invoke-static/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v9, 0x3

    invoke-static {v1, v9}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-interface {p1, v2, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v1

    invoke-static {p0, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-gt v1, v9, :cond_1

    return-object p0

    :cond_1
    const-string v7, " ve %d tane daha"

    const-string v8, " et %d de plus"

    const-string v1, " and %d more"

    const-string v2, " \u0648%d \u0625\u0636\u0627\u0641\u064a\u0629"

    const-string v3, " und %d weitere"

    const-string v4, " y %d m\u00e1s"

    const-string v5, "\u3001\u4ed6%d\u4ef6"

    const-string v6, " \u0438 \u0435\u0449\u0451 %d"

    invoke-static/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v9

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static merge(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    const-string p0, "|"

    invoke-static {p0, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static range(III)[I
    .locals 3

    sub-int/2addr p1, p0

    div-int/2addr p1, p2

    add-int/lit8 p1, p1, 0x1

    new-array v0, p1, [I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    mul-int v2, v1, p2

    add-int/2addr v2, p0

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method static sidebar(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "recent_app_sidebar_content"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static split(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    const-string v1, "\\|"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object v0
.end method

.method private static text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "tr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x6

    goto :goto_0

    :sswitch_1
    const-string v0, "ru"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_2
    const-string v0, "ja"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_3
    const-string v0, "fr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_4
    const-string v0, "es"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_5
    const-string v0, "de"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_6
    const-string v0, "ar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    return-object p1

    :pswitch_0
    return-object p7

    :pswitch_1
    return-object p6

    :pswitch_2
    return-object p5

    :pswitch_3
    return-object p8

    :pswitch_4
    return-object p4

    :pswitch_5
    return-object p3

    :pswitch_6
    return-object p2

    nop

    :sswitch_data_0
    .sparse-switch
        0xc31 -> :sswitch_6
        0xc81 -> :sswitch_5
        0xcae -> :sswitch_4
        0xccc -> :sswitch_3
        0xd37 -> :sswitch_2
        0xe43 -> :sswitch_1
        0xe7e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static tryAgain(Ljava/util/Locale;)Ljava/lang/String;
    .locals 9

    const-string v7, "Ayar\u0131 kontrol edip tekrar deneyin."

    const-string v8, "V\u00e9rifiez le param\u00e8tre et r\u00e9essayez."

    const-string v1, "Check the setting and try again."

    const-string v2, "\u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f \u0648\u062d\u0627\u0648\u0644 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649."

    const-string v3, "Einstellung pr\u00fcfen und erneut versuchen."

    const-string v4, "Comprueba el ajuste e int\u00e9ntalo de nuevo."

    const-string v5, "\u8a2d\u5b9a\u3092\u78ba\u8a8d\u3057\u3066\u3001\u3082\u3046\u4e00\u5ea6\u304a\u8a66\u3057\u304f\u3060\u3055\u3044\u3002"

    const-string v6, "\u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0443 \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u043f\u043e\u043f\u044b\u0442\u043a\u0443."

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->text(Ljava/util/Locale;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
