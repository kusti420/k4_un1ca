.class final Lcom/samsung/android/settings/extended/ui/K4PathText;
.super Ljava/lang/Object;
.source "K4PathText.java"


# static fields
.field private static final LANGUAGES:[Ljava/lang/String;

.field static final TABLE:Ljava/lang/String; = "text_scan|Text scan|\u0645\u0633\u062d \u0627\u0644\u0646\u0635 \u0636\u0648\u0626\u064a\u064b\u0627|Textscan|Escaneo de texto|\u30c6\u30ad\u30b9\u30c8\u30b9\u30ad\u30e3\u30f3|\u0421\u043a\u0430\u043d\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u0435 \u0442\u0435\u043a\u0441\u0442\u0430|Metin tarama|Num\u00e9risation de texte\nphoto|Taking a photo|\u0627\u0644\u062a\u0642\u0627\u0637 \u0635\u0648\u0631\u0629|Foto aufnehmen|Hacer una foto|\u5199\u771f\u306e\u64ae\u5f71|\u0421\u044a\u0451\u043c\u043a\u0430 \u0444\u043e\u0442\u043e|Foto\u011fraf \u00e7ekme|Prise de photo\ncamera_hal|Camera service, one picture|\u062e\u062f\u0645\u0629 \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627\u060c \u0635\u0648\u0631\u0629 \u0648\u0627\u062d\u062f\u0629|Kameradienst, ein Bild|Servicio de c\u00e1mara, una imagen|\u30ab\u30e1\u30e9\u30b5\u30fc\u30d3\u30b9\u30011\u679a|\u0421\u043b\u0443\u0436\u0431\u0430 \u043a\u0430\u043c\u0435\u0440\u044b, \u043e\u0434\u0438\u043d \u0441\u043d\u0438\u043c\u043e\u043a|Kamera hizmeti, tek g\u00f6r\u00fcnt\u00fc|Service photo, une image\ncall_start|Starting a call|\u0628\u062f\u0621 \u0645\u0643\u0627\u0644\u0645\u0629|Anruf starten|Iniciar una llamada|\u767a\u4fe1|\u0418\u0441\u0445\u043e\u0434\u044f\u0449\u0438\u0439 \u0432\u044b\u0437\u043e\u0432|Arama ba\u015flatma|Lancement d\u2019un appel\ncall_answer|Incoming call|\u0645\u0643\u0627\u0644\u0645\u0629 \u0648\u0627\u0631\u062f\u0629|Eingehender Anruf|Llamada entrante|\u7740\u4fe1|\u0412\u0445\u043e\u0434\u044f\u0449\u0438\u0439 \u0432\u044b\u0437\u043e\u0432|Gelen arama|Appel entrant\ncall_end|Ending a call|\u0625\u0646\u0647\u0627\u0621 \u0645\u0643\u0627\u0644\u0645\u0629|Anruf beenden|Finalizar una llamada|\u901a\u8a71\u306e\u7d42\u4e86|\u0417\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u0438\u0435 \u0432\u044b\u0437\u043e\u0432\u0430|Aramay\u0131 sonland\u0131rma|Fin d\u2019un appel\naudio_release|Sound after a call|\u0627\u0644\u0635\u0648\u062a \u0628\u0639\u062f \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0629|Ton nach einem Anruf|Sonido tras una llamada|\u901a\u8a71\u5f8c\u306e\u97f3\u58f0|\u0417\u0432\u0443\u043a \u043f\u043e\u0441\u043b\u0435 \u0432\u044b\u0437\u043e\u0432\u0430|Arama sonras\u0131 ses|Son apr\u00e8s un appel\nbt_audio|Bluetooth media connection|\u0627\u062a\u0635\u0627\u0644 Bluetooth \u0644\u0644\u0648\u0633\u0627\u0626\u0637|Bluetooth-Medienverbindung|Conexi\u00f3n Bluetooth multimedia|Bluetooth\u30e1\u30c7\u30a3\u30a2\u63a5\u7d9a|\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 Bluetooth \u0434\u043b\u044f \u043c\u0435\u0434\u0438\u0430|Bluetooth medya ba\u011flant\u0131s\u0131|Connexion Bluetooth multim\u00e9dia\nbt_call|Bluetooth call connection|\u0627\u062a\u0635\u0627\u0644 Bluetooth \u0644\u0644\u0645\u0643\u0627\u0644\u0645\u0627\u062a|Bluetooth-Anrufverbindung|Conexi\u00f3n Bluetooth de llamadas|Bluetooth\u901a\u8a71\u63a5\u7d9a|\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 Bluetooth \u0434\u043b\u044f \u0432\u044b\u0437\u043e\u0432\u043e\u0432|Bluetooth arama ba\u011flant\u0131s\u0131|Connexion Bluetooth pour les appels\nwifi|Wi-Fi connection|\u0627\u062a\u0635\u0627\u0644 Wi-Fi|WLAN-Verbindung|Conexi\u00f3n Wi-Fi|Wi-Fi\u63a5\u7d9a|\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 Wi-Fi|Wi-Fi ba\u011flant\u0131s\u0131|Connexion Wi-Fi\nnfc_on|Switching NFC on|\u062a\u0634\u063a\u064a\u0644 NFC|NFC einschalten|Activar NFC|NFC\u3092\u30aa\u30f3\u306b\u3059\u308b|\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 NFC|NFC\u2019yi a\u00e7ma|Activation du NFC\nnfc_off|Switching NFC off|\u0625\u064a\u0642\u0627\u0641 NFC|NFC ausschalten|Desactivar NFC|NFC\u3092\u30aa\u30d5\u306b\u3059\u308b|\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 NFC|NFC\u2019yi kapatma|D\u00e9sactivation du NFC\ninstall|Installing an app|\u062a\u062b\u0628\u064a\u062a \u062a\u0637\u0628\u064a\u0642|App-Installation|Instalar una aplicaci\u00f3n|\u30a2\u30d7\u30ea\u306e\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb|\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f|Uygulama y\u00fckleme|Installation d\u2019une application\nunlock|Unlocking|\u0641\u062a\u062d \u0627\u0644\u0642\u0641\u0644|Entsperren|Desbloqueo|\u30ed\u30c3\u30af\u89e3\u9664|\u0420\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u043a\u0430|Kilit a\u00e7ma|D\u00e9verrouillage\nboot|Phone start|\u0628\u062f\u0621 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0647\u0627\u062a\u0641|Telefonstart|Inicio del tel\u00e9fono|\u7aef\u672b\u306e\u8d77\u52d5|\u0417\u0430\u043f\u0443\u0441\u043a \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430|Telefonun a\u00e7\u0131l\u0131\u015f\u0131|D\u00e9marrage du t\u00e9l\u00e9phone\ntap|button tapped|\u0627\u0644\u0636\u063a\u0637 \u0639\u0644\u0649 \u0627\u0644\u0632\u0631|Taste angetippt|bot\u00f3n pulsado|\u30dc\u30bf\u30f3\u306e\u30bf\u30c3\u30d7|\u043d\u0430\u0436\u0430\u0442\u0438\u0435 \u043a\u043d\u043e\u043f\u043a\u0438|d\u00fc\u011fmeye dokunuldu|bouton touch\u00e9\nrequest|picture requested|\u0637\u0644\u0628 \u0627\u0644\u0635\u0648\u0631\u0629|Bild angefordert|imagen solicitada|\u64ae\u5f71\u306e\u8981\u6c42|\u0437\u0430\u043f\u0440\u043e\u0441 \u0441\u043d\u0438\u043c\u043a\u0430|g\u00f6r\u00fcnt\u00fc istendi|image demand\u00e9e\nsequence|picture request sent|\u0625\u0631\u0633\u0627\u0644 \u0637\u0644\u0628 \u0627\u0644\u0635\u0648\u0631\u0629|Bildanforderung gesendet|solicitud de imagen enviada|\u64ae\u5f71\u8981\u6c42\u306e\u9001\u4fe1|\u0437\u0430\u043f\u0440\u043e\u0441 \u0441\u043d\u0438\u043c\u043a\u0430 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d|g\u00f6r\u00fcnt\u00fc iste\u011fi g\u00f6nderildi|demande d\u2019image envoy\u00e9e\naccepted|request accepted|\u0642\u0628\u0648\u0644 \u0627\u0644\u0637\u0644\u0628|Anforderung angenommen|solicitud aceptada|\u8981\u6c42\u306e\u53d7\u3051\u4ed8\u3051|\u0437\u0430\u043f\u0440\u043e\u0441 \u043f\u0440\u0438\u043d\u044f\u0442|istek kabul edildi|demande accept\u00e9e\ncapture_started|picture started|\u0628\u062f\u0621 \u0627\u0644\u0627\u0644\u062a\u0642\u0627\u0637|Aufnahme begonnen|captura iniciada|\u64ae\u5f71\u306e\u958b\u59cb|\u0441\u044a\u0451\u043c\u043a\u0430 \u043d\u0430\u0447\u0430\u043b\u0430\u0441\u044c|\u00e7ekim ba\u015flad\u0131|capture commenc\u00e9e\ncaptured|picture taken|\u062a\u0645 \u0627\u0644\u0627\u0644\u062a\u0642\u0627\u0637|Aufnahme fertig|captura terminada|\u64ae\u5f71\u306e\u5b8c\u4e86|\u0441\u043d\u0438\u043c\u043e\u043a \u0441\u0434\u0435\u043b\u0430\u043d|\u00e7ekim bitti|capture termin\u00e9e\nimage_sent|picture sent to the app|\u0625\u0631\u0633\u0627\u0644 \u0627\u0644\u0635\u0648\u0631\u0629 \u0625\u0644\u0649 \u0627\u0644\u062a\u0637\u0628\u064a\u0642|Bild an die App gesendet|imagen enviada a la aplicaci\u00f3n|\u30a2\u30d7\u30ea\u3078\u306e\u753b\u50cf\u9001\u4fe1|\u0441\u043d\u0438\u043c\u043e\u043a \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044e|g\u00f6r\u00fcnt\u00fc uygulamaya g\u00f6nderildi|image envoy\u00e9e \u00e0 l\u2019application\nimage_received|picture received by the app|\u0627\u0633\u062a\u0644\u0627\u0645 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0644\u0644\u0635\u0648\u0631\u0629|Bild in der App angekommen|imagen recibida por la aplicaci\u00f3n|\u30a2\u30d7\u30ea\u3067\u306e\u753b\u50cf\u53d7\u4fe1|\u0441\u043d\u0438\u043c\u043e\u043a \u043f\u043e\u043b\u0443\u0447\u0435\u043d \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435\u043c|g\u00f6r\u00fcnt\u00fc uygulamaya ula\u015ft\u0131|image re\u00e7ue par l\u2019application\ndone|finished|\u0627\u0643\u062a\u0645\u0644|fertig|terminado|\u5b8c\u4e86|\u0433\u043e\u0442\u043e\u0432\u043e|tamamland\u0131|termin\u00e9\nqueued|picture queued|\u0627\u0644\u0635\u0648\u0631\u0629 \u0641\u064a \u0642\u0627\u0626\u0645\u0629 \u0627\u0644\u0627\u0646\u062a\u0638\u0627\u0631|Bild eingereiht|imagen en cola|\u753b\u50cf\u306e\u5f85\u6a5f|\u0441\u043d\u0438\u043c\u043e\u043a \u0432 \u043e\u0447\u0435\u0440\u0435\u0434\u0438|g\u00f6r\u00fcnt\u00fc s\u0131rada|image en file d\u2019attente\nsubmitted|picture handed over|\u062a\u0633\u0644\u064a\u0645 \u0627\u0644\u0635\u0648\u0631\u0629|Bild \u00fcbergeben|imagen entregada|\u753b\u50cf\u306e\u5f15\u304d\u6e21\u3057|\u0441\u043d\u0438\u043c\u043e\u043a \u043f\u0435\u0440\u0435\u0434\u0430\u043d|g\u00f6r\u00fcnt\u00fc iletildi|image transmise\nsnapshot|processing started|\u0628\u062f\u0621 \u0627\u0644\u0645\u0639\u0627\u0644\u062c\u0629|Verarbeitung begonnen|procesamiento iniciado|\u51e6\u7406\u306e\u958b\u59cb|\u043e\u0431\u0440\u0430\u0431\u043e\u0442\u043a\u0430 \u043d\u0430\u0447\u0430\u043b\u0430\u0441\u044c|i\u015fleme ba\u015flad\u0131|traitement commenc\u00e9\njpeg|picture file requested|\u0637\u0644\u0628 \u0645\u0644\u0641 \u0627\u0644\u0635\u0648\u0631\u0629|Bilddatei angefordert|archivo de imagen solicitado|\u753b\u50cf\u30d5\u30a1\u30a4\u30eb\u306e\u8981\u6c42|\u0437\u0430\u043f\u0440\u043e\u0448\u0435\u043d \u0444\u0430\u0439\u043b \u0441\u043d\u0438\u043c\u043a\u0430|g\u00f6r\u00fcnt\u00fc dosyas\u0131 istendi|fichier image demand\u00e9\ndialing|dialing|\u062c\u0627\u0631\u064d \u0627\u0644\u0627\u062a\u0635\u0627\u0644|W\u00e4hlen|marcando|\u30c0\u30a4\u30e4\u30eb\u4e2d|\u043d\u0430\u0431\u043e\u0440 \u043d\u043e\u043c\u0435\u0440\u0430|numara \u00e7evriliyor|num\u00e9rotation\nalerting|ringing at the other side|\u0627\u0644\u0631\u0646\u064a\u0646 \u0644\u062f\u0649 \u0627\u0644\u0637\u0631\u0641 \u0627\u0644\u0622\u062e\u0631|es klingelt beim Gegen\u00fcber|sonando en el otro lado|\u76f8\u624b\u5074\u306e\u547c\u3073\u51fa\u3057|\u0433\u0443\u0434\u043a\u0438 \u0443 \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a\u0430|kar\u015f\u0131 tarafta \u00e7al\u0131yor|sonnerie chez le correspondant\nringing|ringing|\u0627\u0644\u0631\u0646\u064a\u0646|es klingelt|sonando|\u547c\u3073\u51fa\u3057\u4e2d|\u0437\u0432\u043e\u043d\u043e\u043a|\u00e7al\u0131yor|sonnerie\nanswered|answered|\u062a\u0645 \u0627\u0644\u0631\u062f|angenommen|respondida|\u5fdc\u7b54|\u043e\u0442\u0432\u0435\u0442|yan\u0131tland\u0131|d\u00e9croch\u00e9\nending|hanging up|\u0625\u0646\u0647\u0627\u0621 \u0627\u0644\u0627\u062a\u0635\u0627\u0644|Auflegen|colgando|\u5207\u65ad\u4e2d|\u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u0438\u0435|kapat\u0131l\u0131yor|raccrochage\nended|call disconnected|\u0627\u0646\u0642\u0637\u0627\u0639 \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0629|Anruf getrennt|llamada desconectada|\u901a\u8a71\u306e\u5207\u65ad|\u0432\u044b\u0437\u043e\u0432 \u0440\u0430\u0437\u044a\u0435\u0434\u0438\u043d\u0451\u043d|arama kesildi|appel d\u00e9connect\u00e9\nidle|phone ready again|\u0627\u0644\u0647\u0627\u062a\u0641 \u062c\u0627\u0647\u0632 \u0645\u062c\u062f\u062f\u064b\u0627|Telefon wieder bereit|tel\u00e9fono listo de nuevo|\u5f85\u53d7\u3078\u306e\u5fa9\u5e30|\u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0441\u043d\u043e\u0432\u0430 \u0433\u043e\u0442\u043e\u0432|telefon yeniden haz\u0131r|t\u00e9l\u00e9phone de nouveau pr\u00eat\naudio_normal|sound back to normal|\u0639\u0648\u062f\u0629 \u0627\u0644\u0635\u0648\u062a \u0625\u0644\u0649 \u0627\u0644\u0648\u0636\u0639 \u0627\u0644\u0639\u0627\u062f\u064a|Ton wieder normal|sonido normal de nuevo|\u97f3\u58f0\u306e\u901a\u5e38\u5fa9\u5e30|\u0437\u0432\u0443\u043a \u0441\u043d\u043e\u0432\u0430 \u0432 \u043e\u0431\u044b\u0447\u043d\u043e\u043c \u0440\u0435\u0436\u0438\u043c\u0435|ses normale d\u00f6nd\u00fc|son revenu \u00e0 la normale\nconnecting|connecting|\u062c\u0627\u0631\u064d \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u062c\u0647\u0627\u0632|Verbindungsaufbau|conectando|\u63a5\u7d9a\u4e2d|\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435|ba\u011flan\u0131yor|connexion en cours\nconnected|connected|\u062a\u0645 \u0627\u0644\u0627\u062a\u0635\u0627\u0644|verbunden|conectado|\u63a5\u7d9a\u6e08\u307f|\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043e|ba\u011fland\u0131|connect\u00e9\naddress|network address requested|\u0637\u0644\u0628 \u0639\u0646\u0648\u0627\u0646 \u0627\u0644\u0634\u0628\u0643\u0629|Netzwerkadresse angefordert|direcci\u00f3n de red solicitada|\u30a2\u30c9\u30ec\u30b9\u306e\u8981\u6c42|\u0437\u0430\u043f\u0440\u043e\u0448\u0435\u043d \u0441\u0435\u0442\u0435\u0432\u043e\u0439 \u0430\u0434\u0440\u0435\u0441|a\u011f adresi istendi|adresse r\u00e9seau demand\u00e9e\nturning_on|switching on|\u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0634\u063a\u064a\u0644|wird eingeschaltet|activando|\u30aa\u30f3\u306b\u3057\u3066\u3044\u307e\u3059|\u0432\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435|a\u00e7\u0131l\u0131yor|activation\non|on|\u0645\u0641\u0639\u0651\u0644|an|activado|\u30aa\u30f3|\u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043e|a\u00e7\u0131k|activ\u00e9\nturning_off|switching off|\u062c\u0627\u0631\u064d \u0627\u0644\u0625\u064a\u0642\u0627\u0641|wird ausgeschaltet|desactivando|\u30aa\u30d5\u306b\u3057\u3066\u3044\u307e\u3059|\u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435|kapan\u0131yor|d\u00e9sactivation\noff|off|\u0645\u062a\u0648\u0642\u0641|aus|desactivado|\u30aa\u30d5|\u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e|kapal\u0131|d\u00e9sactiv\u00e9\ncreated|installation begun|\u0628\u062f\u0621 \u0627\u0644\u062a\u062b\u0628\u064a\u062a|Installation begonnen|instalaci\u00f3n iniciada|\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u958b\u59cb|\u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u043d\u0430\u0447\u0430\u0442\u0430|y\u00fckleme ba\u015flad\u0131|installation commenc\u00e9e\ninstalled|installed|\u062a\u0645 \u0627\u0644\u062a\u062b\u0628\u064a\u062a|installiert|instalada|\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u6e08\u307f|\u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e|y\u00fcklendi|install\u00e9e\nunlocked|unlocked|\u062a\u0645 \u0641\u062a\u062d \u0627\u0644\u0642\u0641\u0644|entsperrt|desbloqueado|\u30ed\u30c3\u30af\u89e3\u9664\u6e08\u307f|\u0440\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u0430\u043d\u043e|kilit a\u00e7\u0131ld\u0131|d\u00e9verrouill\u00e9\nstarted|Android started|\u0628\u062f\u0623 Android|Android gestartet|Android iniciado|Android\u306e\u8d77\u52d5|Android \u0437\u0430\u043f\u0443\u0449\u0435\u043d|Android ba\u015flad\u0131|Android d\u00e9marr\u00e9\npreloaded|common parts loaded|\u062a\u062d\u0645\u064a\u0644 \u0627\u0644\u0623\u062c\u0632\u0627\u0621 \u0627\u0644\u0645\u0634\u062a\u0631\u0643\u0629|gemeinsame Teile geladen|componentes comunes cargados|\u5171\u901a\u90e8\u5206\u306e\u8aad\u307f\u8fbc\u307f|\u043e\u0431\u0449\u0438\u0435 \u0447\u0430\u0441\u0442\u0438 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u044b|ortak b\u00f6l\u00fcmler y\u00fcklendi|\u00e9l\u00e9ments communs charg\u00e9s\nsystem|system started|\u0628\u062f\u0623 \u0627\u0644\u0646\u0638\u0627\u0645|System gestartet|sistema iniciado|\u30b7\u30b9\u30c6\u30e0\u306e\u8d77\u52d5|\u0441\u0438\u0441\u0442\u0435\u043c\u0430 \u0437\u0430\u043f\u0443\u0449\u0435\u043d\u0430|sistem ba\u015flad\u0131|syst\u00e8me d\u00e9marr\u00e9\npackages|apps read|\u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a|Apps eingelesen|aplicaciones le\u00eddas|\u30a2\u30d7\u30ea\u306e\u8aad\u307f\u8fbc\u307f|\u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d\u044b|uygulamalar okundu|applications lues\nactivities|system ready|\u0627\u0644\u0646\u0638\u0627\u0645 \u062c\u0627\u0647\u0632|System bereit|sistema listo|\u30b7\u30b9\u30c6\u30e0\u306e\u6e96\u5099\u5b8c\u4e86|\u0441\u0438\u0441\u0442\u0435\u043c\u0430 \u0433\u043e\u0442\u043e\u0432\u0430|sistem haz\u0131r|syst\u00e8me pr\u00eat\nscreen|screen on|\u0627\u0644\u0634\u0627\u0634\u0629 \u062a\u0639\u0645\u0644|Bildschirm an|pantalla encendida|\u753b\u9762\u30aa\u30f3|\u044d\u043a\u0440\u0430\u043d \u0432\u043a\u043b\u044e\u0447\u0451\u043d|ekran a\u00e7\u0131k|\u00e9cran allum\u00e9\nperson|a person|\u0634\u062e\u0635|eine Person|una persona|\u4eba\u306e\u64cd\u4f5c|\u0447\u0435\u043b\u043e\u0432\u0435\u043a|bir ki\u015fi|une personne\ncamera_app|the Camera app|\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627|die Kamera-App|la aplicaci\u00f3n C\u00e1mara|\u30ab\u30e1\u30e9\u30a2\u30d7\u30ea|\u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u00ab\u041a\u0430\u043c\u0435\u0440\u0430\u00bb|Kamera uygulamas\u0131|l\u2019application Appareil photo\ncamera_hal_who|the camera service|\u062e\u062f\u0645\u0629 \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627|der Kameradienst|el servicio de c\u00e1mara|\u30ab\u30e1\u30e9\u30b5\u30fc\u30d3\u30b9|\u0441\u043b\u0443\u0436\u0431\u0430 \u043a\u0430\u043c\u0435\u0440\u044b|kamera hizmeti|le service photo\nradio|the modem|\u0627\u0644\u0645\u0648\u062f\u0645|das Modem|el m\u00f3dem|\u30e2\u30c7\u30e0|\u043c\u043e\u0434\u0435\u043c|modem|le modem\nphone_service|the phone service|\u062e\u062f\u0645\u0629 \u0627\u0644\u0647\u0627\u062a\u0641|der Telefondienst|el servicio de tel\u00e9fono|\u96fb\u8a71\u30b5\u30fc\u30d3\u30b9|\u0441\u043b\u0443\u0436\u0431\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430|telefon hizmeti|le service t\u00e9l\u00e9phonique\naudio_service|the sound service|\u062e\u062f\u0645\u0629 \u0627\u0644\u0635\u0648\u062a|der Audiodienst|el servicio de sonido|\u97f3\u58f0\u30b5\u30fc\u30d3\u30b9|\u0441\u043b\u0443\u0436\u0431\u0430 \u0437\u0432\u0443\u043a\u0430|ses hizmeti|le service audio\nbluetooth|Bluetooth or the other device|Bluetooth \u0623\u0648 \u0627\u0644\u062c\u0647\u0627\u0632 \u0627\u0644\u0622\u062e\u0631|Bluetooth oder das andere Ger\u00e4t|Bluetooth o el otro dispositivo|Bluetooth\u307e\u305f\u306f\u76f8\u624b\u306e\u6a5f\u5668|Bluetooth \u0438\u043b\u0438 \u0434\u0440\u0443\u0433\u043e\u0435 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e|Bluetooth veya di\u011fer cihaz|Bluetooth ou l\u2019autre appareil\nwifi_who|Wi-Fi or the router|Wi-Fi \u0623\u0648 \u062c\u0647\u0627\u0632 \u0627\u0644\u062a\u0648\u062c\u064a\u0647|WLAN oder der Router|Wi-Fi o el router|Wi-Fi\u307e\u305f\u306f\u30eb\u30fc\u30bf\u30fc|Wi-Fi \u0438\u043b\u0438 \u0440\u043e\u0443\u0442\u0435\u0440|Wi-Fi veya y\u00f6nlendirici|le Wi-Fi ou le routeur\nnfc_service|the NFC service|\u062e\u062f\u0645\u0629 NFC|der NFC-Dienst|el servicio NFC|NFC\u30b5\u30fc\u30d3\u30b9|\u0441\u043b\u0443\u0436\u0431\u0430 NFC|NFC hizmeti|le service NFC\ngot_timeout|no answer came|\u0644\u0645 \u064a\u0635\u0644 \u0623\u064a \u0631\u062f|keine Antwort|no hubo respuesta|\u5fdc\u7b54\u306a\u3057|\u043e\u0442\u0432\u0435\u0442\u0430 \u043d\u0435 \u0431\u044b\u043b\u043e|yan\u0131t gelmedi|aucune r\u00e9ponse\ngot_camera_error|the Camera app reported an error|\u0623\u0628\u0644\u063a \u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627 \u0639\u0646 \u062e\u0637\u0623|die Kamera-App meldete einen Fehler|la aplicaci\u00f3n C\u00e1mara inform\u00f3 de un error|\u30ab\u30e1\u30e9\u30a2\u30d7\u30ea\u304c\u30a8\u30e9\u30fc\u3092\u5831\u544a|\u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u00ab\u041a\u0430\u043c\u0435\u0440\u0430\u00bb \u0441\u043e\u043e\u0431\u0449\u0438\u043b\u043e \u043e\u0431 \u043e\u0448\u0438\u0431\u043a\u0435|Kamera uygulamas\u0131 hata bildirdi|l\u2019application Appareil photo a signal\u00e9 une erreur\ngot_no_connection|no connection came about, the reason is not known|\u0644\u0645 \u064a\u062a\u0645 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0648\u0627\u0644\u0633\u0628\u0628 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641|keine Verbindung, der Grund ist nicht bekannt|no hubo conexi\u00f3n, no se conoce el motivo|\u63a5\u7d9a\u3067\u304d\u305a\u3001\u7406\u7531\u306f\u4e0d\u660e|\u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f \u043d\u0435 \u0431\u044b\u043b\u043e, \u043f\u0440\u0438\u0447\u0438\u043d\u0430 \u043d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u0430|ba\u011flant\u0131 kurulamad\u0131, nedeni bilinmiyor|pas de connexion, raison inconnue\ngot_camera_closed|the camera was closed before that|\u0623\u064f\u063a\u0644\u0642\u062a \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627 \u0642\u0628\u0644 \u0630\u0644\u0643|die Kamera wurde vorher geschlossen|la c\u00e1mara se cerr\u00f3 antes|\u305d\u306e\u524d\u306b\u30ab\u30e1\u30e9\u304c\u9589\u3058\u3089\u308c\u305f|\u043a\u0430\u043c\u0435\u0440\u0430 \u0431\u044b\u043b\u0430 \u0437\u0430\u043a\u0440\u044b\u0442\u0430 \u0440\u0430\u043d\u044c\u0448\u0435|kamera bundan \u00f6nce kapat\u0131ld\u0131|la cam\u00e9ra a \u00e9t\u00e9 ferm\u00e9e avant\ngot_sim_gone|the SIM was switched off or removed|\u062a\u0645 \u0625\u064a\u0642\u0627\u0641 \u0634\u0631\u064a\u062d\u0629 SIM \u0623\u0648 \u0625\u0632\u0627\u0644\u062a\u0647\u0627|die SIM wurde ausgeschaltet oder entfernt|la SIM se desactiv\u00f3 o se quit\u00f3|SIM\u304c\u30aa\u30d5\u306b\u3055\u308c\u305f\u304b\u53d6\u308a\u5916\u3055\u308c\u305f|SIM \u043e\u0442\u043a\u043b\u044e\u0447\u0438\u043b\u0438 \u0438\u043b\u0438 \u0432\u044b\u043d\u0443\u043b\u0438|SIM kapat\u0131ld\u0131 veya \u00e7\u0131kar\u0131ld\u0131|la SIM a \u00e9t\u00e9 d\u00e9sactiv\u00e9e ou retir\u00e9e\ngot_turned_off|it went off instead|\u062a\u0648\u0642\u0641 \u0628\u062f\u0644\u064b\u0627 \u0645\u0646 \u0630\u0644\u0643|es ging stattdessen aus|se desactiv\u00f3 en su lugar|\u4ee3\u308f\u308a\u306b\u30aa\u30d5\u306b\u306a\u3063\u305f|\u0432\u043c\u0435\u0441\u0442\u043e \u044d\u0442\u043e\u0433\u043e \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u043b\u043e\u0441\u044c|bunun yerine kapand\u0131|il s\u2019est d\u00e9sactiv\u00e9\ngot_recorder_restart|SystemUI, which records this, restarted in the middle|\u0623\u064f\u0639\u064a\u062f \u062a\u0634\u063a\u064a\u0644 SystemUI \u0627\u0644\u0630\u064a \u064a\u0633\u062c\u0651\u0644 \u0647\u0630\u0627 \u0641\u064a \u0645\u0646\u062a\u0635\u0641 \u0627\u0644\u0639\u0645\u0644\u064a\u0629|SystemUI, das dies aufzeichnet, startete mittendrin neu|SystemUI, que registra esto, se reinici\u00f3 a mitad|\u8a18\u9332\u4e2d\u306eSystemUI\u304c\u9014\u4e2d\u3067\u518d\u8d77\u52d5|SystemUI, \u043a\u043e\u0442\u043e\u0440\u044b\u0439 \u0432\u0435\u0434\u0451\u0442 \u0437\u0430\u043f\u0438\u0441\u044c, \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u043b\u0441\u044f \u0432 \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u0435|Bunu kaydeden SystemUI ortada yeniden ba\u015flad\u0131|SystemUI, qui enregistre ceci, a red\u00e9marr\u00e9 en cours de route\ngot_recorder_stopped|recording was switched off|\u062a\u0645 \u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u062a\u0633\u062c\u064a\u0644|die Aufzeichnung wurde ausgeschaltet|se desactiv\u00f3 el registro|\u8a18\u9332\u304c\u30aa\u30d5\u306b\u3055\u308c\u305f|\u0437\u0430\u043f\u0438\u0441\u044c \u0431\u044b\u043b\u0430 \u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0430|kay\u0131t kapat\u0131ld\u0131|l\u2019enregistrement a \u00e9t\u00e9 d\u00e9sactiv\u00e9\ngot_reboot|the phone restarted|\u0623\u064f\u0639\u064a\u062f \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0647\u0627\u062a\u0641|das Telefon startete neu|el tel\u00e9fono se reinici\u00f3|\u7aef\u672b\u304c\u518d\u8d77\u52d5|\u0442\u0435\u043b\u0435\u0444\u043e\u043d \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u0438\u043b\u0441\u044f|telefon yeniden ba\u015flad\u0131|le t\u00e9l\u00e9phone a red\u00e9marr\u00e9\ngot_user_switch|the user was changed|\u062a\u0645 \u062a\u063a\u064a\u064a\u0631 \u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645|der Nutzer wurde gewechselt|se cambi\u00f3 de usuario|\u30e6\u30fc\u30b6\u30fc\u304c\u5207\u308a\u66ff\u308f\u3063\u305f|\u0441\u043c\u0435\u043d\u0438\u043b\u0441\u044f \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044c|kullan\u0131c\u0131 de\u011fi\u015ftirildi|l\u2019utilisateur a chang\u00e9\ngot_id_missing|two requests could not be told apart|\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u062a\u0645\u064a\u064a\u0632 \u0628\u064a\u0646 \u0637\u0644\u0628\u064a\u0646|zwei Anforderungen waren nicht zu unterscheiden|no se pudieron distinguir dos solicitudes|2\u3064\u306e\u8981\u6c42\u3092\u533a\u5225\u3067\u304d\u306a\u3044|\u0434\u0432\u0430 \u0437\u0430\u043f\u0440\u043e\u0441\u0430 \u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0440\u0430\u0437\u043b\u0438\u0447\u0438\u0442\u044c|iki istek ay\u0131rt edilemedi|deux demandes impossibles \u00e0 distinguer\ns_failed|%1$s failed at the step \u201c%2$s\u201d.|%1$s: \u062d\u062f\u062b \u0627\u0644\u0641\u0634\u0644 \u0639\u0646\u062f \u0627\u0644\u062e\u0637\u0648\u0629 \u00ab%2$s\u00bb.|%1$s: fehlgeschlagen beim Schritt \u201e%2$s\u201c.|%1$s: fall\u00f3 en el paso \u00ab%2$s\u00bb.|%1$s\uff1a\u300c%2$s\u300d\u306e\u6bb5\u968e\u3067\u5931\u6557\u3057\u307e\u3057\u305f\u3002|%1$s: \u0441\u0431\u043e\u0439 \u043d\u0430 \u0448\u0430\u0433\u0435 \u00ab%2$s\u00bb.|%1$s: \u201c%2$s\u201d ad\u0131m\u0131nda ba\u015far\u0131s\u0131z oldu.|%1$s\u00a0: \u00e9chec \u00e0 l\u2019\u00e9tape \u00ab\u00a0%2$s\u00a0\u00bb.\ns_unknown|%1$s: how it ended is not known. The step \u201c%2$s\u201d was not seen.|%1$s: \u0644\u0627 \u064a\u064f\u0639\u0631\u0641 \u0643\u064a\u0641 \u0627\u0646\u062a\u0647\u062a. \u0644\u0645 \u062a\u064f\u0633\u062c\u064e\u0651\u0644 \u0627\u0644\u062e\u0637\u0648\u0629 \u00ab%2$s\u00bb.|%1$s: Ausgang unbekannt. Der Schritt \u201e%2$s\u201c wurde nicht gesehen.|%1$s: no se sabe c\u00f3mo termin\u00f3. No se vio el paso \u00ab%2$s\u00bb.|%1$s\uff1a\u7d50\u679c\u306f\u4e0d\u660e\u3067\u3059\u3002\u300c%2$s\u300d\u306e\u6bb5\u968e\u306f\u78ba\u8a8d\u3055\u308c\u3066\u3044\u307e\u305b\u3093\u3002|%1$s: \u0438\u0441\u0445\u043e\u0434 \u043d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u0435\u043d. \u0428\u0430\u0433 \u00ab%2$s\u00bb \u043d\u0435 \u0437\u0430\u0444\u0438\u043a\u0441\u0438\u0440\u043e\u0432\u0430\u043d.|%1$s: nas\u0131l bitti\u011fi bilinmiyor. \u201c%2$s\u201d ad\u0131m\u0131 g\u00f6r\u00fclmedi.|%1$s\u00a0: issue inconnue. L\u2019\u00e9tape \u00ab\u00a0%2$s\u00a0\u00bb n\u2019a pas \u00e9t\u00e9 vue.\ns_waiting|It was waiting for: %1$s. What came: %2$s.|\u0643\u0627\u0646 \u0641\u064a \u0627\u0646\u062a\u0638\u0627\u0631: %1$s. \u0645\u0627 \u062d\u062f\u062b: %2$s.|Gewartet wurde auf: %1$s. Stattdessen: %2$s.|Esperaba a: %1$s. Lo que ocurri\u00f3: %2$s.|\u5f85\u3063\u3066\u3044\u305f\u76f8\u624b\uff1a%1$s\u3002\u7d50\u679c\uff1a%2$s\u3002|\u041e\u0436\u0438\u0434\u0430\u043d\u0438\u0435: %1$s. \u0427\u0442\u043e \u043f\u0440\u043e\u0438\u0437\u043e\u0448\u043b\u043e: %2$s.|Beklenen: %1$s. Olan: %2$s.|En attente de\u00a0: %1$s. R\u00e9sultat\u00a0: %2$s.\ns_since|Since %1$s, for %2$s\u00a0s.|\u0645\u0646\u0630 %1$s\u060c \u0644\u0645\u062f\u0629 %2$s\u00a0\u062b.|Seit %1$s, %2$s\u00a0s lang.|Desde %1$s, durante %2$s\u00a0s.|%1$s\u304b\u3089%2$s\u79d2\u9593\u3002|\u0421 %1$s, \u0432 \u0442\u0435\u0447\u0435\u043d\u0438\u0435 %2$s\u00a0\u0441.|%1$s itibar\u0131yla, %2$s\u00a0sn boyunca.|Depuis %1$s, pendant %2$s\u00a0s.\ns_since_open|Last seen step at %1$s.|\u0622\u062e\u0631 \u062e\u0637\u0648\u0629 \u0645\u0633\u062c\u0651\u0644\u0629 \u0641\u064a %1$s.|Letzter gesehener Schritt um %1$s.|\u00daltimo paso visto: %1$s.|\u6700\u5f8c\u306b\u78ba\u8a8d\u3055\u308c\u305f\u6bb5\u968e\uff1a%1$s\u3002|\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0439 \u0437\u0430\u0444\u0438\u043a\u0441\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u044b\u0439 \u0448\u0430\u0433: %1$s.|Son g\u00f6r\u00fclen ad\u0131m: %1$s.|Derni\u00e8re \u00e9tape vue\u00a0: %1$s.\ns_good|It last worked at %1$s.|\u0646\u062c\u062d\u062a \u0622\u062e\u0631 \u0645\u0631\u0629 \u0641\u064a %1$s.|Zuletzt erfolgreich um %1$s.|Funcion\u00f3 por \u00faltima vez: %1$s.|\u6700\u5f8c\u306e\u6210\u529f\uff1a%1$s\u3002|\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0439 \u0440\u0430\u0437 \u0441\u0440\u0430\u0431\u043e\u0442\u0430\u043b\u043e: %1$s.|Son ba\u015far\u0131l\u0131 \u00e7al\u0131\u015fma: %1$s.|Dernier succ\u00e8s\u00a0: %1$s.\ns_nogood|No successful try has been recorded.|\u0644\u0645 \u062a\u064f\u0633\u062c\u064e\u0651\u0644 \u0623\u064a \u0645\u062d\u0627\u0648\u0644\u0629 \u0646\u0627\u062c\u062d\u0629.|Kein erfolgreicher Versuch aufgezeichnet.|No se ha registrado ning\u00fan intento correcto.|\u6210\u529f\u3057\u305f\u8a18\u9332\u306f\u3042\u308a\u307e\u305b\u3093\u3002|\u0423\u0441\u043f\u0435\u0448\u043d\u044b\u0445 \u043f\u043e\u043f\u044b\u0442\u043e\u043a \u043d\u0435 \u0437\u0430\u043f\u0438\u0441\u0430\u043d\u043e.|Kaydedilmi\u015f ba\u015far\u0131l\u0131 deneme yok.|Aucune tentative r\u00e9ussie enregistr\u00e9e.\ns_steps|Steps|\u0627\u0644\u062e\u0637\u0648\u0627\u062a|Schritte|Pasos|\u6bb5\u968e|\u0428\u0430\u0433\u0438|Ad\u0131mlar|\u00c9tapes\ns_brackets|In brackets: the last good try.|\u0628\u064a\u0646 \u0642\u0648\u0633\u064a\u0646: \u0622\u062e\u0631 \u0645\u062d\u0627\u0648\u0644\u0629 \u0646\u0627\u062c\u062d\u0629.|In Klammern: der letzte erfolgreiche Versuch.|Entre par\u00e9ntesis: el \u00faltimo intento correcto.|\uff08 \uff09\u5185\u306f\u6700\u5f8c\u306b\u6210\u529f\u3057\u305f\u3068\u304d\u306e\u5024\u3067\u3059\u3002|\u0412 \u0441\u043a\u043e\u0431\u043a\u0430\u0445: \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u044f\u044f \u0443\u0441\u043f\u0435\u0448\u043d\u0430\u044f \u043f\u043e\u043f\u044b\u0442\u043a\u0430.|Parantez i\u00e7inde: son ba\u015far\u0131l\u0131 deneme.|Entre parenth\u00e8ses\u00a0: le dernier essai r\u00e9ussi.\ns_seconds|%1$s\u00a0s|%1$s\u00a0\u062b|%1$s\u00a0s|%1$s\u00a0s|%1$s\u79d2|%1$s\u00a0\u0441|%1$s\u00a0sn|%1$s\u00a0s\ns_unseen|not seen|\u0644\u0645 \u062a\u064f\u0633\u062c\u064e\u0651\u0644|nicht gesehen|no visto|\u672a\u78ba\u8a8d|\u043d\u0435 \u0437\u0430\u0444\u0438\u043a\u0441\u0438\u0440\u043e\u0432\u0430\u043d|g\u00f6r\u00fclmedi|non vue\ns_none|No failed or unfinished action has been recorded. Missing fact: a recorded try of the action that went wrong. Turn recording on and repeat it.|\u0644\u0645 \u064a\u064f\u0633\u062c\u064e\u0651\u0644 \u0623\u064a \u0625\u062c\u0631\u0627\u0621 \u0641\u0627\u0634\u0644 \u0623\u0648 \u063a\u064a\u0631 \u0645\u0643\u062a\u0645\u0644. \u0627\u0644\u0645\u0639\u0644\u0648\u0645\u0629 \u0627\u0644\u0646\u0627\u0642\u0635\u0629: \u0645\u062d\u0627\u0648\u0644\u0629 \u0645\u0633\u062c\u0651\u0644\u0629 \u0644\u0644\u0625\u062c\u0631\u0627\u0621 \u0627\u0644\u0630\u064a \u062d\u062f\u062b \u0641\u064a\u0647 \u0627\u0644\u062e\u0637\u0623. \u0641\u0639\u0651\u0644 \u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u062b\u0645 \u0643\u0631\u0651\u0631\u0647.|Keine fehlgeschlagene oder unvollst\u00e4ndige Aktion aufgezeichnet. Es fehlt: ein aufgezeichneter Versuch der Aktion, die schiefging. Schalte die Aufzeichnung ein und wiederhole sie.|No se ha registrado ninguna acci\u00f3n fallida o sin terminar. Dato que falta: un intento registrado de la acci\u00f3n que fall\u00f3. Activa el registro y rep\u00edtela.|\u5931\u6557\u307e\u305f\u306f\u672a\u5b8c\u4e86\u306e\u64cd\u4f5c\u306f\u8a18\u9332\u3055\u308c\u3066\u3044\u307e\u305b\u3093\u3002\u4e0d\u8db3\u3057\u3066\u3044\u308b\u60c5\u5831\uff1a\u554f\u984c\u304c\u8d77\u304d\u305f\u64cd\u4f5c\u306e\u8a18\u9332\u3002\u8a18\u9332\u3092\u30aa\u30f3\u306b\u3057\u3066\u3001\u3082\u3046\u4e00\u5ea6\u64cd\u4f5c\u3057\u3066\u304f\u3060\u3055\u3044\u3002|\u041d\u0435\u0443\u0434\u0430\u0447\u043d\u044b\u0445 \u0438\u043b\u0438 \u043d\u0435\u0437\u0430\u0432\u0435\u0440\u0448\u0451\u043d\u043d\u044b\u0445 \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u0439 \u043d\u0435 \u0437\u0430\u043f\u0438\u0441\u0430\u043d\u043e. \u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u0437\u0430\u043f\u0438\u0441\u0438 \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u044f, \u043a\u043e\u0442\u043e\u0440\u043e\u0435 \u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c. \u0412\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0437\u0430\u043f\u0438\u0441\u044c \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u0435\u0433\u043e.|Ba\u015far\u0131s\u0131z veya tamamlanmam\u0131\u015f i\u015flem kaydedilmedi. Eksik bilgi: sorun \u00e7\u0131kan i\u015flemin kaydedilmi\u015f bir denemesi. Kayd\u0131 a\u00e7\u0131n ve i\u015flemi yineleyin.|Aucune action \u00e9chou\u00e9e ou inachev\u00e9e enregistr\u00e9e. Information manquante\u00a0: un essai enregistr\u00e9 de l\u2019action en cause. Activez l\u2019enregistrement et recommencez.\ns_unread|Not everything recorded could be read, so a failed action may be missing here.|\u062a\u0639\u0630\u0651\u0631\u062a \u0642\u0631\u0627\u0621\u0629 \u0628\u0639\u0636 \u0645\u0627 \u0633\u064f\u062c\u0651\u0644\u060c \u0644\u0630\u0627 \u0642\u062f \u064a\u0643\u0648\u0646 \u0647\u0646\u0627\u0643 \u0625\u062c\u0631\u0627\u0621 \u0641\u0627\u0634\u0644 \u063a\u064a\u0631 \u0638\u0627\u0647\u0631 \u0647\u0646\u0627.|Nicht alles Aufgezeichnete war lesbar. Eine fehlgeschlagene Aktion kann hier fehlen.|No se pudo leer todo lo registrado, as\u00ed que puede faltar aqu\u00ed una acci\u00f3n fallida.|\u8a18\u9332\u306e\u4e00\u90e8\u3092\u8aad\u307f\u53d6\u308c\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u5931\u6557\u3057\u305f\u64cd\u4f5c\u304c\u3053\u3053\u306b\u8868\u793a\u3055\u308c\u3066\u3044\u306a\u3044\u53ef\u80fd\u6027\u304c\u3042\u308a\u307e\u3059\u3002|\u041d\u0435 \u0432\u0441\u0451 \u0437\u0430\u043f\u0438\u0441\u0430\u043d\u043d\u043e\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c. \u0417\u0434\u0435\u0441\u044c \u043c\u043e\u0436\u0435\u0442 \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0442\u044c \u043d\u0435\u0443\u0434\u0430\u0432\u0448\u0435\u0433\u043e\u0441\u044f \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u044f.|Kaydedilenlerin t\u00fcm\u00fc okunamad\u0131. Ba\u015far\u0131s\u0131z bir i\u015flem burada eksik olabilir.|Une partie des enregistrements n\u2019a pas pu \u00eatre lue. Une action en \u00e9chec peut manquer ici.\ns_nofail|No failed action has been recorded.|\u0644\u0645 \u064a\u064f\u0633\u062c\u064e\u0651\u0644 \u0623\u064a \u0625\u062c\u0631\u0627\u0621 \u0641\u0627\u0634\u0644.|Kein fehlgeschlagener Vorgang aufgezeichnet.|No se ha registrado ninguna acci\u00f3n fallida.|\u5931\u6557\u3057\u305f\u64cd\u4f5c\u306f\u8a18\u9332\u3055\u308c\u3066\u3044\u307e\u305b\u3093\u3002|\u0421\u0431\u043e\u0435\u0432 \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u0439 \u043d\u0435 \u0437\u0430\u043f\u0438\u0441\u0430\u043d\u043e.|Kaydedilmi\u015f ba\u015far\u0131s\u0131z i\u015flem yok.|Aucune action en \u00e9chec enregistr\u00e9e.\ns_title|What happened|\u0645\u0627 \u0627\u0644\u0630\u064a \u062d\u062f\u062b|Was passiert ist|Qu\u00e9 ha pasado|\u4f55\u304c\u8d77\u304d\u305f\u304b|\u0427\u0442\u043e \u043f\u0440\u043e\u0438\u0437\u043e\u0448\u043b\u043e|Ne oldu|Ce qui s\u2019est pass\u00e9\n"

.field private static final WORDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 8
    const-string v6, "tr"

    const-string v7, "fr"

    const-string v0, "en"

    const-string v1, "ar"

    const-string v2, "de"

    const-string v3, "es"

    const-string v4, "ja"

    const-string v5, "ru"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathText;->LANGUAGES:[Ljava/lang/String;

    .line 9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4PathText;->WORDS:Ljava/util/Map;

    .line 99
    const-string v0, "text_scan|Text scan|\u0645\u0633\u062d \u0627\u0644\u0646\u0635 \u0636\u0648\u0626\u064a\u064b\u0627|Textscan|Escaneo de texto|\u30c6\u30ad\u30b9\u30c8\u30b9\u30ad\u30e3\u30f3|\u0421\u043a\u0430\u043d\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u0435 \u0442\u0435\u043a\u0441\u0442\u0430|Metin tarama|Num\u00e9risation de texte\nphoto|Taking a photo|\u0627\u0644\u062a\u0642\u0627\u0637 \u0635\u0648\u0631\u0629|Foto aufnehmen|Hacer una foto|\u5199\u771f\u306e\u64ae\u5f71|\u0421\u044a\u0451\u043c\u043a\u0430 \u0444\u043e\u0442\u043e|Foto\u011fraf \u00e7ekme|Prise de photo\ncamera_hal|Camera service, one picture|\u062e\u062f\u0645\u0629 \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627\u060c \u0635\u0648\u0631\u0629 \u0648\u0627\u062d\u062f\u0629|Kameradienst, ein Bild|Servicio de c\u00e1mara, una imagen|\u30ab\u30e1\u30e9\u30b5\u30fc\u30d3\u30b9\u30011\u679a|\u0421\u043b\u0443\u0436\u0431\u0430 \u043a\u0430\u043c\u0435\u0440\u044b, \u043e\u0434\u0438\u043d \u0441\u043d\u0438\u043c\u043e\u043a|Kamera hizmeti, tek g\u00f6r\u00fcnt\u00fc|Service photo, une image\ncall_start|Starting a call|\u0628\u062f\u0621 \u0645\u0643\u0627\u0644\u0645\u0629|Anruf starten|Iniciar una llamada|\u767a\u4fe1|\u0418\u0441\u0445\u043e\u0434\u044f\u0449\u0438\u0439 \u0432\u044b\u0437\u043e\u0432|Arama ba\u015flatma|Lancement d\u2019un appel\ncall_answer|Incoming call|\u0645\u0643\u0627\u0644\u0645\u0629 \u0648\u0627\u0631\u062f\u0629|Eingehender Anruf|Llamada entrante|\u7740\u4fe1|\u0412\u0445\u043e\u0434\u044f\u0449\u0438\u0439 \u0432\u044b\u0437\u043e\u0432|Gelen arama|Appel entrant\ncall_end|Ending a call|\u0625\u0646\u0647\u0627\u0621 \u0645\u0643\u0627\u0644\u0645\u0629|Anruf beenden|Finalizar una llamada|\u901a\u8a71\u306e\u7d42\u4e86|\u0417\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u0438\u0435 \u0432\u044b\u0437\u043e\u0432\u0430|Aramay\u0131 sonland\u0131rma|Fin d\u2019un appel\naudio_release|Sound after a call|\u0627\u0644\u0635\u0648\u062a \u0628\u0639\u062f \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0629|Ton nach einem Anruf|Sonido tras una llamada|\u901a\u8a71\u5f8c\u306e\u97f3\u58f0|\u0417\u0432\u0443\u043a \u043f\u043e\u0441\u043b\u0435 \u0432\u044b\u0437\u043e\u0432\u0430|Arama sonras\u0131 ses|Son apr\u00e8s un appel\nbt_audio|Bluetooth media connection|\u0627\u062a\u0635\u0627\u0644 Bluetooth \u0644\u0644\u0648\u0633\u0627\u0626\u0637|Bluetooth-Medienverbindung|Conexi\u00f3n Bluetooth multimedia|Bluetooth\u30e1\u30c7\u30a3\u30a2\u63a5\u7d9a|\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 Bluetooth \u0434\u043b\u044f \u043c\u0435\u0434\u0438\u0430|Bluetooth medya ba\u011flant\u0131s\u0131|Connexion Bluetooth multim\u00e9dia\nbt_call|Bluetooth call connection|\u0627\u062a\u0635\u0627\u0644 Bluetooth \u0644\u0644\u0645\u0643\u0627\u0644\u0645\u0627\u062a|Bluetooth-Anrufverbindung|Conexi\u00f3n Bluetooth de llamadas|Bluetooth\u901a\u8a71\u63a5\u7d9a|\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 Bluetooth \u0434\u043b\u044f \u0432\u044b\u0437\u043e\u0432\u043e\u0432|Bluetooth arama ba\u011flant\u0131s\u0131|Connexion Bluetooth pour les appels\nwifi|Wi-Fi connection|\u0627\u062a\u0635\u0627\u0644 Wi-Fi|WLAN-Verbindung|Conexi\u00f3n Wi-Fi|Wi-Fi\u63a5\u7d9a|\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 Wi-Fi|Wi-Fi ba\u011flant\u0131s\u0131|Connexion Wi-Fi\nnfc_on|Switching NFC on|\u062a\u0634\u063a\u064a\u0644 NFC|NFC einschalten|Activar NFC|NFC\u3092\u30aa\u30f3\u306b\u3059\u308b|\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 NFC|NFC\u2019yi a\u00e7ma|Activation du NFC\nnfc_off|Switching NFC off|\u0625\u064a\u0642\u0627\u0641 NFC|NFC ausschalten|Desactivar NFC|NFC\u3092\u30aa\u30d5\u306b\u3059\u308b|\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 NFC|NFC\u2019yi kapatma|D\u00e9sactivation du NFC\ninstall|Installing an app|\u062a\u062b\u0628\u064a\u062a \u062a\u0637\u0628\u064a\u0642|App-Installation|Instalar una aplicaci\u00f3n|\u30a2\u30d7\u30ea\u306e\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb|\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f|Uygulama y\u00fckleme|Installation d\u2019une application\nunlock|Unlocking|\u0641\u062a\u062d \u0627\u0644\u0642\u0641\u0644|Entsperren|Desbloqueo|\u30ed\u30c3\u30af\u89e3\u9664|\u0420\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u043a\u0430|Kilit a\u00e7ma|D\u00e9verrouillage\nboot|Phone start|\u0628\u062f\u0621 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0647\u0627\u062a\u0641|Telefonstart|Inicio del tel\u00e9fono|\u7aef\u672b\u306e\u8d77\u52d5|\u0417\u0430\u043f\u0443\u0441\u043a \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430|Telefonun a\u00e7\u0131l\u0131\u015f\u0131|D\u00e9marrage du t\u00e9l\u00e9phone\ntap|button tapped|\u0627\u0644\u0636\u063a\u0637 \u0639\u0644\u0649 \u0627\u0644\u0632\u0631|Taste angetippt|bot\u00f3n pulsado|\u30dc\u30bf\u30f3\u306e\u30bf\u30c3\u30d7|\u043d\u0430\u0436\u0430\u0442\u0438\u0435 \u043a\u043d\u043e\u043f\u043a\u0438|d\u00fc\u011fmeye dokunuldu|bouton touch\u00e9\nrequest|picture requested|\u0637\u0644\u0628 \u0627\u0644\u0635\u0648\u0631\u0629|Bild angefordert|imagen solicitada|\u64ae\u5f71\u306e\u8981\u6c42|\u0437\u0430\u043f\u0440\u043e\u0441 \u0441\u043d\u0438\u043c\u043a\u0430|g\u00f6r\u00fcnt\u00fc istendi|image demand\u00e9e\nsequence|picture request sent|\u0625\u0631\u0633\u0627\u0644 \u0637\u0644\u0628 \u0627\u0644\u0635\u0648\u0631\u0629|Bildanforderung gesendet|solicitud de imagen enviada|\u64ae\u5f71\u8981\u6c42\u306e\u9001\u4fe1|\u0437\u0430\u043f\u0440\u043e\u0441 \u0441\u043d\u0438\u043c\u043a\u0430 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d|g\u00f6r\u00fcnt\u00fc iste\u011fi g\u00f6nderildi|demande d\u2019image envoy\u00e9e\naccepted|request accepted|\u0642\u0628\u0648\u0644 \u0627\u0644\u0637\u0644\u0628|Anforderung angenommen|solicitud aceptada|\u8981\u6c42\u306e\u53d7\u3051\u4ed8\u3051|\u0437\u0430\u043f\u0440\u043e\u0441 \u043f\u0440\u0438\u043d\u044f\u0442|istek kabul edildi|demande accept\u00e9e\ncapture_started|picture started|\u0628\u062f\u0621 \u0627\u0644\u0627\u0644\u062a\u0642\u0627\u0637|Aufnahme begonnen|captura iniciada|\u64ae\u5f71\u306e\u958b\u59cb|\u0441\u044a\u0451\u043c\u043a\u0430 \u043d\u0430\u0447\u0430\u043b\u0430\u0441\u044c|\u00e7ekim ba\u015flad\u0131|capture commenc\u00e9e\ncaptured|picture taken|\u062a\u0645 \u0627\u0644\u0627\u0644\u062a\u0642\u0627\u0637|Aufnahme fertig|captura terminada|\u64ae\u5f71\u306e\u5b8c\u4e86|\u0441\u043d\u0438\u043c\u043e\u043a \u0441\u0434\u0435\u043b\u0430\u043d|\u00e7ekim bitti|capture termin\u00e9e\nimage_sent|picture sent to the app|\u0625\u0631\u0633\u0627\u0644 \u0627\u0644\u0635\u0648\u0631\u0629 \u0625\u0644\u0649 \u0627\u0644\u062a\u0637\u0628\u064a\u0642|Bild an die App gesendet|imagen enviada a la aplicaci\u00f3n|\u30a2\u30d7\u30ea\u3078\u306e\u753b\u50cf\u9001\u4fe1|\u0441\u043d\u0438\u043c\u043e\u043a \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044e|g\u00f6r\u00fcnt\u00fc uygulamaya g\u00f6nderildi|image envoy\u00e9e \u00e0 l\u2019application\nimage_received|picture received by the app|\u0627\u0633\u062a\u0644\u0627\u0645 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0644\u0644\u0635\u0648\u0631\u0629|Bild in der App angekommen|imagen recibida por la aplicaci\u00f3n|\u30a2\u30d7\u30ea\u3067\u306e\u753b\u50cf\u53d7\u4fe1|\u0441\u043d\u0438\u043c\u043e\u043a \u043f\u043e\u043b\u0443\u0447\u0435\u043d \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435\u043c|g\u00f6r\u00fcnt\u00fc uygulamaya ula\u015ft\u0131|image re\u00e7ue par l\u2019application\ndone|finished|\u0627\u0643\u062a\u0645\u0644|fertig|terminado|\u5b8c\u4e86|\u0433\u043e\u0442\u043e\u0432\u043e|tamamland\u0131|termin\u00e9\nqueued|picture queued|\u0627\u0644\u0635\u0648\u0631\u0629 \u0641\u064a \u0642\u0627\u0626\u0645\u0629 \u0627\u0644\u0627\u0646\u062a\u0638\u0627\u0631|Bild eingereiht|imagen en cola|\u753b\u50cf\u306e\u5f85\u6a5f|\u0441\u043d\u0438\u043c\u043e\u043a \u0432 \u043e\u0447\u0435\u0440\u0435\u0434\u0438|g\u00f6r\u00fcnt\u00fc s\u0131rada|image en file d\u2019attente\nsubmitted|picture handed over|\u062a\u0633\u0644\u064a\u0645 \u0627\u0644\u0635\u0648\u0631\u0629|Bild \u00fcbergeben|imagen entregada|\u753b\u50cf\u306e\u5f15\u304d\u6e21\u3057|\u0441\u043d\u0438\u043c\u043e\u043a \u043f\u0435\u0440\u0435\u0434\u0430\u043d|g\u00f6r\u00fcnt\u00fc iletildi|image transmise\nsnapshot|processing started|\u0628\u062f\u0621 \u0627\u0644\u0645\u0639\u0627\u0644\u062c\u0629|Verarbeitung begonnen|procesamiento iniciado|\u51e6\u7406\u306e\u958b\u59cb|\u043e\u0431\u0440\u0430\u0431\u043e\u0442\u043a\u0430 \u043d\u0430\u0447\u0430\u043b\u0430\u0441\u044c|i\u015fleme ba\u015flad\u0131|traitement commenc\u00e9\njpeg|picture file requested|\u0637\u0644\u0628 \u0645\u0644\u0641 \u0627\u0644\u0635\u0648\u0631\u0629|Bilddatei angefordert|archivo de imagen solicitado|\u753b\u50cf\u30d5\u30a1\u30a4\u30eb\u306e\u8981\u6c42|\u0437\u0430\u043f\u0440\u043e\u0448\u0435\u043d \u0444\u0430\u0439\u043b \u0441\u043d\u0438\u043c\u043a\u0430|g\u00f6r\u00fcnt\u00fc dosyas\u0131 istendi|fichier image demand\u00e9\ndialing|dialing|\u062c\u0627\u0631\u064d \u0627\u0644\u0627\u062a\u0635\u0627\u0644|W\u00e4hlen|marcando|\u30c0\u30a4\u30e4\u30eb\u4e2d|\u043d\u0430\u0431\u043e\u0440 \u043d\u043e\u043c\u0435\u0440\u0430|numara \u00e7evriliyor|num\u00e9rotation\nalerting|ringing at the other side|\u0627\u0644\u0631\u0646\u064a\u0646 \u0644\u062f\u0649 \u0627\u0644\u0637\u0631\u0641 \u0627\u0644\u0622\u062e\u0631|es klingelt beim Gegen\u00fcber|sonando en el otro lado|\u76f8\u624b\u5074\u306e\u547c\u3073\u51fa\u3057|\u0433\u0443\u0434\u043a\u0438 \u0443 \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a\u0430|kar\u015f\u0131 tarafta \u00e7al\u0131yor|sonnerie chez le correspondant\nringing|ringing|\u0627\u0644\u0631\u0646\u064a\u0646|es klingelt|sonando|\u547c\u3073\u51fa\u3057\u4e2d|\u0437\u0432\u043e\u043d\u043e\u043a|\u00e7al\u0131yor|sonnerie\nanswered|answered|\u062a\u0645 \u0627\u0644\u0631\u062f|angenommen|respondida|\u5fdc\u7b54|\u043e\u0442\u0432\u0435\u0442|yan\u0131tland\u0131|d\u00e9croch\u00e9\nending|hanging up|\u0625\u0646\u0647\u0627\u0621 \u0627\u0644\u0627\u062a\u0635\u0627\u0644|Auflegen|colgando|\u5207\u65ad\u4e2d|\u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u0438\u0435|kapat\u0131l\u0131yor|raccrochage\nended|call disconnected|\u0627\u0646\u0642\u0637\u0627\u0639 \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0629|Anruf getrennt|llamada desconectada|\u901a\u8a71\u306e\u5207\u65ad|\u0432\u044b\u0437\u043e\u0432 \u0440\u0430\u0437\u044a\u0435\u0434\u0438\u043d\u0451\u043d|arama kesildi|appel d\u00e9connect\u00e9\nidle|phone ready again|\u0627\u0644\u0647\u0627\u062a\u0641 \u062c\u0627\u0647\u0632 \u0645\u062c\u062f\u062f\u064b\u0627|Telefon wieder bereit|tel\u00e9fono listo de nuevo|\u5f85\u53d7\u3078\u306e\u5fa9\u5e30|\u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0441\u043d\u043e\u0432\u0430 \u0433\u043e\u0442\u043e\u0432|telefon yeniden haz\u0131r|t\u00e9l\u00e9phone de nouveau pr\u00eat\naudio_normal|sound back to normal|\u0639\u0648\u062f\u0629 \u0627\u0644\u0635\u0648\u062a \u0625\u0644\u0649 \u0627\u0644\u0648\u0636\u0639 \u0627\u0644\u0639\u0627\u062f\u064a|Ton wieder normal|sonido normal de nuevo|\u97f3\u58f0\u306e\u901a\u5e38\u5fa9\u5e30|\u0437\u0432\u0443\u043a \u0441\u043d\u043e\u0432\u0430 \u0432 \u043e\u0431\u044b\u0447\u043d\u043e\u043c \u0440\u0435\u0436\u0438\u043c\u0435|ses normale d\u00f6nd\u00fc|son revenu \u00e0 la normale\nconnecting|connecting|\u062c\u0627\u0631\u064d \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u062c\u0647\u0627\u0632|Verbindungsaufbau|conectando|\u63a5\u7d9a\u4e2d|\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435|ba\u011flan\u0131yor|connexion en cours\nconnected|connected|\u062a\u0645 \u0627\u0644\u0627\u062a\u0635\u0627\u0644|verbunden|conectado|\u63a5\u7d9a\u6e08\u307f|\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u043e|ba\u011fland\u0131|connect\u00e9\naddress|network address requested|\u0637\u0644\u0628 \u0639\u0646\u0648\u0627\u0646 \u0627\u0644\u0634\u0628\u0643\u0629|Netzwerkadresse angefordert|direcci\u00f3n de red solicitada|\u30a2\u30c9\u30ec\u30b9\u306e\u8981\u6c42|\u0437\u0430\u043f\u0440\u043e\u0448\u0435\u043d \u0441\u0435\u0442\u0435\u0432\u043e\u0439 \u0430\u0434\u0440\u0435\u0441|a\u011f adresi istendi|adresse r\u00e9seau demand\u00e9e\nturning_on|switching on|\u062c\u0627\u0631\u064d \u0627\u0644\u062a\u0634\u063a\u064a\u0644|wird eingeschaltet|activando|\u30aa\u30f3\u306b\u3057\u3066\u3044\u307e\u3059|\u0432\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435|a\u00e7\u0131l\u0131yor|activation\non|on|\u0645\u0641\u0639\u0651\u0644|an|activado|\u30aa\u30f3|\u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043e|a\u00e7\u0131k|activ\u00e9\nturning_off|switching off|\u062c\u0627\u0631\u064d \u0627\u0644\u0625\u064a\u0642\u0627\u0641|wird ausgeschaltet|desactivando|\u30aa\u30d5\u306b\u3057\u3066\u3044\u307e\u3059|\u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435|kapan\u0131yor|d\u00e9sactivation\noff|off|\u0645\u062a\u0648\u0642\u0641|aus|desactivado|\u30aa\u30d5|\u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e|kapal\u0131|d\u00e9sactiv\u00e9\ncreated|installation begun|\u0628\u062f\u0621 \u0627\u0644\u062a\u062b\u0628\u064a\u062a|Installation begonnen|instalaci\u00f3n iniciada|\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u958b\u59cb|\u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u043d\u0430\u0447\u0430\u0442\u0430|y\u00fckleme ba\u015flad\u0131|installation commenc\u00e9e\ninstalled|installed|\u062a\u0645 \u0627\u0644\u062a\u062b\u0628\u064a\u062a|installiert|instalada|\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u6e08\u307f|\u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e|y\u00fcklendi|install\u00e9e\nunlocked|unlocked|\u062a\u0645 \u0641\u062a\u062d \u0627\u0644\u0642\u0641\u0644|entsperrt|desbloqueado|\u30ed\u30c3\u30af\u89e3\u9664\u6e08\u307f|\u0440\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u0430\u043d\u043e|kilit a\u00e7\u0131ld\u0131|d\u00e9verrouill\u00e9\nstarted|Android started|\u0628\u062f\u0623 Android|Android gestartet|Android iniciado|Android\u306e\u8d77\u52d5|Android \u0437\u0430\u043f\u0443\u0449\u0435\u043d|Android ba\u015flad\u0131|Android d\u00e9marr\u00e9\npreloaded|common parts loaded|\u062a\u062d\u0645\u064a\u0644 \u0627\u0644\u0623\u062c\u0632\u0627\u0621 \u0627\u0644\u0645\u0634\u062a\u0631\u0643\u0629|gemeinsame Teile geladen|componentes comunes cargados|\u5171\u901a\u90e8\u5206\u306e\u8aad\u307f\u8fbc\u307f|\u043e\u0431\u0449\u0438\u0435 \u0447\u0430\u0441\u0442\u0438 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u044b|ortak b\u00f6l\u00fcmler y\u00fcklendi|\u00e9l\u00e9ments communs charg\u00e9s\nsystem|system started|\u0628\u062f\u0623 \u0627\u0644\u0646\u0638\u0627\u0645|System gestartet|sistema iniciado|\u30b7\u30b9\u30c6\u30e0\u306e\u8d77\u52d5|\u0441\u0438\u0441\u0442\u0435\u043c\u0430 \u0437\u0430\u043f\u0443\u0449\u0435\u043d\u0430|sistem ba\u015flad\u0131|syst\u00e8me d\u00e9marr\u00e9\npackages|apps read|\u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a|Apps eingelesen|aplicaciones le\u00eddas|\u30a2\u30d7\u30ea\u306e\u8aad\u307f\u8fbc\u307f|\u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d\u044b|uygulamalar okundu|applications lues\nactivities|system ready|\u0627\u0644\u0646\u0638\u0627\u0645 \u062c\u0627\u0647\u0632|System bereit|sistema listo|\u30b7\u30b9\u30c6\u30e0\u306e\u6e96\u5099\u5b8c\u4e86|\u0441\u0438\u0441\u0442\u0435\u043c\u0430 \u0433\u043e\u0442\u043e\u0432\u0430|sistem haz\u0131r|syst\u00e8me pr\u00eat\nscreen|screen on|\u0627\u0644\u0634\u0627\u0634\u0629 \u062a\u0639\u0645\u0644|Bildschirm an|pantalla encendida|\u753b\u9762\u30aa\u30f3|\u044d\u043a\u0440\u0430\u043d \u0432\u043a\u043b\u044e\u0447\u0451\u043d|ekran a\u00e7\u0131k|\u00e9cran allum\u00e9\nperson|a person|\u0634\u062e\u0635|eine Person|una persona|\u4eba\u306e\u64cd\u4f5c|\u0447\u0435\u043b\u043e\u0432\u0435\u043a|bir ki\u015fi|une personne\ncamera_app|the Camera app|\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627|die Kamera-App|la aplicaci\u00f3n C\u00e1mara|\u30ab\u30e1\u30e9\u30a2\u30d7\u30ea|\u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u00ab\u041a\u0430\u043c\u0435\u0440\u0430\u00bb|Kamera uygulamas\u0131|l\u2019application Appareil photo\ncamera_hal_who|the camera service|\u062e\u062f\u0645\u0629 \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627|der Kameradienst|el servicio de c\u00e1mara|\u30ab\u30e1\u30e9\u30b5\u30fc\u30d3\u30b9|\u0441\u043b\u0443\u0436\u0431\u0430 \u043a\u0430\u043c\u0435\u0440\u044b|kamera hizmeti|le service photo\nradio|the modem|\u0627\u0644\u0645\u0648\u062f\u0645|das Modem|el m\u00f3dem|\u30e2\u30c7\u30e0|\u043c\u043e\u0434\u0435\u043c|modem|le modem\nphone_service|the phone service|\u062e\u062f\u0645\u0629 \u0627\u0644\u0647\u0627\u062a\u0641|der Telefondienst|el servicio de tel\u00e9fono|\u96fb\u8a71\u30b5\u30fc\u30d3\u30b9|\u0441\u043b\u0443\u0436\u0431\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430|telefon hizmeti|le service t\u00e9l\u00e9phonique\naudio_service|the sound service|\u062e\u062f\u0645\u0629 \u0627\u0644\u0635\u0648\u062a|der Audiodienst|el servicio de sonido|\u97f3\u58f0\u30b5\u30fc\u30d3\u30b9|\u0441\u043b\u0443\u0436\u0431\u0430 \u0437\u0432\u0443\u043a\u0430|ses hizmeti|le service audio\nbluetooth|Bluetooth or the other device|Bluetooth \u0623\u0648 \u0627\u0644\u062c\u0647\u0627\u0632 \u0627\u0644\u0622\u062e\u0631|Bluetooth oder das andere Ger\u00e4t|Bluetooth o el otro dispositivo|Bluetooth\u307e\u305f\u306f\u76f8\u624b\u306e\u6a5f\u5668|Bluetooth \u0438\u043b\u0438 \u0434\u0440\u0443\u0433\u043e\u0435 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e|Bluetooth veya di\u011fer cihaz|Bluetooth ou l\u2019autre appareil\nwifi_who|Wi-Fi or the router|Wi-Fi \u0623\u0648 \u062c\u0647\u0627\u0632 \u0627\u0644\u062a\u0648\u062c\u064a\u0647|WLAN oder der Router|Wi-Fi o el router|Wi-Fi\u307e\u305f\u306f\u30eb\u30fc\u30bf\u30fc|Wi-Fi \u0438\u043b\u0438 \u0440\u043e\u0443\u0442\u0435\u0440|Wi-Fi veya y\u00f6nlendirici|le Wi-Fi ou le routeur\nnfc_service|the NFC service|\u062e\u062f\u0645\u0629 NFC|der NFC-Dienst|el servicio NFC|NFC\u30b5\u30fc\u30d3\u30b9|\u0441\u043b\u0443\u0436\u0431\u0430 NFC|NFC hizmeti|le service NFC\ngot_timeout|no answer came|\u0644\u0645 \u064a\u0635\u0644 \u0623\u064a \u0631\u062f|keine Antwort|no hubo respuesta|\u5fdc\u7b54\u306a\u3057|\u043e\u0442\u0432\u0435\u0442\u0430 \u043d\u0435 \u0431\u044b\u043b\u043e|yan\u0131t gelmedi|aucune r\u00e9ponse\ngot_camera_error|the Camera app reported an error|\u0623\u0628\u0644\u063a \u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627 \u0639\u0646 \u062e\u0637\u0623|die Kamera-App meldete einen Fehler|la aplicaci\u00f3n C\u00e1mara inform\u00f3 de un error|\u30ab\u30e1\u30e9\u30a2\u30d7\u30ea\u304c\u30a8\u30e9\u30fc\u3092\u5831\u544a|\u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u00ab\u041a\u0430\u043c\u0435\u0440\u0430\u00bb \u0441\u043e\u043e\u0431\u0449\u0438\u043b\u043e \u043e\u0431 \u043e\u0448\u0438\u0431\u043a\u0435|Kamera uygulamas\u0131 hata bildirdi|l\u2019application Appareil photo a signal\u00e9 une erreur\ngot_no_connection|no connection came about, the reason is not known|\u0644\u0645 \u064a\u062a\u0645 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0648\u0627\u0644\u0633\u0628\u0628 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641|keine Verbindung, der Grund ist nicht bekannt|no hubo conexi\u00f3n, no se conoce el motivo|\u63a5\u7d9a\u3067\u304d\u305a\u3001\u7406\u7531\u306f\u4e0d\u660e|\u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f \u043d\u0435 \u0431\u044b\u043b\u043e, \u043f\u0440\u0438\u0447\u0438\u043d\u0430 \u043d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u0430|ba\u011flant\u0131 kurulamad\u0131, nedeni bilinmiyor|pas de connexion, raison inconnue\ngot_camera_closed|the camera was closed before that|\u0623\u064f\u063a\u0644\u0642\u062a \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627 \u0642\u0628\u0644 \u0630\u0644\u0643|die Kamera wurde vorher geschlossen|la c\u00e1mara se cerr\u00f3 antes|\u305d\u306e\u524d\u306b\u30ab\u30e1\u30e9\u304c\u9589\u3058\u3089\u308c\u305f|\u043a\u0430\u043c\u0435\u0440\u0430 \u0431\u044b\u043b\u0430 \u0437\u0430\u043a\u0440\u044b\u0442\u0430 \u0440\u0430\u043d\u044c\u0448\u0435|kamera bundan \u00f6nce kapat\u0131ld\u0131|la cam\u00e9ra a \u00e9t\u00e9 ferm\u00e9e avant\ngot_sim_gone|the SIM was switched off or removed|\u062a\u0645 \u0625\u064a\u0642\u0627\u0641 \u0634\u0631\u064a\u062d\u0629 SIM \u0623\u0648 \u0625\u0632\u0627\u0644\u062a\u0647\u0627|die SIM wurde ausgeschaltet oder entfernt|la SIM se desactiv\u00f3 o se quit\u00f3|SIM\u304c\u30aa\u30d5\u306b\u3055\u308c\u305f\u304b\u53d6\u308a\u5916\u3055\u308c\u305f|SIM \u043e\u0442\u043a\u043b\u044e\u0447\u0438\u043b\u0438 \u0438\u043b\u0438 \u0432\u044b\u043d\u0443\u043b\u0438|SIM kapat\u0131ld\u0131 veya \u00e7\u0131kar\u0131ld\u0131|la SIM a \u00e9t\u00e9 d\u00e9sactiv\u00e9e ou retir\u00e9e\ngot_turned_off|it went off instead|\u062a\u0648\u0642\u0641 \u0628\u062f\u0644\u064b\u0627 \u0645\u0646 \u0630\u0644\u0643|es ging stattdessen aus|se desactiv\u00f3 en su lugar|\u4ee3\u308f\u308a\u306b\u30aa\u30d5\u306b\u306a\u3063\u305f|\u0432\u043c\u0435\u0441\u0442\u043e \u044d\u0442\u043e\u0433\u043e \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u043b\u043e\u0441\u044c|bunun yerine kapand\u0131|il s\u2019est d\u00e9sactiv\u00e9\ngot_recorder_restart|SystemUI, which records this, restarted in the middle|\u0623\u064f\u0639\u064a\u062f \u062a\u0634\u063a\u064a\u0644 SystemUI \u0627\u0644\u0630\u064a \u064a\u0633\u062c\u0651\u0644 \u0647\u0630\u0627 \u0641\u064a \u0645\u0646\u062a\u0635\u0641 \u0627\u0644\u0639\u0645\u0644\u064a\u0629|SystemUI, das dies aufzeichnet, startete mittendrin neu|SystemUI, que registra esto, se reinici\u00f3 a mitad|\u8a18\u9332\u4e2d\u306eSystemUI\u304c\u9014\u4e2d\u3067\u518d\u8d77\u52d5|SystemUI, \u043a\u043e\u0442\u043e\u0440\u044b\u0439 \u0432\u0435\u0434\u0451\u0442 \u0437\u0430\u043f\u0438\u0441\u044c, \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u043b\u0441\u044f \u0432 \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u0435|Bunu kaydeden SystemUI ortada yeniden ba\u015flad\u0131|SystemUI, qui enregistre ceci, a red\u00e9marr\u00e9 en cours de route\ngot_recorder_stopped|recording was switched off|\u062a\u0645 \u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u062a\u0633\u062c\u064a\u0644|die Aufzeichnung wurde ausgeschaltet|se desactiv\u00f3 el registro|\u8a18\u9332\u304c\u30aa\u30d5\u306b\u3055\u308c\u305f|\u0437\u0430\u043f\u0438\u0441\u044c \u0431\u044b\u043b\u0430 \u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0430|kay\u0131t kapat\u0131ld\u0131|l\u2019enregistrement a \u00e9t\u00e9 d\u00e9sactiv\u00e9\ngot_reboot|the phone restarted|\u0623\u064f\u0639\u064a\u062f \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0647\u0627\u062a\u0641|das Telefon startete neu|el tel\u00e9fono se reinici\u00f3|\u7aef\u672b\u304c\u518d\u8d77\u52d5|\u0442\u0435\u043b\u0435\u0444\u043e\u043d \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u0438\u043b\u0441\u044f|telefon yeniden ba\u015flad\u0131|le t\u00e9l\u00e9phone a red\u00e9marr\u00e9\ngot_user_switch|the user was changed|\u062a\u0645 \u062a\u063a\u064a\u064a\u0631 \u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645|der Nutzer wurde gewechselt|se cambi\u00f3 de usuario|\u30e6\u30fc\u30b6\u30fc\u304c\u5207\u308a\u66ff\u308f\u3063\u305f|\u0441\u043c\u0435\u043d\u0438\u043b\u0441\u044f \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044c|kullan\u0131c\u0131 de\u011fi\u015ftirildi|l\u2019utilisateur a chang\u00e9\ngot_id_missing|two requests could not be told apart|\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u062a\u0645\u064a\u064a\u0632 \u0628\u064a\u0646 \u0637\u0644\u0628\u064a\u0646|zwei Anforderungen waren nicht zu unterscheiden|no se pudieron distinguir dos solicitudes|2\u3064\u306e\u8981\u6c42\u3092\u533a\u5225\u3067\u304d\u306a\u3044|\u0434\u0432\u0430 \u0437\u0430\u043f\u0440\u043e\u0441\u0430 \u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0440\u0430\u0437\u043b\u0438\u0447\u0438\u0442\u044c|iki istek ay\u0131rt edilemedi|deux demandes impossibles \u00e0 distinguer\ns_failed|%1$s failed at the step \u201c%2$s\u201d.|%1$s: \u062d\u062f\u062b \u0627\u0644\u0641\u0634\u0644 \u0639\u0646\u062f \u0627\u0644\u062e\u0637\u0648\u0629 \u00ab%2$s\u00bb.|%1$s: fehlgeschlagen beim Schritt \u201e%2$s\u201c.|%1$s: fall\u00f3 en el paso \u00ab%2$s\u00bb.|%1$s\uff1a\u300c%2$s\u300d\u306e\u6bb5\u968e\u3067\u5931\u6557\u3057\u307e\u3057\u305f\u3002|%1$s: \u0441\u0431\u043e\u0439 \u043d\u0430 \u0448\u0430\u0433\u0435 \u00ab%2$s\u00bb.|%1$s: \u201c%2$s\u201d ad\u0131m\u0131nda ba\u015far\u0131s\u0131z oldu.|%1$s\u00a0: \u00e9chec \u00e0 l\u2019\u00e9tape \u00ab\u00a0%2$s\u00a0\u00bb.\ns_unknown|%1$s: how it ended is not known. The step \u201c%2$s\u201d was not seen.|%1$s: \u0644\u0627 \u064a\u064f\u0639\u0631\u0641 \u0643\u064a\u0641 \u0627\u0646\u062a\u0647\u062a. \u0644\u0645 \u062a\u064f\u0633\u062c\u064e\u0651\u0644 \u0627\u0644\u062e\u0637\u0648\u0629 \u00ab%2$s\u00bb.|%1$s: Ausgang unbekannt. Der Schritt \u201e%2$s\u201c wurde nicht gesehen.|%1$s: no se sabe c\u00f3mo termin\u00f3. No se vio el paso \u00ab%2$s\u00bb.|%1$s\uff1a\u7d50\u679c\u306f\u4e0d\u660e\u3067\u3059\u3002\u300c%2$s\u300d\u306e\u6bb5\u968e\u306f\u78ba\u8a8d\u3055\u308c\u3066\u3044\u307e\u305b\u3093\u3002|%1$s: \u0438\u0441\u0445\u043e\u0434 \u043d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u0435\u043d. \u0428\u0430\u0433 \u00ab%2$s\u00bb \u043d\u0435 \u0437\u0430\u0444\u0438\u043a\u0441\u0438\u0440\u043e\u0432\u0430\u043d.|%1$s: nas\u0131l bitti\u011fi bilinmiyor. \u201c%2$s\u201d ad\u0131m\u0131 g\u00f6r\u00fclmedi.|%1$s\u00a0: issue inconnue. L\u2019\u00e9tape \u00ab\u00a0%2$s\u00a0\u00bb n\u2019a pas \u00e9t\u00e9 vue.\ns_waiting|It was waiting for: %1$s. What came: %2$s.|\u0643\u0627\u0646 \u0641\u064a \u0627\u0646\u062a\u0638\u0627\u0631: %1$s. \u0645\u0627 \u062d\u062f\u062b: %2$s.|Gewartet wurde auf: %1$s. Stattdessen: %2$s.|Esperaba a: %1$s. Lo que ocurri\u00f3: %2$s.|\u5f85\u3063\u3066\u3044\u305f\u76f8\u624b\uff1a%1$s\u3002\u7d50\u679c\uff1a%2$s\u3002|\u041e\u0436\u0438\u0434\u0430\u043d\u0438\u0435: %1$s. \u0427\u0442\u043e \u043f\u0440\u043e\u0438\u0437\u043e\u0448\u043b\u043e: %2$s.|Beklenen: %1$s. Olan: %2$s.|En attente de\u00a0: %1$s. R\u00e9sultat\u00a0: %2$s.\ns_since|Since %1$s, for %2$s\u00a0s.|\u0645\u0646\u0630 %1$s\u060c \u0644\u0645\u062f\u0629 %2$s\u00a0\u062b.|Seit %1$s, %2$s\u00a0s lang.|Desde %1$s, durante %2$s\u00a0s.|%1$s\u304b\u3089%2$s\u79d2\u9593\u3002|\u0421 %1$s, \u0432 \u0442\u0435\u0447\u0435\u043d\u0438\u0435 %2$s\u00a0\u0441.|%1$s itibar\u0131yla, %2$s\u00a0sn boyunca.|Depuis %1$s, pendant %2$s\u00a0s.\ns_since_open|Last seen step at %1$s.|\u0622\u062e\u0631 \u062e\u0637\u0648\u0629 \u0645\u0633\u062c\u0651\u0644\u0629 \u0641\u064a %1$s.|Letzter gesehener Schritt um %1$s.|\u00daltimo paso visto: %1$s.|\u6700\u5f8c\u306b\u78ba\u8a8d\u3055\u308c\u305f\u6bb5\u968e\uff1a%1$s\u3002|\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0439 \u0437\u0430\u0444\u0438\u043a\u0441\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u044b\u0439 \u0448\u0430\u0433: %1$s.|Son g\u00f6r\u00fclen ad\u0131m: %1$s.|Derni\u00e8re \u00e9tape vue\u00a0: %1$s.\ns_good|It last worked at %1$s.|\u0646\u062c\u062d\u062a \u0622\u062e\u0631 \u0645\u0631\u0629 \u0641\u064a %1$s.|Zuletzt erfolgreich um %1$s.|Funcion\u00f3 por \u00faltima vez: %1$s.|\u6700\u5f8c\u306e\u6210\u529f\uff1a%1$s\u3002|\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0439 \u0440\u0430\u0437 \u0441\u0440\u0430\u0431\u043e\u0442\u0430\u043b\u043e: %1$s.|Son ba\u015far\u0131l\u0131 \u00e7al\u0131\u015fma: %1$s.|Dernier succ\u00e8s\u00a0: %1$s.\ns_nogood|No successful try has been recorded.|\u0644\u0645 \u062a\u064f\u0633\u062c\u064e\u0651\u0644 \u0623\u064a \u0645\u062d\u0627\u0648\u0644\u0629 \u0646\u0627\u062c\u062d\u0629.|Kein erfolgreicher Versuch aufgezeichnet.|No se ha registrado ning\u00fan intento correcto.|\u6210\u529f\u3057\u305f\u8a18\u9332\u306f\u3042\u308a\u307e\u305b\u3093\u3002|\u0423\u0441\u043f\u0435\u0448\u043d\u044b\u0445 \u043f\u043e\u043f\u044b\u0442\u043e\u043a \u043d\u0435 \u0437\u0430\u043f\u0438\u0441\u0430\u043d\u043e.|Kaydedilmi\u015f ba\u015far\u0131l\u0131 deneme yok.|Aucune tentative r\u00e9ussie enregistr\u00e9e.\ns_steps|Steps|\u0627\u0644\u062e\u0637\u0648\u0627\u062a|Schritte|Pasos|\u6bb5\u968e|\u0428\u0430\u0433\u0438|Ad\u0131mlar|\u00c9tapes\ns_brackets|In brackets: the last good try.|\u0628\u064a\u0646 \u0642\u0648\u0633\u064a\u0646: \u0622\u062e\u0631 \u0645\u062d\u0627\u0648\u0644\u0629 \u0646\u0627\u062c\u062d\u0629.|In Klammern: der letzte erfolgreiche Versuch.|Entre par\u00e9ntesis: el \u00faltimo intento correcto.|\uff08 \uff09\u5185\u306f\u6700\u5f8c\u306b\u6210\u529f\u3057\u305f\u3068\u304d\u306e\u5024\u3067\u3059\u3002|\u0412 \u0441\u043a\u043e\u0431\u043a\u0430\u0445: \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u044f\u044f \u0443\u0441\u043f\u0435\u0448\u043d\u0430\u044f \u043f\u043e\u043f\u044b\u0442\u043a\u0430.|Parantez i\u00e7inde: son ba\u015far\u0131l\u0131 deneme.|Entre parenth\u00e8ses\u00a0: le dernier essai r\u00e9ussi.\ns_seconds|%1$s\u00a0s|%1$s\u00a0\u062b|%1$s\u00a0s|%1$s\u00a0s|%1$s\u79d2|%1$s\u00a0\u0441|%1$s\u00a0sn|%1$s\u00a0s\ns_unseen|not seen|\u0644\u0645 \u062a\u064f\u0633\u062c\u064e\u0651\u0644|nicht gesehen|no visto|\u672a\u78ba\u8a8d|\u043d\u0435 \u0437\u0430\u0444\u0438\u043a\u0441\u0438\u0440\u043e\u0432\u0430\u043d|g\u00f6r\u00fclmedi|non vue\ns_none|No failed or unfinished action has been recorded. Missing fact: a recorded try of the action that went wrong. Turn recording on and repeat it.|\u0644\u0645 \u064a\u064f\u0633\u062c\u064e\u0651\u0644 \u0623\u064a \u0625\u062c\u0631\u0627\u0621 \u0641\u0627\u0634\u0644 \u0623\u0648 \u063a\u064a\u0631 \u0645\u0643\u062a\u0645\u0644. \u0627\u0644\u0645\u0639\u0644\u0648\u0645\u0629 \u0627\u0644\u0646\u0627\u0642\u0635\u0629: \u0645\u062d\u0627\u0648\u0644\u0629 \u0645\u0633\u062c\u0651\u0644\u0629 \u0644\u0644\u0625\u062c\u0631\u0627\u0621 \u0627\u0644\u0630\u064a \u062d\u062f\u062b \u0641\u064a\u0647 \u0627\u0644\u062e\u0637\u0623. \u0641\u0639\u0651\u0644 \u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u062b\u0645 \u0643\u0631\u0651\u0631\u0647.|Keine fehlgeschlagene oder unvollst\u00e4ndige Aktion aufgezeichnet. Es fehlt: ein aufgezeichneter Versuch der Aktion, die schiefging. Schalte die Aufzeichnung ein und wiederhole sie.|No se ha registrado ninguna acci\u00f3n fallida o sin terminar. Dato que falta: un intento registrado de la acci\u00f3n que fall\u00f3. Activa el registro y rep\u00edtela.|\u5931\u6557\u307e\u305f\u306f\u672a\u5b8c\u4e86\u306e\u64cd\u4f5c\u306f\u8a18\u9332\u3055\u308c\u3066\u3044\u307e\u305b\u3093\u3002\u4e0d\u8db3\u3057\u3066\u3044\u308b\u60c5\u5831\uff1a\u554f\u984c\u304c\u8d77\u304d\u305f\u64cd\u4f5c\u306e\u8a18\u9332\u3002\u8a18\u9332\u3092\u30aa\u30f3\u306b\u3057\u3066\u3001\u3082\u3046\u4e00\u5ea6\u64cd\u4f5c\u3057\u3066\u304f\u3060\u3055\u3044\u3002|\u041d\u0435\u0443\u0434\u0430\u0447\u043d\u044b\u0445 \u0438\u043b\u0438 \u043d\u0435\u0437\u0430\u0432\u0435\u0440\u0448\u0451\u043d\u043d\u044b\u0445 \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u0439 \u043d\u0435 \u0437\u0430\u043f\u0438\u0441\u0430\u043d\u043e. \u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u0437\u0430\u043f\u0438\u0441\u0438 \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u044f, \u043a\u043e\u0442\u043e\u0440\u043e\u0435 \u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c. \u0412\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0437\u0430\u043f\u0438\u0441\u044c \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u0435\u0433\u043e.|Ba\u015far\u0131s\u0131z veya tamamlanmam\u0131\u015f i\u015flem kaydedilmedi. Eksik bilgi: sorun \u00e7\u0131kan i\u015flemin kaydedilmi\u015f bir denemesi. Kayd\u0131 a\u00e7\u0131n ve i\u015flemi yineleyin.|Aucune action \u00e9chou\u00e9e ou inachev\u00e9e enregistr\u00e9e. Information manquante\u00a0: un essai enregistr\u00e9 de l\u2019action en cause. Activez l\u2019enregistrement et recommencez.\ns_unread|Not everything recorded could be read, so a failed action may be missing here.|\u062a\u0639\u0630\u0651\u0631\u062a \u0642\u0631\u0627\u0621\u0629 \u0628\u0639\u0636 \u0645\u0627 \u0633\u064f\u062c\u0651\u0644\u060c \u0644\u0630\u0627 \u0642\u062f \u064a\u0643\u0648\u0646 \u0647\u0646\u0627\u0643 \u0625\u062c\u0631\u0627\u0621 \u0641\u0627\u0634\u0644 \u063a\u064a\u0631 \u0638\u0627\u0647\u0631 \u0647\u0646\u0627.|Nicht alles Aufgezeichnete war lesbar. Eine fehlgeschlagene Aktion kann hier fehlen.|No se pudo leer todo lo registrado, as\u00ed que puede faltar aqu\u00ed una acci\u00f3n fallida.|\u8a18\u9332\u306e\u4e00\u90e8\u3092\u8aad\u307f\u53d6\u308c\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u5931\u6557\u3057\u305f\u64cd\u4f5c\u304c\u3053\u3053\u306b\u8868\u793a\u3055\u308c\u3066\u3044\u306a\u3044\u53ef\u80fd\u6027\u304c\u3042\u308a\u307e\u3059\u3002|\u041d\u0435 \u0432\u0441\u0451 \u0437\u0430\u043f\u0438\u0441\u0430\u043d\u043d\u043e\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c. \u0417\u0434\u0435\u0441\u044c \u043c\u043e\u0436\u0435\u0442 \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0442\u044c \u043d\u0435\u0443\u0434\u0430\u0432\u0448\u0435\u0433\u043e\u0441\u044f \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u044f.|Kaydedilenlerin t\u00fcm\u00fc okunamad\u0131. Ba\u015far\u0131s\u0131z bir i\u015flem burada eksik olabilir.|Une partie des enregistrements n\u2019a pas pu \u00eatre lue. Une action en \u00e9chec peut manquer ici.\ns_nofail|No failed action has been recorded.|\u0644\u0645 \u064a\u064f\u0633\u062c\u064e\u0651\u0644 \u0623\u064a \u0625\u062c\u0631\u0627\u0621 \u0641\u0627\u0634\u0644.|Kein fehlgeschlagener Vorgang aufgezeichnet.|No se ha registrado ninguna acci\u00f3n fallida.|\u5931\u6557\u3057\u305f\u64cd\u4f5c\u306f\u8a18\u9332\u3055\u308c\u3066\u3044\u307e\u305b\u3093\u3002|\u0421\u0431\u043e\u0435\u0432 \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u0439 \u043d\u0435 \u0437\u0430\u043f\u0438\u0441\u0430\u043d\u043e.|Kaydedilmi\u015f ba\u015far\u0131s\u0131z i\u015flem yok.|Aucune action en \u00e9chec enregistr\u00e9e.\ns_title|What happened|\u0645\u0627 \u0627\u0644\u0630\u064a \u062d\u062f\u062b|Was passiert ist|Qu\u00e9 ha pasado|\u4f55\u304c\u8d77\u304d\u305f\u304b|\u0427\u0442\u043e \u043f\u0440\u043e\u0438\u0437\u043e\u0448\u043b\u043e|Ne oldu|Ce qui s\u2019est pass\u00e9\n"

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_28
    if-ge v3, v1, :cond_3d

    aget-object v4, v0, v3

    const-string v5, "\\|"

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/samsung/android/settings/extended/ui/K4PathText;->WORDS:Ljava/util/Map;

    aget-object v6, v4, v2

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_28

    :cond_3d
    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static lead(Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 120
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/samsung/android/settings/extended/ui/K4PathText;->lead(Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;Ljava/time/ZoneId;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static lead(Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;Ljava/time/ZoneId;)Ljava/lang/String;
    .registers 13

    .line 129
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4PathText;->shown(Lcom/samsung/android/settings/extended/ui/K4PathBook;)Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-result-object v0

    .line 130
    if-nez v0, :cond_18

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->unread:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_11

    const-string p0, "s_none"

    goto :goto_13

    :cond_11
    const-string p0, "s_unread"

    :goto_13
    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 131
    :cond_18
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->missing()Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    move-result-object v1

    .line 132
    iget-object v2, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->state:Ljava/lang/String;

    const-string v3, "unknown"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 133
    if-nez v1, :cond_34

    iget-object v4, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v4, v4, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->steps:[Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    iget-object v5, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    array-length v5, v5

    add-int/lit8 v5, v5, -0x1

    aget-object v4, v4, v5

    iget-object v4, v4, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->name:Ljava/lang/String;

    goto :goto_36

    :cond_34
    iget-object v4, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->name:Ljava/lang/String;

    :goto_36
    invoke-static {v4, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 134
    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->entries:Ljava/util/Map;

    iget-object v5, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v5, v5, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->name:Ljava/lang/String;

    invoke-interface {p0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->lastGood:Lcom/samsung/android/settings/extended/ui/K4PathRun;

    .line 135
    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->got(Lcom/samsung/android/settings/extended/ui/K4PathRun;)Ljava/lang/String;

    move-result-object v5

    .line 136
    const-string v6, "\n"

    if-eqz v2, :cond_68

    const-string v7, "s_nofail"

    invoke-static {v7, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_6a

    :cond_68
    const-string v7, ""

    :goto_6a
    if-eqz v2, :cond_6f

    const-string v8, "s_unknown"

    goto :goto_71

    :cond_6f
    const-string v8, "s_failed"

    :goto_71
    iget-object v9, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v9, v9, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->name:Ljava/lang/String;

    invoke-static {v9, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    filled-new-array {v9, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v8, p1, v4}, Lcom/samsung/android/settings/extended/ui/K4PathText;->say(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 137
    if-nez v1, :cond_88

    invoke-static {v3, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_8e

    :cond_88
    iget-object v1, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->who:Ljava/lang/String;

    invoke-static {v1, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->who(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_8e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "got_"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "s_waiting"

    invoke-static {v3, p1, v1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->say(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 138
    if-eqz v2, :cond_c4

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->last()J

    move-result-wide v2

    invoke-static {v2, v3, p1, p2}, Lcom/samsung/android/settings/extended/ui/K4PathText;->when(JLjava/lang/String;Ljava/time/ZoneId;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "s_since_open"

    invoke-static {v2, p1, v0}, Lcom/samsung/android/settings/extended/ui/K4PathText;->say(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_de

    .line 139
    :cond_c4
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->last()J

    move-result-wide v2

    invoke-static {v2, v3, p1, p2}, Lcom/samsung/android/settings/extended/ui/K4PathText;->when(JLjava/lang/String;Ljava/time/ZoneId;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->waited(Lcom/samsung/android/settings/extended/ui/K4PathRun;)J

    move-result-wide v8

    invoke-static {v8, v9, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->seconds(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "s_since"

    invoke-static {v2, p1, v0}, Lcom/samsung/android/settings/extended/ui/K4PathText;->say(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 140
    :goto_de
    if-nez p0, :cond_e7

    const-string p0, "s_nogood"

    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_f7

    :cond_e7
    iget-wide v2, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->end:J

    invoke-static {v2, v3, p1, p2}, Lcom/samsung/android/settings/extended/ui/K4PathText;->when(JLjava/lang/String;Ljava/time/ZoneId;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p2, "s_good"

    invoke-static {p2, p1, p0}, Lcom/samsung/android/settings/extended/ui/K4PathText;->say(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_f7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 136
    return-object p0
.end method

.method static report(Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 159
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4PathText;->shown(Lcom/samsung/android/settings/extended/ui/K4PathBook;)Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-result-object v0

    .line 160
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "en"

    invoke-static {p0, v2}, Lcom/samsung/android/settings/extended/ui/K4PathText;->lead(Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 161
    if-eqz v0, :cond_b7

    .line 162
    iget-object v4, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->entries:Ljava/util/Map;

    iget-object v5, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v5, v5, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->name:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;

    .line 164
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->headline()Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-result-object v5

    if-eqz v5, :cond_34

    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->cause(Lcom/samsung/android/settings/extended/ui/K4PathRun;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 165
    :cond_34
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 166
    const-string v0, "Counted since recording began: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->good:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " good, "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->failed:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " failed, "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->unknown:I

    .line 167
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " with unknown end, "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->cancelled:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " cancelled.\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 168
    const-string v5, "First failure recorded: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v5, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->firstFailed:J

    invoke-static {v5, v6}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->time(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 169
    const-string v5, "ROM at the last good try: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->goodRom:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\n\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 170
    invoke-static {p0, v2}, Lcom/samsung/android/settings/extended/ui/K4PathText;->steps(Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 171
    iget-object v0, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->lastGood:Lcom/samsung/android/settings/extended/ui/K4PathRun;

    if-eqz v0, :cond_b7

    const-string v0, "In brackets: the last good try, "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v4, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->lastGood:Lcom/samsung/android/settings/extended/ui/K4PathRun;

    iget-wide v4, v2, Lcom/samsung/android/settings/extended/ui/K4PathRun;->end:J

    invoke-static {v4, v5}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->time(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 173
    :cond_b7
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->unread:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d6

    const-string v0, "Could not be read, so something may be missing here: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; "

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->unread:Ljava/util/Set;

    invoke-static {v2, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    :cond_d6
    const-string p0, "\nCause lines the system wrote itself\n"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e4

    const-string p3, "none found\n"

    :cond_e4
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    const-string p0, "\nNative crash record\n"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_f5

    const-string p2, "none found for this action\n"

    :cond_f5
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    const-string p0, "\nNot in this report, it needs rights this app does not have\n"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 178
    const-string p1, "kernel log and kernel stacks; names of KernelSU modules (only their number); steps of an unlock before it succeeds;\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 179
    const-string p1, "who holds a lock in a native process; why an installation was not completed; whether a photo was saved after the app got it.\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x201c

    const/16 p2, 0x22

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x201d

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0xa0

    const/16 p2, 0x20

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const-string p1, "[^\\n -~]"

    const-string p2, "?"

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static varargs say(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 111
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static seconds(JLjava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 114
    const-wide/16 v0, 0x3e8

    div-long v2, p0, v0

    const-string v4, "de es ru tr fr"

    invoke-virtual {v4, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_f

    const-string p2, ","

    goto :goto_11

    :cond_f
    const-string p2, "."

    :goto_11
    rem-long/2addr p0, v0

    const-wide/16 v0, 0x64

    div-long/2addr p0, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static shown(Lcom/samsung/android/settings/extended/ui/K4PathBook;)Lcom/samsung/android/settings/extended/ui/K4PathRun;
    .registers 2

    .line 117
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->headline()Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->headline()Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-result-object p0

    goto :goto_f

    :cond_b
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->unclear()Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-result-object p0

    :goto_f
    return-object p0
.end method

.method static steps(Lcom/samsung/android/settings/extended/ui/K4PathBook;Ljava/lang/String;)Ljava/lang/String;
    .registers 15

    .line 145
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4PathText;->shown(Lcom/samsung/android/settings/extended/ui/K4PathBook;)Lcom/samsung/android/settings/extended/ui/K4PathRun;

    move-result-object v0

    .line 146
    if-nez v0, :cond_9

    const-string p0, ""

    return-object p0

    .line 147
    :cond_9
    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook;->entries:Ljava/util/Map;

    iget-object v1, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v1, v1, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->name:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4PathBook$Entry;->lastGood:Lcom/samsung/android/settings/extended/ui/K4PathRun;

    .line 148
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "s_steps"

    invoke-static {v2, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 149
    const/4 v2, 0x0

    :goto_23
    iget-object v3, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    array-length v3, v3

    if-ge v2, v3, :cond_ac

    .line 150
    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ". "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->action:Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;

    iget-object v5, v5, Lcom/samsung/android/settings/extended/ui/K4PathRun$Action;->steps:[Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;

    aget-object v5, v5, v2

    iget-object v5, v5, Lcom/samsung/android/settings/extended/ui/K4PathRun$Step;->name:Ljava/lang/String;

    invoke-static {v5, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ": "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 151
    iget-object v5, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    aget-wide v5, v5, v2

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    const-string v6, "s_seconds"

    if-gez v5, :cond_63

    const-string v5, "s_unseen"

    invoke-static {v5, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_78

    :cond_63
    iget-object v5, v0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    aget-wide v9, v5, v2

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->begin()J

    move-result-wide v11

    sub-long/2addr v9, v11

    invoke-static {v9, v10, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->seconds(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, p1, v5}, Lcom/samsung/android/settings/extended/ui/K4PathText;->say(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    :goto_78
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    if-eqz p0, :cond_a9

    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    aget-wide v9, v3, v2

    cmp-long v3, v9, v7

    if-ltz v3, :cond_a9

    const-string v3, " ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lcom/samsung/android/settings/extended/ui/K4PathRun;->at:[J

    aget-wide v7, v5, v2

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4PathRun;->begin()J

    move-result-wide v9

    sub-long/2addr v7, v9

    invoke-static {v7, v8, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->seconds(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v6, p1, v2}, Lcom/samsung/android/settings/extended/ui/K4PathText;->say(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    :cond_a9
    move v2, v4

    goto/16 :goto_23

    .line 154
    :cond_ac
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static when(JLjava/lang/String;Ljava/time/ZoneId;)Ljava/lang/String;
    .registers 6

    .line 123
    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4PathBook;->time(J)Ljava/lang/String;

    move-result-object v0

    .line 124
    if-eqz p3, :cond_2a

    const-string v1, "unknown"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_2a

    .line 125
    :cond_f
    sget-object v0, Ljava/time/format/FormatStyle;->MEDIUM:Ljava/time/format/FormatStyle;

    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofLocalizedDateTime(Ljava/time/format/FormatStyle;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    .line 126
    invoke-static {p2}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/time/format/DateTimeFormatter;->withLocale(Ljava/util/Locale;)Ljava/time/format/DateTimeFormatter;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/time/format/DateTimeFormatter;->withZone(Ljava/time/ZoneId;)Ljava/time/format/DateTimeFormatter;

    move-result-object p2

    invoke-static {p0, p1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object p0

    .line 125
    return-object p0

    .line 124
    :cond_2a
    :goto_2a
    return-object v0
.end method

.method static who(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 108
    const-string v0, "camera_hal"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "wifi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_who"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_23
    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 102
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4PathText;->WORDS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 103
    if-nez v0, :cond_b

    return-object p0

    .line 104
    :cond_b
    const/4 p0, 0x0

    :goto_c
    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4PathText;->LANGUAGES:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x1

    if-ge p0, v1, :cond_23

    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4PathText;->LANGUAGES:[Ljava/lang/String;

    aget-object v1, v1, p0

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    add-int/2addr p0, v2

    aget-object p0, v0, p0

    return-object p0

    :cond_20
    add-int/lit8 p0, p0, 0x1

    goto :goto_c

    .line 105
    :cond_23
    aget-object p0, v0, v2

    return-object p0
.end method
