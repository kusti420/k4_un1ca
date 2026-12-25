package com.samsung.android.settings.extended.ui;

import java.util.HashMap;
import java.util.Map;

/** The path of an action in plain words, for the page (eight languages) and for the report (English). */
final class K4PathText {
    private static final String[] LANGUAGES = {"en","ar","de","es","ja","ru","tr","fr"};
    private static final Map<String,String[]> WORDS = new HashMap<>();
    // word|en|ar|de|es|ja|ru|tr|fr
    static final String TABLE =
        "text_scan|Text scan|مسح النص ضوئيًا|Textscan|Escaneo de texto|テキストスキャン|Сканирование текста|Metin tarama|Numérisation de texte\n"
        + "photo|Taking a photo|التقاط صورة|Foto aufnehmen|Hacer una foto|写真の撮影|Съёмка фото|Fotoğraf çekme|Prise de photo\n"
        + "camera_hal|Camera service, one picture|خدمة الكاميرا، صورة واحدة|Kameradienst, ein Bild|Servicio de cámara, una imagen|カメラサービス、1枚|Служба камеры, один снимок|Kamera hizmeti, tek görüntü|Service photo, une image\n"
        + "call_start|Starting a call|بدء مكالمة|Anruf starten|Iniciar una llamada|発信|Исходящий вызов|Arama başlatma|Lancement d’un appel\n"
        + "call_answer|Incoming call|مكالمة واردة|Eingehender Anruf|Llamada entrante|着信|Входящий вызов|Gelen arama|Appel entrant\n"
        + "call_end|Ending a call|إنهاء مكالمة|Anruf beenden|Finalizar una llamada|通話の終了|Завершение вызова|Aramayı sonlandırma|Fin d’un appel\n"
        + "audio_release|Sound after a call|الصوت بعد المكالمة|Ton nach einem Anruf|Sonido tras una llamada|通話後の音声|Звук после вызова|Arama sonrası ses|Son après un appel\n"
        + "bt_audio|Bluetooth media connection|اتصال Bluetooth للوسائط|Bluetooth-Medienverbindung|Conexión Bluetooth multimedia|Bluetoothメディア接続|Подключение Bluetooth для медиа|Bluetooth medya bağlantısı|Connexion Bluetooth multimédia\n"
        + "bt_call|Bluetooth call connection|اتصال Bluetooth للمكالمات|Bluetooth-Anrufverbindung|Conexión Bluetooth de llamadas|Bluetooth通話接続|Подключение Bluetooth для вызовов|Bluetooth arama bağlantısı|Connexion Bluetooth pour les appels\n"
        + "wifi|Wi-Fi connection|اتصال Wi-Fi|WLAN-Verbindung|Conexión Wi-Fi|Wi-Fi接続|Подключение Wi-Fi|Wi-Fi bağlantısı|Connexion Wi-Fi\n"
        + "nfc_on|Switching NFC on|تشغيل NFC|NFC einschalten|Activar NFC|NFCをオンにする|Включение NFC|NFC’yi açma|Activation du NFC\n"
        + "nfc_off|Switching NFC off|إيقاف NFC|NFC ausschalten|Desactivar NFC|NFCをオフにする|Выключение NFC|NFC’yi kapatma|Désactivation du NFC\n"
        + "install|Installing an app|تثبيت تطبيق|App-Installation|Instalar una aplicación|アプリのインストール|Установка приложения|Uygulama yükleme|Installation d’une application\n"
        + "unlock|Unlocking|فتح القفل|Entsperren|Desbloqueo|ロック解除|Разблокировка|Kilit açma|Déverrouillage\n"
        + "boot|Phone start|بدء تشغيل الهاتف|Telefonstart|Inicio del teléfono|端末の起動|Запуск телефона|Telefonun açılışı|Démarrage du téléphone\n"
        + "tap|button tapped|الضغط على الزر|Taste angetippt|botón pulsado|ボタンのタップ|нажатие кнопки|düğmeye dokunuldu|bouton touché\n"
        + "request|picture requested|طلب الصورة|Bild angefordert|imagen solicitada|撮影の要求|запрос снимка|görüntü istendi|image demandée\n"
        + "sequence|picture request sent|إرسال طلب الصورة|Bildanforderung gesendet|solicitud de imagen enviada|撮影要求の送信|запрос снимка отправлен|görüntü isteği gönderildi|demande d’image envoyée\n"
        + "accepted|request accepted|قبول الطلب|Anforderung angenommen|solicitud aceptada|要求の受け付け|запрос принят|istek kabul edildi|demande acceptée\n"
        + "capture_started|picture started|بدء الالتقاط|Aufnahme begonnen|captura iniciada|撮影の開始|съёмка началась|çekim başladı|capture commencée\n"
        + "captured|picture taken|تم الالتقاط|Aufnahme fertig|captura terminada|撮影の完了|снимок сделан|çekim bitti|capture terminée\n"
        + "image_sent|picture sent to the app|إرسال الصورة إلى التطبيق|Bild an die App gesendet|imagen enviada a la aplicación|アプリへの画像送信|снимок отправлен приложению|görüntü uygulamaya gönderildi|image envoyée à l’application\n"
        + "image_received|picture received by the app|استلام التطبيق للصورة|Bild in der App angekommen|imagen recibida por la aplicación|アプリでの画像受信|снимок получен приложением|görüntü uygulamaya ulaştı|image reçue par l’application\n"
        + "done|finished|اكتمل|fertig|terminado|完了|готово|tamamlandı|terminé\n"
        + "queued|picture queued|الصورة في قائمة الانتظار|Bild eingereiht|imagen en cola|画像の待機|снимок в очереди|görüntü sırada|image en file d’attente\n"
        + "submitted|picture handed over|تسليم الصورة|Bild übergeben|imagen entregada|画像の引き渡し|снимок передан|görüntü iletildi|image transmise\n"
        + "snapshot|processing started|بدء المعالجة|Verarbeitung begonnen|procesamiento iniciado|処理の開始|обработка началась|işleme başladı|traitement commencé\n"
        + "jpeg|picture file requested|طلب ملف الصورة|Bilddatei angefordert|archivo de imagen solicitado|画像ファイルの要求|запрошен файл снимка|görüntü dosyası istendi|fichier image demandé\n"
        + "dialing|dialing|جارٍ الاتصال|Wählen|marcando|ダイヤル中|набор номера|numara çevriliyor|numérotation\n"
        + "alerting|ringing at the other side|الرنين لدى الطرف الآخر|es klingelt beim Gegenüber|sonando en el otro lado|相手側の呼び出し|гудки у собеседника|karşı tarafta çalıyor|sonnerie chez le correspondant\n"
        + "ringing|ringing|الرنين|es klingelt|sonando|呼び出し中|звонок|çalıyor|sonnerie\n"
        + "answered|answered|تم الرد|angenommen|respondida|応答|ответ|yanıtlandı|décroché\n"
        + "ending|hanging up|إنهاء الاتصال|Auflegen|colgando|切断中|завершение|kapatılıyor|raccrochage\n"
        + "ended|call disconnected|انقطاع المكالمة|Anruf getrennt|llamada desconectada|通話の切断|вызов разъединён|arama kesildi|appel déconnecté\n"
        + "idle|phone ready again|الهاتف جاهز مجددًا|Telefon wieder bereit|teléfono listo de nuevo|待受への復帰|телефон снова готов|telefon yeniden hazır|téléphone de nouveau prêt\n"
        + "audio_normal|sound back to normal|عودة الصوت إلى الوضع العادي|Ton wieder normal|sonido normal de nuevo|音声の通常復帰|звук снова в обычном режиме|ses normale döndü|son revenu à la normale\n"
        + "connecting|connecting|جارٍ الاتصال بالجهاز|Verbindungsaufbau|conectando|接続中|подключение|bağlanıyor|connexion en cours\n"
        + "connected|connected|تم الاتصال|verbunden|conectado|接続済み|подключено|bağlandı|connecté\n"
        + "address|network address requested|طلب عنوان الشبكة|Netzwerkadresse angefordert|dirección de red solicitada|アドレスの要求|запрошен сетевой адрес|ağ adresi istendi|adresse réseau demandée\n"
        + "turning_on|switching on|جارٍ التشغيل|wird eingeschaltet|activando|オンにしています|включение|açılıyor|activation\n"
        + "on|on|مفعّل|an|activado|オン|включено|açık|activé\n"
        + "turning_off|switching off|جارٍ الإيقاف|wird ausgeschaltet|desactivando|オフにしています|выключение|kapanıyor|désactivation\n"
        + "off|off|متوقف|aus|desactivado|オフ|выключено|kapalı|désactivé\n"
        + "created|installation begun|بدء التثبيت|Installation begonnen|instalación iniciada|インストール開始|установка начата|yükleme başladı|installation commencée\n"
        + "installed|installed|تم التثبيت|installiert|instalada|インストール済み|установлено|yüklendi|installée\n"
        + "unlocked|unlocked|تم فتح القفل|entsperrt|desbloqueado|ロック解除済み|разблокировано|kilit açıldı|déverrouillé\n"
        + "started|Android started|بدأ Android|Android gestartet|Android iniciado|Androidの起動|Android запущен|Android başladı|Android démarré\n"
        + "preloaded|common parts loaded|تحميل الأجزاء المشتركة|gemeinsame Teile geladen|componentes comunes cargados|共通部分の読み込み|общие части загружены|ortak bölümler yüklendi|éléments communs chargés\n"
        + "system|system started|بدأ النظام|System gestartet|sistema iniciado|システムの起動|система запущена|sistem başladı|système démarré\n"
        + "packages|apps read|قراءة التطبيقات|Apps eingelesen|aplicaciones leídas|アプリの読み込み|приложения прочитаны|uygulamalar okundu|applications lues\n"
        + "activities|system ready|النظام جاهز|System bereit|sistema listo|システムの準備完了|система готова|sistem hazır|système prêt\n"
        + "screen|screen on|الشاشة تعمل|Bildschirm an|pantalla encendida|画面オン|экран включён|ekran açık|écran allumé\n"
        + "person|a person|شخص|eine Person|una persona|人の操作|человек|bir kişi|une personne\n"
        + "camera_app|the Camera app|تطبيق الكاميرا|die Kamera-App|la aplicación Cámara|カメラアプリ|приложение «Камера»|Kamera uygulaması|l’application Appareil photo\n"
        + "camera_hal_who|the camera service|خدمة الكاميرا|der Kameradienst|el servicio de cámara|カメラサービス|служба камеры|kamera hizmeti|le service photo\n"
        + "radio|the modem|المودم|das Modem|el módem|モデム|модем|modem|le modem\n"
        + "phone_service|the phone service|خدمة الهاتف|der Telefondienst|el servicio de teléfono|電話サービス|служба телефона|telefon hizmeti|le service téléphonique\n"
        + "audio_service|the sound service|خدمة الصوت|der Audiodienst|el servicio de sonido|音声サービス|служба звука|ses hizmeti|le service audio\n"
        + "bluetooth|Bluetooth or the other device|Bluetooth أو الجهاز الآخر|Bluetooth oder das andere Gerät|Bluetooth o el otro dispositivo|Bluetoothまたは相手の機器|Bluetooth или другое устройство|Bluetooth veya diğer cihaz|Bluetooth ou l’autre appareil\n"
        + "wifi_who|Wi-Fi or the router|Wi-Fi أو جهاز التوجيه|WLAN oder der Router|Wi-Fi o el router|Wi-Fiまたはルーター|Wi-Fi или роутер|Wi-Fi veya yönlendirici|le Wi-Fi ou le routeur\n"
        + "nfc_service|the NFC service|خدمة NFC|der NFC-Dienst|el servicio NFC|NFCサービス|служба NFC|NFC hizmeti|le service NFC\n"
        + "got_timeout|no answer came|لم يصل أي رد|keine Antwort|no hubo respuesta|応答なし|ответа не было|yanıt gelmedi|aucune réponse\n"
        + "got_camera_error|the Camera app reported an error|أبلغ تطبيق الكاميرا عن خطأ|die Kamera-App meldete einen Fehler|la aplicación Cámara informó de un error|カメラアプリがエラーを報告|приложение «Камера» сообщило об ошибке|Kamera uygulaması hata bildirdi|l’application Appareil photo a signalé une erreur\n"
        + "got_no_connection|no connection came about, the reason is not known|لم يتم الاتصال والسبب غير معروف|keine Verbindung, der Grund ist nicht bekannt|no hubo conexión, no se conoce el motivo|接続できず、理由は不明|соединения не было, причина неизвестна|bağlantı kurulamadı, nedeni bilinmiyor|pas de connexion, raison inconnue\n"
        + "got_camera_closed|the camera was closed before that|أُغلقت الكاميرا قبل ذلك|die Kamera wurde vorher geschlossen|la cámara se cerró antes|その前にカメラが閉じられた|камера была закрыта раньше|kamera bundan önce kapatıldı|la caméra a été fermée avant\n"
        + "got_sim_gone|the SIM was switched off or removed|تم إيقاف شريحة SIM أو إزالتها|die SIM wurde ausgeschaltet oder entfernt|la SIM se desactivó o se quitó|SIMがオフにされたか取り外された|SIM отключили или вынули|SIM kapatıldı veya çıkarıldı|la SIM a été désactivée ou retirée\n"
        + "got_turned_off|it went off instead|توقف بدلًا من ذلك|es ging stattdessen aus|se desactivó en su lugar|代わりにオフになった|вместо этого выключилось|bunun yerine kapandı|il s’est désactivé\n"
        + "got_recorder_restart|SystemUI, which records this, restarted in the middle|أُعيد تشغيل SystemUI الذي يسجّل هذا في منتصف العملية|SystemUI, das dies aufzeichnet, startete mittendrin neu|SystemUI, que registra esto, se reinició a mitad|記録中のSystemUIが途中で再起動|SystemUI, который ведёт запись, перезапустился в процессе|Bunu kaydeden SystemUI ortada yeniden başladı|SystemUI, qui enregistre ceci, a redémarré en cours de route\n"
        + "got_recorder_stopped|recording was switched off|تم إيقاف التسجيل|die Aufzeichnung wurde ausgeschaltet|se desactivó el registro|記録がオフにされた|запись была отключена|kayıt kapatıldı|l’enregistrement a été désactivé\n"
        + "got_reboot|the phone restarted|أُعيد تشغيل الهاتف|das Telefon startete neu|el teléfono se reinició|端末が再起動|телефон перезагрузился|telefon yeniden başladı|le téléphone a redémarré\n"
        + "got_user_switch|the user was changed|تم تغيير المستخدم|der Nutzer wurde gewechselt|se cambió de usuario|ユーザーが切り替わった|сменился пользователь|kullanıcı değiştirildi|l’utilisateur a changé\n"
        + "got_id_missing|two requests could not be told apart|تعذّر التمييز بين طلبين|zwei Anforderungen waren nicht zu unterscheiden|no se pudieron distinguir dos solicitudes|2つの要求を区別できない|два запроса не удалось различить|iki istek ayırt edilemedi|deux demandes impossibles à distinguer\n"
        + "s_failed|%1$s failed at the step “%2$s”.|%1$s: حدث الفشل عند الخطوة «%2$s».|%1$s: fehlgeschlagen beim Schritt „%2$s“.|%1$s: falló en el paso «%2$s».|%1$s：「%2$s」の段階で失敗しました。|%1$s: сбой на шаге «%2$s».|%1$s: “%2$s” adımında başarısız oldu.|%1$s\u00a0: échec à l’étape «\u00a0%2$s\u00a0».\n"
        + "s_unknown|%1$s: how it ended is not known. The step “%2$s” was not seen.|%1$s: لا يُعرف كيف انتهت. لم تُسجَّل الخطوة «%2$s».|%1$s: Ausgang unbekannt. Der Schritt „%2$s“ wurde nicht gesehen.|%1$s: no se sabe cómo terminó. No se vio el paso «%2$s».|%1$s：結果は不明です。「%2$s」の段階は確認されていません。|%1$s: исход неизвестен. Шаг «%2$s» не зафиксирован.|%1$s: nasıl bittiği bilinmiyor. “%2$s” adımı görülmedi.|%1$s\u00a0: issue inconnue. L’étape «\u00a0%2$s\u00a0» n’a pas été vue.\n"
        + "s_waiting|It was waiting for: %1$s. What came: %2$s.|كان في انتظار: %1$s. ما حدث: %2$s.|Gewartet wurde auf: %1$s. Stattdessen: %2$s.|Esperaba a: %1$s. Lo que ocurrió: %2$s.|待っていた相手：%1$s。結果：%2$s。|Ожидание: %1$s. Что произошло: %2$s.|Beklenen: %1$s. Olan: %2$s.|En attente de\u00a0: %1$s. Résultat\u00a0: %2$s.\n"
        + "s_since|Since %1$s, for %2$s\u00a0s.|منذ %1$s، لمدة %2$s\u00a0ث.|Seit %1$s, %2$s\u00a0s lang.|Desde %1$s, durante %2$s\u00a0s.|%1$sから%2$s秒間。|С %1$s, в течение %2$s\u00a0с.|%1$s itibarıyla, %2$s\u00a0sn boyunca.|Depuis %1$s, pendant %2$s\u00a0s.\n"
        + "s_since_open|Last seen step at %1$s.|آخر خطوة مسجّلة في %1$s.|Letzter gesehener Schritt um %1$s.|Último paso visto: %1$s.|最後に確認された段階：%1$s。|Последний зафиксированный шаг: %1$s.|Son görülen adım: %1$s.|Dernière étape vue\u00a0: %1$s.\n"
        + "s_good|It last worked at %1$s.|نجحت آخر مرة في %1$s.|Zuletzt erfolgreich um %1$s.|Funcionó por última vez: %1$s.|最後の成功：%1$s。|Последний раз сработало: %1$s.|Son başarılı çalışma: %1$s.|Dernier succès\u00a0: %1$s.\n"
        + "s_nogood|No successful try has been recorded.|لم تُسجَّل أي محاولة ناجحة.|Kein erfolgreicher Versuch aufgezeichnet.|No se ha registrado ningún intento correcto.|成功した記録はありません。|Успешных попыток не записано.|Kaydedilmiş başarılı deneme yok.|Aucune tentative réussie enregistrée.\n"
        + "s_steps|Steps|الخطوات|Schritte|Pasos|段階|Шаги|Adımlar|Étapes\n"
        + "s_brackets|In brackets: the last good try.|بين قوسين: آخر محاولة ناجحة.|In Klammern: der letzte erfolgreiche Versuch.|Entre paréntesis: el último intento correcto.|（ ）内は最後に成功したときの値です。|В скобках: последняя успешная попытка.|Parantez içinde: son başarılı deneme.|Entre parenthèses\u00a0: le dernier essai réussi.\n"
        + "s_seconds|%1$s\u00a0s|%1$s\u00a0ث|%1$s\u00a0s|%1$s\u00a0s|%1$s秒|%1$s\u00a0с|%1$s\u00a0sn|%1$s\u00a0s\n"
        + "s_unseen|not seen|لم تُسجَّل|nicht gesehen|no visto|未確認|не зафиксирован|görülmedi|non vue\n"
        + "s_none|No failed or unfinished action has been recorded. Missing fact: a recorded try of the action that went wrong. Turn recording on and repeat it.|لم يُسجَّل أي إجراء فاشل أو غير مكتمل. المعلومة الناقصة: محاولة مسجّلة للإجراء الذي حدث فيه الخطأ. فعّل التسجيل ثم كرّره.|Keine fehlgeschlagene oder unvollständige Aktion aufgezeichnet. Es fehlt: ein aufgezeichneter Versuch der Aktion, die schiefging. Schalte die Aufzeichnung ein und wiederhole sie.|No se ha registrado ninguna acción fallida o sin terminar. Dato que falta: un intento registrado de la acción que falló. Activa el registro y repítela.|失敗または未完了の操作は記録されていません。不足している情報：問題が起きた操作の記録。記録をオンにして、もう一度操作してください。|Неудачных или незавершённых действий не записано. Не хватает записи действия, которое не удалось. Включите запись и повторите его.|Başarısız veya tamamlanmamış işlem kaydedilmedi. Eksik bilgi: sorun çıkan işlemin kaydedilmiş bir denemesi. Kaydı açın ve işlemi yineleyin.|Aucune action échouée ou inachevée enregistrée. Information manquante\u00a0: un essai enregistré de l’action en cause. Activez l’enregistrement et recommencez.\n"
        + "s_unread|Not everything recorded could be read, so a failed action may be missing here.|تعذّرت قراءة بعض ما سُجّل، لذا قد يكون هناك إجراء فاشل غير ظاهر هنا.|Nicht alles Aufgezeichnete war lesbar. Eine fehlgeschlagene Aktion kann hier fehlen.|No se pudo leer todo lo registrado, así que puede faltar aquí una acción fallida.|記録の一部を読み取れませんでした。失敗した操作がここに表示されていない可能性があります。|Не всё записанное удалось прочитать. Здесь может не хватать неудавшегося действия.|Kaydedilenlerin tümü okunamadı. Başarısız bir işlem burada eksik olabilir.|Une partie des enregistrements n’a pas pu être lue. Une action en échec peut manquer ici.\n"
        + "s_nofail|No failed action has been recorded.|لم يُسجَّل أي إجراء فاشل.|Kein fehlgeschlagener Vorgang aufgezeichnet.|No se ha registrado ninguna acción fallida.|失敗した操作は記録されていません。|Сбоев действий не записано.|Kaydedilmiş başarısız işlem yok.|Aucune action en échec enregistrée.\n"
        + "s_title|What happened|ما الذي حدث|Was passiert ist|Qué ha pasado|何が起きたか|Что произошло|Ne oldu|Ce qui s’est passé\n";
    static { for (String line : TABLE.split("\n")) { String[] f = line.split("\\|",-1); WORDS.put(f[0],f); } }

