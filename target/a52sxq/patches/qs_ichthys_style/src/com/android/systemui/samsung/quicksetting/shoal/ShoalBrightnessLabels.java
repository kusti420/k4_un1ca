package com.android.systemui.samsung.quicksetting.shoal;

import java.util.Locale;

final class ShoalBrightnessLabels {
    private ShoalBrightnessLabels() {}

    static String text(String english) {
        switch (english) {
            case "auto":
                return choose(english, "oto.", "自動", "تلقائي", "Auto", "Auto", "Авто", "auto");
            case "Display brightness":
                return choose(english, "Ekran parlaklığı", "画面の明るさ", "سطوع الشاشة", "Displayhelligkeit", "Brillo de pantalla", "Яркость экрана", "Luminosité de l’écran");
            case "Brightness":
                return choose(english, "Parlaklık", "明るさ", "السطوع", "Helligkeit", "Brillo", "Яркость", "Luminosité");
            case "Adaptive brightness":
                return choose(english, "Adaptif parlaklık", "明るさの自動調整", "السطوع التكيفي", "Adaptive Helligkeit", "Brillo adaptable", "Адаптивная яркость", "Luminosité adaptative");
            case "Eye comfort shield":
                return choose(english, "Göz rahatlığı kalkanı", "目の保護モード", "درع راحة العين", "Augenkomfort", "Protector de la vista", "Комфорт для глаз", "Confort visuel");
            case "Scheduled":
                return choose(english, "Planlı", "予定", "مجدول", "Geplant", "Programado", "По расписанию", "Programmé");
            case "On":
                return choose(english, "Açık", "オン", "تشغيل", "Ein", "Activado", "Вкл.", "Activé");
            case "Off":
                return choose(english, "Kapalı", "オフ", "إيقاف", "Aus", "Desactivado", "Выкл.", "Désactivé");
            case "Minimum brightness on":
                return choose(english, "Minimum parlaklık açık", "最低輝度がオン", "الحد الأدنى للسطوع مفعّل", "Mindesthelligkeit ein", "Brillo mínimo activado", "Минимальная яркость включена", "Luminosité minimale activée");
            case "Minimum brightness off":
                return choose(english, "Minimum parlaklık kapalı", "最低輝度がオフ", "الحد الأدنى للسطوع متوقف", "Mindesthelligkeit aus", "Brillo mínimo desactivado", "Минимальная яркость выключена", "Luminosité minimale désactivée");
            case "Color temperature":
                return choose(english, "Renk sıcaklığı", "色温度", "درجة حرارة اللون", "Farbtemperatur", "Temperatura del color", "Цветовая температура", "Température de couleur");
            case "Schedule settings":
                return choose(english, "Program ayarları", "スケジュール設定", "إعدادات الجدول الزمني", "Zeitplaneinstellungen", "Ajustes de horario", "Настройки расписания", "Paramètres de programmation");
            case "Extra dim":
                return choose(english, "Ekstra karartma", "さらに輝度を下げる", "تعتيم إضافي", "Extra dunkel", "Atenuación extra", "Дополнительное затемнение", "Atténuation suppl.");
            case "Intensity":
                return choose(english, "Yoğunluk", "強度", "الشدة", "Intensität", "Intensidad", "Интенсивность", "Intensité");
            case "Dimmer":
                return choose(english, "Daha karanlık", "暗く", "أغمق", "Dunkler", "Más oscuro", "Темнее", "Plus sombre");
            case "Brighter":
                return choose(english, "Daha parlak", "明るく", "أسطع", "Heller", "Más brillante", "Ярче", "Plus clair");
            case "Keep on after restart":
                return choose(english, "Yeniden başlatınca açık tut", "再起動後もオンにする", "إبقاء الميزة مفعّلة بعد إعادة التشغيل", "Nach Neustart aktiviert lassen", "Mantener activado al reiniciar", "Не отключать после перезагрузки", "Garder activé après redémarrage");
            case "Hold volume keys to toggle":
                return choose(english, "Açıp kapatmak için ses tuşlarını basılı tutun", "音量キーの長押しで切り替え", "اضغط مطولًا على مفتاحي الصوت للتبديل", "Zum Umschalten Lautstärketasten gedrückt halten", "Mantén pulsadas las teclas de volumen para activar o desactivar", "Удерживайте кнопки громкости для переключения", "Maintenez les touches de volume pour activer ou désactiver");
            case "Extra dim settings":
                return choose(english, "Ekstra karartma ayarları", "さらに輝度を下げる設定", "إعدادات التعتيم الإضافي", "Einstellungen für „Extra dunkel“", "Ajustes de atenuación extra", "Настройки дополнительного затемнения", "Réglages d’atténuation");
            case "Done":
                return choose(english, "Tamam", "完了", "تم", "Fertig", "Hecho", "Готово", "Terminé");
            default: return english;
        }
    }

    private static String choose(String en, String tr, String ja, String ar,
            String de, String es, String ru, String fr) {
        switch (Locale.getDefault().getLanguage()) {
            case "tr": return tr;
            case "ja": return ja;
            case "ar": return ar;
            case "de": return de;
            case "es": return es;
            case "fr": return fr;
            case "ru": return ru;
            default: return en;
        }
    }
}
