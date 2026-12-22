.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;
.super Ljava/lang/Object;
.source "ShoalBrightnessLabels.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 56
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_58

    :cond_f
    goto :goto_4c

    :sswitch_10
    const-string v1, "tr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    goto :goto_4d

    :sswitch_1a
    const-string v1, "ru"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x5

    goto :goto_4d

    :sswitch_24
    const-string v1, "ja"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    goto :goto_4d

    :sswitch_2e
    const-string v1, "es"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x4

    goto :goto_4d

    :sswitch_38
    const-string v1, "de"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x3

    goto :goto_4d

    :sswitch_42
    const-string v1, "ar"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x2

    goto :goto_4d

    :goto_4c
    const/4 v0, -0x1

    :goto_4d
    packed-switch v0, :pswitch_data_72

    .line 63
    return-object p0

    .line 62
    :pswitch_51
    return-object p6

    .line 61
    :pswitch_52
    return-object p5

    .line 60
    :pswitch_53
    return-object p4

    .line 59
    :pswitch_54
    return-object p3

    .line 58
    :pswitch_55
    return-object p2

    .line 57
    :pswitch_56
    return-object p1

    nop

    :sswitch_data_58
    .sparse-switch
        0xc31 -> :sswitch_42
        0xc81 -> :sswitch_38
        0xcae -> :sswitch_2e
        0xd37 -> :sswitch_24
        0xe43 -> :sswitch_1a
        0xe7e -> :sswitch_10
    .end sparse-switch

    :pswitch_data_72
    .packed-switch 0x0
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
    .end packed-switch
.end method

