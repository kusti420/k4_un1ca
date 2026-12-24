package com.android.systemui.k4;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.ContentProviderClient;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Bundle;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * While the recorder is on, one notification whose action saves a freeze snapshot: the shade
 * often still works when the rest of the screen does not. Nothing runs until the user taps it.
 */
final class K4Freeze {
    private static final String CHANNEL = "k4_diagnostics", ACTION = "com.android.systemui.k4.FREEZE";
    private static final int ID = 0x4b34;
    static long closeMillis = 5000;   // time to close the shade, which would otherwise hold the focus
    private static final AtomicBoolean BUSY = new AtomicBoolean();
    private static Context context;
    private static boolean registered;

    private K4Freeze() {}

    static synchronized void show(Context source, boolean recording) {
        try {
            context = source;
            NotificationManager manager = context.getSystemService(NotificationManager.class);
            if (!recording) {
                manager.cancel(ID);
                return;
            }
            if (!registered) {
                context.registerReceiver(new BroadcastReceiver() {
                    @Override public void onReceive(Context c, Intent i) { save(); }
                }, new IntentFilter(ACTION), Context.RECEIVER_NOT_EXPORTED);
                registered = true;
            }
            post(idleText());
        } catch (RuntimeException | LinkageError unavailable) {
            // A missing notification must not take down SystemUI.
        }
    }

    private static void post(String text) {
        NotificationManager manager = context.getSystemService(NotificationManager.class);
        NotificationChannel channel = new NotificationChannel(CHANNEL, channelText(),
                NotificationManager.IMPORTANCE_LOW);
        channel.setSound(null, null);
        channel.enableVibration(false);
        manager.createNotificationChannel(channel);
        PendingIntent tap = PendingIntent.getBroadcast(context, ID,
                new Intent(ACTION).setPackage(context.getPackageName()),
                PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
        manager.notify(ID, new Notification.Builder(context, CHANNEL)
                .setSmallIcon(android.R.drawable.ic_menu_save)
                .setContentTitle(channelText())
                .setContentText(text)
                .setStyle(new Notification.BigTextStyle().bigText(text))
                .setOngoing(true)
                .setOnlyAlertOnce(true)
                .addAction(new Notification.Action.Builder(null, actionText(), tap).build())
                .build());
    }

    // A late answer must not bring back the notification of a stopped recorder.
    private static synchronized void status(String text) {
        try { if (K4Events.recording()) post(text); }
        catch (RuntimeException | LinkageError unavailable) {}
    }

    private static void save() {
        if (!K4Events.recording() || !BUSY.compareAndSet(false, true)) return;
        K4Events.freeze("freeze=requested\n", null);
        status(waitText());
        Thread worker = new Thread(() -> {
            String answer = null;
            try {
                Thread.sleep(closeMillis);
                // Settings may run dumpsys for these services; its provider admits SystemUI only.
                try (ContentProviderClient client = context.getContentResolver()
                        .acquireUnstableContentProviderClient(K4RadioCall.AUTHORITY)) {
                    Bundle result = client == null ? null : client.call("freeze", null, null);
                    if (result != null) answer = result.getString("freeze");
                }
            } catch (Exception | LinkageError failure) {
                answer = null;
            }
            boolean got = answer != null && !answer.isEmpty();
            K4Events.freeze((got ? answer : "") + "freeze=" + (got ? "saved" : "failed") + "\n", stored -> {
                BUSY.set(false);
                status(got && stored ? savedText() : failedText());
            });
        }, "k4-freeze");
        worker.setDaemon(true);
        worker.start();
    }

    private static String wording(String en, String ar, String de, String es, String ja, String ru, String tr, String fr) {
        java.util.Locale locale = context.getResources().getConfiguration().getLocales().get(0);
        if (locale == null) return en;
        switch (locale.getLanguage()) {
            case "ar": return ar;
            case "de": return de;
            case "es": return es;
            case "ja": return ja;
            case "ru": return ru;
            case "tr": return tr;
            case "fr": return fr;
            default: return en;
        }
    }

    private static String channelText() {
        return wording("Advanced diagnostics", "التشخيص المتقدم", "Erweiterte Diagnose", "Diagnóstico avanzado",
                "詳細診断", "Расширенная диагностика", "Gelişmiş tanılama", "Diagnostic avancé");
    }

    private static String actionText() {
        return wording("Save freeze snapshot", "حفظ لقطة التجمّد", "Einfrieren festhalten", "Guardar el bloqueo",
                "フリーズを記録", "Сохранить зависание", "Donmayı kaydet", "Enregistrer le blocage");
    }

    private static String idleText() {
        return wording("Screen frozen? Save a snapshot before you restart.",
                "هل تجمّدت الشاشة؟ احفظ لقطة قبل إعادة التشغيل.",
                "Bildschirm eingefroren? Vor dem Neustart festhalten.",
                "¿Pantalla bloqueada? Guarda el estado antes de reiniciar.",
                "画面が固まりましたか？再起動の前に記録してください。",
                "Экран завис? Сохраните состояние перед перезагрузкой.",
                "Ekran dondu mu? Yeniden başlatmadan önce kaydedin.",
                "Écran figé ? Enregistrez l’état avant de redémarrer.");
    }

    private static String waitText() {
        return wording("Close this panel now. Saving in a few seconds.",
                "أغلق هذه اللوحة الآن. سيتم الحفظ خلال ثوانٍ.",
                "Diese Leiste jetzt schließen. Speichern in wenigen Sekunden.",
                "Cierra este panel ahora. Se guardará en unos segundos.",
                "このパネルを閉じてください。数秒後に記録します。",
                "Закройте эту панель. Сохранение через несколько секунд.",
                "Bu paneli şimdi kapatın. Birkaç saniye içinde kaydedilecek.",
                "Fermez ce volet maintenant. Enregistrement dans quelques secondes.");
    }

    private static String savedText() {
        return wording("Snapshot saved. You can restart the phone.",
                "تم حفظ اللقطة. يمكنك إعادة تشغيل الهاتف.",
                "Gespeichert. Sie können das Telefon neu starten.",
                "Guardado. Ya puedes reiniciar el teléfono.",
                "記録しました。端末を再起動できます。",
                "Сохранено. Телефон можно перезагрузить.",
                "Kaydedildi. Telefonu yeniden başlatabilirsiniz.",
                "Enregistré. Vous pouvez redémarrer le téléphone.");
    }

    private static String failedText() {
        return wording("The snapshot could not be saved.",
                "تعذّر حفظ اللقطة.",
                "Konnte nicht gespeichert werden.",
                "No se pudo guardar.",
                "記録できませんでした。",
                "Не удалось сохранить.",
                "Kaydedilemedi.",
                "Impossible d’enregistrer.");
    }
}
