.class final Lcom/android/systemui/recents/slim/SlimText;
.super Ljava/lang/Object;
.source "SlimText.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 12
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    .line 13
    if-nez p0, :cond_14

    return-object p1

    .line 14
    :cond_14
    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    .line 15
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p0

    sparse-switch p0, :sswitch_data_2f6

    :cond_1f
    goto/16 :goto_123

    :sswitch_21
    const-string p0, "Force stop"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x8

    goto/16 :goto_124

    :sswitch_2d
    const-string p0, "RAM: %s MB free"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0xe

    goto/16 :goto_124

    :sswitch_39
    const-string p0, "Recents settings unavailable. Try again."

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    goto/16 :goto_124

    :sswitch_43
    const-string p0, "%s closed"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0xf

    goto/16 :goto_124

    :sswitch_4f
    const-string p0, "Open another app to split the screen with"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x10

    goto/16 :goto_124

    :sswitch_5b
    const-string p0, "App info"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 v0, 0x7

    goto/16 :goto_124

    :sswitch_66
    const-string p0, "Pin this app"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 v0, 0x3

    goto/16 :goto_124

    :sswitch_71
    const-string p0, "Favorite"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 v0, 0x4

    goto/16 :goto_124

    :sswitch_7c
    const-string p0, "No recent items"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0xd

    goto/16 :goto_124

    :sswitch_88
    const-string p0, "Options"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 v0, 0x5

    goto/16 :goto_124

    :sswitch_93
    const-string p0, "Done"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x9

    goto/16 :goto_124

    :sswitch_9f
    const-string p0, "Unpin the screen to view recents"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x16

    goto/16 :goto_124

    :sswitch_ab
    const-string p0, "Split screen is not available"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x12

    goto/16 :goto_124

    :sswitch_b7
    const-string p0, "Canceled app launch"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 v0, 0x1

    goto/16 :goto_124

    :sswitch_c2
    const-string p0, "Content hidden"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x14

    goto :goto_124

    :sswitch_cd
    const-string p0, "Show or hide the preview"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 v0, 0x6

    goto :goto_124

    :sswitch_d7
    const-string p0, "Split screen. Tap, or drag onto another app"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0xa

    goto :goto_124

    :sswitch_e2
    const-string p0, "Memory. Touch and hold to close all apps"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0xc

    goto :goto_124

    :sswitch_ed
    const-string p0, "Unlock your device to view recents"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x15

    goto :goto_124

    :sswitch_f8
    const-string p0, "Screen pinning is not available"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x13

    goto :goto_124

    :sswitch_103
    const-string p0, "Launch %s after closing recents"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 v0, 0x2

    goto :goto_124

    :sswitch_10d
    const-string p0, "App does not support split screen"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x11

    goto :goto_124

    :sswitch_118
    const-string p0, "%s. Touch and hold to add to or remove from favorites"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0xb

    goto :goto_124

    :goto_123
    const/4 v0, -0x1

    :goto_124
    packed-switch v0, :pswitch_data_354

    .line 223
    move-object v2, p1

    return-object v2

    .line 215
    :pswitch_129
    const-string v8, "\u041e\u0442\u043a\u0440\u0435\u043f\u0438\u0442\u0435 \u044d\u043a\u0440\u0430\u043d \u0434\u043b\u044f \u043f\u0440\u043e\u0441\u043c\u043e\u0442\u0440\u0430 \u043d\u0435\u0434\u0430\u0432\u043d\u0438\u0445 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439"

    const-string v9, "D\u00e9s\u00e9pinglez l\'\u00e9cran pour voir les applis r\u00e9centes"

    const-string v3, "Son uygulamalar\u0131 g\u00f6rmek i\u00e7in ekran sabitlemeyi kald\u0131r\u0131n"

    const-string v4, "\u6700\u8fd1\u4f7f\u3063\u305f\u30a2\u30d7\u30ea\u3092\u8868\u793a\u3059\u308b\u306b\u306f\u753b\u9762\u56fa\u5b9a\u3092\u89e3\u9664\u3057\u3066\u304f\u3060\u3055\u3044"

    const-string v5, "\u0623\u0644\u063a\u0650 \u062a\u062b\u0628\u064a\u062a \u0627\u0644\u0634\u0627\u0634\u0629 \u0644\u0639\u0631\u0636 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0623\u062e\u064a\u0631\u0629"

    const-string v6, "Bildschirmfixierung aufheben, um die zuletzt verwendeten Apps anzuzeigen"

    const-string v7, "Deja de fijar la pantalla para ver las aplicaciones recientes"

    move-object v2, p1

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 206
    :pswitch_13d
    move-object v2, p1

    const-string v8, "\u0420\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u0443\u0439\u0442\u0435 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e \u0434\u043b\u044f \u043f\u0440\u043e\u0441\u043c\u043e\u0442\u0440\u0430 \u043d\u0435\u0434\u0430\u0432\u043d\u0438\u0445 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439"

    const-string v9, "D\u00e9verrouillez l\'appareil pour voir les applis r\u00e9centes"

    const-string v3, "Son uygulamalar\u0131 g\u00f6rmek i\u00e7in cihaz\u0131n\u0131z\u0131n kilidini a\u00e7\u0131n"

    const-string v4, "\u6700\u8fd1\u4f7f\u3063\u305f\u30a2\u30d7\u30ea\u3092\u8868\u793a\u3059\u308b\u306b\u306f\u7aef\u672b\u306e\u30ed\u30c3\u30af\u3092\u89e3\u9664\u3057\u3066\u304f\u3060\u3055\u3044"

    const-string v5, "\u0627\u0641\u062a\u062d \u0642\u0641\u0644 \u0627\u0644\u062c\u0647\u0627\u0632 \u0644\u0639\u0631\u0636 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0623\u062e\u064a\u0631\u0629"

    const-string v6, "Ger\u00e4t entsperren, um die zuletzt verwendeten Apps anzuzeigen"

    const-string v7, "Desbloquea el dispositivo para ver las aplicaciones recientes"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 197
    :pswitch_151
    move-object v2, p1

    const-string v8, "\u0421\u043e\u0434\u0435\u0440\u0436\u0438\u043c\u043e\u0435 \u0441\u043a\u0440\u044b\u0442\u043e"

    const-string v9, "Contenu masqu\u00e9"

    const-string v3, "\u0130\u00e7erik gizlendi"

    const-string v4, "\u30b3\u30f3\u30c6\u30f3\u30c4\u306f\u975e\u8868\u793a\u3067\u3059"

    const-string v5, "\u0627\u0644\u0645\u062d\u062a\u0648\u0649 \u0645\u062e\u0641\u064a"

    const-string v6, "Inhalt ausgeblendet"

    const-string v7, "Contenido oculto"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 188
    :pswitch_165
    move-object v2, p1

    const-string v8, "\u0417\u0430\u043a\u0440\u0435\u043f\u043b\u0435\u043d\u0438\u0435 \u044d\u043a\u0440\u0430\u043d\u0430 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e"

    const-string v9, "L\'\u00e9pinglage d\'\u00e9cran n\'est pas disponible"

    const-string v3, "Ekran sabitleme kullan\u0131lam\u0131yor"

    const-string v4, "\u753b\u9762\u56fa\u5b9a\u306f\u5229\u7528\u3067\u304d\u307e\u305b\u3093"

    const-string v5, "\u062a\u062b\u0628\u064a\u062a \u0627\u0644\u0634\u0627\u0634\u0629 \u063a\u064a\u0631 \u0645\u062a\u0627\u062d"

    const-string v6, "Bildschirmfixierung nicht verf\u00fcgbar"

    const-string v7, "La fijaci\u00f3n de pantalla no est\u00e1 disponible"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 179
    :pswitch_179
    move-object v2, p1

    const-string v8, "\u0420\u0430\u0437\u0434\u0435\u043b\u0435\u043d\u0438\u0435 \u044d\u043a\u0440\u0430\u043d\u0430 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e"

    const-string v9, "L\'\u00e9cran partag\u00e9 n\'est pas disponible"

    const-string v3, "B\u00f6l\u00fcnm\u00fc\u015f ekran kullan\u0131lam\u0131yor"

    const-string v4, "\u5206\u5272\u753b\u9762\u306f\u5229\u7528\u3067\u304d\u307e\u305b\u3093"

    const-string v5, "\u062a\u0642\u0633\u064a\u0645 \u0627\u0644\u0634\u0627\u0634\u0629 \u063a\u064a\u0631 \u0645\u062a\u0627\u062d"

    const-string v6, "Geteilter Bildschirm nicht verf\u00fcgbar"

    const-string v7, "La pantalla dividida no est\u00e1 disponible"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 170
    :pswitch_18d
    move-object v2, p1

    const-string v8, "\u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u043d\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u0442 \u0440\u0430\u0437\u0434\u0435\u043b\u0435\u043d\u0438\u0435 \u044d\u043a\u0440\u0430\u043d\u0430"

    const-string v9, "L\'application n\'est pas compatible avec l\'\u00e9cran partag\u00e9"

    const-string v3, "Uygulama b\u00f6l\u00fcnm\u00fc\u015f ekran\u0131 desteklemiyor"

    const-string v4, "\u3053\u306e\u30a2\u30d7\u30ea\u306f\u5206\u5272\u753b\u9762\u306b\u5bfe\u5fdc\u3057\u3066\u3044\u307e\u305b\u3093"

    const-string v5, "\u0644\u0627 \u064a\u062f\u0639\u0645 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u062a\u0642\u0633\u064a\u0645 \u0627\u0644\u0634\u0627\u0634\u0629"

    const-string v6, "Diese App unterst\u00fctzt den geteilten Bildschirm nicht"

    const-string v7, "La aplicaci\u00f3n no admite la pantalla dividida"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 161
    :pswitch_1a1
    move-object v2, p1

    const-string v8, "\u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u043e\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0434\u043b\u044f \u0440\u0430\u0437\u0434\u0435\u043b\u0435\u043d\u0438\u044f \u044d\u043a\u0440\u0430\u043d\u0430"

    const-string v9, "Ouvrez une autre application pour partager l\'\u00e9cran"

    const-string v3, "Ekran\u0131 b\u00f6lmek i\u00e7in ba\u015fka bir uygulama a\u00e7\u0131n"

    const-string v4, "\u753b\u9762\u5206\u5272\u3059\u308b\u5225\u306e\u30a2\u30d7\u30ea\u3092\u958b\u3044\u3066\u304f\u3060\u3055\u3044"

    const-string v5, "\u0627\u0641\u062a\u062d \u062a\u0637\u0628\u064a\u0642\u064b\u0627 \u0622\u062e\u0631 \u0644\u062a\u0642\u0633\u064a\u0645 \u0627\u0644\u0634\u0627\u0634\u0629 \u0645\u0639\u0647"

    const-string v6, "Eine weitere App \u00f6ffnen, um den Bildschirm zu teilen"

    const-string v7, "Abre otra aplicaci\u00f3n para dividir la pantalla"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 152
    :pswitch_1b5
    move-object v2, p1

    const-string v8, "\u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 %s \u0437\u0430\u043a\u0440\u044b\u0442\u043e"

    const-string v9, "%s : application ferm\u00e9e"

    const-string v3, "%s kapat\u0131ld\u0131"

    const-string v4, "%s\u3092\u9589\u3058\u307e\u3057\u305f"

    const-string v5, "\u062a\u0645 \u0625\u063a\u0644\u0627\u0642 %s"

    const-string v6, "%s geschlossen"

    const-string v7, "Se ha cerrado %s"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 143
    :pswitch_1c9
    move-object v2, p1

    const-string v8, "\u041e\u0417\u0423: \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e %s \u041c\u0411"

    const-string v9, "RAM : %s Mo libres"

    const-string v3, "RAM: %s MB bo\u015f"

    const-string v4, "RAM\u306e\u7a7a\u304d\u5bb9\u91cf\u306f%s MB"

    const-string v5, "\u0630\u0627\u0643\u0631\u0629 RAM \u0627\u0644\u0645\u062a\u0627\u062d\u0629: %s \u0645\u064a\u063a\u0627\u0628\u0627\u064a\u062a"

    const-string v6, "RAM: %s MB frei"

    const-string v7, "RAM: %s MB libres"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 134
    :pswitch_1dd
    move-object v2, p1

    const-string v8, "\u041d\u0435\u0442 \u043d\u0435\u0434\u0430\u0432\u043d\u0438\u0445 \u044d\u043b\u0435\u043c\u0435\u043d\u0442\u043e\u0432"

    const-string v9, "Aucun \u00e9l\u00e9ment r\u00e9cent"

    const-string v3, "Son kullan\u0131lan \u00f6\u011fe yok"

    const-string v4, "\u6700\u8fd1\u4f7f\u7528\u3057\u305f\u9805\u76ee\u306f\u3042\u308a\u307e\u305b\u3093"

    const-string v5, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0639\u0646\u0627\u0635\u0631 \u062d\u062f\u064a\u062b\u0629"

    const-string v6, "Keine zuletzt verwendeten Elemente"

    const-string v7, "No hay elementos recientes"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 125
    :pswitch_1f1
    move-object v2, p1

    const-string v8, "\u041f\u0430\u043c\u044f\u0442\u044c. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u0438 \u0443\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0439\u0442\u0435, \u0447\u0442\u043e\u0431\u044b \u0437\u0430\u043a\u0440\u044b\u0442\u044c \u0432\u0441\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f"

    const-string v9, "M\u00e9moire. Appuyez longuement pour fermer toutes les applications"

    const-string v3, "Bellek. T\u00fcm uygulamalar\u0131 kapatmak i\u00e7in dokunup bas\u0131l\u0131 tutun"

    const-string v4, "\u30e1\u30e2\u30ea\u3002\u9577\u62bc\u3057\u3057\u3066\u3059\u3079\u3066\u306e\u30a2\u30d7\u30ea\u3092\u9589\u3058\u307e\u3059"

    const-string v5, "\u0627\u0644\u0630\u0627\u0643\u0631\u0629. \u0627\u0644\u0645\u0633 \u0645\u0637\u0648\u0651\u0644\u0627\u064b \u0644\u0625\u063a\u0644\u0627\u0642 \u0643\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a"

    const-string v6, "Arbeitsspeicher. Gedr\u00fcckt halten, um alle Apps zu schlie\u00dfen"

    const-string v7, "Memoria. Mant\u00e9n pulsado para cerrar todas las aplicaciones"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 116
    :pswitch_205
    move-object v2, p1

    const-string v8, "%s. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u0438 \u0443\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0439\u0442\u0435, \u0447\u0442\u043e\u0431\u044b \u0434\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0432 \u0438\u0437\u0431\u0440\u0430\u043d\u043d\u043e\u0435 \u0438\u043b\u0438 \u0443\u0434\u0430\u043b\u0438\u0442\u044c \u0438\u0437 \u043d\u0435\u0433\u043e"

    const-string v9, "%s. Appuyez longuement pour ajouter aux favoris ou en retirer"

    const-string v3, "%s. Favorilere eklemek veya favorilerden kald\u0131rmak i\u00e7in dokunup bas\u0131l\u0131 tutun"

    const-string v4, "%s\u3002\u9577\u62bc\u3057\u3057\u3066\u304a\u6c17\u306b\u5165\u308a\u306b\u8ffd\u52a0\u307e\u305f\u306f\u304a\u6c17\u306b\u5165\u308a\u304b\u3089\u524a\u9664\u3057\u307e\u3059"

    const-string v5, "%s. \u0627\u0644\u0645\u0633 \u0645\u0637\u0648\u0651\u0644\u0627\u064b \u0644\u0644\u0625\u0636\u0627\u0641\u0629 \u0625\u0644\u0649 \u0627\u0644\u0645\u0641\u0636\u0644\u0629 \u0623\u0648 \u0627\u0644\u0625\u0632\u0627\u0644\u0629 \u0645\u0646\u0647\u0627"

    const-string v6, "%s. Zum Hinzuf\u00fcgen oder Entfernen aus den Favoriten gedr\u00fcckt halten"

    const-string v7, "%s. Mant\u00e9n pulsado para a\u00f1adir a favoritos o eliminar de favoritos"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 107
    :pswitch_219
    move-object v2, p1

    const-string v8, "\u0420\u0430\u0437\u0434\u0435\u043b\u0435\u043d\u0438\u0435 \u044d\u043a\u0440\u0430\u043d\u0430. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u0438\u043b\u0438 \u043f\u0435\u0440\u0435\u0442\u0430\u0449\u0438\u0442\u0435 \u043d\u0430 \u0434\u0440\u0443\u0433\u043e\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435"

    const-string v9, "\u00c9cran partag\u00e9. Appuyez, ou faites glisser sur une autre application"

    const-string v3, "B\u00f6l\u00fcnm\u00fc\u015f ekran. Dokunun veya ba\u015fka bir uygulaman\u0131n \u00fczerine s\u00fcr\u00fckleyin"

    const-string v4, "\u5206\u5272\u753b\u9762\u3002\u30bf\u30c3\u30d7\u3059\u308b\u304b\u3001\u5225\u306e\u30a2\u30d7\u30ea\u306e\u4e0a\u306b\u30c9\u30e9\u30c3\u30b0\u3057\u3066\u304f\u3060\u3055\u3044"

    const-string v5, "\u062a\u0642\u0633\u064a\u0645 \u0627\u0644\u0634\u0627\u0634\u0629. \u0627\u0646\u0642\u0631 \u0623\u0648 \u0627\u0633\u062d\u0628 \u0625\u0644\u0649 \u062a\u0637\u0628\u064a\u0642 \u0622\u062e\u0631"

    const-string v6, "Geteilter Bildschirm. Tippen oder auf eine andere App ziehen"

    const-string v7, "Pantalla dividida. Toca o arrastra sobre otra aplicaci\u00f3n"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 98
    :pswitch_22d
    move-object v2, p1

    const-string v8, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v9, "Termin\u00e9"

    const-string v3, "Bitti"

    const-string v4, "\u5b8c\u4e86"

    const-string v5, "\u062a\u0645"

    const-string v6, "Fertig"

    const-string v7, "Hecho"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 89
    :pswitch_241
    move-object v2, p1

    const-string v8, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u043f\u0440\u0438\u043d\u0443\u0434\u0438\u0442\u0435\u043b\u044c\u043d\u043e"

    const-string v9, "Forcer l\'arr\u00eat"

    const-string v3, "Durmaya zorla"

    const-string v4, "\u5f37\u5236\u505c\u6b62"

    const-string v5, "\u0641\u0631\u0636 \u0627\u0644\u0625\u064a\u0642\u0627\u0641"

    const-string v6, "Stopp erzwingen"

    const-string v7, "Forzar detenci\u00f3n"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 80
    :pswitch_255
    move-object v2, p1

    const-string v8, "\u041e \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0438"

    const-string v9, "Infos sur l\'application"

    const-string v3, "Uygulama bilgileri"

    const-string v4, "\u30a2\u30d7\u30ea\u60c5\u5831"

    const-string v5, "\u0645\u0639\u0644\u0648\u0645\u0627\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    const-string v6, "App-Info"

    const-string v7, "Informaci\u00f3n de la aplicaci\u00f3n"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 71
    :pswitch_269
    move-object v2, p1

    const-string v8, "\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u044c \u0438\u043b\u0438 \u0441\u043a\u0440\u044b\u0442\u044c \u043f\u0440\u0435\u0434\u043f\u0440\u043e\u0441\u043c\u043e\u0442\u0440"

    const-string v9, "Afficher ou masquer l\'aper\u00e7u"

    const-string v3, "\u00d6nizlemeyi g\u00f6ster veya gizle"

    const-string v4, "\u30d7\u30ec\u30d3\u30e5\u30fc\u306e\u8868\u793a\u3068\u975e\u8868\u793a\u3092\u5207\u308a\u66ff\u3048"

    const-string v5, "\u0625\u0638\u0647\u0627\u0631 \u0627\u0644\u0645\u0639\u0627\u064a\u0646\u0629 \u0623\u0648 \u0625\u062e\u0641\u0627\u0624\u0647\u0627"

    const-string v6, "Vorschau ein- oder ausblenden"

    const-string v7, "Mostrar u ocultar la vista previa"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 62
    :pswitch_27d
    move-object v2, p1

    const-string v8, "\u041f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u044b"

    const-string v9, "Options"

    const-string v3, "Se\u00e7enekler"

    const-string v4, "\u30aa\u30d7\u30b7\u30e7\u30f3"

    const-string v5, "\u0627\u0644\u062e\u064a\u0627\u0631\u0627\u062a"

    const-string v6, "Optionen"

    const-string v7, "Opciones"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 53
    :pswitch_291
    move-object v2, p1

    const-string v8, "\u0418\u0437\u0431\u0440\u0430\u043d\u043d\u043e\u0435"

    const-string v9, "Favori"

    const-string v3, "Favori"

    const-string v4, "\u304a\u6c17\u306b\u5165\u308a"

    const-string v5, "\u0627\u0644\u0645\u0641\u0636\u0644\u0629"

    const-string v6, "Favorit"

    const-string v7, "Favorito"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 44
    :pswitch_2a5
    move-object v2, p1

    const-string v8, "\u0417\u0430\u043a\u0440\u0435\u043f\u0438\u0442\u044c \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435"

    const-string v9, "\u00c9pingler cette application"

    const-string v3, "Bu uygulamay\u0131 sabitle"

    const-string v4, "\u3053\u306e\u30a2\u30d7\u30ea\u3092\u56fa\u5b9a"

    const-string v5, "\u062a\u062b\u0628\u064a\u062a \u0647\u0630\u0627 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    const-string v6, "Diese App anheften"

    const-string v7, "Fijar esta aplicaci\u00f3n"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 35
    :pswitch_2b9
    move-object v2, p1

    const-string v8, "\u041f\u043e\u0441\u043b\u0435 \u0437\u0430\u043a\u0440\u044b\u0442\u0438\u044f \u0441\u043f\u0438\u0441\u043a\u0430 \u043d\u0435\u0434\u0430\u0432\u043d\u0438\u0445 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439 \u043e\u0442\u043a\u0440\u043e\u0435\u0442\u0441\u044f %s"

    const-string v9, "%s s\'ouvrira \u00e0 la fermeture des applis r\u00e9centes"

    const-string v3, "Son uygulamalar kapand\u0131\u011f\u0131nda %s a\u00e7\u0131lacak"

    const-string v4, "\u5c65\u6b74\u753b\u9762\u3092\u9589\u3058\u308b\u3068\u300c%s\u300d\u304c\u958b\u304d\u307e\u3059"

    const-string v5, "\u0633\u064a\u062a\u0645 \u0641\u062a\u062d \u2068%s\u2069 \u0628\u0639\u062f \u0625\u063a\u0644\u0627\u0642 \u0634\u0627\u0634\u0629 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0623\u062e\u064a\u0631\u0629"

    const-string v6, "%s wird nach dem Schlie\u00dfen der \u00dcbersicht ge\u00f6ffnet"

    const-string v7, "Se abrir\u00e1 %s al cerrar la vista de recientes"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 26
    :pswitch_2cd
    move-object v2, p1

    const-string v8, "\u0417\u0430\u043f\u0443\u0441\u043a \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    const-string v9, "Ouverture de l\'application annul\u00e9e"

    const-string v3, "Uygulaman\u0131n a\u00e7\u0131lmas\u0131 iptal edildi"

    const-string v4, "\u30a2\u30d7\u30ea\u306e\u8d77\u52d5\u3092\u30ad\u30e3\u30f3\u30bb\u30eb\u3057\u307e\u3057\u305f"

    const-string v5, "\u062a\u0645 \u0625\u0644\u063a\u0627\u0621 \u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    const-string v6, "App-Start abgebrochen"

    const-string v7, "Se cancel\u00f3 la apertura de la aplicaci\u00f3n"

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 17
    :pswitch_2e1
    move-object v2, p1

    const-string v8, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043d\u0435\u0434\u0430\u0432\u043d\u0438\u0445 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b. \u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u043f\u043e\u043f\u044b\u0442\u043a\u0443."

    const-string v9, "Les param\u00e8tres des applis r\u00e9centes ne sont pas disponibles. R\u00e9essayez."

    const-string v3, "Son uygulama ayarlar\u0131na eri\u015filemiyor. Tekrar deneyin."

    const-string v4, "\u5c65\u6b74\u753b\u9762\u306e\u8a2d\u5b9a\u3092\u53d6\u5f97\u3067\u304d\u307e\u305b\u3093\u3002\u3082\u3046\u4e00\u5ea6\u304a\u8a66\u3057\u304f\u3060\u3055\u3044\u3002"

    const-string v5, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0623\u062e\u064a\u0631\u0629 \u063a\u064a\u0631 \u0645\u062a\u0627\u062d\u0629. \u062d\u0627\u0648\u0644 \u0645\u062c\u062f\u062f\u064b\u0627."

    const-string v6, "Die Einstellungen der \u00dcbersicht sind nicht verf\u00fcgbar. Versuche es erneut."

    const-string v7, "Los ajustes de aplicaciones recientes no est\u00e1n disponibles. Int\u00e9ntalo de nuevo."

    invoke-static/range {v1 .. v9}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_2f6
    .sparse-switch
        -0x7953e588 -> :sswitch_118
        -0x78262e08 -> :sswitch_10d
        -0x6894b73c -> :sswitch_103
        -0x6711462f -> :sswitch_f8
        -0x61d3e177 -> :sswitch_ed
        -0x5b7a5586 -> :sswitch_e2
        -0x578177e0 -> :sswitch_d7
        -0x5285cbab -> :sswitch_cd
        -0x358eacaf -> :sswitch_c2
        -0x1d0473a7 -> :sswitch_b7
        -0x1a9f44ac -> :sswitch_ab
        -0xf64c83f -> :sswitch_9f
        0x2097a2 -> :sswitch_93
        0x18bf1e7e -> :sswitch_88
        0x1acf6d9a -> :sswitch_7c
        0x427c2dbc -> :sswitch_71
        0x428f4fea -> :sswitch_66
        0x45f96b6d -> :sswitch_5b
        0x5edc6ef2 -> :sswitch_4f
        0x63e87cde -> :sswitch_43
        0x7787df40 -> :sswitch_39
        0x7b2a8389 -> :sswitch_2d
        0x7b626437 -> :sswitch_21
    .end sparse-switch

    :pswitch_data_354
    .packed-switch 0x0
        :pswitch_2e1
        :pswitch_2cd
        :pswitch_2b9
        :pswitch_2a5
        :pswitch_291
        :pswitch_27d
        :pswitch_269
        :pswitch_255
        :pswitch_241
        :pswitch_22d
        :pswitch_219
        :pswitch_205
        :pswitch_1f1
        :pswitch_1dd
        :pswitch_1c9
        :pswitch_1b5
        :pswitch_1a1
        :pswitch_18d
        :pswitch_179
        :pswitch_165
        :pswitch_151
        :pswitch_13d
        :pswitch_129
    .end packed-switch
