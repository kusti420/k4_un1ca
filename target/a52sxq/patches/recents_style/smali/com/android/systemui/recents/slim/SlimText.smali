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
    .registers 11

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

    sparse-switch p0, :sswitch_data_2aa

    :cond_1f
    goto/16 :goto_117

    :sswitch_21
    const-string p0, "Force stop"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 v0, 0x7

    goto/16 :goto_118

    :sswitch_2c
    const-string p0, "RAM: %s MB free"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0xd

    goto/16 :goto_118

    :sswitch_38
    const-string p0, "Recents settings unavailable. Try again."

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    goto/16 :goto_118

    :sswitch_42
    const-string p0, "%s closed"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0xe

    goto/16 :goto_118

    :sswitch_4e
    const-string p0, "Open another app to split the screen with"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0xf

    goto/16 :goto_118

    :sswitch_5a
    const-string p0, "Cancelled app launch"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 v0, 0x1

    goto/16 :goto_118

    :sswitch_65
    const-string p0, "%s. Touch and hold to add to or remove from favourites"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0xa

    goto/16 :goto_118

    :sswitch_71
    const-string p0, "App info"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 v0, 0x6

    goto/16 :goto_118

    :sswitch_7c
    const-string p0, "Pin this app"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 v0, 0x3

    goto/16 :goto_118

    :sswitch_87
    const-string p0, "No recent items"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0xc

    goto/16 :goto_118

    :sswitch_93
    const-string p0, "Options"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 v0, 0x4

    goto/16 :goto_118

    :sswitch_9e
    const-string p0, "Done"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x8

    goto/16 :goto_118

    :sswitch_aa
    const-string p0, "Unpin the screen to view recents"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x15

    goto/16 :goto_118

    :sswitch_b6
    const-string p0, "Split screen is not available"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x11

    goto :goto_118

    :sswitch_c1
    const-string p0, "Content hidden"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x13

    goto :goto_118

    :sswitch_cc
    const-string p0, "Show or hide the preview"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 v0, 0x5

    goto :goto_118

    :sswitch_d6
    const-string p0, "Split screen. Tap, or drag onto another app"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x9

    goto :goto_118

    :sswitch_e1
    const-string p0, "Memory. Touch and hold to close all apps"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0xb

    goto :goto_118

    :sswitch_ec
    const-string p0, "Unlock your device to view recents"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x14

    goto :goto_118

    :sswitch_f7
    const-string p0, "Screen pinning is not available"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x12

    goto :goto_118

    :sswitch_102
    const-string p0, "Launch %s after closing recents"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 v0, 0x2

    goto :goto_118

    :sswitch_10c
    const-string p0, "App does not support split screen"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/16 v0, 0x10

    goto :goto_118

    :goto_117
    const/4 v0, -0x1

    :goto_118
    packed-switch v0, :pswitch_data_304

    .line 192
    move-object v2, p1

    return-object v2

    .line 185
    :pswitch_11d
    const-string v7, "Deja de fijar la pantalla para ver las aplicaciones recientes"

    const-string v8, "\u041e\u0442\u043a\u0440\u0435\u043f\u0438\u0442\u0435 \u044d\u043a\u0440\u0430\u043d \u0434\u043b\u044f \u043f\u0440\u043e\u0441\u043c\u043e\u0442\u0440\u0430 \u043d\u0435\u0434\u0430\u0432\u043d\u0438\u0445 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439"

    const-string v3, "Son uygulamalar\u0131 g\u00f6rmek i\u00e7in ekran sabitlemeyi kald\u0131r\u0131n"

    const-string v4, "\u6700\u8fd1\u4f7f\u3063\u305f\u30a2\u30d7\u30ea\u3092\u8868\u793a\u3059\u308b\u306b\u306f\u753b\u9762\u56fa\u5b9a\u3092\u89e3\u9664\u3057\u3066\u304f\u3060\u3055\u3044"

    const-string v5, "\u0623\u0644\u063a\u0650 \u062a\u062b\u0628\u064a\u062a \u0627\u0644\u0634\u0627\u0634\u0629 \u0644\u0639\u0631\u0636 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0623\u062e\u064a\u0631\u0629"

    const-string v6, "Bildschirmfixierung aufheben, um die zuletzt verwendeten Apps anzuzeigen"

    move-object v2, p1

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 177
    :pswitch_12f
    move-object v2, p1

    const-string v7, "Desbloquea el dispositivo para ver las aplicaciones recientes"

    const-string v8, "\u0420\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u0443\u0439\u0442\u0435 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e \u0434\u043b\u044f \u043f\u0440\u043e\u0441\u043c\u043e\u0442\u0440\u0430 \u043d\u0435\u0434\u0430\u0432\u043d\u0438\u0445 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439"

    const-string v3, "Son uygulamalar\u0131 g\u00f6rmek i\u00e7in cihaz\u0131n\u0131z\u0131n kilidini a\u00e7\u0131n"

    const-string v4, "\u6700\u8fd1\u4f7f\u3063\u305f\u30a2\u30d7\u30ea\u3092\u8868\u793a\u3059\u308b\u306b\u306f\u7aef\u672b\u306e\u30ed\u30c3\u30af\u3092\u89e3\u9664\u3057\u3066\u304f\u3060\u3055\u3044"

    const-string v5, "\u0627\u0641\u062a\u062d \u0642\u0641\u0644 \u0627\u0644\u062c\u0647\u0627\u0632 \u0644\u0639\u0631\u0636 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0623\u062e\u064a\u0631\u0629"

    const-string v6, "Ger\u00e4t entsperren, um die zuletzt verwendeten Apps anzuzeigen"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 169
    :pswitch_141
    move-object v2, p1

    const-string v7, "Contenido oculto"

    const-string v8, "\u0421\u043e\u0434\u0435\u0440\u0436\u0438\u043c\u043e\u0435 \u0441\u043a\u0440\u044b\u0442\u043e"

    const-string v3, "\u0130\u00e7erik gizlendi"

    const-string v4, "\u30b3\u30f3\u30c6\u30f3\u30c4\u306f\u975e\u8868\u793a\u3067\u3059"

    const-string v5, "\u0627\u0644\u0645\u062d\u062a\u0648\u0649 \u0645\u062e\u0641\u064a"

    const-string v6, "Inhalt ausgeblendet"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 161
    :pswitch_153
    move-object v2, p1

    const-string v7, "La fijaci\u00f3n de pantalla no est\u00e1 disponible"

    const-string v8, "\u0417\u0430\u043a\u0440\u0435\u043f\u043b\u0435\u043d\u0438\u0435 \u044d\u043a\u0440\u0430\u043d\u0430 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e"

    const-string v3, "Ekran sabitleme kullan\u0131lam\u0131yor"

    const-string v4, "\u753b\u9762\u56fa\u5b9a\u306f\u5229\u7528\u3067\u304d\u307e\u305b\u3093"

    const-string v5, "\u062a\u062b\u0628\u064a\u062a \u0627\u0644\u0634\u0627\u0634\u0629 \u063a\u064a\u0631 \u0645\u062a\u0627\u062d"

    const-string v6, "Bildschirmfixierung nicht verf\u00fcgbar"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 153
    :pswitch_165
    move-object v2, p1

    const-string v7, "La pantalla dividida no est\u00e1 disponible"

    const-string v8, "\u0420\u0430\u0437\u0434\u0435\u043b\u0435\u043d\u0438\u0435 \u044d\u043a\u0440\u0430\u043d\u0430 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e"

    const-string v3, "B\u00f6l\u00fcnm\u00fc\u015f ekran kullan\u0131lam\u0131yor"

    const-string v4, "\u5206\u5272\u753b\u9762\u306f\u5229\u7528\u3067\u304d\u307e\u305b\u3093"

    const-string v5, "\u062a\u0642\u0633\u064a\u0645 \u0627\u0644\u0634\u0627\u0634\u0629 \u063a\u064a\u0631 \u0645\u062a\u0627\u062d"

    const-string v6, "Geteilter Bildschirm nicht verf\u00fcgbar"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 145
    :pswitch_177
    move-object v2, p1

    const-string v7, "La aplicaci\u00f3n no admite la pantalla dividida"

    const-string v8, "\u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u043d\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u0442 \u0440\u0430\u0437\u0434\u0435\u043b\u0435\u043d\u0438\u0435 \u044d\u043a\u0440\u0430\u043d\u0430"

    const-string v3, "Uygulama b\u00f6l\u00fcnm\u00fc\u015f ekran\u0131 desteklemiyor"

    const-string v4, "\u3053\u306e\u30a2\u30d7\u30ea\u306f\u5206\u5272\u753b\u9762\u306b\u5bfe\u5fdc\u3057\u3066\u3044\u307e\u305b\u3093"

    const-string v5, "\u0644\u0627 \u064a\u062f\u0639\u0645 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u062a\u0642\u0633\u064a\u0645 \u0627\u0644\u0634\u0627\u0634\u0629"

    const-string v6, "Diese App unterst\u00fctzt den geteilten Bildschirm nicht"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 137
    :pswitch_189
    move-object v2, p1

    const-string v7, "Abre otra aplicaci\u00f3n para dividir la pantalla"

    const-string v8, "\u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u043e\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0434\u043b\u044f \u0440\u0430\u0437\u0434\u0435\u043b\u0435\u043d\u0438\u044f \u044d\u043a\u0440\u0430\u043d\u0430"

    const-string v3, "Ekran\u0131 b\u00f6lmek i\u00e7in ba\u015fka bir uygulama a\u00e7\u0131n"

    const-string v4, "\u753b\u9762\u5206\u5272\u3059\u308b\u5225\u306e\u30a2\u30d7\u30ea\u3092\u958b\u3044\u3066\u304f\u3060\u3055\u3044"

    const-string v5, "\u0627\u0641\u062a\u062d \u062a\u0637\u0628\u064a\u0642\u064b\u0627 \u0622\u062e\u0631 \u0644\u062a\u0642\u0633\u064a\u0645 \u0627\u0644\u0634\u0627\u0634\u0629 \u0645\u0639\u0647"

    const-string v6, "Eine weitere App \u00f6ffnen, um den Bildschirm zu teilen"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 129
    :pswitch_19b
    move-object v2, p1

    const-string v7, "Se ha cerrado %s"

    const-string v8, "\u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 %s \u0437\u0430\u043a\u0440\u044b\u0442\u043e"

    const-string v3, "%s kapat\u0131ld\u0131"

    const-string v4, "%s\u3092\u9589\u3058\u307e\u3057\u305f"

    const-string v5, "\u062a\u0645 \u0625\u063a\u0644\u0627\u0642 %s"

    const-string v6, "%s geschlossen"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 121
    :pswitch_1ad
    move-object v2, p1

    const-string v7, "RAM: %s MB libres"

    const-string v8, "\u041e\u0417\u0423: \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e %s \u041c\u0411"

    const-string v3, "RAM: %s MB bo\u015f"

    const-string v4, "RAM\u306e\u7a7a\u304d\u5bb9\u91cf\u306f%s MB"

    const-string v5, "\u0630\u0627\u0643\u0631\u0629 RAM \u0627\u0644\u0645\u062a\u0627\u062d\u0629: %s \u0645\u064a\u063a\u0627\u0628\u0627\u064a\u062a"

    const-string v6, "RAM: %s MB frei"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 113
    :pswitch_1bf
    move-object v2, p1

    const-string v7, "No hay elementos recientes"

    const-string v8, "\u041d\u0435\u0442 \u043d\u0435\u0434\u0430\u0432\u043d\u0438\u0445 \u044d\u043b\u0435\u043c\u0435\u043d\u0442\u043e\u0432"

    const-string v3, "Son kullan\u0131lan \u00f6\u011fe yok"

    const-string v4, "\u6700\u8fd1\u4f7f\u7528\u3057\u305f\u9805\u76ee\u306f\u3042\u308a\u307e\u305b\u3093"

    const-string v5, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0639\u0646\u0627\u0635\u0631 \u062d\u062f\u064a\u062b\u0629"

    const-string v6, "Keine zuletzt verwendeten Elemente"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 105
    :pswitch_1d1
    move-object v2, p1

    const-string v7, "Memoria. Mant\u00e9n pulsado para cerrar todas las aplicaciones"

    const-string v8, "\u041f\u0430\u043c\u044f\u0442\u044c. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u0438 \u0443\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0439\u0442\u0435, \u0447\u0442\u043e\u0431\u044b \u0437\u0430\u043a\u0440\u044b\u0442\u044c \u0432\u0441\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f"

    const-string v3, "Bellek. T\u00fcm uygulamalar\u0131 kapatmak i\u00e7in dokunup bas\u0131l\u0131 tutun"

    const-string v4, "\u30e1\u30e2\u30ea\u3002\u9577\u62bc\u3057\u3057\u3066\u3059\u3079\u3066\u306e\u30a2\u30d7\u30ea\u3092\u9589\u3058\u307e\u3059"

    const-string v5, "\u0627\u0644\u0630\u0627\u0643\u0631\u0629. \u0627\u0644\u0645\u0633 \u0645\u0637\u0648\u0651\u0644\u0627\u064b \u0644\u0625\u063a\u0644\u0627\u0642 \u0643\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a"

    const-string v6, "Arbeitsspeicher. Gedr\u00fcckt halten, um alle Apps zu schlie\u00dfen"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 97
    :pswitch_1e3
    move-object v2, p1

    const-string v7, "%s. Mant\u00e9n pulsado para a\u00f1adir a favoritos o eliminar de favoritos"

    const-string v8, "%s. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u0438 \u0443\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0439\u0442\u0435, \u0447\u0442\u043e\u0431\u044b \u0434\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0432 \u0438\u0437\u0431\u0440\u0430\u043d\u043d\u043e\u0435 \u0438\u043b\u0438 \u0443\u0434\u0430\u043b\u0438\u0442\u044c \u0438\u0437 \u043d\u0435\u0433\u043e"

    const-string v3, "%s. Favorilere eklemek veya favorilerden kald\u0131rmak i\u00e7in dokunup bas\u0131l\u0131 tutun"

    const-string v4, "%s\u3002\u9577\u62bc\u3057\u3057\u3066\u304a\u6c17\u306b\u5165\u308a\u306b\u8ffd\u52a0\u307e\u305f\u306f\u304a\u6c17\u306b\u5165\u308a\u304b\u3089\u524a\u9664\u3057\u307e\u3059"

    const-string v5, "%s. \u0627\u0644\u0645\u0633 \u0645\u0637\u0648\u0651\u0644\u0627\u064b \u0644\u0644\u0625\u0636\u0627\u0641\u0629 \u0625\u0644\u0649 \u0627\u0644\u0645\u0641\u0636\u0644\u0629 \u0623\u0648 \u0627\u0644\u0625\u0632\u0627\u0644\u0629 \u0645\u0646\u0647\u0627"

    const-string v6, "%s. Zum Hinzuf\u00fcgen oder Entfernen aus den Favoriten gedr\u00fcckt halten"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 89
    :pswitch_1f5
    move-object v2, p1

    const-string v7, "Pantalla dividida. Toca o arrastra sobre otra aplicaci\u00f3n"

    const-string v8, "\u0420\u0430\u0437\u0434\u0435\u043b\u0435\u043d\u0438\u0435 \u044d\u043a\u0440\u0430\u043d\u0430. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u0438\u043b\u0438 \u043f\u0435\u0440\u0435\u0442\u0430\u0449\u0438\u0442\u0435 \u043d\u0430 \u0434\u0440\u0443\u0433\u043e\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435"

    const-string v3, "B\u00f6l\u00fcnm\u00fc\u015f ekran. Dokunun veya ba\u015fka bir uygulaman\u0131n \u00fczerine s\u00fcr\u00fckleyin"

    const-string v4, "\u5206\u5272\u753b\u9762\u3002\u30bf\u30c3\u30d7\u3059\u308b\u304b\u3001\u5225\u306e\u30a2\u30d7\u30ea\u306e\u4e0a\u306b\u30c9\u30e9\u30c3\u30b0\u3057\u3066\u304f\u3060\u3055\u3044"

    const-string v5, "\u062a\u0642\u0633\u064a\u0645 \u0627\u0644\u0634\u0627\u0634\u0629. \u0627\u0646\u0642\u0631 \u0623\u0648 \u0627\u0633\u062d\u0628 \u0625\u0644\u0649 \u062a\u0637\u0628\u064a\u0642 \u0622\u062e\u0631"

    const-string v6, "Geteilter Bildschirm. Tippen oder auf eine andere App ziehen"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 81
    :pswitch_207
    move-object v2, p1

    const-string v7, "Hecho"

    const-string v8, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v3, "Bitti"

    const-string v4, "\u5b8c\u4e86"

    const-string v5, "\u062a\u0645"

    const-string v6, "Fertig"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 73
    :pswitch_219
    move-object v2, p1

    const-string v7, "Forzar detenci\u00f3n"

    const-string v8, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u043f\u0440\u0438\u043d\u0443\u0434\u0438\u0442\u0435\u043b\u044c\u043d\u043e"

    const-string v3, "Durmaya zorla"

    const-string v4, "\u5f37\u5236\u505c\u6b62"

    const-string v5, "\u0641\u0631\u0636 \u0627\u0644\u0625\u064a\u0642\u0627\u0641"

    const-string v6, "Stopp erzwingen"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 65
    :pswitch_22b
    move-object v2, p1

    const-string v7, "Informaci\u00f3n de la aplicaci\u00f3n"

    const-string v8, "\u041e \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0438"

    const-string v3, "Uygulama bilgileri"

    const-string v4, "\u30a2\u30d7\u30ea\u60c5\u5831"

    const-string v5, "\u0645\u0639\u0644\u0648\u0645\u0627\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    const-string v6, "App-Info"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 57
    :pswitch_23d
    move-object v2, p1

    const-string v7, "Mostrar u ocultar la vista previa"

    const-string v8, "\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u044c \u0438\u043b\u0438 \u0441\u043a\u0440\u044b\u0442\u044c \u043f\u0440\u0435\u0434\u043f\u0440\u043e\u0441\u043c\u043e\u0442\u0440"

    const-string v3, "\u00d6nizlemeyi g\u00f6ster veya gizle"

    const-string v4, "\u30d7\u30ec\u30d3\u30e5\u30fc\u306e\u8868\u793a\u3068\u975e\u8868\u793a\u3092\u5207\u308a\u66ff\u3048"

    const-string v5, "\u0625\u0638\u0647\u0627\u0631 \u0627\u0644\u0645\u0639\u0627\u064a\u0646\u0629 \u0623\u0648 \u0625\u062e\u0641\u0627\u0624\u0647\u0627"

    const-string v6, "Vorschau ein- oder ausblenden"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 49
    :pswitch_24f
    move-object v2, p1

    const-string v7, "Opciones"

    const-string v8, "\u041f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u044b"

    const-string v3, "Se\u00e7enekler"

    const-string v4, "\u30aa\u30d7\u30b7\u30e7\u30f3"

    const-string v5, "\u0627\u0644\u062e\u064a\u0627\u0631\u0627\u062a"

    const-string v6, "Optionen"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 41
    :pswitch_261
    move-object v2, p1

    const-string v7, "Fijar esta aplicaci\u00f3n"

    const-string v8, "\u0417\u0430\u043a\u0440\u0435\u043f\u0438\u0442\u044c \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435"

    const-string v3, "Bu uygulamay\u0131 sabitle"

    const-string v4, "\u3053\u306e\u30a2\u30d7\u30ea\u3092\u56fa\u5b9a"

    const-string v5, "\u062a\u062b\u0628\u064a\u062a \u0647\u0630\u0627 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    const-string v6, "Diese App anheften"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 33
    :pswitch_273
    move-object v2, p1

    const-string v7, "Se abrir\u00e1 %s al cerrar la vista de recientes"

    const-string v8, "\u041f\u043e\u0441\u043b\u0435 \u0437\u0430\u043a\u0440\u044b\u0442\u0438\u044f \u0441\u043f\u0438\u0441\u043a\u0430 \u043d\u0435\u0434\u0430\u0432\u043d\u0438\u0445 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439 \u043e\u0442\u043a\u0440\u043e\u0435\u0442\u0441\u044f %s"

    const-string v3, "Son uygulamalar kapand\u0131\u011f\u0131nda %s a\u00e7\u0131lacak"

    const-string v4, "\u5c65\u6b74\u753b\u9762\u3092\u9589\u3058\u308b\u3068\u300c%s\u300d\u304c\u958b\u304d\u307e\u3059"

    const-string v5, "\u0633\u064a\u062a\u0645 \u0641\u062a\u062d \u2068%s\u2069 \u0628\u0639\u062f \u0625\u063a\u0644\u0627\u0642 \u0634\u0627\u0634\u0629 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0623\u062e\u064a\u0631\u0629"

    const-string v6, "%s wird nach dem Schlie\u00dfen der \u00dcbersicht ge\u00f6ffnet"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 25
    :pswitch_285
    move-object v2, p1

    const-string v7, "Se cancel\u00f3 la apertura de la aplicaci\u00f3n"

    const-string v8, "\u0417\u0430\u043f\u0443\u0441\u043a \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    const-string v3, "Uygulaman\u0131n a\u00e7\u0131lmas\u0131 iptal edildi"

    const-string v4, "\u30a2\u30d7\u30ea\u306e\u8d77\u52d5\u3092\u30ad\u30e3\u30f3\u30bb\u30eb\u3057\u307e\u3057\u305f"

    const-string v5, "\u062a\u0645 \u0625\u0644\u063a\u0627\u0621 \u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    const-string v6, "App-Start abgebrochen"

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 17
    :pswitch_297
    move-object v2, p1

    const-string v7, "Los ajustes de aplicaciones recientes no est\u00e1n disponibles. Int\u00e9ntalo de nuevo."

    const-string v8, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043d\u0435\u0434\u0430\u0432\u043d\u0438\u0445 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b. \u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u043f\u043e\u043f\u044b\u0442\u043a\u0443."

    const-string v3, "Son uygulama ayarlar\u0131na eri\u015filemiyor. Tekrar deneyin."

    const-string v4, "\u5c65\u6b74\u753b\u9762\u306e\u8a2d\u5b9a\u3092\u53d6\u5f97\u3067\u304d\u307e\u305b\u3093\u3002\u3082\u3046\u4e00\u5ea6\u304a\u8a66\u3057\u304f\u3060\u3055\u3044\u3002"

    const-string v5, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0623\u062e\u064a\u0631\u0629 \u063a\u064a\u0631 \u0645\u062a\u0627\u062d\u0629. \u062d\u0627\u0648\u0644 \u0645\u062c\u062f\u062f\u064b\u0627."

    const-string v6, "Die Einstellungen der \u00dcbersicht sind nicht verf\u00fcgbar. Versuche es erneut."

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimText;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_2aa
    .sparse-switch
        -0x78262e08 -> :sswitch_10c
        -0x6894b73c -> :sswitch_102
        -0x6711462f -> :sswitch_f7
        -0x61d3e177 -> :sswitch_ec
        -0x5b7a5586 -> :sswitch_e1
        -0x578177e0 -> :sswitch_d6
        -0x5285cbab -> :sswitch_cc
        -0x358eacaf -> :sswitch_c1
        -0x1a9f44ac -> :sswitch_b6
        -0xf64c83f -> :sswitch_aa
        0x2097a2 -> :sswitch_9e
        0x18bf1e7e -> :sswitch_93
        0x1acf6d9a -> :sswitch_87
        0x428f4fea -> :sswitch_7c
        0x45f96b6d -> :sswitch_71
        0x546fc8e9 -> :sswitch_65
        0x588db0e1 -> :sswitch_5a
        0x5edc6ef2 -> :sswitch_4e
        0x63e87cde -> :sswitch_42
        0x7787df40 -> :sswitch_38
        0x7b2a8389 -> :sswitch_2c
        0x7b626437 -> :sswitch_21
    .end sparse-switch

    :pswitch_data_304
    .packed-switch 0x0
        :pswitch_297
        :pswitch_285
        :pswitch_273
        :pswitch_261
        :pswitch_24f
        :pswitch_23d
        :pswitch_22b
        :pswitch_219
        :pswitch_207
        :pswitch_1f5
        :pswitch_1e3
        :pswitch_1d1
        :pswitch_1bf
        :pswitch_1ad
        :pswitch_19b
        :pswitch_189
        :pswitch_177
        :pswitch_165
        :pswitch_153
        :pswitch_141
        :pswitch_12f
        :pswitch_11d
    .end packed-switch