    static String word(String key, String language) {
        String[] row = WORDS.get(key);
        if (row == null) return key;
        for (int i = 0; i < LANGUAGES.length; i++) if (LANGUAGES[i].equals(language)) return row[i+1];
        return row[1];
    }
    static String who(String who, String language) {
        return word("camera_hal".equals(who) || "wifi".equals(who) ? who+"_who" : who,language);
    }
    private static String say(String key, String language, Object... values) {
        return String.format(java.util.Locale.ROOT,word(key,language),values);
    }
    private static String seconds(long ms, String language) {
        return ms/1000+("de es ru tr fr".contains(language) ? "," : ".")+ms%1000/100;
    }

    private static K4PathRun shown(K4PathBook book) { return book.headline() != null ? book.headline() : book.unclear(); }

    /** What failed, what it waited for, since when, when it last worked: at most five lines. An unknown end never leads. */
    static String lead(K4PathBook book, String language) { return lead(book,language,null); }
    /** For the page: times as the person writes them. The report has UTC. */
    static String when(long ms, String language, java.time.ZoneId zone) {
        String utc = K4PathBook.time(ms);
        if (zone == null || "unknown".equals(utc)) return utc;
        return java.time.format.DateTimeFormatter.ofLocalizedDateTime(java.time.format.FormatStyle.MEDIUM)
            .withLocale(java.util.Locale.forLanguageTag(language)).withZone(zone).format(java.time.Instant.ofEpochMilli(ms));
    }
    static String lead(K4PathBook book, String language, java.time.ZoneId zone) {
        K4PathRun r = shown(book);
        if (r == null) return word(book.unread.isEmpty() ? "s_none" : "s_unread",language);
        K4PathRun.Step next = r.missing();
        boolean unsure = K4PathRun.UNKNOWN.equals(r.state);
        String step = word(next == null ? r.action.steps[r.at.length-1].name : next.name,language);
        K4PathRun good = book.entries.get(r.action.name).lastGood;
        String got = K4PathBook.got(r);
        return (unsure ? word("s_nofail",language)+"\n" : "")+say(unsure ? "s_unknown" : "s_failed",language,word(r.action.name,language),step)+"\n"
            +say("s_waiting",language,next == null ? word("unknown",language) : who(next.who,language),word("got_"+got,language))+"\n"
            +(unsure ? say("s_since_open",language,when(r.last(),language,zone))
                : say("s_since",language,when(r.last(),language,zone),seconds(K4PathBook.waited(r),language)))+"\n"
            +(good == null ? word("s_nogood",language) : say("s_good",language,when(good.end,language,zone)));
    }

