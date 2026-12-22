package com.android.systemui.recents.slim;

import android.content.Context;

import java.util.Locale;

/** Resolve only the panel's own literal messages. Never look up or retain app labels. */
final class SlimText {
    private SlimText() {}

    static String get(Context context, String english) {
        Locale locale = context.getResources().getConfiguration().getLocales().get(0);
        if (locale == null) return english;
        String language = locale.getLanguage();
        switch (english) {
            case "Recents settings unavailable. Try again.":
                return pick(language, english,
                        "Son uygulama ayarlarına erişilemiyor. Tekrar deneyin.",
                        "履歴画面の設定を取得できません。もう一度お試しください。",
                        "إعدادات التطبيقات الأخيرة غير متاحة. حاول مجددًا.",
                        "Die Einstellungen der Übersicht sind nicht verfügbar. Versuche es erneut.",
                        "Los ajustes de aplicaciones recientes no están disponibles. Inténtalo de nuevo.",
                        "Настройки недавних приложений недоступны. Повторите попытку.");
            case "Cancelled app launch":
                return pick(language, english,
                        "Uygulamanın açılması iptal edildi",
                        "アプリの起動をキャンセルしました",
                        "تم إلغاء فتح التطبيق",
                        "App-Start abgebrochen",
                        "Se canceló la apertura de la aplicación",
                        "Запуск приложения отменён");
            case "Launch %s after closing recents":
                return pick(language, english,
                        "Son uygulamalar kapandığında %s açılacak",
                        "履歴画面を閉じると「%s」が開きます",
                        "سيتم فتح \u2068%s\u2069 بعد إغلاق شاشة التطبيقات الأخيرة",
                        "%s wird nach dem Schließen der Übersicht geöffnet",
                        "Se abrirá %s al cerrar la vista de recientes",
                        "После закрытия списка недавних приложений откроется %s");
            case "Pin this app":
                return pick(language, english,
                        "Bu uygulamayı sabitle",
                        "このアプリを固定",
                        "تثبيت هذا التطبيق",
                        "Diese App anheften",
                        "Fijar esta aplicación",
                        "Закрепить приложение");
            case "Options":
                return pick(language, english,
                        "Seçenekler",
                        "オプション",
                        "الخيارات",
                        "Optionen",
                        "Opciones",
                        "Параметры");
            case "Show or hide the preview":
                return pick(language, english,
                        "Önizlemeyi göster veya gizle",
                        "プレビューの表示と非表示を切り替え",
                        "إظهار المعاينة أو إخفاؤها",
                        "Vorschau ein- oder ausblenden",
                        "Mostrar u ocultar la vista previa",
                        "Показать или скрыть предпросмотр");
            case "App info":
                return pick(language, english,
                        "Uygulama bilgileri",
                        "アプリ情報",
                        "معلومات التطبيق",
                        "App-Info",
                        "Información de la aplicación",
                        "О приложении");
            case "Force stop":
                return pick(language, english,
                        "Durmaya zorla",
                        "強制停止",
                        "فرض الإيقاف",
                        "Stopp erzwingen",
                        "Forzar detención",
                        "Остановить принудительно");
            case "Done":
                return pick(language, english,
                        "Bitti",
                        "完了",
                        "تم",
                        "Fertig",
                        "Hecho",
                        "Готово");
            case "Split screen. Tap, or drag onto another app":
                return pick(language, english,
                        "Bölünmüş ekran. Dokunun veya başka bir uygulamanın üzerine sürükleyin",
                        "分割画面。タップするか、別のアプリの上にドラッグしてください",
                        "تقسيم الشاشة. انقر أو اسحب إلى تطبيق آخر",
                        "Geteilter Bildschirm. Tippen oder auf eine andere App ziehen",
                        "Pantalla dividida. Toca o arrastra sobre otra aplicación",
                        "Разделение экрана. Нажмите или перетащите на другое приложение");
            case "%s. Touch and hold to add to or remove from favourites":
                return pick(language, english,
                        "%s. Favorilere eklemek veya favorilerden kaldırmak için dokunup basılı tutun",
                        "%s。長押ししてお気に入りに追加またはお気に入りから削除します",
                        "%s. المس مطوّلاً للإضافة إلى المفضلة أو الإزالة منها",
                        "%s. Zum Hinzufügen oder Entfernen aus den Favoriten gedrückt halten",
                        "%s. Mantén pulsado para añadir a favoritos o eliminar de favoritos",
                        "%s. Нажмите и удерживайте, чтобы добавить в избранное или удалить из него");
            case "Memory. Touch and hold to close all apps":
                return pick(language, english,
                        "Bellek. Tüm uygulamaları kapatmak için dokunup basılı tutun",
                        "メモリ。長押ししてすべてのアプリを閉じます",
                        "الذاكرة. المس مطوّلاً لإغلاق كل التطبيقات",
                        "Arbeitsspeicher. Gedrückt halten, um alle Apps zu schließen",
                        "Memoria. Mantén pulsado para cerrar todas las aplicaciones",
                        "Память. Нажмите и удерживайте, чтобы закрыть все приложения");
            case "No recent items":
                return pick(language, english,
                        "Son kullanılan öğe yok",
                        "最近使用した項目はありません",
                        "لا توجد عناصر حديثة",
                        "Keine zuletzt verwendeten Elemente",
                        "No hay elementos recientes",
                        "Нет недавних элементов");
            case "RAM: %s MB free":
                return pick(language, english,
                        "RAM: %s MB boş",
                        "RAMの空き容量は%s MB",
                        "ذاكرة RAM المتاحة: %s ميغابايت",
                        "RAM: %s MB frei",
                        "RAM: %s MB libres",
                        "ОЗУ: свободно %s МБ");
            case "%s closed":
                return pick(language, english,
                        "%s kapatıldı",
                        "%sを閉じました",
                        "تم إغلاق %s",
                        "%s geschlossen",
                        "Se ha cerrado %s",
                        "Приложение %s закрыто");
            case "Open another app to split the screen with":
                return pick(language, english,
                        "Ekranı bölmek için başka bir uygulama açın",
                        "画面分割する別のアプリを開いてください",
                        "افتح تطبيقًا آخر لتقسيم الشاشة معه",
                        "Eine weitere App öffnen, um den Bildschirm zu teilen",
                        "Abre otra aplicación para dividir la pantalla",
                        "Откройте другое приложение для разделения экрана");
            case "App does not support split screen":
                return pick(language, english,
                        "Uygulama bölünmüş ekranı desteklemiyor",
                        "このアプリは分割画面に対応していません",
                        "لا يدعم التطبيق تقسيم الشاشة",
                        "Diese App unterstützt den geteilten Bildschirm nicht",
                        "La aplicación no admite la pantalla dividida",
                        "Приложение не поддерживает разделение экрана");
            case "Split screen is not available":
                return pick(language, english,
                        "Bölünmüş ekran kullanılamıyor",
                        "分割画面は利用できません",
                        "تقسيم الشاشة غير متاح",
                        "Geteilter Bildschirm nicht verfügbar",
                        "La pantalla dividida no está disponible",
                        "Разделение экрана недоступно");
            case "Screen pinning is not available":
                return pick(language, english,
                        "Ekran sabitleme kullanılamıyor",
                        "画面固定は利用できません",
                        "تثبيت الشاشة غير متاح",
                        "Bildschirmfixierung nicht verfügbar",
                        "La fijación de pantalla no está disponible",
                        "Закрепление экрана недоступно");
            case "Content hidden":
                return pick(language, english,
                        "İçerik gizlendi",
                        "コンテンツは非表示です",
                        "المحتوى مخفي",
                        "Inhalt ausgeblendet",
                        "Contenido oculto",
                        "Содержимое скрыто");
            case "Unlock your device to view recents":
                return pick(language, english,
                        "Son uygulamaları görmek için cihazınızın kilidini açın",
                        "最近使ったアプリを表示するには端末のロックを解除してください",
                        "افتح قفل الجهاز لعرض التطبيقات الأخيرة",
                        "Gerät entsperren, um die zuletzt verwendeten Apps anzuzeigen",
                        "Desbloquea el dispositivo para ver las aplicaciones recientes",
                        "Разблокируйте устройство для просмотра недавних приложений");
            case "Unpin the screen to view recents":
                return pick(language, english,
                        "Son uygulamaları görmek için ekran sabitlemeyi kaldırın",
                        "最近使ったアプリを表示するには画面固定を解除してください",
                        "ألغِ تثبيت الشاشة لعرض التطبيقات الأخيرة",
                        "Bildschirmfixierung aufheben, um die zuletzt verwendeten Apps anzuzeigen",
                        "Deja de fijar la pantalla para ver las aplicaciones recientes",
                        "Открепите экран для просмотра недавних приложений");
            default: return english;
        }
    }

    private static String pick(String language, String english, String tr, String ja, String ar,
            String de, String es, String ru) {
        switch (language) {
            case "tr": return tr;
            case "ja": return ja;
            case "ar": return ar;
            case "de": return de;
            case "es": return es;
            case "ru": return ru;
            default: return english;
        }
    }
}