.end method

.method private static pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 229
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_5a

    :cond_7
    goto :goto_4e

    :sswitch_8
    const-string v0, "tr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x0

    goto :goto_4f

    :sswitch_12
    const-string v0, "ru"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x5

    goto :goto_4f

    :sswitch_1c
    const-string v0, "ja"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x1

    goto :goto_4f

    :sswitch_26
    const-string v0, "fr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x6

    goto :goto_4f

    :sswitch_30
    const-string v0, "es"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x4

    goto :goto_4f

    :sswitch_3a
    const-string v0, "de"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x3

    goto :goto_4f

    :sswitch_44
    const-string v0, "ar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x2

    goto :goto_4f

    :goto_4e
    const/4 p0, -0x1

    :goto_4f
    packed-switch p0, :pswitch_data_78

    .line 237
    return-object p1

    .line 236
    :pswitch_53
    return-object p8

    .line 235
    :pswitch_54
    return-object p7

    .line 234
    :pswitch_55
    return-object p6

    .line 233
    :pswitch_56
    return-object p5

    .line 232
    :pswitch_57
    return-object p4

    .line 231
    :pswitch_58
    return-object p3

    .line 230
    :pswitch_59
    return-object p2

    :sswitch_data_5a
    .sparse-switch
        0xc31 -> :sswitch_44
        0xc81 -> :sswitch_3a
        0xcae -> :sswitch_30
        0xccc -> :sswitch_26
        0xd37 -> :sswitch_1c
        0xe43 -> :sswitch_12
        0xe7e -> :sswitch_8
    .end sparse-switch

    :pswitch_data_78
    .packed-switch 0x0
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
    .end packed-switch
.end method