    /** Step by step in seconds from the begin, next to the last good run. */
    static String steps(K4PathBook book, String language) {
        K4PathRun r = shown(book);
        if (r == null) return "";
        K4PathRun good = book.entries.get(r.action.name).lastGood;
        StringBuilder s = new StringBuilder(word("s_steps",language));
        for (int i = 0; i < r.at.length; i++) {
            s.append('\n').append(i+1).append(". ").append(word(r.action.steps[i].name,language)).append(": ")
                .append(r.at[i] < 0 ? word("s_unseen",language) : say("s_seconds",language,seconds(r.at[i]-r.begin(),language)));
            if (good != null && good.at[i] >= 0) s.append(" (").append(say("s_seconds",language,seconds(good.at[i]-good.begin(),language))).append(")");
        }
        return s.toString();
    }

    /** what_happened.txt: the first five lines are enough to name the broken step. */
    static String report(K4PathBook book, String facts, String crash, String causes) {
        K4PathRun r = shown(book);
        StringBuilder s = new StringBuilder(lead(book,"en")).append('\n');
        if (r != null) {
            K4PathBook.Entry e = book.entries.get(r.action.name);
            // Only a failure has a cause line: an end nobody saw is none.
            if (book.headline() != null) s.append(book.cause(r)).append('\n');
            s.append('\n');
            s.append("Counted since recording began: ").append(e.good).append(" good, ").append(e.failed).append(" failed, ")
                .append(e.unknown).append(" with unknown end, ").append(e.cancelled).append(" cancelled.\n")
                .append("First failure recorded: ").append(K4PathBook.time(e.firstFailed)).append('\n')
                .append("ROM at the last good try: ").append(e.goodRom).append("\n\n")
                .append(steps(book,"en")).append('\n');
            if (e.lastGood != null) s.append("In brackets: the last good try, ").append(K4PathBook.time(e.lastGood.end)).append('\n');
        }
        if (!book.unread.isEmpty()) s.append("Could not be read, so something may be missing here: ").append(String.join("; ",book.unread)).append(".\n");
        s.append("\nCause lines the system wrote itself\n").append(causes.isEmpty() ? "none found\n" : causes);
        s.append("\nNative crash record\n").append(crash.isEmpty() ? "none found for this action\n" : crash);
        s.append('\n').append(facts);
        s.append("\nNot in this report, it needs rights this app does not have\n")
            .append("kernel log and kernel stacks; names of KernelSU modules (only their number); steps of an unlock before it succeeds;\n")
            .append("who holds a lock in a native process; why an installation was not completed; whether a photo was saved after the app got it.\n");
        // The page may use typographic signs; the report is plain ASCII like every other entry.
        return s.toString().replace('“','"').replace('”','"').replace('\u00a0',' ').replaceAll("[^\\n -~]","?");
    }
}