.end method

.method private static pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 198
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_50

    :cond_7
    goto :goto_44

    :sswitch_8
    const-string v0, "tr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x0

    goto :goto_45

    :sswitch_12
    const-string v0, "ru"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x5

    goto :goto_45

    :sswitch_1c
    const-string v0, "ja"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x1

    goto :goto_45

    :sswitch_26
    const-string v0, "es"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x4

    goto :goto_45

    :sswitch_30
    const-string v0, "de"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x3

    goto :goto_45

    :sswitch_3a
    const-string v0, "ar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x2

    goto :goto_45

    :goto_44
    const/4 p0, -0x1

    :goto_45
    packed-switch p0, :pswitch_data_6a

    .line 205
    return-object p1

    .line 204
    :pswitch_49
    return-object p7

    .line 203
    :pswitch_4a
    return-object p6

    .line 202
    :pswitch_4b
    return-object p5

    .line 201
    :pswitch_4c
    return-object p4

    .line 200
    :pswitch_4d
    return-object p3

    .line 199
    :pswitch_4e
    return-object p2

    nop

    :sswitch_data_50
    .sparse-switch
        0xc31 -> :sswitch_3a
        0xc81 -> :sswitch_30
        0xcae -> :sswitch_26
        0xd37 -> :sswitch_1c
        0xe43 -> :sswitch_12
        0xe7e -> :sswitch_8
    .end sparse-switch

    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
    .end packed-switch
.end method