.method static text(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 9
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_256

    :cond_7
    goto/16 :goto_e7

    :sswitch_9
    const-string v0, "Dimmer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xe

    goto/16 :goto_e8

    :sswitch_15
    const-string v0, "Scheduled"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x5

    goto/16 :goto_e8

    :sswitch_20
    const-string v0, "Extra dim"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xc

    goto/16 :goto_e8

    :sswitch_2c
    const-string v0, "Extra dim settings"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x12

    goto/16 :goto_e8

    :sswitch_38
    const-string v0, "Adaptive brightness"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x3

    goto/16 :goto_e8

    :sswitch_43
    const-string v0, "Eye comfort shield"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x4

    goto/16 :goto_e8

    :sswitch_4e
    const-string v0, "Brighter"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xf

    goto/16 :goto_e8

    :sswitch_5a
    const-string v0, "Color temperature"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xa

    goto/16 :goto_e8

    :sswitch_66
    const-string v0, "Display brightness"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto/16 :goto_e8

    :sswitch_71
    const-string v0, "auto"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto/16 :goto_e8

    :sswitch_7c
    const-string v0, "Done"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x13

    goto :goto_e8

    :sswitch_87
    const-string v0, "Off"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x7

    goto :goto_e8

    :sswitch_91
    const-string v0, "On"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x6

    goto :goto_e8

    :sswitch_9b
    const-string v0, "Minimum brightness off"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x9

    goto :goto_e8

    :sswitch_a6
    const-string v0, "Schedule settings"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xb

    goto :goto_e8

    :sswitch_b1
    const-string v0, "Brightness"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x2

    goto :goto_e8

    :sswitch_bb
    const-string v0, "Intensity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xd

    goto :goto_e8

    :sswitch_c6
    const-string v0, "Hold volume keys to toggle"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x11

    goto :goto_e8

    :sswitch_d1
    const-string v0, "Minimum brightness on"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x8

    goto :goto_e8

    :sswitch_dc
    const-string v0, "Keep on after restart"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x10

    goto :goto_e8

    :goto_e7
    const/4 v0, -0x1

    :goto_e8
    packed-switch v0, :pswitch_data_2a8

    .line 50
    move-object v0, p0

    return-object v0

    .line 49
    :pswitch_ed
    const-string v6, "Hecho"

    const-string v7, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v2, "Tamam"

    const-string v3, "\u5b8c\u4e86"

    const-string v4, "\u062a\u0645"

    const-string v5, "Fertig"

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 47
    :pswitch_ff
    move-object v0, p0

    const-string v5, "Ajustes de atenuaci\u00f3n extra"

    const-string v6, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0434\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0433\u043e \u0437\u0430\u0442\u0435\u043c\u043d\u0435\u043d\u0438\u044f"

    const-string v1, "Ekstra karartma ayarlar\u0131"

    const-string v2, "\u3055\u3089\u306b\u8f1d\u5ea6\u3092\u4e0b\u3052\u308b\u8a2d\u5b9a"

    const-string v3, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u062a\u0639\u062a\u064a\u0645 \u0627\u0644\u0625\u0636\u0627\u0641\u064a"

    const-string v4, "Einstellungen f\u00fcr \u201eExtra dunkel\u201c"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 45
    :pswitch_111
    move-object v0, p0

    const-string v5, "Mant\u00e9n pulsadas las teclas de volumen para activar o desactivar"

    const-string v6, "\u0423\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0439\u0442\u0435 \u043a\u043d\u043e\u043f\u043a\u0438 \u0433\u0440\u043e\u043c\u043a\u043e\u0441\u0442\u0438 \u0434\u043b\u044f \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    const-string v1, "A\u00e7\u0131p kapatmak i\u00e7in ses tu\u015flar\u0131n\u0131 bas\u0131l\u0131 tutun"

    const-string v2, "\u97f3\u91cf\u30ad\u30fc\u306e\u9577\u62bc\u3057\u3067\u5207\u308a\u66ff\u3048"

    const-string v3, "\u0627\u0636\u063a\u0637 \u0645\u0637\u0648\u0644\u064b\u0627 \u0639\u0644\u0649 \u0645\u0641\u062a\u0627\u062d\u064a \u0627\u0644\u0635\u0648\u062a \u0644\u0644\u062a\u0628\u062f\u064a\u0644"

    const-string v4, "Zum Umschalten Lautst\u00e4rketasten gedr\u00fcckt halten"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 43
    :pswitch_123
    move-object v0, p0

    const-string v5, "Mantener activado al reiniciar"

    const-string v6, "\u041d\u0435 \u043e\u0442\u043a\u043b\u044e\u0447\u0430\u0442\u044c \u043f\u043e\u0441\u043b\u0435 \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438"

    const-string v1, "Yeniden ba\u015flat\u0131nca a\u00e7\u0131k tut"

    const-string v2, "\u518d\u8d77\u52d5\u5f8c\u3082\u30aa\u30f3\u306b\u3059\u308b"

    const-string v3, "\u0625\u0628\u0642\u0627\u0621 \u0627\u0644\u0645\u064a\u0632\u0629 \u0645\u0641\u0639\u0651\u0644\u0629 \u0628\u0639\u062f \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u0634\u063a\u064a\u0644"

    const-string v4, "Nach Neustart aktiviert lassen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 41
    :pswitch_135
    move-object v0, p0

    const-string v5, "M\u00e1s brillante"

    const-string v6, "\u042f\u0440\u0447\u0435"

    const-string v1, "Daha parlak"

    const-string v2, "\u660e\u308b\u304f"

    const-string v3, "\u0623\u0633\u0637\u0639"

    const-string v4, "Heller"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 39
    :pswitch_147
    move-object v0, p0

    const-string v5, "M\u00e1s oscuro"

    const-string v6, "\u0422\u0435\u043c\u043d\u0435\u0435"

    const-string v1, "Daha karanl\u0131k"

    const-string v2, "\u6697\u304f"

    const-string v3, "\u0623\u063a\u0645\u0642"

    const-string v4, "Dunkler"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 37
    :pswitch_159
    move-object v0, p0

    const-string v5, "Intensidad"

    const-string v6, "\u0418\u043d\u0442\u0435\u043d\u0441\u0438\u0432\u043d\u043e\u0441\u0442\u044c"

    const-string v1, "Yo\u011funluk"

    const-string v2, "\u5f37\u5ea6"

    const-string v3, "\u0627\u0644\u0634\u062f\u0629"

    const-string v4, "Intensit\u00e4t"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 35
    :pswitch_16b
    move-object v0, p0

    const-string v5, "Atenuaci\u00f3n extra"

    const-string v6, "\u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0435 \u0437\u0430\u0442\u0435\u043c\u043d\u0435\u043d\u0438\u0435"

    const-string v1, "Ekstra karartma"

    const-string v2, "\u3055\u3089\u306b\u8f1d\u5ea6\u3092\u4e0b\u3052\u308b"

    const-string v3, "\u062a\u0639\u062a\u064a\u0645 \u0625\u0636\u0627\u0641\u064a"

    const-string v4, "Extra dunkel"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 33
    :pswitch_17d
    move-object v0, p0

    const-string v5, "Ajustes de horario"

    const-string v6, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u044f"

    const-string v1, "Program ayarlar\u0131"

    const-string v2, "\u30b9\u30b1\u30b8\u30e5\u30fc\u30eb\u8a2d\u5b9a"

    const-string v3, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u062c\u062f\u0648\u0644 \u0627\u0644\u0632\u0645\u0646\u064a"

    const-string v4, "Zeitplaneinstellungen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 31
    :pswitch_18f
    move-object v0, p0

    const-string v5, "Temperatura del color"

    const-string v6, "\u0426\u0432\u0435\u0442\u043e\u0432\u0430\u044f \u0442\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u0430"

    const-string v1, "Renk s\u0131cakl\u0131\u011f\u0131"

    const-string v2, "\u8272\u6e29\u5ea6"

    const-string v3, "\u062f\u0631\u062c\u0629 \u062d\u0631\u0627\u0631\u0629 \u0627\u0644\u0644\u0648\u0646"

    const-string v4, "Farbtemperatur"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 29
    :pswitch_1a1
    move-object v0, p0

    const-string v5, "Brillo m\u00ednimo desactivado"

    const-string v6, "\u041c\u0438\u043d\u0438\u043c\u0430\u043b\u044c\u043d\u0430\u044f \u044f\u0440\u043a\u043e\u0441\u0442\u044c \u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    const-string v1, "Minimum parlakl\u0131k kapal\u0131"

    const-string v2, "\u6700\u4f4e\u8f1d\u5ea6\u304c\u30aa\u30d5"

    const-string v3, "\u0627\u0644\u062d\u062f \u0627\u0644\u0623\u062f\u0646\u0649 \u0644\u0644\u0633\u0637\u0648\u0639 \u0645\u062a\u0648\u0642\u0641"

    const-string v4, "Mindesthelligkeit aus"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 27
    :pswitch_1b3
    move-object v0, p0

    const-string v5, "Brillo m\u00ednimo activado"

    const-string v6, "\u041c\u0438\u043d\u0438\u043c\u0430\u043b\u044c\u043d\u0430\u044f \u044f\u0440\u043a\u043e\u0441\u0442\u044c \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    const-string v1, "Minimum parlakl\u0131k a\u00e7\u0131k"

    const-string v2, "\u6700\u4f4e\u8f1d\u5ea6\u304c\u30aa\u30f3"

    const-string v3, "\u0627\u0644\u062d\u062f \u0627\u0644\u0623\u062f\u0646\u0649 \u0644\u0644\u0633\u0637\u0648\u0639 \u0645\u0641\u0639\u0651\u0644"

    const-string v4, "Mindesthelligkeit ein"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 25
    :pswitch_1c5
    move-object v0, p0

    const-string v5, "Desactivado"

    const-string v6, "\u0412\u044b\u043a\u043b."

    const-string v1, "Kapal\u0131"

    const-string v2, "\u30aa\u30d5"

    const-string v3, "\u0625\u064a\u0642\u0627\u0641"

    const-string v4, "Aus"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 23
    :pswitch_1d7
    move-object v0, p0

    const-string v5, "Activado"

    const-string v6, "\u0412\u043a\u043b."

    const-string v1, "A\u00e7\u0131k"

    const-string v2, "\u30aa\u30f3"

    const-string v3, "\u062a\u0634\u063a\u064a\u0644"

    const-string v4, "Ein"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 21
    :pswitch_1e9
    move-object v0, p0

    const-string v5, "Programado"

    const-string v6, "\u041f\u043e \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u044e"

    const-string v1, "Planl\u0131"

    const-string v2, "\u4e88\u5b9a"

    const-string v3, "\u0645\u062c\u062f\u0648\u0644"

    const-string v4, "Geplant"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 19
    :pswitch_1fb
    move-object v0, p0

    const-string v5, "Protector de la vista"

    const-string v6, "\u041a\u043e\u043c\u0444\u043e\u0440\u0442 \u0434\u043b\u044f \u0433\u043b\u0430\u0437"

    const-string v1, "G\u00f6z rahatl\u0131\u011f\u0131 kalkan\u0131"

    const-string v2, "\u76ee\u306e\u4fdd\u8b77\u30e2\u30fc\u30c9"

    const-string v3, "\u062f\u0631\u0639 \u0631\u0627\u062d\u0629 \u0627\u0644\u0639\u064a\u0646"

    const-string v4, "Augenkomfort"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 17
    :pswitch_20d
    move-object v0, p0

    const-string v5, "Brillo adaptable"

    const-string v6, "\u0410\u0434\u0430\u043f\u0442\u0438\u0432\u043d\u0430\u044f \u044f\u0440\u043a\u043e\u0441\u0442\u044c"

    const-string v1, "Adaptif parlakl\u0131k"

    const-string v2, "\u660e\u308b\u3055\u306e\u81ea\u52d5\u8abf\u6574"

    const-string v3, "\u0627\u0644\u0633\u0637\u0648\u0639 \u0627\u0644\u062a\u0643\u064a\u0641\u064a"

    const-string v4, "Adaptive Helligkeit"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 15
    :pswitch_21f
    move-object v0, p0

    const-string v5, "Brillo"

    const-string v6, "\u042f\u0440\u043a\u043e\u0441\u0442\u044c"

    const-string v1, "Parlakl\u0131k"

    const-string v2, "\u660e\u308b\u3055"

    const-string v3, "\u0627\u0644\u0633\u0637\u0648\u0639"

    const-string v4, "Helligkeit"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 13
    :pswitch_231
    move-object v0, p0

    const-string v5, "Brillo de pantalla"

    const-string v6, "\u042f\u0440\u043a\u043e\u0441\u0442\u044c \u044d\u043a\u0440\u0430\u043d\u0430"

    const-string v1, "Ekran parlakl\u0131\u011f\u0131"

    const-string v2, "\u753b\u9762\u306e\u660e\u308b\u3055"

    const-string v3, "\u0633\u0637\u0648\u0639 \u0627\u0644\u0634\u0627\u0634\u0629"

    const-string v4, "Displayhelligkeit"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 11
    :pswitch_243
    move-object v0, p0

    const-string v5, "Auto"

    const-string v6, "\u0410\u0432\u0442\u043e"

    const-string v1, "oto."

    const-string v2, "\u81ea\u52d5"

    const-string v3, "\u062a\u0644\u0642\u0627\u0626\u064a"

    const-string v4, "Auto"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_256
    .sparse-switch
        -0x7fbd8d9b -> :sswitch_dc
        -0x752a70a4 -> :sswitch_d1
        -0x6fb6654e -> :sswitch_c6
        -0x6acac7ed -> :sswitch_bb
        -0x628bf78f -> :sswitch_b1
        -0x40fbbc94 -> :sswitch_a6
        -0x3023a46e -> :sswitch_9b
        0x9ff -> :sswitch_91
        0x1354f -> :sswitch_87
        0x2097a2 -> :sswitch_7c
        0x2dddaf -> :sswitch_71
        0x577a8f -> :sswitch_66
        0x229e417 -> :sswitch_5a
        0xf9d4947 -> :sswitch_4e
        0x1e36762c -> :sswitch_43
        0x5984f01b -> :sswitch_38
        0x5eb1c2eb -> :sswitch_2c
        0x68413c58 -> :sswitch_20
        0x6ddde08d -> :sswitch_15
        0x7a046072 -> :sswitch_9
    .end sparse-switch

    :pswitch_data_2a8
    .packed-switch 0x0
        :pswitch_243
        :pswitch_231
        :pswitch_21f
        :pswitch_20d
        :pswitch_1fb
        :pswitch_1e9
        :pswitch_1d7
        :pswitch_1c5
        :pswitch_1b3
        :pswitch_1a1
        :pswitch_18f
        :pswitch_17d
        :pswitch_16b
        :pswitch_159
        :pswitch_147
        :pswitch_135
        :pswitch_123
        :pswitch_111
        :pswitch_ff
        :pswitch_ed
    .end packed-switch
.end method
