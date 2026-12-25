package com.samsung.android.settings.extended.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.ParcelFileDescriptor;
import android.view.View;
import android.view.WindowInsets;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/** Internal Settings destination. Sharing always requires an explicit foreground action. */
public final class K4DiagnosticsActivity extends Activity {
    // Serialize work across rotations and release the thread when Settings goes idle.
    private static final ExecutorService worker=new ThreadPoolExecutor(
        0,1,5,TimeUnit.SECONDS,new LinkedBlockingQueue<Runnable>());
    private final Handler main=new Handler(Looper.getMainLooper());
    // Access only on the serial worker. Keep unresolved commands visible
    // across recreation, including when a reply arrives after onDestroy.
    private static boolean stopPending, clearPending, cachePending;
    // Main thread only. The export outlives a page that rotation, dark mode or a new font size replaces: the page that is
    // there now shows it and says how it ended.
    private static boolean exporting;
    private static K4DiagnosticsActivity current;
    private ProgressBar working;
    private boolean foreground, busy, rendering;
    private Switch capture;
    private TextView status, happened;
    private Button share, clear;
    private int pid, pauseCount;
    private boolean restarted, interrupted;
    private int dp(int px) { return Math.round(px*getResources().getDisplayMetrics().density); }

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        setTitle(titleText());
        if (getActionBar()!=null) getActionBar().setDisplayHomeAsUpEnabled(true);
        if (state!=null) {
            pid=state.getInt("pid");
            restarted=state.getBoolean("restarted");
        }
        ScrollView scroll=new ScrollView(this);
        LinearLayout list=new LinearLayout(this);
        list.setOrientation(LinearLayout.VERTICAL);
        list.setPadding(dp(10),dp(8),dp(10),dp(32));
        scroll.addView(list);
        scroll.setOnApplyWindowInsetsListener((view,insets)->{
            android.graphics.Insets bars=insets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
            view.setPadding(bars.left,bars.top,bars.right,bars.bottom);
            return insets;
        });
        K4Page page=new K4Page(this);
        page.window(list);
        page.title(list,titleText());
        if (android.os.Process.myUid()!=1000) {
            page.category(list,headingText());
            page.text(page.card(list),ownerText(),16,false);
            setContentView(scroll);
            return;
        }
        page.category(list,K4PathText.word("s_title",language()));
        happened=page.text(page.card(list),checkingText(),15,false);
        page.category(list,headingText());
        LinearLayout recording=page.card(list);
        capture=new Switch(this);
        capture.setText(recordText());
        capture.setTextSize(18);
        capture.setMinHeight(dp(56));
        page.row(capture);
        capture.setEnabled(false);
        capture.setOnCheckedChangeListener((button,wanted)->{
            if (rendering) return;
            renderSwitch(!wanted);
            request(wanted ? "start" : "stop");
        });
        recording.addView(capture);
        page.divider(recording);
        status=page.text(recording,checkingText(),14,true);
        status.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_NONE);
        LinearLayout about=page.card(list);
        page.text(about,persistenceText(),15,false);
        page.divider(about);
        page.text(about,contentsText(),14,true);
        share=new Button(this);
        share.setEnabled(false);
        share.setText(shareText());
        share.setOnClickListener(v->confirm());
        page.button(list,share,true);
        working=new ProgressBar(this,null,android.R.attr.progressBarStyleHorizontal);
        working.setIndeterminate(true);
        working.setIndeterminateTintList(android.content.res.ColorStateList.valueOf(page.accent()));
        page.progress(list,working);
        clear=new Button(this);
        clear.setText(clearText());
        clear.setEnabled(false);
        clear.setOnClickListener(v->request("clear"));
        page.button(list,clear,false);
        TextView retention=page.text(list,retentionText(),13,true);
        retention.setPadding(dp(24),dp(4),dp(24),0);
        setContentView(scroll);
        current=this;
        renderExport();
    }

    @Override public void onDestroy() {
        if (current==this) current=null;
        super.onDestroy();
    }

    @Override public boolean onNavigateUp() {
        finish();
        return true;
    }

    private void renderExport() {
        working.setVisibility(exporting ? View.VISIBLE : View.GONE);
        share.setText(exporting ? workingText() : shareText());
    }

    /** The page that asked for the report is gone. Sharing needs a tap here, so say that it did not happen. */
    private void exportInterrupted() {
        renderExport();
        if (foreground) Toast.makeText(this,interruptedText(),Toast.LENGTH_LONG).show();
        else interrupted=true;
    }

    @Override public void onSaveInstanceState(Bundle state) {
        state.putInt("pid",pid);
        state.putBoolean("restarted",restarted);
        super.onSaveInstanceState(state);
    }
    @Override public void onResume() {
        super.onResume();
        foreground=true;
        if (interrupted) {
            interrupted=false;
            Toast.makeText(this,interruptedText(),Toast.LENGTH_LONG).show();
        }
        if (capture!=null) request("status");
    }
    @Override public void onPause() {
        foreground=false;
        pauseCount++;
        super.onPause();
    }
    private void controls(boolean available) {
        capture.setEnabled(available && !busy);
        clear.setEnabled(!busy);
        share.setEnabled(!busy);
    }

    private void renderSwitch(boolean checked) {
        rendering=true;
        try { capture.setChecked(checked); }
        finally { rendering=false; }
    }

    private void request(String action) {
        if (busy) return;
        boolean statusOnly="status".equals(action);
        busy=true;
        controls(false);
        worker.execute(()->{
            Bundle reply=null;
            try { reply=K4Report.request(this,action); }
            catch (android.os.RemoteException | RuntimeException | LinkageError unavailable) { /* shown below */ }
            long left=reply==null ? -1 : reply.getLong("remaining",-1);
            int current=reply==null ? 0 : reply.getInt("pid");
            boolean available=left>=0 && current>0;
            boolean history=false, saved=false;
            try {
                if ("start".equals(action) && available && left>0) K4Boot.enable(this,true);
                if ("stop".equals(action)) K4Boot.enable(this,false);
                if ("clear".equals(action)) { K4Boot.clear(this); K4Wake.clear(this); K4Paths.clear(this); }
                history=K4Boot.enabled(this);
                saved=true;
            } catch (RuntimeException | LinkageError unavailable) { /* allow stop and retry */ }
            boolean clearing="clear".equals(action);
            if (clearing || "stop".equals(action)) {
                stopPending=!available || left!=0 || !saved || history;
            }
            if (clearing) {
                clearPending=stopPending;
                try {
                    K4Report.clearCache(this);
                    cachePending=false;
                } catch (java.io.IOException | RuntimeException | LinkageError failure) {
                    cachePending=true;
                }
            }
            final String path=K4Paths.page(this,language());
            final boolean retryStop=stopPending, retryClear=clearPending, retryCache=cachePending;
            final boolean recording=history, known=saved;
            final Bundle result=reply;
            main.post(()->{
                if (isDestroyed() || isFinishing()) return;
                busy=false;
                happened.setText(path);
                controls(available || recording || !known || retryStop);
                renderSwitch(retryStop || recording || !known || (available && left>0));
                clear.setText(retryClear || retryCache ? retryText() :
                    clearText());
                String state=known ? (recording ? historyOnText() : historyOffText()) :
                    historyUnknownText();
                if (retryStop) state+="\n"+stopFailedText();
                if (retryClear) state+="\n"+clearFailedText();
                if (retryCache) state+="\n"+cacheFailedText();
                if (!available) {
                    status.setText(state+"\n"+unavailableText());
                    return;
                }
                if (pid!=0 && current!=pid) restarted=true;
                if ("start".equals(action) || "clear".equals(action)) restarted=false;
                pid=current;
                state+=" · "+(left>0 ? sysOnText() : sysOffText());
                if (restarted) state+="\n"+restartedText();
                if (!statusOnly && ("start".equals(action)!=(left>0) || recording!=(left>0)))
                    state+="\n"+incompleteText();
                int rows=result.getInt("rows");
                long lost=result.getLong("lost"), gaps=result.getLong("gaps"), sampled=result.getLong("sampled");
                state += "\n"+(rows==0 ? emptyText() :
                    String.format(java.util.Locale.ROOT,retainedText(),rows));
                int flagged=result.getInt("flagged");
                if (flagged>0) state += "\n"+String.format(java.util.Locale.ROOT,flaggedText(),flagged);
                if (result.getBoolean("incidentSaved")) state += " "+anomalyText();
                if (lost+gaps+sampled>0)
                    state += "\n"+String.format(java.util.Locale.ROOT,lostText(),lost,gaps,sampled);
                status.setText(state);
            });
        });
    }

    private void confirm() {
        new AlertDialog.Builder(this).setTitle(createText())
            .setMessage(recipientText())
            .setNegativeButton(android.R.string.cancel,null)
            .setPositiveButton(chooseText(),(dialog,which)->export()).show();
    }

    private void export() {
        if (busy || !foreground || isDestroyed() || isFinishing()) return;
        final int generation=pauseCount;
        busy=true;
        exporting=true;
        renderExport();
        controls(false);
        worker.execute(()->{
            Uri output=null;
            StringBuilder notice=new StringBuilder();
            try {
                File report=K4Report.create(getApplicationContext(),notice);
                long bytes=report.length();
                if (bytes>0 && bytes<20_000_000L) {
                    Uri uri=new Uri.Builder().scheme("content").authority("com.android.settings.k4reports")
                        .appendPath("k4reports").appendPath(report.getName()).build();
                    // Verify the actual provider mapping before offering the ZIP.
                    try (ParcelFileDescriptor fd=getContentResolver().openFileDescriptor(uri,"r")) {
                        if (fd!=null && fd.getStatSize()==bytes) output=uri;
                    }
                }
            }
            catch (Exception | LinkageError unavailable) { /* shown below */ }
            final Uri report=output;
            main.post(()->{
                exporting=false;
                if (isDestroyed() || isFinishing()) {
                    if (current!=null && current!=this) current.exportInterrupted();
                    return;
                }
                busy=false;
                renderExport();
                controls(false);
                if (!foreground) { interrupted=true; return; }
                request("status");
                if (generation!=pauseCount) {
                    Toast.makeText(this,interruptedText(),Toast.LENGTH_LONG).show();
                } else if (report!=null && notice.length()>0) {
                    String warning=notice.toString();
                    new AlertDialog.Builder(this).setTitle(warning.contains(K4Report.RESTART_NOTICE) ? reportText() : partialText())
                        .setMessage(partialNotice(warning))
                        .setNegativeButton(android.R.string.cancel,null)
                        .setPositiveButton(anywayText(),(d,w)->sendReport(report)).show();
                } else sendReport(report);
            });
        });
    }

    private void sendReport(Uri uri) {
        if (!foreground || isDestroyed() || isFinishing()) return;
        try {
            if (uri==null) throw new IllegalStateException();
            Intent send=new Intent(Intent.ACTION_SEND).setType("application/zip")
                .putExtra(Intent.EXTRA_STREAM,uri).addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            send.setClipData(ClipData.newRawUri("K4 diagnostics",uri));
            startActivity(Intent.createChooser(send,shareText()));
        } catch (RuntimeException failure) {
            Toast.makeText(this,sendFailedText(),Toast.LENGTH_LONG).show();
        }
    }

    // This injected activity has no compile-time access to SecSettings resource IDs.
    // Use the display context's language, including app overrides. Leave report data untouched.
    private String wording(String en, String ar, String de, String es, String ja, String ru, String tr, String fr) {
        java.util.Locale locale=getResources().getConfiguration().getLocales().get(0);
        if (locale==null) return en;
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

    private String language() {
        java.util.Locale locale=getResources().getConfiguration().getLocales().get(0);
        return locale==null ? "en" : locale.getLanguage();
    }

    // K4Report may concatenate warnings. Preserve any new or unrecognized details verbatim.
    private String partialNotice(String text) {
        return text
            .replace(K4Report.RESTART_NOTICE, restartNoticeText())
            .replace("No usable status bar samples. The ZIP still contains system details.", noSamplesText())
            .replace("Some events were skipped or overwritten. The report is partial.", droppedText())
            .replace("Some diagnostic sections are incomplete. See summary.txt.", sectionsText());
    }

    private String titleText() {
        return wording(
            "Advanced diagnostics",
            "التشخيص المتقدم",
            "Erweiterte Diagnose",
            "Diagnóstico avanzado",
            "詳細診断",
            "Расширенная диагностика",
            "Gelişmiş tanılama",
            "Diagnostic avancé");
    }

    private String headingText() {
        return wording(
            "Device and SystemUI",
            "الجهاز وSystemUI",
            "Gerät und SystemUI",
            "Dispositivo y SystemUI",
            "端末とSystemUI",
            "Устройство и SystemUI",
            "Cihaz ve SystemUI",
            "Appareil et SystemUI");
    }

    private String ownerText() {
        return wording(
            "Open K4 settings in the owner profile to record and share diagnostics.",
            "افتح إعدادات K4 في الملف الشخصي للمالك لتسجيل بيانات التشخيص ومشاركتها.",
            "Öffne die K4-Einstellungen im Eigentümerprofil, um Diagnosedaten aufzuzeichnen und zu teilen.",
            "Abre los ajustes de K4 en el perfil del propietario para registrar y compartir datos de diagnóstico.",
            "診断データを記録、共有するには、所有者のプロファイルでK4設定を開いてください。",
            "Чтобы записывать диагностические данные и делиться ими, откройте настройки K4 в профиле владельца.",
            "Tanılama verilerini kaydetmek ve paylaşmak için cihaz sahibinin profilinde K4 ayarlarını açın.",
            "Ouvrez les paramètres K4 dans le profil du propriétaire pour enregistrer et partager des données de diagnostic.");
    }

    private String workingText() {
        return wording(
            "Creating report…",
            "جارٍ إنشاء التقرير…",
            "Bericht wird erstellt…",
            "Creando informe…",
            "レポートを作成中…",
            "Создание отчёта…",
            "Rapor oluşturuluyor…",
            "Création du rapport…");
    }

    private String recordText() {
        return wording(
            "Record diagnostics",
            "تسجيل بيانات التشخيص",
            "Diagnosedaten aufzeichnen",
            "Registrar datos de diagnóstico",
            "診断データを記録",
            "Записывать данные диагностики",
            "Tanılama verilerini kaydet",
            "Enregistrer les données de diagnostic");
    }

    private String checkingText() {
        return wording(
            "Checking SystemUI…",
            "جارٍ التحقق من SystemUI…",
            "SystemUI wird geprüft…",
            "Comprobando SystemUI…",
            "SystemUIを確認中…",
            "Проверка SystemUI…",
            "SystemUI kontrol ediliyor…",
            "Vérification de SystemUI…");
    }

    private String persistenceText() {
        return wording(
            "Recording stays on across restarts until you switch it off. It can affect animation performance. Reproduce the issue, then turn recording off. An unexpected restart may trigger a quiet reminder to save a report.",
            "يظل التسجيل مفعّلًا حتى بعد إعادة التشغيل إلى أن توقفه. قد يؤثر في سلاسة الرسوم المتحركة. كرّر الخطوات التي تسببت في المشكلة ثم أوقف التسجيل. بعد إعادة تشغيل غير متوقعة، قد يصلك تذكير صامت بحفظ تقرير.",
            "Die Aufzeichnung bleibt auch nach Neustarts aktiv, bis du sie ausschaltest. Animationen können dadurch weniger flüssig laufen. Stelle das Problem nach und schalte die Aufzeichnung dann aus. Nach einem unerwarteten Neustart kann eine lautlose Erinnerung zum Speichern eines Berichts erscheinen.",
            "El registro sigue activo incluso después de reiniciar hasta que lo desactives. Puede afectar a la fluidez de las animaciones. Reproduce el problema y desactiva el registro. Tras un reinicio inesperado, podrías recibir un recordatorio silencioso para guardar un informe.",
            "記録をオフにするまで、再起動後も記録が続きます。アニメーションの滑らかさに影響することがあります。問題を再現したら、記録をオフにしてください。予期しない再起動後に、レポートの保存を促す通知が無音で届くことがあります。",
            "Запись продолжается даже после перезагрузки, пока вы её не отключите. Она может влиять на плавность анимации. Воспроизведите проблему и отключите запись. После неожиданной перезагрузки может появиться беззвучное напоминание о сохранении отчёта.",
            "Siz kapatana kadar yeniden başlatmalardan sonra da kayıt devam eder. Animasyonların akıcılığı etkilenebilir. Sorunu yeniden oluşturduktan sonra kaydı kapatın. Beklenmedik bir yeniden başlatmanın ardından rapor kaydetmeniz için sessiz bir hatırlatma alabilirsiniz.",
            "L’enregistrement reste actif après un redémarrage, jusqu’à ce que vous le désactiviez. Il peut ralentir les animations. Reproduisez le problème, puis désactivez l’enregistrement. Un redémarrage inattendu peut afficher un rappel discret pour enregistrer un rapport.");
    }

    private String contentsText() {
        return wording(
            "Reports can include restart and crash history, status bar layout, network changes, sleep, battery and temperature, ROM and kernel versions, display and language settings, Good Lock modules and the state of the newest photos and videos without their names. No screenshots, messages or network names. Times and steps of photos, text scans, calls, connections, app installations and unlocks are included without names or numbers.",
            "قد تتضمن التقارير سجل عمليات إعادة التشغيل والأعطال، وتخطيط شريط الحالة، وتغييرات الشبكة، وفترات السكون، وبيانات البطارية ودرجة الحرارة، وإصدارات ROM والنواة، وإعدادات الشاشة واللغة، ووحدات Good Lock، وحالة أحدث الصور ومقاطع الفيديو دون أسمائها. لا تتضمن لقطات شاشة أو رسائل أو أسماء شبكات. تتضمن أوقات وخطوات الصور ومسح النص والمكالمات والاتصالات وتثبيت التطبيقات وفتح القفل دون أسماء أو أرقام.",
            "Berichte können den Verlauf von Neustarts und Abstürzen, die Anordnung der Statusleiste, Netzwerkänderungen, Ruhezeiten, Akkudaten und Temperatur, ROM- und Kernelversionen, Anzeige- und Spracheinstellungen Good Lock-Module sowie den Zustand der neuesten Fotos und Videos ohne deren Namen enthalten. Keine Screenshots, Nachrichten oder Netzwerknamen. Zeiten und Schritte von Fotos, Textscans, Anrufen, Verbindungen, App-Installationen und Entsperrungen sind ohne Namen und Nummern enthalten.",
            "Los informes pueden incluir el historial de reinicios y fallos, la disposición de la barra de estado, cambios de red, periodos de suspensión, batería y temperatura, versiones de la ROM y del kernel, ajustes de pantalla e idioma módulos de Good Lock y el estado de las fotos y vídeos más recientes sin sus nombres. No incluyen capturas de pantalla, mensajes ni nombres de redes. Incluyen las horas y los pasos de fotos, escaneos de texto, llamadas, conexiones, instalaciones de aplicaciones y desbloqueos, sin nombres ni números.",
            "レポートには、再起動とクラッシュの履歴、ステータスバーの配置、ネットワークの変化、スリープ、バッテリーと温度、ROMとカーネルのバージョン、画面と言語の設定、Good Lockのモジュール、最新の写真と動画の状態（名前は除く）が含まれる場合があります。スクリーンショット、メッセージ、ネットワーク名は含まれません。写真、テキストスキャン、通話、接続、アプリのインストール、ロック解除の時刻と段階は、名前や番号なしで含まれます。",
            "Отчёты могут содержать историю перезагрузок и сбоев, сведения о расположении элементов строки состояния, изменениях сети, спящем режиме, батарее и температуре, версиях ROM и ядра, настройках экрана и языка, модулях Good Lock, а также о состоянии последних фото и видео без их названий. Снимки экрана, сообщения и названия сетей не включаются. Время и шаги съёмки фото, сканирования текста, вызовов, подключений, установки приложений и разблокировки включаются без имён и номеров.",
            "Raporlar yeniden başlatma ve çökme geçmişini, durum çubuğu düzenini, ağ değişikliklerini, uyku durumunu, pil ve sıcaklık bilgilerini, ROM ve çekirdek sürümlerini, ekran ve dil ayarlarını Good Lock modüllerini ve en yeni fotoğraf ve videoların adları olmadan durumunu içerebilir. Ekran görüntüleri, mesajlar ve ağ adları dahil edilmez. Fotoğraf, metin tarama, arama, bağlantı, uygulama yükleme ve kilit açma işlemlerinin zamanları ve adımları, ad veya numara olmadan dahil edilir.",
            "Les rapports peuvent contenir l’historique des redémarrages et des plantages, la disposition de la barre d’état, les changements de réseau, la veille, la batterie et la température, les versions de la ROM et du noyau, les réglages d’affichage et de langue les modules Good Lock et l’état des photos et vidéos les plus récentes, sans leurs noms. Aucune capture d’écran, aucun message ni nom de réseau. Les heures et les étapes des photos, numérisations de texte, appels, connexions, installations d’applications et déverrouillages sont incluses, sans noms ni numéros.");
    }

    private String shareText() {
        return wording(
            "Share diagnostic report",
            "مشاركة تقرير التشخيص",
            "Diagnosebericht teilen",
            "Compartir informe de diagnóstico",
            "診断レポートを共有",
            "Поделиться отчётом",
            "Tanılama raporunu paylaş",
            "Partager le rapport de diagnostic");
    }

    private String clearText() {
        return wording(
            "Stop and clear recording and cached reports",
            "إيقاف التسجيل ومسح بياناته والتقارير المخزنة مؤقتًا",
            "Aufzeichnung stoppen und Daten sowie zwischengespeicherte Berichte löschen",
            "Detener y borrar el registro y los informes en caché",
            "記録を停止し、記録データとキャッシュ内のレポートを削除",
            "Остановить запись, удалить данные записи и отчёты из кеша",
            "Kaydı durdur, kayıt verilerini ve önbellekteki raporları sil",
            "Arrêter et effacer l’enregistrement et les rapports en cache");
    }

    private String retentionText() {
        return wording(
            "Only recent events are kept. Nothing is sent automatically. Choose an app to share a ZIP under 20 MB. Up to four reports stay in the private Settings cache and are pruned on later exports.",
            "يتم الاحتفاظ بالأحداث الأخيرة فقط. لا يتم إرسال أي شيء تلقائيًا. اختر تطبيقًا لمشاركة ملف ZIP حجمه أقل من 20 ميغابايت. يتم الاحتفاظ بما يصل إلى أربعة تقارير في ذاكرة التخزين المؤقت الخاصة بتطبيق الإعدادات، وتُحذف التقارير القديمة عند التصدير لاحقًا.",
            "Nur aktuelle Ereignisse werden aufbewahrt. Nichts wird automatisch gesendet. Wähle eine App zum Teilen einer ZIP-Datei unter 20 MB. Im privaten Cache der Einstellungen bleiben bis zu vier Berichte. Bei späteren Exporten werden ältere Berichte entfernt.",
            "Solo se conservan los eventos recientes. No se envía nada automáticamente. Elige una aplicación para compartir un ZIP de menos de 20 MB. Se conservan hasta cuatro informes en la caché privada de Ajustes. Los antiguos se eliminan en exportaciones posteriores.",
            "最近のイベントのみが保存されます。自動送信はされません。20 MB未満のZIPファイルを共有するアプリを選択してください。設定アプリの非公開キャッシュに最大4件のレポートが保存され、次回以降のエクスポート時に古いものが削除されます。",
            "Хранятся только недавние события. Ничего не отправляется автоматически. Выберите приложение для отправки ZIP-архива размером менее 20 МБ. В закрытом кеше приложения «Настройки» хранится до четырёх отчётов. Старые отчёты удаляются при последующем экспорте.",
            "Yalnızca son olaylar saklanır. Hiçbir şey otomatik olarak gönderilmez. 20 MB’tan küçük bir ZIP dosyasını paylaşmak için uygulama seçin. Ayarlar uygulamasının özel önbelleğinde en fazla dört rapor tutulur. Eski raporlar sonraki dışa aktarmalarda silinir.",
            "Seuls les événements récents sont conservés. Rien n’est envoyé automatiquement. Choisissez une application pour partager un fichier ZIP de moins de 20 Mo. Jusqu’à quatre rapports restent dans le cache privé des Paramètres\u00a0; les plus anciens sont supprimés lors des exportations suivantes.");
    }

    private String interruptedText() {
        return wording(
            "Sharing interrupted. Tap Share to try again.",
            "توقفت المشاركة. اضغط على «مشاركة» للمحاولة مجددًا.",
            "Teilen unterbrochen. Tippe erneut auf „Teilen“.",
            "Se interrumpió el uso compartido. Pulsa Compartir para volver a intentarlo.",
            "共有が中断されました。「共有」をタップしてもう一度お試しください。",
            "Отправка прервана. Нажмите «Поделиться», чтобы повторить попытку.",
            "Paylaşım kesildi. Tekrar denemek için Paylaş’a dokunun.",
            "Partage interrompu. Appuyez sur Partager pour réessayer.");
    }

    private String retryText() {
        return wording(
            "Retry stop and clear",
            "إعادة محاولة الإيقاف والمسح",
            "Stoppen und Löschen erneut versuchen",
            "Reintentar detener y borrar",
            "停止と削除を再試行",
            "Повторить остановку и удаление",
            "Durdurmayı ve silmeyi tekrar dene",
            "Réessayer d’arrêter et d’effacer");
    }

    private String historyOnText() {
        return wording(
            "Device history on",
            "سجل الجهاز مفعّل",
            "Geräteverlauf an",
            "Historial del dispositivo activado",
            "端末履歴の記録オン",
            "История устройства включена",
            "Cihaz geçmişi açık",
            "Historique de l’appareil activé");
    }

    private String historyOffText() {
        return wording(
            "Device history off",
            "سجل الجهاز متوقف",
            "Geräteverlauf aus",
            "Historial del dispositivo desactivado",
            "端末履歴の記録オフ",
            "История устройства отключена",
            "Cihaz geçmişi kapalı",
            "Historique de l’appareil désactivé");
    }

    private String historyUnknownText() {
        return wording(
            "Device history unknown. Try stopping again.",
            "حالة سجل الجهاز غير معروفة. حاول إيقافه مجددًا.",
            "Geräteverlauf unbekannt. Versuche erneut, die Aufzeichnung zu stoppen.",
            "Estado del historial desconocido. Intenta detenerlo de nuevo.",
            "端末履歴の記録状態が不明です。もう一度停止してください。",
            "Состояние истории устройства неизвестно. Повторите попытку остановки.",
            "Cihaz geçmişinin durumu bilinmiyor. Durdurmayı tekrar deneyin.",
            "État de l’historique de l’appareil inconnu. Réessayez de l’arrêter.");
    }

    private String stopFailedText() {
        return wording(
            "Recording may still be on. Tap the switch to retry stopping.",
            "قد يكون التسجيل مستمرًا. اضغط على المفتاح لمحاولة إيقافه مجددًا.",
            "Die Aufzeichnung läuft möglicherweise noch. Tippe zum erneuten Stoppen auf den Schalter.",
            "Es posible que el registro siga activo. Pulsa el interruptor para volver a detenerlo.",
            "記録が続いている可能性があります。スイッチをタップしてもう一度停止してください。",
            "Возможно, запись продолжается. Нажмите на переключатель, чтобы повторить попытку остановки.",
            "Kayıt hâlâ açık olabilir. Durdurmayı tekrar denemek için anahtara dokunun.",
            "L’enregistrement est peut-être encore actif. Appuyez sur l’interrupteur pour réessayer de l’arrêter.");
    }

    private String clearFailedText() {
        return wording(
            "Recording data may remain. Retry stop and clear.",
            "قد تبقى بعض بيانات التسجيل. حاول الإيقاف والمسح مجددًا.",
            "Aufgezeichnete Daten sind möglicherweise noch vorhanden. Versuche erneut, zu stoppen und zu löschen.",
            "Es posible que queden datos registrados. Vuelve a intentar detener y borrar.",
            "記録データが残っている可能性があります。停止と削除を再試行してください。",
            "Данные записи могли сохраниться. Повторите остановку и удаление.",
            "Kayıt verileri kalmış olabilir. Durdurmayı ve silmeyi tekrar deneyin.",
            "Des données enregistrées peuvent subsister. Réessayez d’arrêter et d’effacer.");
    }

    private String cacheFailedText() {
        return wording(
            "Could not remove all cached reports. Retry stop and clear.",
            "تعذّر حذف جميع التقارير المخزنة مؤقتًا. حاول الإيقاف والمسح مجددًا.",
            "Einige zwischengespeicherte Berichte konnten nicht entfernt werden. Versuche erneut, zu stoppen und zu löschen.",
            "No se pudieron eliminar todos los informes en caché. Vuelve a intentar detener y borrar.",
            "キャッシュ内のレポートを一部削除できませんでした。停止と削除を再試行してください。",
            "Не удалось удалить все отчёты из кеша. Повторите остановку и удаление.",
            "Önbellekteki raporların tümü silinemedi. Durdurmayı ve silmeyi tekrar deneyin.",
            "Impossible de supprimer tous les rapports en cache. Réessayez d’arrêter et d’effacer.");
    }

    private String unavailableText() {
        return wording(
            "SystemUI unavailable. Recording state unknown. The ZIP may contain only system details.",
            "خدمة SystemUI غير متاحة. حالة التسجيل غير معروفة. قد يحتوي ملف ZIP على تفاصيل النظام فقط.",
            "SystemUI nicht verfügbar. Aufzeichnungsstatus unbekannt. Die ZIP-Datei enthält möglicherweise nur Systemdetails.",
            "SystemUI no disponible. Se desconoce el estado del registro. Puede que el ZIP solo contenga detalles del sistema.",
            "SystemUIを利用できません。記録状態が不明です。ZIPにシステムの詳細のみが含まれる場合があります。",
            "SystemUI недоступен. Состояние записи неизвестно. В ZIP-архиве могут быть только сведения о системе.",
            "SystemUI kullanılamıyor. Kayıt durumu bilinmiyor. ZIP yalnızca sistem ayrıntılarını içerebilir.",
            "SystemUI indisponible. État de l’enregistrement inconnu. Le fichier ZIP peut ne contenir que les détails du système.");
    }

    private String sysOnText() {
        return wording(
            "SystemUI on",
            "تسجيل SystemUI مفعّل",
            "SystemUI-Aufzeichnung an",
            "Registro de SystemUI activado",
            "SystemUIの記録オン",
            "Запись SystemUI включена",
            "SystemUI kaydı açık",
            "Enregistrement SystemUI activé");
    }

    private String sysOffText() {
        return wording(
            "SystemUI off",
            "تسجيل SystemUI متوقف",
            "SystemUI-Aufzeichnung aus",
            "Registro de SystemUI desactivado",
            "SystemUIの記録オフ",
            "Запись SystemUI отключена",
            "SystemUI kaydı kapalı",
            "Enregistrement SystemUI désactivé");
    }

    private String restartedText() {
        return wording(
            "SystemUI restarted. Earlier layout samples may be lost.",
            "تمت إعادة تشغيل SystemUI. ربما فُقدت عينات التخطيط السابقة.",
            "SystemUI wurde neu gestartet. Frühere Layoutdaten sind möglicherweise verloren gegangen.",
            "Se reinició SystemUI. Es posible que se hayan perdido muestras anteriores de la disposición.",
            "SystemUIが再起動しました。以前の配置サンプルが失われた可能性があります。",
            "SystemUI перезапущен. Предыдущие данные о расположении элементов могли быть утеряны.",
            "SystemUI yeniden başlatıldı. Önceki düzen örnekleri kaybolmuş olabilir.",
            "SystemUI a redémarré. D’anciens relevés de disposition peuvent être perdus.");
    }

    private String incompleteText() {
        return wording(
            "Recording change incomplete. Try again.",
            "لم يكتمل تغيير حالة التسجيل. حاول مجددًا.",
            "Aufzeichnungsänderung unvollständig. Versuche es erneut.",
            "Cambio de registro incompleto. Inténtalo de nuevo.",
            "記録状態の変更が完了しませんでした。もう一度お試しください。",
            "Состояние записи изменено не полностью. Повторите попытку.",
            "Kayıt değişikliği tamamlanamadı. Tekrar deneyin.",
            "Le changement d’enregistrement est incomplet. Réessayez.");
    }

    private String createText() {
        return wording(
            "Create a diagnostic ZIP?",
            "هل تريد إنشاء ملف ZIP للتشخيص؟",
            "Diagnose-ZIP erstellen?",
            "¿Crear un ZIP de diagnóstico?",
            "診断用ZIPファイルを作成しますか？",
            "Создать ZIP-архив диагностики?",
            "Tanılama ZIP dosyası oluşturulsun mu?",
            "Créer un fichier ZIP de diagnostic\u00a0?");
    }

    private String recipientText() {
        return wording(
            "Check the recipient before sending. The ZIP includes system details even if no events were recorded.",
            "تحقّق من المستلم قبل الإرسال. يتضمن ملف ZIP تفاصيل النظام حتى إن لم يتم تسجيل أي أحداث.",
            "Prüfe vor dem Senden den Empfänger. Die ZIP-Datei enthält auch dann Systemdetails, wenn keine Ereignisse aufgezeichnet wurden.",
            "Comprueba el destinatario antes de enviar. El ZIP incluye detalles del sistema aunque no se haya registrado ningún evento.",
            "送信前に宛先を確認してください。イベントが記録されていなくても、ZIPにはシステムの詳細が含まれます。",
            "Перед отправкой проверьте получателя. ZIP-архив содержит сведения о системе, даже если события не были записаны.",
            "Göndermeden önce alıcıyı kontrol edin. Hiçbir olay kaydedilmese bile ZIP dosyasında sistem ayrıntıları bulunur.",
            "Vérifiez le destinataire avant l’envoi. Le fichier ZIP contient les détails du système même si aucun événement n’a été enregistré.");
    }

    private String chooseText() {
        return wording(
            "Choose app",
            "اختيار تطبيق",
            "App auswählen",
            "Elegir aplicación",
            "アプリを選択",
            "Выбрать приложение",
            "Uygulama seç",
            "Choisir une application");
    }

    private String reportText() {
        return wording(
            "Diagnostic report",
            "تقرير التشخيص",
            "Diagnosebericht",
            "Informe de diagnóstico",
            "診断レポート",
            "Диагностический отчёт",
            "Tanılama raporu",
            "Rapport de diagnostic");
    }

    private String restartNoticeText() {
        return wording(
            K4Report.RESTART_NOTICE,
            "بعد إعادة تشغيل غير متوقعة، يُرجى أيضًا حفظ تقرير أخطاء كامل لنظام Android. قد يحتوي التقرير على معلومات خاصة. راجعه قبل مشاركته.",
            "Speichere nach einem unerwarteten Neustart auch einen vollständigen Android-Fehlerbericht. Er kann private Informationen enthalten. Prüfe ihn, bevor du ihn teilst.",
            "Tras un reinicio inesperado, guarda también un informe de errores completo de Android. Puede contener información privada. Revísalo antes de compartirlo.",
            "予期しない再起動が発生した場合は、Android の完全なバグレポートも保存してください。個人情報が含まれる場合があります。共有する前に内容を確認してください。",
            "После неожиданной перезагрузки сохраните также полный отчёт об ошибках Android. Он может содержать личные данные. Проверьте его перед отправкой.",
            "Beklenmedik bir yeniden başlatmanın ardından tam bir Android hata raporu da kaydedin. Rapor kişisel bilgiler içerebilir. Paylaşmadan önce raporu inceleyin.",
            "Après un redémarrage inattendu, enregistrez aussi un rapport de bug Android complet. Il peut contenir des informations privées. Vérifiez-le avant de le partager.");
    }

    private String partialText() {
        return wording(
            "Incomplete diagnostic report",
            "تقرير التشخيص غير مكتمل",
            "Unvollständiger Diagnosebericht",
            "Informe de diagnóstico incompleto",
            "不完全な診断レポート",
            "Неполный диагностический отчёт",
            "Eksik tanılama raporu",
            "Rapport de diagnostic incomplet");
    }

    private String anywayText() {
        return wording(
            "Share anyway",
            "المشاركة على أي حال",
            "Trotzdem teilen",
            "Compartir de todos modos",
            "このまま共有",
            "Всё равно поделиться",
            "Yine de paylaş",
            "Partager quand même");
    }

    private String noSamplesText() {
        return wording(
            "No usable status bar samples. The ZIP still contains system details.",
            "لا توجد عينات صالحة لشريط الحالة. ما زال ملف ZIP يحتوي على تفاصيل النظام.",
            "Keine verwertbaren Statusleistendaten. Die ZIP-Datei enthält dennoch Systemdetails.",
            "No hay muestras útiles de la barra de estado. El ZIP sigue incluyendo detalles del sistema.",
            "利用できるステータスバーのサンプルがありません。ZIPにはシステムの詳細が含まれます。",
            "Нет пригодных данных о строке состояния. ZIP-архив всё равно содержит сведения о системе.",
            "Kullanılabilir durum çubuğu örneği yok. ZIP dosyası yine de sistem ayrıntılarını içerir.",
            "Aucun relevé utilisable de la barre d’état. Le fichier ZIP contient quand même les détails du système.");
    }

    private String droppedText() {
        return wording(
            "Some events were skipped or overwritten. The report is partial.",
            "تم تخطّي بعض الأحداث أو الكتابة فوقها. التقرير جزئي.",
            "Einige Ereignisse wurden übersprungen oder überschrieben. Der Bericht ist unvollständig.",
            "Algunos eventos se omitieron o sobrescribieron. El informe es parcial.",
            "一部のイベントがスキップまたは上書きされたため、レポートは不完全です。",
            "Некоторые события пропущены или перезаписаны. Отчёт неполный.",
            "Bazı olaylar atlandı veya üzerlerine yazıldı. Rapor eksik.",
            "Certains événements ont été ignorés ou écrasés. Le rapport est partiel.");
    }

    private String sectionsText() {
        return wording(
            "Some diagnostic sections are incomplete. See summary.txt.",
            "بعض أقسام التشخيص غير مكتملة. راجع ملف summary.txt.",
            "Einige Diagnoseabschnitte sind unvollständig. Siehe summary.txt.",
            "Algunas secciones de diagnóstico están incompletas. Consulta summary.txt.",
            "一部の診断項目が不完全です。summary.txtを参照してください。",
            "Некоторые разделы диагностики неполны. См. summary.txt.",
            "Bazı tanılama bölümleri eksik. summary.txt dosyasına bakın.",
            "Certaines sections du diagnostic sont incomplètes. Consultez summary.txt.");
    }

    private String sendFailedText() {
        return wording(
            "Could not create or share the ZIP.",
            "تعذّر إنشاء ملف ZIP أو مشاركته.",
            "ZIP-Datei konnte nicht erstellt oder geteilt werden.",
            "No se pudo crear o compartir el ZIP.",
            "ZIPファイルを作成または共有できませんでした。",
            "Не удалось создать или отправить ZIP-архив.",
            "ZIP dosyası oluşturulamadı veya paylaşılamadı.",
            "Impossible de créer ou de partager le fichier ZIP.");
    }

    private String emptyText() {
        return wording(
            "No icon layout samples retained.",
            "لم يتم الاحتفاظ بأي عينات لتخطيط الرموز.",
            "Keine Daten zur Symbolanordnung gespeichert.",
            "No se conservan muestras de la disposición de los iconos.",
            "アイコン配置のサンプルは保存されていません。",
            "Образцы расположения значков не сохранены.",
            "Simge düzeni örneği saklanmadı.",
            "Aucun relevé de la disposition des icônes conservé.");
    }

    private String retainedText() {
        return wording(
            "%1$d layout samples retained.",
            "عدد عينات التخطيط المحفوظة: %1$d.",
            "Gespeicherte Layoutproben: %1$d.",
            "Muestras de disposición conservadas: %1$d.",
            "保存された配置サンプルは%1$d件です。",
            "Сохранено образцов расположения: %1$d.",
            "Saklanan düzen örneği sayısı: %1$d.",
            "Relevés de disposition conservés\u00a0: %1$d.");
    }

    private String flaggedText() {
        return wording(
            "%1$d samples to review, including possible animations.",
            "عدد العينات المطلوب مراجعتها، بما فيها الرسوم المتحركة المحتملة: %1$d.",
            "Zu prüfende Proben, einschließlich möglicher Animationen: %1$d.",
            "Muestras para revisar, incluidas posibles animaciones: %1$d.",
            "アニメーションの可能性があるものを含め、確認が必要なサンプルは%1$d件です。",
            "Образцов для проверки, включая возможную анимацию: %1$d.",
            "Olası animasyonlar dahil incelenecek örnek sayısı: %1$d.",
            "Relevés à vérifier, y compris de possibles animations\u00a0: %1$d.");
    }

    private String anomalyText() {
        return wording(
            "Earlier anomaly saved.",
            "تم حفظ حالة غير عادية سابقة.",
            "Frühere Auffälligkeit gespeichert.",
            "Se guardó una anomalía anterior.",
            "以前の異常を保存しました。",
            "Сохранена предыдущая аномалия.",
            "Önceki anormallik kaydedildi.",
            "Anomalie précédente enregistrée.");
    }

    private String lostText() {
        return wording(
            "%1$d overwritten · %2$d gaps · %3$d writes skipped",
            "تم استبدال %1$d · عدد الفجوات %2$d · عمليات الكتابة المتخطاة %3$d",
            "%1$d überschrieben · %2$d Lücken · %3$d Schreibvorgänge ausgelassen",
            "%1$d sobrescritos · %2$d lagunas · %3$d escrituras omitidas",
            "上書き%1$d件 · 欠落%2$d件 · 書き込みスキップ%3$d件",
            "Перезаписано: %1$d · Пробелы: %2$d · Пропущено записей: %3$d",
            "Üzerine yazılan %1$d · boşluk %2$d · atlanan yazma %3$d",
            "%1$d écrasés · %2$d lacunes · %3$d écritures ignorées");
    }
}
