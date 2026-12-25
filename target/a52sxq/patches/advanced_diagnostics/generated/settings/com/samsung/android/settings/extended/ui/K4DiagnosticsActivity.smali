.class public final Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;
.super Landroid/app/Activity;
.source "K4DiagnosticsActivity.java"


# static fields
.field private static cachePending:Z

.field private static clearPending:Z

.field private static current:Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;

.field private static exporting:Z

.field private static stopPending:Z

.field private static final worker:Ljava/util/concurrent/ExecutorService;


# instance fields
.field private busy:Z

.field private capture:Landroid/widget/Switch;

.field private clear:Landroid/widget/Button;

.field private foreground:Z

.field private happened:Landroid/widget/TextView;

.field private interrupted:Z

.field private final main:Landroid/os/Handler;

.field private pauseCount:I

.field private pid:I

.field private rendering:Z

.field private restarted:Z

.field private share:Landroid/widget/Button;

.field private status:Landroid/widget/TextView;

.field private working:Landroid/widget/ProgressBar;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 30
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-wide/16 v3, 0x5

    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->worker:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 28
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->main:Landroid/os/Handler;

    return-void
.end method

.method private anomalyText()Ljava/lang/String;
    .registers 10

    .line 804
    const-string v7, "\u00d6nceki anormallik kaydedildi."

    const-string v8, "Anomalie pr\u00e9c\u00e9dente enregistr\u00e9e."

    const-string v1, "Earlier anomaly saved."

    const-string v2, "\u062a\u0645 \u062d\u0641\u0638 \u062d\u0627\u0644\u0629 \u063a\u064a\u0631 \u0639\u0627\u062f\u064a\u0629 \u0633\u0627\u0628\u0642\u0629."

    const-string v3, "Fr\u00fchere Auff\u00e4lligkeit gespeichert."

    const-string v4, "Se guard\u00f3 una anomal\u00eda anterior."

    const-string v5, "\u4ee5\u524d\u306e\u7570\u5e38\u3092\u4fdd\u5b58\u3057\u307e\u3057\u305f\u3002"

    const-string v6, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430 \u043f\u0440\u0435\u0434\u044b\u0434\u0443\u0449\u0430\u044f \u0430\u043d\u043e\u043c\u0430\u043b\u0438\u044f."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private anywayText()Ljava/lang/String;
    .registers 10

    .line 708
    const-string v7, "Yine de payla\u015f"

    const-string v8, "Partager quand m\u00eame"

    const-string v1, "Share anyway"

    const-string v2, "\u0627\u0644\u0645\u0634\u0627\u0631\u0643\u0629 \u0639\u0644\u0649 \u0623\u064a \u062d\u0627\u0644"

    const-string v3, "Trotzdem teilen"

    const-string v4, "Compartir de todos modos"

    const-string v5, "\u3053\u306e\u307e\u307e\u5171\u6709"

    const-string v6, "\u0412\u0441\u0451 \u0440\u0430\u0432\u043d\u043e \u043f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private cacheFailedText()Ljava/lang/String;
    .registers 10

    .line 564
    const-string v7, "\u00d6nbellekteki raporlar\u0131n t\u00fcm\u00fc silinemedi. Durdurmay\u0131 ve silmeyi tekrar deneyin."

    const-string v8, "Impossible de supprimer tous les rapports en cache. R\u00e9essayez d\u2019arr\u00eater et d\u2019effacer."

    const-string v1, "Could not remove all cached reports. Retry stop and clear."

    const-string v2, "\u062a\u0639\u0630\u0651\u0631 \u062d\u0630\u0641 \u062c\u0645\u064a\u0639 \u0627\u0644\u062a\u0642\u0627\u0631\u064a\u0631 \u0627\u0644\u0645\u062e\u0632\u0646\u0629 \u0645\u0624\u0642\u062a\u064b\u0627. \u062d\u0627\u0648\u0644 \u0627\u0644\u0625\u064a\u0642\u0627\u0641 \u0648\u0627\u0644\u0645\u0633\u062d \u0645\u062c\u062f\u062f\u064b\u0627."

    const-string v3, "Einige zwischengespeicherte Berichte konnten nicht entfernt werden. Versuche erneut, zu stoppen und zu l\u00f6schen."

    const-string v4, "No se pudieron eliminar todos los informes en cach\u00e9. Vuelve a intentar detener y borrar."

    const-string v5, "\u30ad\u30e3\u30c3\u30b7\u30e5\u5185\u306e\u30ec\u30dd\u30fc\u30c8\u3092\u4e00\u90e8\u524a\u9664\u3067\u304d\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u505c\u6b62\u3068\u524a\u9664\u3092\u518d\u8a66\u884c\u3057\u3066\u304f\u3060\u3055\u3044\u3002"

    const-string v6, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0443\u0434\u0430\u043b\u0438\u0442\u044c \u0432\u0441\u0435 \u043e\u0442\u0447\u0451\u0442\u044b \u0438\u0437 \u043a\u0435\u0448\u0430. \u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443 \u0438 \u0443\u0434\u0430\u043b\u0435\u043d\u0438\u0435."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private checkingText()Ljava/lang/String;
    .registers 10

    .line 408
    const-string v7, "SystemUI kontrol ediliyor\u2026"

    const-string v8, "V\u00e9rification de SystemUI\u2026"

    const-string v1, "Checking SystemUI\u2026"

    const-string v2, "\u062c\u0627\u0631\u064d \u0627\u0644\u062a\u062d\u0642\u0642 \u0645\u0646 SystemUI\u2026"

    const-string v3, "SystemUI wird gepr\u00fcft\u2026"

    const-string v4, "Comprobando SystemUI\u2026"

    const-string v5, "SystemUI\u3092\u78ba\u8a8d\u4e2d\u2026"

    const-string v6, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 SystemUI\u2026"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private chooseText()Ljava/lang/String;
    .registers 10

    .line 660
    const-string v7, "Uygulama se\u00e7"

    const-string v8, "Choisir une application"

    const-string v1, "Choose app"

    const-string v2, "\u0627\u062e\u062a\u064a\u0627\u0631 \u062a\u0637\u0628\u064a\u0642"

    const-string v3, "App ausw\u00e4hlen"

    const-string v4, "Elegir aplicaci\u00f3n"

    const-string v5, "\u30a2\u30d7\u30ea\u3092\u9078\u629e"

    const-string v6, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private clearFailedText()Ljava/lang/String;
    .registers 10

    .line 552
    const-string v7, "Kay\u0131t verileri kalm\u0131\u015f olabilir. Durdurmay\u0131 ve silmeyi tekrar deneyin."

    const-string v8, "Des donn\u00e9es enregistr\u00e9es peuvent subsister. R\u00e9essayez d\u2019arr\u00eater et d\u2019effacer."

    const-string v1, "Recording data may remain. Retry stop and clear."

    const-string v2, "\u0642\u062f \u062a\u0628\u0642\u0649 \u0628\u0639\u0636 \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062a\u0633\u062c\u064a\u0644. \u062d\u0627\u0648\u0644 \u0627\u0644\u0625\u064a\u0642\u0627\u0641 \u0648\u0627\u0644\u0645\u0633\u062d \u0645\u062c\u062f\u062f\u064b\u0627."

    const-string v3, "Aufgezeichnete Daten sind m\u00f6glicherweise noch vorhanden. Versuche erneut, zu stoppen und zu l\u00f6schen."

    const-string v4, "Es posible que queden datos registrados. Vuelve a intentar detener y borrar."

    const-string v5, "\u8a18\u9332\u30c7\u30fc\u30bf\u304c\u6b8b\u3063\u3066\u3044\u308b\u53ef\u80fd\u6027\u304c\u3042\u308a\u307e\u3059\u3002\u505c\u6b62\u3068\u524a\u9664\u3092\u518d\u8a66\u884c\u3057\u3066\u304f\u3060\u3055\u3044\u3002"

    const-string v6, "\u0414\u0430\u043d\u043d\u044b\u0435 \u0437\u0430\u043f\u0438\u0441\u0438 \u043c\u043e\u0433\u043b\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c\u0441\u044f. \u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443 \u0438 \u0443\u0434\u0430\u043b\u0435\u043d\u0438\u0435."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private clearText()Ljava/lang/String;
    .registers 10

    .line 456
    const-string v7, "Kayd\u0131 durdur, kay\u0131t verilerini ve \u00f6nbellekteki raporlar\u0131 sil"

    const-string v8, "Arr\u00eater et effacer l\u2019enregistrement et les rapports en cache"

    const-string v1, "Stop and clear recording and cached reports"

    const-string v2, "\u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u0648\u0645\u0633\u062d \u0628\u064a\u0627\u0646\u0627\u062a\u0647 \u0648\u0627\u0644\u062a\u0642\u0627\u0631\u064a\u0631 \u0627\u0644\u0645\u062e\u0632\u0646\u0629 \u0645\u0624\u0642\u062a\u064b\u0627"

    const-string v3, "Aufzeichnung stoppen und Daten sowie zwischengespeicherte Berichte l\u00f6schen"

    const-string v4, "Detener y borrar el registro y los informes en cach\u00e9"

    const-string v5, "\u8a18\u9332\u3092\u505c\u6b62\u3057\u3001\u8a18\u9332\u30c7\u30fc\u30bf\u3068\u30ad\u30e3\u30c3\u30b7\u30e5\u5185\u306e\u30ec\u30dd\u30fc\u30c8\u3092\u524a\u9664"

    const-string v6, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0437\u0430\u043f\u0438\u0441\u044c, \u0443\u0434\u0430\u043b\u0438\u0442\u044c \u0434\u0430\u043d\u043d\u044b\u0435 \u0437\u0430\u043f\u0438\u0441\u0438 \u0438 \u043e\u0442\u0447\u0451\u0442\u044b \u0438\u0437 \u043a\u0435\u0448\u0430"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private confirm()V
    .registers 4

    .line 249
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->createText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 250
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->recipientText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 251
    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 252
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->chooseText()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda7;-><init>(Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 253
    return-void
.end method

.method private contentsText()Ljava/lang/String;
    .registers 10

    .line 432
    const-string v7, "Raporlar yeniden ba\u015flatma ve \u00e7\u00f6kme ge\u00e7mi\u015fini, durum \u00e7ubu\u011fu d\u00fczenini, a\u011f de\u011fi\u015fikliklerini, uyku durumunu, pil ve s\u0131cakl\u0131k bilgilerini, ROM ve \u00e7ekirdek s\u00fcr\u00fcmlerini, ekran ve dil ayarlar\u0131n\u0131 Good Lock mod\u00fcllerini ve en yeni foto\u011fraf ve videolar\u0131n adlar\u0131 olmadan durumunu i\u00e7erebilir. Ekran g\u00f6r\u00fcnt\u00fcleri, mesajlar ve a\u011f adlar\u0131 dahil edilmez. Foto\u011fraf, metin tarama, arama, ba\u011flant\u0131, uygulama y\u00fckleme ve kilit a\u00e7ma i\u015flemlerinin zamanlar\u0131 ve ad\u0131mlar\u0131, ad veya numara olmadan dahil edilir."

    const-string v8, "Les rapports peuvent contenir l\u2019historique des red\u00e9marrages et des plantages, la disposition de la barre d\u2019\u00e9tat, les changements de r\u00e9seau, la veille, la batterie et la temp\u00e9rature, les versions de la ROM et du noyau, les r\u00e9glages d\u2019affichage et de langue les modules Good Lock et l\u2019\u00e9tat des photos et vid\u00e9os les plus r\u00e9centes, sans leurs noms. Aucune capture d\u2019\u00e9cran, aucun message ni nom de r\u00e9seau. Les heures et les \u00e9tapes des photos, num\u00e9risations de texte, appels, connexions, installations d\u2019applications et d\u00e9verrouillages sont incluses, sans noms ni num\u00e9ros."

    const-string v1, "Reports can include restart and crash history, status bar layout, network changes, sleep, battery and temperature, ROM and kernel versions, display and language settings, Good Lock modules and the state of the newest photos and videos without their names. No screenshots, messages or network names. Times and steps of photos, text scans, calls, connections, app installations and unlocks are included without names or numbers."

    const-string v2, "\u0642\u062f \u062a\u062a\u0636\u0645\u0646 \u0627\u0644\u062a\u0642\u0627\u0631\u064a\u0631 \u0633\u062c\u0644 \u0639\u0645\u0644\u064a\u0627\u062a \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u0634\u063a\u064a\u0644 \u0648\u0627\u0644\u0623\u0639\u0637\u0627\u0644\u060c \u0648\u062a\u062e\u0637\u064a\u0637 \u0634\u0631\u064a\u0637 \u0627\u0644\u062d\u0627\u0644\u0629\u060c \u0648\u062a\u063a\u064a\u064a\u0631\u0627\u062a \u0627\u0644\u0634\u0628\u0643\u0629\u060c \u0648\u0641\u062a\u0631\u0627\u062a \u0627\u0644\u0633\u0643\u0648\u0646\u060c \u0648\u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u0628\u0637\u0627\u0631\u064a\u0629 \u0648\u062f\u0631\u062c\u0629 \u0627\u0644\u062d\u0631\u0627\u0631\u0629\u060c \u0648\u0625\u0635\u062f\u0627\u0631\u0627\u062a ROM \u0648\u0627\u0644\u0646\u0648\u0627\u0629\u060c \u0648\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0634\u0627\u0634\u0629 \u0648\u0627\u0644\u0644\u063a\u0629\u060c \u0648\u0648\u062d\u062f\u0627\u062a Good Lock\u060c \u0648\u062d\u0627\u0644\u0629 \u0623\u062d\u062f\u062b \u0627\u0644\u0635\u0648\u0631 \u0648\u0645\u0642\u0627\u0637\u0639 \u0627\u0644\u0641\u064a\u062f\u064a\u0648 \u062f\u0648\u0646 \u0623\u0633\u0645\u0627\u0626\u0647\u0627. \u0644\u0627 \u062a\u062a\u0636\u0645\u0646 \u0644\u0642\u0637\u0627\u062a \u0634\u0627\u0634\u0629 \u0623\u0648 \u0631\u0633\u0627\u0626\u0644 \u0623\u0648 \u0623\u0633\u0645\u0627\u0621 \u0634\u0628\u0643\u0627\u062a. \u062a\u062a\u0636\u0645\u0646 \u0623\u0648\u0642\u0627\u062a \u0648\u062e\u0637\u0648\u0627\u062a \u0627\u0644\u0635\u0648\u0631 \u0648\u0645\u0633\u062d \u0627\u0644\u0646\u0635 \u0648\u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0627\u062a \u0648\u0627\u0644\u0627\u062a\u0635\u0627\u0644\u0627\u062a \u0648\u062a\u062b\u0628\u064a\u062a \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0648\u0641\u062a\u062d \u0627\u0644\u0642\u0641\u0644 \u062f\u0648\u0646 \u0623\u0633\u0645\u0627\u0621 \u0623\u0648 \u0623\u0631\u0642\u0627\u0645."

    const-string v3, "Berichte k\u00f6nnen den Verlauf von Neustarts und Abst\u00fcrzen, die Anordnung der Statusleiste, Netzwerk\u00e4nderungen, Ruhezeiten, Akkudaten und Temperatur, ROM- und Kernelversionen, Anzeige- und Spracheinstellungen Good Lock-Module sowie den Zustand der neuesten Fotos und Videos ohne deren Namen enthalten. Keine Screenshots, Nachrichten oder Netzwerknamen. Zeiten und Schritte von Fotos, Textscans, Anrufen, Verbindungen, App-Installationen und Entsperrungen sind ohne Namen und Nummern enthalten."

    const-string v4, "Los informes pueden incluir el historial de reinicios y fallos, la disposici\u00f3n de la barra de estado, cambios de red, periodos de suspensi\u00f3n, bater\u00eda y temperatura, versiones de la ROM y del kernel, ajustes de pantalla e idioma m\u00f3dulos de Good Lock y el estado de las fotos y v\u00eddeos m\u00e1s recientes sin sus nombres. No incluyen capturas de pantalla, mensajes ni nombres de redes. Incluyen las horas y los pasos de fotos, escaneos de texto, llamadas, conexiones, instalaciones de aplicaciones y desbloqueos, sin nombres ni n\u00fameros."

    const-string v5, "\u30ec\u30dd\u30fc\u30c8\u306b\u306f\u3001\u518d\u8d77\u52d5\u3068\u30af\u30e9\u30c3\u30b7\u30e5\u306e\u5c65\u6b74\u3001\u30b9\u30c6\u30fc\u30bf\u30b9\u30d0\u30fc\u306e\u914d\u7f6e\u3001\u30cd\u30c3\u30c8\u30ef\u30fc\u30af\u306e\u5909\u5316\u3001\u30b9\u30ea\u30fc\u30d7\u3001\u30d0\u30c3\u30c6\u30ea\u30fc\u3068\u6e29\u5ea6\u3001ROM\u3068\u30ab\u30fc\u30cd\u30eb\u306e\u30d0\u30fc\u30b8\u30e7\u30f3\u3001\u753b\u9762\u3068\u8a00\u8a9e\u306e\u8a2d\u5b9a\u3001Good Lock\u306e\u30e2\u30b8\u30e5\u30fc\u30eb\u3001\u6700\u65b0\u306e\u5199\u771f\u3068\u52d5\u753b\u306e\u72b6\u614b\uff08\u540d\u524d\u306f\u9664\u304f\uff09\u304c\u542b\u307e\u308c\u308b\u5834\u5408\u304c\u3042\u308a\u307e\u3059\u3002\u30b9\u30af\u30ea\u30fc\u30f3\u30b7\u30e7\u30c3\u30c8\u3001\u30e1\u30c3\u30bb\u30fc\u30b8\u3001\u30cd\u30c3\u30c8\u30ef\u30fc\u30af\u540d\u306f\u542b\u307e\u308c\u307e\u305b\u3093\u3002\u5199\u771f\u3001\u30c6\u30ad\u30b9\u30c8\u30b9\u30ad\u30e3\u30f3\u3001\u901a\u8a71\u3001\u63a5\u7d9a\u3001\u30a2\u30d7\u30ea\u306e\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u3001\u30ed\u30c3\u30af\u89e3\u9664\u306e\u6642\u523b\u3068\u6bb5\u968e\u306f\u3001\u540d\u524d\u3084\u756a\u53f7\u306a\u3057\u3067\u542b\u307e\u308c\u307e\u3059\u3002"

    const-string v6, "\u041e\u0442\u0447\u0451\u0442\u044b \u043c\u043e\u0433\u0443\u0442 \u0441\u043e\u0434\u0435\u0440\u0436\u0430\u0442\u044c \u0438\u0441\u0442\u043e\u0440\u0438\u044e \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u043e\u043a \u0438 \u0441\u0431\u043e\u0435\u0432, \u0441\u0432\u0435\u0434\u0435\u043d\u0438\u044f \u043e \u0440\u0430\u0441\u043f\u043e\u043b\u043e\u0436\u0435\u043d\u0438\u0438 \u044d\u043b\u0435\u043c\u0435\u043d\u0442\u043e\u0432 \u0441\u0442\u0440\u043e\u043a\u0438 \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u044f, \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u044f\u0445 \u0441\u0435\u0442\u0438, \u0441\u043f\u044f\u0449\u0435\u043c \u0440\u0435\u0436\u0438\u043c\u0435, \u0431\u0430\u0442\u0430\u0440\u0435\u0435 \u0438 \u0442\u0435\u043c\u043f\u0435\u0440\u0430\u0442\u0443\u0440\u0435, \u0432\u0435\u0440\u0441\u0438\u044f\u0445 ROM \u0438 \u044f\u0434\u0440\u0430, \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u044d\u043a\u0440\u0430\u043d\u0430 \u0438 \u044f\u0437\u044b\u043a\u0430, \u043c\u043e\u0434\u0443\u043b\u044f\u0445 Good Lock, \u0430 \u0442\u0430\u043a\u0436\u0435 \u043e \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0438 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0445 \u0444\u043e\u0442\u043e \u0438 \u0432\u0438\u0434\u0435\u043e \u0431\u0435\u0437 \u0438\u0445 \u043d\u0430\u0437\u0432\u0430\u043d\u0438\u0439. \u0421\u043d\u0438\u043c\u043a\u0438 \u044d\u043a\u0440\u0430\u043d\u0430, \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f \u0438 \u043d\u0430\u0437\u0432\u0430\u043d\u0438\u044f \u0441\u0435\u0442\u0435\u0439 \u043d\u0435 \u0432\u043a\u043b\u044e\u0447\u0430\u044e\u0442\u0441\u044f. \u0412\u0440\u0435\u043c\u044f \u0438 \u0448\u0430\u0433\u0438 \u0441\u044a\u0451\u043c\u043a\u0438 \u0444\u043e\u0442\u043e, \u0441\u043a\u0430\u043d\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u044f \u0442\u0435\u043a\u0441\u0442\u0430, \u0432\u044b\u0437\u043e\u0432\u043e\u0432, \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0439, \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439 \u0438 \u0440\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u043a\u0438 \u0432\u043a\u043b\u044e\u0447\u0430\u044e\u0442\u0441\u044f \u0431\u0435\u0437 \u0438\u043c\u0451\u043d \u0438 \u043d\u043e\u043c\u0435\u0440\u043e\u0432."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private controls(Z)V
    .registers 4

    .line 162
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->capture:Landroid/widget/Switch;

    const/4 v1, 0x1

    if-eqz p1, :cond_b

    iget-boolean p1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->busy:Z

    if-nez p1, :cond_b

    move p1, v1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setEnabled(Z)V

    .line 163
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->clear:Landroid/widget/Button;

    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->busy:Z

    xor-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 164
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->share:Landroid/widget/Button;

    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->busy:Z

    xor-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 165
    return-void
.end method

.method private createText()Ljava/lang/String;
    .registers 10

    .line 636
    const-string v7, "Tan\u0131lama ZIP dosyas\u0131 olu\u015fturulsun mu?"

    const-string v8, "Cr\u00e9er un fichier ZIP de diagnostic\u00a0?"

    const-string v1, "Create a diagnostic ZIP?"

    const-string v2, "\u0647\u0644 \u062a\u0631\u064a\u062f \u0625\u0646\u0634\u0627\u0621 \u0645\u0644\u0641 ZIP \u0644\u0644\u062a\u0634\u062e\u064a\u0635\u061f"

    const-string v3, "Diagnose-ZIP erstellen?"

    const-string v4, "\u00bfCrear un ZIP de diagn\u00f3stico?"

    const-string v5, "\u8a3a\u65ad\u7528ZIP\u30d5\u30a1\u30a4\u30eb\u3092\u4f5c\u6210\u3057\u307e\u3059\u304b\uff1f"

    const-string v6, "\u0421\u043e\u0437\u0434\u0430\u0442\u044c ZIP-\u0430\u0440\u0445\u0438\u0432 \u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0438?"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private dp(I)I
    .registers 3

    .line 47
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private droppedText()Ljava/lang/String;
    .registers 10

    .line 732
    const-string v7, "Baz\u0131 olaylar atland\u0131 veya \u00fczerlerine yaz\u0131ld\u0131. Rapor eksik."

    const-string v8, "Certains \u00e9v\u00e9nements ont \u00e9t\u00e9 ignor\u00e9s ou \u00e9cras\u00e9s. Le rapport est partiel."

    const-string v1, "Some events were skipped or overwritten. The report is partial."

    const-string v2, "\u062a\u0645 \u062a\u062e\u0637\u0651\u064a \u0628\u0639\u0636 \u0627\u0644\u0623\u062d\u062f\u0627\u062b \u0623\u0648 \u0627\u0644\u0643\u062a\u0627\u0628\u0629 \u0641\u0648\u0642\u0647\u0627. \u0627\u0644\u062a\u0642\u0631\u064a\u0631 \u062c\u0632\u0626\u064a."

    const-string v3, "Einige Ereignisse wurden \u00fcbersprungen oder \u00fcberschrieben. Der Bericht ist unvollst\u00e4ndig."

    const-string v4, "Algunos eventos se omitieron o sobrescribieron. El informe es parcial."

    const-string v5, "\u4e00\u90e8\u306e\u30a4\u30d9\u30f3\u30c8\u304c\u30b9\u30ad\u30c3\u30d7\u307e\u305f\u306f\u4e0a\u66f8\u304d\u3055\u308c\u305f\u305f\u3081\u3001\u30ec\u30dd\u30fc\u30c8\u306f\u4e0d\u5b8c\u5168\u3067\u3059\u3002"

    const-string v6, "\u041d\u0435\u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u0441\u043e\u0431\u044b\u0442\u0438\u044f \u043f\u0440\u043e\u043f\u0443\u0449\u0435\u043d\u044b \u0438\u043b\u0438 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0438\u0441\u0430\u043d\u044b. \u041e\u0442\u0447\u0451\u0442 \u043d\u0435\u043f\u043e\u043b\u043d\u044b\u0439."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private emptyText()Ljava/lang/String;
    .registers 10

    .line 768
    const-string v7, "Simge d\u00fczeni \u00f6rne\u011fi saklanmad\u0131."

    const-string v8, "Aucun relev\u00e9 de la disposition des ic\u00f4nes conserv\u00e9."

    const-string v1, "No icon layout samples retained."

    const-string v2, "\u0644\u0645 \u064a\u062a\u0645 \u0627\u0644\u0627\u062d\u062a\u0641\u0627\u0638 \u0628\u0623\u064a \u0639\u064a\u0646\u0627\u062a \u0644\u062a\u062e\u0637\u064a\u0637 \u0627\u0644\u0631\u0645\u0648\u0632."

    const-string v3, "Keine Daten zur Symbolanordnung gespeichert."

    const-string v4, "No se conservan muestras de la disposici\u00f3n de los iconos."

    const-string v5, "\u30a2\u30a4\u30b3\u30f3\u914d\u7f6e\u306e\u30b5\u30f3\u30d7\u30eb\u306f\u4fdd\u5b58\u3055\u308c\u3066\u3044\u307e\u305b\u3093\u3002"

    const-string v6, "\u041e\u0431\u0440\u0430\u0437\u0446\u044b \u0440\u0430\u0441\u043f\u043e\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0437\u043d\u0430\u0447\u043a\u043e\u0432 \u043d\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u044b."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private export()V
    .registers 4

    .line 256
    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->busy:Z

    if-nez v0, :cond_2e

    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->foreground:Z

    if-eqz v0, :cond_2e

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2e

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_2e

    .line 257
    :cond_15
    iget v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->pauseCount:I

    .line 258
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->busy:Z

    .line 259
    sput-boolean v1, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->exporting:Z

    .line 260
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->renderExport()V

    .line 261
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->controls(Z)V

    .line 262
    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda6;-><init>(Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 301
    return-void

    .line 256
    :cond_2e
    :goto_2e
    return-void
.end method

.method private exportInterrupted()V
    .registers 3

    .line 137
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->renderExport()V

    .line 138
    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->foreground:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_14

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->interruptedText()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_16

    .line 139
    :cond_14
    iput-boolean v1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->interrupted:Z

    .line 140
    :goto_16
    return-void
.end method

.method private flaggedText()Ljava/lang/String;
    .registers 10

    .line 792
    const-string v7, "Olas\u0131 animasyonlar dahil incelenecek \u00f6rnek say\u0131s\u0131: %1$d."

    const-string v8, "Relev\u00e9s \u00e0 v\u00e9rifier, y compris de possibles animations\u00a0: %1$d."

    const-string v1, "%1$d samples to review, including possible animations."

    const-string v2, "\u0639\u062f\u062f \u0627\u0644\u0639\u064a\u0646\u0627\u062a \u0627\u0644\u0645\u0637\u0644\u0648\u0628 \u0645\u0631\u0627\u062c\u0639\u062a\u0647\u0627\u060c \u0628\u0645\u0627 \u0641\u064a\u0647\u0627 \u0627\u0644\u0631\u0633\u0648\u0645 \u0627\u0644\u0645\u062a\u062d\u0631\u0643\u0629 \u0627\u0644\u0645\u062d\u062a\u0645\u0644\u0629: %1$d."

    const-string v3, "Zu pr\u00fcfende Proben, einschlie\u00dflich m\u00f6glicher Animationen: %1$d."

    const-string v4, "Muestras para revisar, incluidas posibles animaciones: %1$d."

    const-string v5, "\u30a2\u30cb\u30e1\u30fc\u30b7\u30e7\u30f3\u306e\u53ef\u80fd\u6027\u304c\u3042\u308b\u3082\u306e\u3092\u542b\u3081\u3001\u78ba\u8a8d\u304c\u5fc5\u8981\u306a\u30b5\u30f3\u30d7\u30eb\u306f%1$d\u4ef6\u3067\u3059\u3002"

    const-string v6, "\u041e\u0431\u0440\u0430\u0437\u0446\u043e\u0432 \u0434\u043b\u044f \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0438, \u0432\u043a\u043b\u044e\u0447\u0430\u044f \u0432\u043e\u0437\u043c\u043e\u0436\u043d\u0443\u044e \u0430\u043d\u0438\u043c\u0430\u0446\u0438\u044e: %1$d."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private headingText()Ljava/lang/String;
    .registers 10

    .line 360
    const-string v7, "Cihaz ve SystemUI"

    const-string v8, "Appareil et SystemUI"

    const-string v1, "Device and SystemUI"

    const-string v2, "\u0627\u0644\u062c\u0647\u0627\u0632 \u0648SystemUI"

    const-string v3, "Ger\u00e4t und SystemUI"

    const-string v4, "Dispositivo y SystemUI"

    const-string v5, "\u7aef\u672b\u3068SystemUI"

    const-string v6, "\u0423\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e \u0438 SystemUI"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private historyOffText()Ljava/lang/String;
    .registers 10

    .line 516
    const-string v7, "Cihaz ge\u00e7mi\u015fi kapal\u0131"

    const-string v8, "Historique de l\u2019appareil d\u00e9sactiv\u00e9"

    const-string v1, "Device history off"

    const-string v2, "\u0633\u062c\u0644 \u0627\u0644\u062c\u0647\u0627\u0632 \u0645\u062a\u0648\u0642\u0641"

    const-string v3, "Ger\u00e4teverlauf aus"

    const-string v4, "Historial del dispositivo desactivado"

    const-string v5, "\u7aef\u672b\u5c65\u6b74\u306e\u8a18\u9332\u30aa\u30d5"

    const-string v6, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430 \u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private historyOnText()Ljava/lang/String;
    .registers 10

    .line 504
    const-string v7, "Cihaz ge\u00e7mi\u015fi a\u00e7\u0131k"

    const-string v8, "Historique de l\u2019appareil activ\u00e9"

    const-string v1, "Device history on"

    const-string v2, "\u0633\u062c\u0644 \u0627\u0644\u062c\u0647\u0627\u0632 \u0645\u0641\u0639\u0651\u0644"

    const-string v3, "Ger\u00e4teverlauf an"

    const-string v4, "Historial del dispositivo activado"

    const-string v5, "\u7aef\u672b\u5c65\u6b74\u306e\u8a18\u9332\u30aa\u30f3"

    const-string v6, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430 \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private historyUnknownText()Ljava/lang/String;
    .registers 10

    .line 528
    const-string v7, "Cihaz ge\u00e7mi\u015finin durumu bilinmiyor. Durdurmay\u0131 tekrar deneyin."

    const-string v8, "\u00c9tat de l\u2019historique de l\u2019appareil inconnu. R\u00e9essayez de l\u2019arr\u00eater."

    const-string v1, "Device history unknown. Try stopping again."

    const-string v2, "\u062d\u0627\u0644\u0629 \u0633\u062c\u0644 \u0627\u0644\u062c\u0647\u0627\u0632 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641\u0629. \u062d\u0627\u0648\u0644 \u0625\u064a\u0642\u0627\u0641\u0647 \u0645\u062c\u062f\u062f\u064b\u0627."

    const-string v3, "Ger\u00e4teverlauf unbekannt. Versuche erneut, die Aufzeichnung zu stoppen."

    const-string v4, "Estado del historial desconocido. Intenta detenerlo de nuevo."

    const-string v5, "\u7aef\u672b\u5c65\u6b74\u306e\u8a18\u9332\u72b6\u614b\u304c\u4e0d\u660e\u3067\u3059\u3002\u3082\u3046\u4e00\u5ea6\u505c\u6b62\u3057\u3066\u304f\u3060\u3055\u3044\u3002"

    const-string v6, "\u0421\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u0438\u0441\u0442\u043e\u0440\u0438\u0438 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430 \u043d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u043e. \u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u043f\u043e\u043f\u044b\u0442\u043a\u0443 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private incompleteText()Ljava/lang/String;
    .registers 10

    .line 624
    const-string v7, "Kay\u0131t de\u011fi\u015fikli\u011fi tamamlanamad\u0131. Tekrar deneyin."

    const-string v8, "Le changement d\u2019enregistrement est incomplet. R\u00e9essayez."

    const-string v1, "Recording change incomplete. Try again."

    const-string v2, "\u0644\u0645 \u064a\u0643\u062a\u0645\u0644 \u062a\u063a\u064a\u064a\u0631 \u062d\u0627\u0644\u0629 \u0627\u0644\u062a\u0633\u062c\u064a\u0644. \u062d\u0627\u0648\u0644 \u0645\u062c\u062f\u062f\u064b\u0627."

    const-string v3, "Aufzeichnungs\u00e4nderung unvollst\u00e4ndig. Versuche es erneut."

    const-string v4, "Cambio de registro incompleto. Int\u00e9ntalo de nuevo."

    const-string v5, "\u8a18\u9332\u72b6\u614b\u306e\u5909\u66f4\u304c\u5b8c\u4e86\u3057\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u3082\u3046\u4e00\u5ea6\u304a\u8a66\u3057\u304f\u3060\u3055\u3044\u3002"

    const-string v6, "\u0421\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u0437\u0430\u043f\u0438\u0441\u0438 \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u043e \u043d\u0435 \u043f\u043e\u043b\u043d\u043e\u0441\u0442\u044c\u044e. \u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u043f\u043e\u043f\u044b\u0442\u043a\u0443."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private interruptedText()Ljava/lang/String;
    .registers 10

    .line 480
    const-string v7, "Payla\u015f\u0131m kesildi. Tekrar denemek i\u00e7in Payla\u015f\u2019a dokunun."

    const-string v8, "Partage interrompu. Appuyez sur Partager pour r\u00e9essayer."

    const-string v1, "Sharing interrupted. Tap Share to try again."

    const-string v2, "\u062a\u0648\u0642\u0641\u062a \u0627\u0644\u0645\u0634\u0627\u0631\u0643\u0629. \u0627\u0636\u063a\u0637 \u0639\u0644\u0649 \u00ab\u0645\u0634\u0627\u0631\u0643\u0629\u00bb \u0644\u0644\u0645\u062d\u0627\u0648\u0644\u0629 \u0645\u062c\u062f\u062f\u064b\u0627."

    const-string v3, "Teilen unterbrochen. Tippe erneut auf \u201eTeilen\u201c."

    const-string v4, "Se interrumpi\u00f3 el uso compartido. Pulsa Compartir para volver a intentarlo."

    const-string v5, "\u5171\u6709\u304c\u4e2d\u65ad\u3055\u308c\u307e\u3057\u305f\u3002\u300c\u5171\u6709\u300d\u3092\u30bf\u30c3\u30d7\u3057\u3066\u3082\u3046\u4e00\u5ea6\u304a\u8a66\u3057\u304f\u3060\u3055\u3044\u3002"

    const-string v6, "\u041e\u0442\u043f\u0440\u0430\u0432\u043a\u0430 \u043f\u0440\u0435\u0440\u0432\u0430\u043d\u0430. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f\u00bb, \u0447\u0442\u043e\u0431\u044b \u043f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c \u043f\u043e\u043f\u044b\u0442\u043a\u0443."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$onCreate$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 6

    .line 63
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 64
    iget v1, v0, Landroid/graphics/Insets;->left:I

    iget v2, v0, Landroid/graphics/Insets;->top:I

    iget v3, v0, Landroid/graphics/Insets;->right:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 65
    return-object p1
.end method

.method private language()Ljava/lang/String;
    .registers 3

    .line 334
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    .line 335
    if-nez v0, :cond_16

    const-string v0, "en"

    goto :goto_1a

    :cond_16
    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    :goto_1a
    return-object v0
.end method

.method private lostText()Ljava/lang/String;
    .registers 10

    .line 816
    const-string v7, "\u00dczerine yaz\u0131lan %1$d \u00b7 bo\u015fluk %2$d \u00b7 atlanan yazma %3$d"

    const-string v8, "%1$d \u00e9cras\u00e9s \u00b7 %2$d lacunes \u00b7 %3$d \u00e9critures ignor\u00e9es"

    const-string v1, "%1$d overwritten \u00b7 %2$d gaps \u00b7 %3$d writes skipped"

    const-string v2, "\u062a\u0645 \u0627\u0633\u062a\u0628\u062f\u0627\u0644 %1$d \u00b7 \u0639\u062f\u062f \u0627\u0644\u0641\u062c\u0648\u0627\u062a %2$d \u00b7 \u0639\u0645\u0644\u064a\u0627\u062a \u0627\u0644\u0643\u062a\u0627\u0628\u0629 \u0627\u0644\u0645\u062a\u062e\u0637\u0627\u0629 %3$d"

    const-string v3, "%1$d \u00fcberschrieben \u00b7 %2$d L\u00fccken \u00b7 %3$d Schreibvorg\u00e4nge ausgelassen"

    const-string v4, "%1$d sobrescritos \u00b7 %2$d lagunas \u00b7 %3$d escrituras omitidas"

    const-string v5, "\u4e0a\u66f8\u304d%1$d\u4ef6 \u00b7 \u6b20\u843d%2$d\u4ef6 \u00b7 \u66f8\u304d\u8fbc\u307f\u30b9\u30ad\u30c3\u30d7%3$d\u4ef6"

    const-string v6, "\u041f\u0435\u0440\u0435\u0437\u0430\u043f\u0438\u0441\u0430\u043d\u043e: %1$d \u00b7 \u041f\u0440\u043e\u0431\u0435\u043b\u044b: %2$d \u00b7 \u041f\u0440\u043e\u043f\u0443\u0449\u0435\u043d\u043e \u0437\u0430\u043f\u0438\u0441\u0435\u0439: %3$d"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private noSamplesText()Ljava/lang/String;
    .registers 10

    .line 720
    const-string v7, "Kullan\u0131labilir durum \u00e7ubu\u011fu \u00f6rne\u011fi yok. ZIP dosyas\u0131 yine de sistem ayr\u0131nt\u0131lar\u0131n\u0131 i\u00e7erir."

    const-string v8, "Aucun relev\u00e9 utilisable de la barre d\u2019\u00e9tat. Le fichier ZIP contient quand m\u00eame les d\u00e9tails du syst\u00e8me."

    const-string v1, "No usable status bar samples. The ZIP still contains system details."

    const-string v2, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0639\u064a\u0646\u0627\u062a \u0635\u0627\u0644\u062d\u0629 \u0644\u0634\u0631\u064a\u0637 \u0627\u0644\u062d\u0627\u0644\u0629. \u0645\u0627 \u0632\u0627\u0644 \u0645\u0644\u0641 ZIP \u064a\u062d\u062a\u0648\u064a \u0639\u0644\u0649 \u062a\u0641\u0627\u0635\u064a\u0644 \u0627\u0644\u0646\u0638\u0627\u0645."

    const-string v3, "Keine verwertbaren Statusleistendaten. Die ZIP-Datei enth\u00e4lt dennoch Systemdetails."

    const-string v4, "No hay muestras \u00fatiles de la barra de estado. El ZIP sigue incluyendo detalles del sistema."

    const-string v5, "\u5229\u7528\u3067\u304d\u308b\u30b9\u30c6\u30fc\u30bf\u30b9\u30d0\u30fc\u306e\u30b5\u30f3\u30d7\u30eb\u304c\u3042\u308a\u307e\u305b\u3093\u3002ZIP\u306b\u306f\u30b7\u30b9\u30c6\u30e0\u306e\u8a73\u7d30\u304c\u542b\u307e\u308c\u307e\u3059\u3002"

    const-string v6, "\u041d\u0435\u0442 \u043f\u0440\u0438\u0433\u043e\u0434\u043d\u044b\u0445 \u0434\u0430\u043d\u043d\u044b\u0445 \u043e \u0441\u0442\u0440\u043e\u043a\u0435 \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u044f. ZIP-\u0430\u0440\u0445\u0438\u0432 \u0432\u0441\u0451 \u0440\u0430\u0432\u043d\u043e \u0441\u043e\u0434\u0435\u0440\u0436\u0438\u0442 \u0441\u0432\u0435\u0434\u0435\u043d\u0438\u044f \u043e \u0441\u0438\u0441\u0442\u0435\u043c\u0435."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private ownerText()Ljava/lang/String;
    .registers 10

    .line 372
    const-string v7, "Tan\u0131lama verilerini kaydetmek ve payla\u015fmak i\u00e7in cihaz sahibinin profilinde K4 ayarlar\u0131n\u0131 a\u00e7\u0131n."

    const-string v8, "Ouvrez les param\u00e8tres K4 dans le profil du propri\u00e9taire pour enregistrer et partager des donn\u00e9es de diagnostic."

    const-string v1, "Open K4 settings in the owner profile to record and share diagnostics."

    const-string v2, "\u0627\u0641\u062a\u062d \u0625\u0639\u062f\u0627\u062f\u0627\u062a K4 \u0641\u064a \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0634\u062e\u0635\u064a \u0644\u0644\u0645\u0627\u0644\u0643 \u0644\u062a\u0633\u062c\u064a\u0644 \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062a\u0634\u062e\u064a\u0635 \u0648\u0645\u0634\u0627\u0631\u0643\u062a\u0647\u0627."

    const-string v3, "\u00d6ffne die K4-Einstellungen im Eigent\u00fcmerprofil, um Diagnosedaten aufzuzeichnen und zu teilen."

    const-string v4, "Abre los ajustes de K4 en el perfil del propietario para registrar y compartir datos de diagn\u00f3stico."

    const-string v5, "\u8a3a\u65ad\u30c7\u30fc\u30bf\u3092\u8a18\u9332\u3001\u5171\u6709\u3059\u308b\u306b\u306f\u3001\u6240\u6709\u8005\u306e\u30d7\u30ed\u30d5\u30a1\u30a4\u30eb\u3067K4\u8a2d\u5b9a\u3092\u958b\u3044\u3066\u304f\u3060\u3055\u3044\u3002"

    const-string v6, "\u0427\u0442\u043e\u0431\u044b \u0437\u0430\u043f\u0438\u0441\u044b\u0432\u0430\u0442\u044c \u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u0447\u0435\u0441\u043a\u0438\u0435 \u0434\u0430\u043d\u043d\u044b\u0435 \u0438 \u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f \u0438\u043c\u0438, \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 K4 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435 \u0432\u043b\u0430\u0434\u0435\u043b\u044c\u0446\u0430."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private partialNotice(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 340
    nop

    .line 341
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->restartNoticeText()Ljava/lang/String;

    move-result-object v0

    const-string v1, "After an unexpected restart, please also save a full Android bug report. It may contain private information. Review it before sharing."

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 342
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->noSamplesText()Ljava/lang/String;

    move-result-object v0

    const-string v1, "No usable status bar samples. The ZIP still contains system details."

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 343
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->droppedText()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Some events were skipped or overwritten. The report is partial."

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 344
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->sectionsText()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Some diagnostic sections are incomplete. See summary.txt."

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 340
    return-object p1
.end method

.method private partialText()Ljava/lang/String;
    .registers 10

    .line 696
    const-string v7, "Eksik tan\u0131lama raporu"

    const-string v8, "Rapport de diagnostic incomplet"

    const-string v1, "Incomplete diagnostic report"

    const-string v2, "\u062a\u0642\u0631\u064a\u0631 \u0627\u0644\u062a\u0634\u062e\u064a\u0635 \u063a\u064a\u0631 \u0645\u0643\u062a\u0645\u0644"

    const-string v3, "Unvollst\u00e4ndiger Diagnosebericht"

    const-string v4, "Informe de diagn\u00f3stico incompleto"

    const-string v5, "\u4e0d\u5b8c\u5168\u306a\u8a3a\u65ad\u30ec\u30dd\u30fc\u30c8"

    const-string v6, "\u041d\u0435\u043f\u043e\u043b\u043d\u044b\u0439 \u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u0447\u0435\u0441\u043a\u0438\u0439 \u043e\u0442\u0447\u0451\u0442"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private persistenceText()Ljava/lang/String;
    .registers 10

    .line 420
    const-string v7, "Siz kapatana kadar yeniden ba\u015flatmalardan sonra da kay\u0131t devam eder. Animasyonlar\u0131n ak\u0131c\u0131l\u0131\u011f\u0131 etkilenebilir. Sorunu yeniden olu\u015fturduktan sonra kayd\u0131 kapat\u0131n. Beklenmedik bir yeniden ba\u015flatman\u0131n ard\u0131ndan rapor kaydetmeniz i\u00e7in sessiz bir hat\u0131rlatma alabilirsiniz."

    const-string v8, "L\u2019enregistrement reste actif apr\u00e8s un red\u00e9marrage, jusqu\u2019\u00e0 ce que vous le d\u00e9sactiviez. Il peut ralentir les animations. Reproduisez le probl\u00e8me, puis d\u00e9sactivez l\u2019enregistrement. Un red\u00e9marrage inattendu peut afficher un rappel discret pour enregistrer un rapport."

    const-string v1, "Recording stays on across restarts until you switch it off. It can affect animation performance. Reproduce the issue, then turn recording off. An unexpected restart may trigger a quiet reminder to save a report."

    const-string v2, "\u064a\u0638\u0644 \u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u0645\u0641\u0639\u0651\u0644\u064b\u0627 \u062d\u062a\u0649 \u0628\u0639\u062f \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u0634\u063a\u064a\u0644 \u0625\u0644\u0649 \u0623\u0646 \u062a\u0648\u0642\u0641\u0647. \u0642\u062f \u064a\u0624\u062b\u0631 \u0641\u064a \u0633\u0644\u0627\u0633\u0629 \u0627\u0644\u0631\u0633\u0648\u0645 \u0627\u0644\u0645\u062a\u062d\u0631\u0643\u0629. \u0643\u0631\u0651\u0631 \u0627\u0644\u062e\u0637\u0648\u0627\u062a \u0627\u0644\u062a\u064a \u062a\u0633\u0628\u0628\u062a \u0641\u064a \u0627\u0644\u0645\u0634\u0643\u0644\u0629 \u062b\u0645 \u0623\u0648\u0642\u0641 \u0627\u0644\u062a\u0633\u062c\u064a\u0644. \u0628\u0639\u062f \u0625\u0639\u0627\u062f\u0629 \u062a\u0634\u063a\u064a\u0644 \u063a\u064a\u0631 \u0645\u062a\u0648\u0642\u0639\u0629\u060c \u0642\u062f \u064a\u0635\u0644\u0643 \u062a\u0630\u0643\u064a\u0631 \u0635\u0627\u0645\u062a \u0628\u062d\u0641\u0638 \u062a\u0642\u0631\u064a\u0631."

    const-string v3, "Die Aufzeichnung bleibt auch nach Neustarts aktiv, bis du sie ausschaltest. Animationen k\u00f6nnen dadurch weniger fl\u00fcssig laufen. Stelle das Problem nach und schalte die Aufzeichnung dann aus. Nach einem unerwarteten Neustart kann eine lautlose Erinnerung zum Speichern eines Berichts erscheinen."

    const-string v4, "El registro sigue activo incluso despu\u00e9s de reiniciar hasta que lo desactives. Puede afectar a la fluidez de las animaciones. Reproduce el problema y desactiva el registro. Tras un reinicio inesperado, podr\u00edas recibir un recordatorio silencioso para guardar un informe."

    const-string v5, "\u8a18\u9332\u3092\u30aa\u30d5\u306b\u3059\u308b\u307e\u3067\u3001\u518d\u8d77\u52d5\u5f8c\u3082\u8a18\u9332\u304c\u7d9a\u304d\u307e\u3059\u3002\u30a2\u30cb\u30e1\u30fc\u30b7\u30e7\u30f3\u306e\u6ed1\u3089\u304b\u3055\u306b\u5f71\u97ff\u3059\u308b\u3053\u3068\u304c\u3042\u308a\u307e\u3059\u3002\u554f\u984c\u3092\u518d\u73fe\u3057\u305f\u3089\u3001\u8a18\u9332\u3092\u30aa\u30d5\u306b\u3057\u3066\u304f\u3060\u3055\u3044\u3002\u4e88\u671f\u3057\u306a\u3044\u518d\u8d77\u52d5\u5f8c\u306b\u3001\u30ec\u30dd\u30fc\u30c8\u306e\u4fdd\u5b58\u3092\u4fc3\u3059\u901a\u77e5\u304c\u7121\u97f3\u3067\u5c4a\u304f\u3053\u3068\u304c\u3042\u308a\u307e\u3059\u3002"

    const-string v6, "\u0417\u0430\u043f\u0438\u0441\u044c \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442\u0441\u044f \u0434\u0430\u0436\u0435 \u043f\u043e\u0441\u043b\u0435 \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438, \u043f\u043e\u043a\u0430 \u0432\u044b \u0435\u0451 \u043d\u0435 \u043e\u0442\u043a\u043b\u044e\u0447\u0438\u0442\u0435. \u041e\u043d\u0430 \u043c\u043e\u0436\u0435\u0442 \u0432\u043b\u0438\u044f\u0442\u044c \u043d\u0430 \u043f\u043b\u0430\u0432\u043d\u043e\u0441\u0442\u044c \u0430\u043d\u0438\u043c\u0430\u0446\u0438\u0438. \u0412\u043e\u0441\u043f\u0440\u043e\u0438\u0437\u0432\u0435\u0434\u0438\u0442\u0435 \u043f\u0440\u043e\u0431\u043b\u0435\u043c\u0443 \u0438 \u043e\u0442\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0437\u0430\u043f\u0438\u0441\u044c. \u041f\u043e\u0441\u043b\u0435 \u043d\u0435\u043e\u0436\u0438\u0434\u0430\u043d\u043d\u043e\u0439 \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u043c\u043e\u0436\u0435\u0442 \u043f\u043e\u044f\u0432\u0438\u0442\u044c\u0441\u044f \u0431\u0435\u0437\u0437\u0432\u0443\u0447\u043d\u043e\u0435 \u043d\u0430\u043f\u043e\u043c\u0438\u043d\u0430\u043d\u0438\u0435 \u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0438 \u043e\u0442\u0447\u0451\u0442\u0430."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private recipientText()Ljava/lang/String;
    .registers 10

    .line 648
    const-string v7, "G\u00f6ndermeden \u00f6nce al\u0131c\u0131y\u0131 kontrol edin. Hi\u00e7bir olay kaydedilmese bile ZIP dosyas\u0131nda sistem ayr\u0131nt\u0131lar\u0131 bulunur."

    const-string v8, "V\u00e9rifiez le destinataire avant l\u2019envoi. Le fichier ZIP contient les d\u00e9tails du syst\u00e8me m\u00eame si aucun \u00e9v\u00e9nement n\u2019a \u00e9t\u00e9 enregistr\u00e9."

    const-string v1, "Check the recipient before sending. The ZIP includes system details even if no events were recorded."

    const-string v2, "\u062a\u062d\u0642\u0651\u0642 \u0645\u0646 \u0627\u0644\u0645\u0633\u062a\u0644\u0645 \u0642\u0628\u0644 \u0627\u0644\u0625\u0631\u0633\u0627\u0644. \u064a\u062a\u0636\u0645\u0646 \u0645\u0644\u0641 ZIP \u062a\u0641\u0627\u0635\u064a\u0644 \u0627\u0644\u0646\u0638\u0627\u0645 \u062d\u062a\u0649 \u0625\u0646 \u0644\u0645 \u064a\u062a\u0645 \u062a\u0633\u062c\u064a\u0644 \u0623\u064a \u0623\u062d\u062f\u0627\u062b."

    const-string v3, "Pr\u00fcfe vor dem Senden den Empf\u00e4nger. Die ZIP-Datei enth\u00e4lt auch dann Systemdetails, wenn keine Ereignisse aufgezeichnet wurden."

    const-string v4, "Comprueba el destinatario antes de enviar. El ZIP incluye detalles del sistema aunque no se haya registrado ning\u00fan evento."

    const-string v5, "\u9001\u4fe1\u524d\u306b\u5b9b\u5148\u3092\u78ba\u8a8d\u3057\u3066\u304f\u3060\u3055\u3044\u3002\u30a4\u30d9\u30f3\u30c8\u304c\u8a18\u9332\u3055\u308c\u3066\u3044\u306a\u304f\u3066\u3082\u3001ZIP\u306b\u306f\u30b7\u30b9\u30c6\u30e0\u306e\u8a73\u7d30\u304c\u542b\u307e\u308c\u307e\u3059\u3002"

    const-string v6, "\u041f\u0435\u0440\u0435\u0434 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u043e\u0439 \u043f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u043f\u043e\u043b\u0443\u0447\u0430\u0442\u0435\u043b\u044f. ZIP-\u0430\u0440\u0445\u0438\u0432 \u0441\u043e\u0434\u0435\u0440\u0436\u0438\u0442 \u0441\u0432\u0435\u0434\u0435\u043d\u0438\u044f \u043e \u0441\u0438\u0441\u0442\u0435\u043c\u0435, \u0434\u0430\u0436\u0435 \u0435\u0441\u043b\u0438 \u0441\u043e\u0431\u044b\u0442\u0438\u044f \u043d\u0435 \u0431\u044b\u043b\u0438 \u0437\u0430\u043f\u0438\u0441\u0430\u043d\u044b."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private recordText()Ljava/lang/String;
    .registers 10

    .line 396
    const-string v7, "Tan\u0131lama verilerini kaydet"

    const-string v8, "Enregistrer les donn\u00e9es de diagnostic"

    const-string v1, "Record diagnostics"

    const-string v2, "\u062a\u0633\u062c\u064a\u0644 \u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062a\u0634\u062e\u064a\u0635"

    const-string v3, "Diagnosedaten aufzeichnen"

    const-string v4, "Registrar datos de diagn\u00f3stico"

    const-string v5, "\u8a3a\u65ad\u30c7\u30fc\u30bf\u3092\u8a18\u9332"

    const-string v6, "\u0417\u0430\u043f\u0438\u0441\u044b\u0432\u0430\u0442\u044c \u0434\u0430\u043d\u043d\u044b\u0435 \u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0438"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private renderExport()V
    .registers 3

    .line 131
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->working:Landroid/widget/ProgressBar;

    sget-boolean v1, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->exporting:Z

    if-eqz v1, :cond_8

    const/4 v1, 0x0

    goto :goto_a

    :cond_8
    const/16 v1, 0x8

    :goto_a
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 132
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->share:Landroid/widget/Button;

    sget-boolean v1, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->exporting:Z

    if-eqz v1, :cond_18

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->workingText()Ljava/lang/String;

    move-result-object v1

    goto :goto_1c

    :cond_18
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->shareText()Ljava/lang/String;

    move-result-object v1

    :goto_1c
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 133
    return-void
.end method

.method private renderSwitch(Z)V
    .registers 4

    .line 168
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->rendering:Z

    .line 169
    const/4 v0, 0x0

    :try_start_4
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->capture:Landroid/widget/Switch;

    invoke-virtual {v1, p1}, Landroid/widget/Switch;->setChecked(Z)V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_c

    .line 170
    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->rendering:Z

    .line 171
    return-void

    .line 170
    :catchall_c
    move-exception p1

    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->rendering:Z

    throw p1
.end method

.method private reportText()Ljava/lang/String;
    .registers 10

    .line 672
    const-string v7, "Tan\u0131lama raporu"

    const-string v8, "Rapport de diagnostic"

    const-string v1, "Diagnostic report"

    const-string v2, "\u062a\u0642\u0631\u064a\u0631 \u0627\u0644\u062a\u0634\u062e\u064a\u0635"

    const-string v3, "Diagnosebericht"

    const-string v4, "Informe de diagn\u00f3stico"

    const-string v5, "\u8a3a\u65ad\u30ec\u30dd\u30fc\u30c8"

    const-string v6, "\u0414\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u0447\u0435\u0441\u043a\u0438\u0439 \u043e\u0442\u0447\u0451\u0442"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private request(Ljava/lang/String;)V
    .registers 5

    .line 174
    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->busy:Z

    if-eqz v0, :cond_5

    return-void

    .line 175
    :cond_5
    const-string v0, "status"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 176
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->busy:Z

    .line 177
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->controls(Z)V

    .line 178
    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, v0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda1;-><init>(Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;Ljava/lang/String;Z)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 246
    return-void
.end method

.method private restartNoticeText()Ljava/lang/String;
    .registers 10

    .line 684
    const-string v7, "Beklenmedik bir yeniden ba\u015flatman\u0131n ard\u0131ndan tam bir Android hata raporu da kaydedin. Rapor ki\u015fisel bilgiler i\u00e7erebilir. Payla\u015fmadan \u00f6nce raporu inceleyin."

    const-string v8, "Apr\u00e8s un red\u00e9marrage inattendu, enregistrez aussi un rapport de bug Android complet. Il peut contenir des informations priv\u00e9es. V\u00e9rifiez-le avant de le partager."

    const-string v1, "After an unexpected restart, please also save a full Android bug report. It may contain private information. Review it before sharing."

    const-string v2, "\u0628\u0639\u062f \u0625\u0639\u0627\u062f\u0629 \u062a\u0634\u063a\u064a\u0644 \u063a\u064a\u0631 \u0645\u062a\u0648\u0642\u0639\u0629\u060c \u064a\u064f\u0631\u062c\u0649 \u0623\u064a\u0636\u064b\u0627 \u062d\u0641\u0638 \u062a\u0642\u0631\u064a\u0631 \u0623\u062e\u0637\u0627\u0621 \u0643\u0627\u0645\u0644 \u0644\u0646\u0638\u0627\u0645 Android. \u0642\u062f \u064a\u062d\u062a\u0648\u064a \u0627\u0644\u062a\u0642\u0631\u064a\u0631 \u0639\u0644\u0649 \u0645\u0639\u0644\u0648\u0645\u0627\u062a \u062e\u0627\u0635\u0629. \u0631\u0627\u062c\u0639\u0647 \u0642\u0628\u0644 \u0645\u0634\u0627\u0631\u0643\u062a\u0647."

    const-string v3, "Speichere nach einem unerwarteten Neustart auch einen vollst\u00e4ndigen Android-Fehlerbericht. Er kann private Informationen enthalten. Pr\u00fcfe ihn, bevor du ihn teilst."

    const-string v4, "Tras un reinicio inesperado, guarda tambi\u00e9n un informe de errores completo de Android. Puede contener informaci\u00f3n privada. Rev\u00edsalo antes de compartirlo."

    const-string v5, "\u4e88\u671f\u3057\u306a\u3044\u518d\u8d77\u52d5\u304c\u767a\u751f\u3057\u305f\u5834\u5408\u306f\u3001Android \u306e\u5b8c\u5168\u306a\u30d0\u30b0\u30ec\u30dd\u30fc\u30c8\u3082\u4fdd\u5b58\u3057\u3066\u304f\u3060\u3055\u3044\u3002\u500b\u4eba\u60c5\u5831\u304c\u542b\u307e\u308c\u308b\u5834\u5408\u304c\u3042\u308a\u307e\u3059\u3002\u5171\u6709\u3059\u308b\u524d\u306b\u5185\u5bb9\u3092\u78ba\u8a8d\u3057\u3066\u304f\u3060\u3055\u3044\u3002"

    const-string v6, "\u041f\u043e\u0441\u043b\u0435 \u043d\u0435\u043e\u0436\u0438\u0434\u0430\u043d\u043d\u043e\u0439 \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u0435 \u0442\u0430\u043a\u0436\u0435 \u043f\u043e\u043b\u043d\u044b\u0439 \u043e\u0442\u0447\u0451\u0442 \u043e\u0431 \u043e\u0448\u0438\u0431\u043a\u0430\u0445 Android. \u041e\u043d \u043c\u043e\u0436\u0435\u0442 \u0441\u043e\u0434\u0435\u0440\u0436\u0430\u0442\u044c \u043b\u0438\u0447\u043d\u044b\u0435 \u0434\u0430\u043d\u043d\u044b\u0435. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0435\u0433\u043e \u043f\u0435\u0440\u0435\u0434 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u043e\u0439."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private restartedText()Ljava/lang/String;
    .registers 10

    .line 612
    const-string v7, "SystemUI yeniden ba\u015flat\u0131ld\u0131. \u00d6nceki d\u00fczen \u00f6rnekleri kaybolmu\u015f olabilir."

    const-string v8, "SystemUI a red\u00e9marr\u00e9. D\u2019anciens relev\u00e9s de disposition peuvent \u00eatre perdus."

    const-string v1, "SystemUI restarted. Earlier layout samples may be lost."

    const-string v2, "\u062a\u0645\u062a \u0625\u0639\u0627\u062f\u0629 \u062a\u0634\u063a\u064a\u0644 SystemUI. \u0631\u0628\u0645\u0627 \u0641\u064f\u0642\u062f\u062a \u0639\u064a\u0646\u0627\u062a \u0627\u0644\u062a\u062e\u0637\u064a\u0637 \u0627\u0644\u0633\u0627\u0628\u0642\u0629."

    const-string v3, "SystemUI wurde neu gestartet. Fr\u00fchere Layoutdaten sind m\u00f6glicherweise verloren gegangen."

    const-string v4, "Se reinici\u00f3 SystemUI. Es posible que se hayan perdido muestras anteriores de la disposici\u00f3n."

    const-string v5, "SystemUI\u304c\u518d\u8d77\u52d5\u3057\u307e\u3057\u305f\u3002\u4ee5\u524d\u306e\u914d\u7f6e\u30b5\u30f3\u30d7\u30eb\u304c\u5931\u308f\u308c\u305f\u53ef\u80fd\u6027\u304c\u3042\u308a\u307e\u3059\u3002"

    const-string v6, "SystemUI \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0449\u0435\u043d. \u041f\u0440\u0435\u0434\u044b\u0434\u0443\u0449\u0438\u0435 \u0434\u0430\u043d\u043d\u044b\u0435 \u043e \u0440\u0430\u0441\u043f\u043e\u043b\u043e\u0436\u0435\u043d\u0438\u0438 \u044d\u043b\u0435\u043c\u0435\u043d\u0442\u043e\u0432 \u043c\u043e\u0433\u043b\u0438 \u0431\u044b\u0442\u044c \u0443\u0442\u0435\u0440\u044f\u043d\u044b."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private retainedText()Ljava/lang/String;
    .registers 10

    .line 780
    const-string v7, "Saklanan d\u00fczen \u00f6rne\u011fi say\u0131s\u0131: %1$d."

    const-string v8, "Relev\u00e9s de disposition conserv\u00e9s\u00a0: %1$d."

    const-string v1, "%1$d layout samples retained."

    const-string v2, "\u0639\u062f\u062f \u0639\u064a\u0646\u0627\u062a \u0627\u0644\u062a\u062e\u0637\u064a\u0637 \u0627\u0644\u0645\u062d\u0641\u0648\u0638\u0629: %1$d."

    const-string v3, "Gespeicherte Layoutproben: %1$d."

    const-string v4, "Muestras de disposici\u00f3n conservadas: %1$d."

    const-string v5, "\u4fdd\u5b58\u3055\u308c\u305f\u914d\u7f6e\u30b5\u30f3\u30d7\u30eb\u306f%1$d\u4ef6\u3067\u3059\u3002"

    const-string v6, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e \u043e\u0431\u0440\u0430\u0437\u0446\u043e\u0432 \u0440\u0430\u0441\u043f\u043e\u043b\u043e\u0436\u0435\u043d\u0438\u044f: %1$d."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private retentionText()Ljava/lang/String;
    .registers 10

    .line 468
    const-string v7, "Yaln\u0131zca son olaylar saklan\u0131r. Hi\u00e7bir \u015fey otomatik olarak g\u00f6nderilmez. 20 MB\u2019tan k\u00fc\u00e7\u00fck bir ZIP dosyas\u0131n\u0131 payla\u015fmak i\u00e7in uygulama se\u00e7in. Ayarlar uygulamas\u0131n\u0131n \u00f6zel \u00f6nbelle\u011finde en fazla d\u00f6rt rapor tutulur. Eski raporlar sonraki d\u0131\u015fa aktarmalarda silinir."

    const-string v8, "Seuls les \u00e9v\u00e9nements r\u00e9cents sont conserv\u00e9s. Rien n\u2019est envoy\u00e9 automatiquement. Choisissez une application pour partager un fichier ZIP de moins de 20 Mo. Jusqu\u2019\u00e0 quatre rapports restent dans le cache priv\u00e9 des Param\u00e8tres\u00a0; les plus anciens sont supprim\u00e9s lors des exportations suivantes."

    const-string v1, "Only recent events are kept. Nothing is sent automatically. Choose an app to share a ZIP under 20 MB. Up to four reports stay in the private Settings cache and are pruned on later exports."

    const-string v2, "\u064a\u062a\u0645 \u0627\u0644\u0627\u062d\u062a\u0641\u0627\u0638 \u0628\u0627\u0644\u0623\u062d\u062f\u0627\u062b \u0627\u0644\u0623\u062e\u064a\u0631\u0629 \u0641\u0642\u0637. \u0644\u0627 \u064a\u062a\u0645 \u0625\u0631\u0633\u0627\u0644 \u0623\u064a \u0634\u064a\u0621 \u062a\u0644\u0642\u0627\u0626\u064a\u064b\u0627. \u0627\u062e\u062a\u0631 \u062a\u0637\u0628\u064a\u0642\u064b\u0627 \u0644\u0645\u0634\u0627\u0631\u0643\u0629 \u0645\u0644\u0641 ZIP \u062d\u062c\u0645\u0647 \u0623\u0642\u0644 \u0645\u0646 20 \u0645\u064a\u063a\u0627\u0628\u0627\u064a\u062a. \u064a\u062a\u0645 \u0627\u0644\u0627\u062d\u062a\u0641\u0627\u0638 \u0628\u0645\u0627 \u064a\u0635\u0644 \u0625\u0644\u0649 \u0623\u0631\u0628\u0639\u0629 \u062a\u0642\u0627\u0631\u064a\u0631 \u0641\u064a \u0630\u0627\u0643\u0631\u0629 \u0627\u0644\u062a\u062e\u0632\u064a\u0646 \u0627\u0644\u0645\u0624\u0642\u062a \u0627\u0644\u062e\u0627\u0635\u0629 \u0628\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a\u060c \u0648\u062a\u064f\u062d\u0630\u0641 \u0627\u0644\u062a\u0642\u0627\u0631\u064a\u0631 \u0627\u0644\u0642\u062f\u064a\u0645\u0629 \u0639\u0646\u062f \u0627\u0644\u062a\u0635\u062f\u064a\u0631 \u0644\u0627\u062d\u0642\u064b\u0627."

    const-string v3, "Nur aktuelle Ereignisse werden aufbewahrt. Nichts wird automatisch gesendet. W\u00e4hle eine App zum Teilen einer ZIP-Datei unter 20 MB. Im privaten Cache der Einstellungen bleiben bis zu vier Berichte. Bei sp\u00e4teren Exporten werden \u00e4ltere Berichte entfernt."

    const-string v4, "Solo se conservan los eventos recientes. No se env\u00eda nada autom\u00e1ticamente. Elige una aplicaci\u00f3n para compartir un ZIP de menos de 20 MB. Se conservan hasta cuatro informes en la cach\u00e9 privada de Ajustes. Los antiguos se eliminan en exportaciones posteriores."

    const-string v5, "\u6700\u8fd1\u306e\u30a4\u30d9\u30f3\u30c8\u306e\u307f\u304c\u4fdd\u5b58\u3055\u308c\u307e\u3059\u3002\u81ea\u52d5\u9001\u4fe1\u306f\u3055\u308c\u307e\u305b\u3093\u300220 MB\u672a\u6e80\u306eZIP\u30d5\u30a1\u30a4\u30eb\u3092\u5171\u6709\u3059\u308b\u30a2\u30d7\u30ea\u3092\u9078\u629e\u3057\u3066\u304f\u3060\u3055\u3044\u3002\u8a2d\u5b9a\u30a2\u30d7\u30ea\u306e\u975e\u516c\u958b\u30ad\u30e3\u30c3\u30b7\u30e5\u306b\u6700\u59274\u4ef6\u306e\u30ec\u30dd\u30fc\u30c8\u304c\u4fdd\u5b58\u3055\u308c\u3001\u6b21\u56de\u4ee5\u964d\u306e\u30a8\u30af\u30b9\u30dd\u30fc\u30c8\u6642\u306b\u53e4\u3044\u3082\u306e\u304c\u524a\u9664\u3055\u308c\u307e\u3059\u3002"

    const-string v6, "\u0425\u0440\u0430\u043d\u044f\u0442\u0441\u044f \u0442\u043e\u043b\u044c\u043a\u043e \u043d\u0435\u0434\u0430\u0432\u043d\u0438\u0435 \u0441\u043e\u0431\u044b\u0442\u0438\u044f. \u041d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0435\u0442\u0441\u044f \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438. \u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0434\u043b\u044f \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0438 ZIP-\u0430\u0440\u0445\u0438\u0432\u0430 \u0440\u0430\u0437\u043c\u0435\u0440\u043e\u043c \u043c\u0435\u043d\u0435\u0435 20 \u041c\u0411. \u0412 \u0437\u0430\u043a\u0440\u044b\u0442\u043e\u043c \u043a\u0435\u0448\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u00ab\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438\u00bb \u0445\u0440\u0430\u043d\u0438\u0442\u0441\u044f \u0434\u043e \u0447\u0435\u0442\u044b\u0440\u0451\u0445 \u043e\u0442\u0447\u0451\u0442\u043e\u0432. \u0421\u0442\u0430\u0440\u044b\u0435 \u043e\u0442\u0447\u0451\u0442\u044b \u0443\u0434\u0430\u043b\u044f\u044e\u0442\u0441\u044f \u043f\u0440\u0438 \u043f\u043e\u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u043c \u044d\u043a\u0441\u043f\u043e\u0440\u0442\u0435."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private retryText()Ljava/lang/String;
    .registers 10

    .line 492
    const-string v7, "Durdurmay\u0131 ve silmeyi tekrar dene"

    const-string v8, "R\u00e9essayer d\u2019arr\u00eater et d\u2019effacer"

    const-string v1, "Retry stop and clear"

    const-string v2, "\u0625\u0639\u0627\u062f\u0629 \u0645\u062d\u0627\u0648\u0644\u0629 \u0627\u0644\u0625\u064a\u0642\u0627\u0641 \u0648\u0627\u0644\u0645\u0633\u062d"

    const-string v3, "Stoppen und L\u00f6schen erneut versuchen"

    const-string v4, "Reintentar detener y borrar"

    const-string v5, "\u505c\u6b62\u3068\u524a\u9664\u3092\u518d\u8a66\u884c"

    const-string v6, "\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443 \u0438 \u0443\u0434\u0430\u043b\u0435\u043d\u0438\u0435"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private sectionsText()Ljava/lang/String;
    .registers 10

    .line 744
    const-string v7, "Baz\u0131 tan\u0131lama b\u00f6l\u00fcmleri eksik. summary.txt dosyas\u0131na bak\u0131n."

    const-string v8, "Certaines sections du diagnostic sont incompl\u00e8tes. Consultez summary.txt."

    const-string v1, "Some diagnostic sections are incomplete. See summary.txt."

    const-string v2, "\u0628\u0639\u0636 \u0623\u0642\u0633\u0627\u0645 \u0627\u0644\u062a\u0634\u062e\u064a\u0635 \u063a\u064a\u0631 \u0645\u0643\u062a\u0645\u0644\u0629. \u0631\u0627\u062c\u0639 \u0645\u0644\u0641 summary.txt."

    const-string v3, "Einige Diagnoseabschnitte sind unvollst\u00e4ndig. Siehe summary.txt."

    const-string v4, "Algunas secciones de diagn\u00f3stico est\u00e1n incompletas. Consulta summary.txt."

    const-string v5, "\u4e00\u90e8\u306e\u8a3a\u65ad\u9805\u76ee\u304c\u4e0d\u5b8c\u5168\u3067\u3059\u3002summary.txt\u3092\u53c2\u7167\u3057\u3066\u304f\u3060\u3055\u3044\u3002"

    const-string v6, "\u041d\u0435\u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u0440\u0430\u0437\u0434\u0435\u043b\u044b \u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0438 \u043d\u0435\u043f\u043e\u043b\u043d\u044b. \u0421\u043c. summary.txt."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private sendFailedText()Ljava/lang/String;
    .registers 10

    .line 756
    const-string v7, "ZIP dosyas\u0131 olu\u015fturulamad\u0131 veya payla\u015f\u0131lamad\u0131."

    const-string v8, "Impossible de cr\u00e9er ou de partager le fichier ZIP."

    const-string v1, "Could not create or share the ZIP."

    const-string v2, "\u062a\u0639\u0630\u0651\u0631 \u0625\u0646\u0634\u0627\u0621 \u0645\u0644\u0641 ZIP \u0623\u0648 \u0645\u0634\u0627\u0631\u0643\u062a\u0647."

    const-string v3, "ZIP-Datei konnte nicht erstellt oder geteilt werden."

    const-string v4, "No se pudo crear o compartir el ZIP."

    const-string v5, "ZIP\u30d5\u30a1\u30a4\u30eb\u3092\u4f5c\u6210\u307e\u305f\u306f\u5171\u6709\u3067\u304d\u307e\u305b\u3093\u3067\u3057\u305f\u3002"

    const-string v6, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u0438\u043b\u0438 \u043e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c ZIP-\u0430\u0440\u0445\u0438\u0432."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private sendReport(Landroid/net/Uri;)V
    .registers 5

    .line 304
    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->foreground:Z

    if-eqz v0, :cond_54

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_54

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_54

    .line 306
    :cond_11
    const/4 v0, 0x1

    if-eqz p1, :cond_42

    .line 307
    :try_start_14
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "application/zip"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.intent.extra.STREAM"

    .line 308
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    .line 309
    const-string v2, "K4 diagnostics"

    invoke-static {v2, p1}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    .line 310
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->shareText()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->startActivity(Landroid/content/Intent;)V

    .line 313
    goto :goto_53

    .line 311
    :catch_40
    move-exception p1

    goto :goto_48

    .line 306
    :cond_42
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
    :try_end_48
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_48} :catch_40

    .line 312
    :goto_48
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->sendFailedText()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 314
    :goto_53
    return-void

    .line 304
    :cond_54
    :goto_54
    return-void
.end method

.method private shareText()Ljava/lang/String;
    .registers 10

    .line 444
    const-string v7, "Tan\u0131lama raporunu payla\u015f"

    const-string v8, "Partager le rapport de diagnostic"

    const-string v1, "Share diagnostic report"

    const-string v2, "\u0645\u0634\u0627\u0631\u0643\u0629 \u062a\u0642\u0631\u064a\u0631 \u0627\u0644\u062a\u0634\u062e\u064a\u0635"

    const-string v3, "Diagnosebericht teilen"

    const-string v4, "Compartir informe de diagn\u00f3stico"

    const-string v5, "\u8a3a\u65ad\u30ec\u30dd\u30fc\u30c8\u3092\u5171\u6709"

    const-string v6, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f \u043e\u0442\u0447\u0451\u0442\u043e\u043c"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private stopFailedText()Ljava/lang/String;
    .registers 10

    .line 540
    const-string v7, "Kay\u0131t h\u00e2l\u00e2 a\u00e7\u0131k olabilir. Durdurmay\u0131 tekrar denemek i\u00e7in anahtara dokunun."

    const-string v8, "L\u2019enregistrement est peut-\u00eatre encore actif. Appuyez sur l\u2019interrupteur pour r\u00e9essayer de l\u2019arr\u00eater."

    const-string v1, "Recording may still be on. Tap the switch to retry stopping."

    const-string v2, "\u0642\u062f \u064a\u0643\u0648\u0646 \u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u0645\u0633\u062a\u0645\u0631\u064b\u0627. \u0627\u0636\u063a\u0637 \u0639\u0644\u0649 \u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0644\u0645\u062d\u0627\u0648\u0644\u0629 \u0625\u064a\u0642\u0627\u0641\u0647 \u0645\u062c\u062f\u062f\u064b\u0627."

    const-string v3, "Die Aufzeichnung l\u00e4uft m\u00f6glicherweise noch. Tippe zum erneuten Stoppen auf den Schalter."

    const-string v4, "Es posible que el registro siga activo. Pulsa el interruptor para volver a detenerlo."

    const-string v5, "\u8a18\u9332\u304c\u7d9a\u3044\u3066\u3044\u308b\u53ef\u80fd\u6027\u304c\u3042\u308a\u307e\u3059\u3002\u30b9\u30a4\u30c3\u30c1\u3092\u30bf\u30c3\u30d7\u3057\u3066\u3082\u3046\u4e00\u5ea6\u505c\u6b62\u3057\u3066\u304f\u3060\u3055\u3044\u3002"

    const-string v6, "\u0412\u043e\u0437\u043c\u043e\u0436\u043d\u043e, \u0437\u0430\u043f\u0438\u0441\u044c \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442\u0441\u044f. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u043d\u0430 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0430\u0442\u0435\u043b\u044c, \u0447\u0442\u043e\u0431\u044b \u043f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c \u043f\u043e\u043f\u044b\u0442\u043a\u0443 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private sysOffText()Ljava/lang/String;
    .registers 10

    .line 600
    const-string v7, "SystemUI kayd\u0131 kapal\u0131"

    const-string v8, "Enregistrement SystemUI d\u00e9sactiv\u00e9"

    const-string v1, "SystemUI off"

    const-string v2, "\u062a\u0633\u062c\u064a\u0644 SystemUI \u0645\u062a\u0648\u0642\u0641"

    const-string v3, "SystemUI-Aufzeichnung aus"

    const-string v4, "Registro de SystemUI desactivado"

    const-string v5, "SystemUI\u306e\u8a18\u9332\u30aa\u30d5"

    const-string v6, "\u0417\u0430\u043f\u0438\u0441\u044c SystemUI \u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private sysOnText()Ljava/lang/String;
    .registers 10

    .line 588
    const-string v7, "SystemUI kayd\u0131 a\u00e7\u0131k"

    const-string v8, "Enregistrement SystemUI activ\u00e9"

    const-string v1, "SystemUI on"

    const-string v2, "\u062a\u0633\u062c\u064a\u0644 SystemUI \u0645\u0641\u0639\u0651\u0644"

    const-string v3, "SystemUI-Aufzeichnung an"

    const-string v4, "Registro de SystemUI activado"

    const-string v5, "SystemUI\u306e\u8a18\u9332\u30aa\u30f3"

    const-string v6, "\u0417\u0430\u043f\u0438\u0441\u044c SystemUI \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private titleText()Ljava/lang/String;
    .registers 10

    .line 348
    const-string v7, "Geli\u015fmi\u015f tan\u0131lama"

    const-string v8, "Diagnostic avanc\u00e9"

    const-string v1, "Advanced diagnostics"

    const-string v2, "\u0627\u0644\u062a\u0634\u062e\u064a\u0635 \u0627\u0644\u0645\u062a\u0642\u062f\u0645"

    const-string v3, "Erweiterte Diagnose"

    const-string v4, "Diagn\u00f3stico avanzado"

    const-string v5, "\u8a73\u7d30\u8a3a\u65ad"

    const-string v6, "\u0420\u0430\u0441\u0448\u0438\u0440\u0435\u043d\u043d\u0430\u044f \u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0430"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private unavailableText()Ljava/lang/String;
    .registers 10

    .line 576
    const-string v7, "SystemUI kullan\u0131lam\u0131yor. Kay\u0131t durumu bilinmiyor. ZIP yaln\u0131zca sistem ayr\u0131nt\u0131lar\u0131n\u0131 i\u00e7erebilir."

    const-string v8, "SystemUI indisponible. \u00c9tat de l\u2019enregistrement inconnu. Le fichier ZIP peut ne contenir que les d\u00e9tails du syst\u00e8me."

    const-string v1, "SystemUI unavailable. Recording state unknown. The ZIP may contain only system details."

    const-string v2, "\u062e\u062f\u0645\u0629 SystemUI \u063a\u064a\u0631 \u0645\u062a\u0627\u062d\u0629. \u062d\u0627\u0644\u0629 \u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641\u0629. \u0642\u062f \u064a\u062d\u062a\u0648\u064a \u0645\u0644\u0641 ZIP \u0639\u0644\u0649 \u062a\u0641\u0627\u0635\u064a\u0644 \u0627\u0644\u0646\u0638\u0627\u0645 \u0641\u0642\u0637."

    const-string v3, "SystemUI nicht verf\u00fcgbar. Aufzeichnungsstatus unbekannt. Die ZIP-Datei enth\u00e4lt m\u00f6glicherweise nur Systemdetails."

    const-string v4, "SystemUI no disponible. Se desconoce el estado del registro. Puede que el ZIP solo contenga detalles del sistema."

    const-string v5, "SystemUI\u3092\u5229\u7528\u3067\u304d\u307e\u305b\u3093\u3002\u8a18\u9332\u72b6\u614b\u304c\u4e0d\u660e\u3067\u3059\u3002ZIP\u306b\u30b7\u30b9\u30c6\u30e0\u306e\u8a73\u7d30\u306e\u307f\u304c\u542b\u307e\u308c\u308b\u5834\u5408\u304c\u3042\u308a\u307e\u3059\u3002"

    const-string v6, "SystemUI \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d. \u0421\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u0437\u0430\u043f\u0438\u0441\u0438 \u043d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u043e. \u0412 ZIP-\u0430\u0440\u0445\u0438\u0432\u0435 \u043c\u043e\u0433\u0443\u0442 \u0431\u044b\u0442\u044c \u0442\u043e\u043b\u044c\u043a\u043e \u0441\u0432\u0435\u0434\u0435\u043d\u0438\u044f \u043e \u0441\u0438\u0441\u0442\u0435\u043c\u0435."

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 319
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    .line 320
    if-nez v0, :cond_14

    return-object p1

    .line 321
    :cond_14
    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_72

    :cond_1f
    goto :goto_65

    :sswitch_20
    const-string v1, "tr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const/4 v1, 0x5

    goto :goto_66

    :sswitch_2a
    const-string v1, "ru"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const/4 v1, 0x4

    goto :goto_66

    :sswitch_34
    const-string v1, "ja"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const/4 v1, 0x3

    goto :goto_66

    :sswitch_3e
    const-string v1, "fr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const/4 v1, 0x6

    goto :goto_66

    :sswitch_48
    const-string v1, "es"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const/4 v1, 0x2

    goto :goto_66

    :sswitch_52
    const-string v1, "de"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const/4 v1, 0x1

    goto :goto_66

    :sswitch_5c
    const-string v2, "ar"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    goto :goto_66

    :goto_65
    const/4 v1, -0x1

    :goto_66
    packed-switch v1, :pswitch_data_90

    .line 329
    return-object p1

    .line 328
    :pswitch_6a
    return-object p8

    .line 327
    :pswitch_6b
    return-object p7

    .line 326
    :pswitch_6c
    return-object p6

    .line 325
    :pswitch_6d
    return-object p5

    .line 324
    :pswitch_6e
    return-object p4

    .line 323
    :pswitch_6f
    return-object p3

    .line 322
    :pswitch_70
    return-object p2

    nop

    :sswitch_data_72
    .sparse-switch
        0xc31 -> :sswitch_5c
        0xc81 -> :sswitch_52
        0xcae -> :sswitch_48
        0xccc -> :sswitch_3e
        0xd37 -> :sswitch_34
        0xe43 -> :sswitch_2a
        0xe7e -> :sswitch_20
    .end sparse-switch

    :pswitch_data_90
    .packed-switch 0x0
        :pswitch_70
        :pswitch_6f
        :pswitch_6e
        :pswitch_6d
        :pswitch_6c
        :pswitch_6b
        :pswitch_6a
    .end packed-switch
.end method

.method private workingText()Ljava/lang/String;
    .registers 10

    .line 384
    const-string v7, "Rapor olu\u015fturuluyor\u2026"

    const-string v8, "Cr\u00e9ation du rapport\u2026"

    const-string v1, "Creating report\u2026"

    const-string v2, "\u062c\u0627\u0631\u064d \u0625\u0646\u0634\u0627\u0621 \u0627\u0644\u062a\u0642\u0631\u064a\u0631\u2026"

    const-string v3, "Bericht wird erstellt\u2026"

    const-string v4, "Creando informe\u2026"

    const-string v5, "\u30ec\u30dd\u30fc\u30c8\u3092\u4f5c\u6210\u4e2d\u2026"

    const-string v6, "\u0421\u043e\u0437\u0434\u0430\u043d\u0438\u0435 \u043e\u0442\u0447\u0451\u0442\u0430\u2026"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method synthetic lambda$confirm$0$com-samsung-android-settings-extended-ui-K4DiagnosticsActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 252
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->export()V

    return-void
.end method

.method synthetic lambda$export$0$com-samsung-android-settings-extended-ui-K4DiagnosticsActivity(I)V
    .registers 10

    .line 263
    nop

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 266
    const/4 v1, 0x0

    :try_start_7
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->create(Landroid/content/Context;Ljava/lang/StringBuilder;)Ljava/io/File;

    move-result-object v2

    .line 267
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    .line 268
    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-lez v5, :cond_6c

    const-wide/32 v5, 0x1312d00

    cmp-long v5, v3, v5

    if-gez v5, :cond_6c

    .line 269
    new-instance v5, Landroid/net/Uri$Builder;

    invoke-direct {v5}, Landroid/net/Uri$Builder;-><init>()V

    const-string v6, "content"

    invoke-virtual {v5, v6}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    const-string v6, "com.android.settings.k4reports"

    invoke-virtual {v5, v6}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    const-string v6, "k4reports"

    .line 270
    invoke-virtual {v5, v6}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v2

    .line 272
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "r"

    invoke-virtual {v5, v2, v6}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v5
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_4d} :catch_6b
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_4d} :catch_6b

    .line 273
    if-eqz v5, :cond_65

    :try_start_4f
    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->getStatSize()J

    move-result-wide v6
    :try_end_53
    .catchall {:try_start_4f .. :try_end_53} :catchall_59

    cmp-long v3, v6, v3

    if-nez v3, :cond_65

    move-object v1, v2

    goto :goto_65

    .line 272
    :catchall_59
    move-exception v2

    if-eqz v5, :cond_64

    :try_start_5c
    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_60

    goto :goto_64

    :catchall_60
    move-exception v3

    :try_start_61
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_64
    :goto_64
    throw v2

    .line 274
    :cond_65
    :goto_65
    if-eqz v5, :cond_6c

    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_61 .. :try_end_6a} :catch_6b
    .catch Ljava/lang/LinkageError; {:try_start_61 .. :try_end_6a} :catch_6b

    goto :goto_6c

    .line 277
    :catch_6b
    move-exception v2

    :cond_6c
    :goto_6c
    nop

    .line 278
    nop

    .line 279
    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->main:Landroid/os/Handler;

    new-instance v3, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda9;

    invoke-direct {v3, p0, p1, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda9;-><init>(Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;ILandroid/net/Uri;Ljava/lang/StringBuilder;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 300
    return-void
.end method

.method synthetic lambda$export$1$com-samsung-android-settings-extended-ui-K4DiagnosticsActivity(ILandroid/net/Uri;Ljava/lang/StringBuilder;)V
    .registers 6

    .line 280
    const/4 v0, 0x0

    sput-boolean v0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->exporting:Z

    .line 281
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_7f

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_7f

    .line 285
    :cond_10
    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->busy:Z

    .line 286
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->renderExport()V

    .line 287
    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->controls(Z)V

    .line 288
    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->foreground:Z

    const/4 v1, 0x1

    if-nez v0, :cond_20

    iput-boolean v1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->interrupted:Z

    return-void

    .line 289
    :cond_20
    const-string v0, "status"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->request(Ljava/lang/String;)V

    .line 290
    iget v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->pauseCount:I

    if-eq p1, v0, :cond_35

    .line 291
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->interruptedText()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_7e

    .line 292
    :cond_35
    if-eqz p2, :cond_7b

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_7b

    .line 293
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 294
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "After an unexpected restart, please also save a full Android bug report. It may contain private information. Review it before sharing."

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->reportText()Ljava/lang/String;

    move-result-object v0

    goto :goto_57

    :cond_53
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->partialText()Ljava/lang/String;

    move-result-object v0

    :goto_57
    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    .line 295
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->partialNotice(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 296
    const/high16 p3, 0x1040000

    const/4 v0, 0x0

    invoke-virtual {p1, p3, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 297
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->anywayText()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda0;-><init>(Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;Landroid/net/Uri;)V

    invoke-virtual {p1, p3, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 298
    goto :goto_7e

    :cond_7b
    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->sendReport(Landroid/net/Uri;)V

    .line 299
    :goto_7e
    return-void

    .line 282
    :cond_7f
    :goto_7f
    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->current:Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;

    if-eqz p1, :cond_8c

    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->current:Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;

    if-eq p1, p0, :cond_8c

    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->current:Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;

    invoke-direct {p1}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->exportInterrupted()V

    .line 283
    :cond_8c
    return-void
.end method

.method synthetic lambda$export$2$com-samsung-android-settings-extended-ui-K4DiagnosticsActivity(Landroid/net/Uri;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 297
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->sendReport(Landroid/net/Uri;)V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-samsung-android-settings-extended-ui-K4DiagnosticsActivity(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 87
    iget-boolean p1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->rendering:Z

    if-eqz p1, :cond_5

    return-void

    .line 88
    :cond_5
    xor-int/lit8 p1, p2, 0x1

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->renderSwitch(Z)V

    .line 89
    if-eqz p2, :cond_f

    const-string p1, "start"

    goto :goto_11

    :cond_f
    const-string p1, "stop"

    :goto_11
    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->request(Ljava/lang/String;)V

    .line 90
    return-void
.end method

.method synthetic lambda$onCreate$2$com-samsung-android-settings-extended-ui-K4DiagnosticsActivity(Landroid/view/View;)V
    .registers 2

    .line 102
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->confirm()V

    return-void
.end method

.method synthetic lambda$onCreate$3$com-samsung-android-settings-extended-ui-K4DiagnosticsActivity(Landroid/view/View;)V
    .registers 2

    .line 111
    const-string p1, "clear"

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->request(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$request$0$com-samsung-android-settings-extended-ui-K4DiagnosticsActivity(Ljava/lang/String;Z)V
    .registers 19

    .line 179
    move-object/from16 v1, p0

    move-object/from16 v12, p1

    const-string v2, "stop"

    const-string v3, "clear"

    .line 180
    :try_start_8
    invoke-static/range {p0 .. p1}, Lcom/samsung/android/settings/extended/ui/K4Report;->request(Landroid/content/Context;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_c} :catch_f
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_c} :catch_f
    .catch Ljava/lang/LinkageError; {:try_start_8 .. :try_end_c} :catch_f

    .line 181
    nop

    :goto_d
    move-object v14, v0

    goto :goto_12

    :catch_f
    move-exception v0

    const/4 v0, 0x0

    goto :goto_d

    .line 182
    :goto_12
    const-wide/16 v4, -0x1

    if-nez v14, :cond_17

    goto :goto_1d

    :cond_17
    const-string v0, "remaining"

    invoke-virtual {v14, v0, v4, v5}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    :goto_1d
    move-wide v7, v4

    .line 183
    const/4 v4, 0x0

    if-nez v14, :cond_23

    move v11, v4

    goto :goto_2a

    :cond_23
    const-string v0, "pid"

    invoke-virtual {v14, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    move v11, v0

    .line 184
    :goto_2a
    const-wide/16 v5, 0x0

    cmp-long v5, v7, v5

    const/4 v6, 0x1

    if-ltz v5, :cond_35

    if-lez v11, :cond_35

    move v9, v6

    goto :goto_36

    :cond_35
    move v9, v4

    .line 185
    :goto_36
    nop

    .line 187
    :try_start_37
    const-string v0, "start"

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    if-eqz v9, :cond_46

    if-lez v5, :cond_46

    invoke-static {v1, v6}, Lcom/samsung/android/settings/extended/ui/K4Boot;->enable(Landroid/content/Context;Z)V

    .line 188
    :cond_46
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f

    invoke-static {v1, v4}, Lcom/samsung/android/settings/extended/ui/K4Boot;->enable(Landroid/content/Context;Z)V

    .line 189
    :cond_4f
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4Boot;->clear(Landroid/content/Context;)V

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4Wake;->clear(Landroid/content/Context;)V

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4Paths;->clear(Landroid/content/Context;)V

    .line 190
    :cond_5e
    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4Boot;->enabled(Landroid/content/Context;)Z

    move-result v0
    :try_end_62
    .catch Ljava/lang/RuntimeException; {:try_start_37 .. :try_end_62} :catch_68
    .catch Ljava/lang/LinkageError; {:try_start_37 .. :try_end_62} :catch_68

    .line 191
    nop

    .line 192
    move v13, v4

    move v10, v5

    move v5, v6

    move v4, v0

    goto :goto_6c

    :catch_68
    move-exception v0

    move v13, v4

    move v10, v5

    move v5, v13

    .line 193
    :goto_6c
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 194
    if-nez v0, :cond_78

    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_86

    .line 195
    :cond_78
    if-eqz v9, :cond_83

    if-nez v10, :cond_83

    if-eqz v5, :cond_83

    if-eqz v4, :cond_81

    goto :goto_83

    :cond_81
    move v2, v13

    goto :goto_84

    :cond_83
    :goto_83
    move v2, v6

    :goto_84
    sput-boolean v2, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->stopPending:Z

    .line 197
    :cond_86
    if-eqz v0, :cond_95

    .line 198
    sget-boolean v0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->stopPending:Z

    sput-boolean v0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->clearPending:Z

    .line 200
    :try_start_8c
    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4Report;->clearCache(Landroid/content/Context;)V

    .line 201
    sput-boolean v13, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->cachePending:Z
    :try_end_91
    .catch Ljava/io/IOException; {:try_start_8c .. :try_end_91} :catch_92
    .catch Ljava/lang/RuntimeException; {:try_start_8c .. :try_end_91} :catch_92
    .catch Ljava/lang/LinkageError; {:try_start_8c .. :try_end_91} :catch_92

    .line 204
    goto :goto_95

    .line 202
    :catch_92
    move-exception v0

    .line 203
    sput-boolean v6, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->cachePending:Z

    .line 206
    :cond_95
    :goto_95
    invoke-direct {v1}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->language()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Paths;->page(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 207
    sget-boolean v6, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->stopPending:Z

    move v3, v9

    sget-boolean v9, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->clearPending:Z

    sget-boolean v10, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->cachePending:Z

    .line 208
    nop

    .line 209
    nop

    .line 210
    iget-object v15, v1, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->main:Landroid/os/Handler;

    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda8;

    move/from16 v13, p2

    invoke-direct/range {v0 .. v14}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda8;-><init>(Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;Ljava/lang/String;ZZZZJZZILjava/lang/String;ZLandroid/os/Bundle;)V

    invoke-virtual {v15, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 245
    return-void
.end method

.method synthetic lambda$request$1$com-samsung-android-settings-extended-ui-K4DiagnosticsActivity(Ljava/lang/String;ZZZZJZZILjava/lang/String;ZLandroid/os/Bundle;)V
    .registers 28

    .line 211
    move/from16 v0, p3

    move/from16 v1, p10

    move-object/from16 v2, p11

    move-object/from16 v3, p13

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->isDestroyed()Z

    move-result v4

    if-nez v4, :cond_23a

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->isFinishing()Z

    move-result v4

    if-eqz v4, :cond_16

    goto/16 :goto_23a

    .line 212
    :cond_16
    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->busy:Z

    .line 213
    iget-object v5, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->happened:Landroid/widget/TextView;

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    const/4 v5, 0x1

    if-nez p2, :cond_2a

    if-nez v0, :cond_2a

    if-eqz p4, :cond_2a

    if-eqz p5, :cond_28

    goto :goto_2a

    :cond_28
    move v6, v4

    goto :goto_2b

    :cond_2a
    :goto_2a
    move v6, v5

    :goto_2b
    invoke-direct {p0, v6}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->controls(Z)V

    .line 215
    const-wide/16 v6, 0x0

    if-nez p5, :cond_3f

    if-nez v0, :cond_3f

    if-eqz p4, :cond_3f

    if-eqz p2, :cond_3d

    cmp-long v8, p6, v6

    if-lez v8, :cond_3d

    goto :goto_3f

    :cond_3d
    move v8, v4

    goto :goto_40

    :cond_3f
    :goto_3f
    move v8, v5

    :goto_40
    invoke-direct {p0, v8}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->renderSwitch(Z)V

    .line 216
    iget-object v8, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->clear:Landroid/widget/Button;

    if-nez p8, :cond_4f

    if-eqz p9, :cond_4a

    goto :goto_4f

    .line 217
    :cond_4a
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->clearText()Ljava/lang/String;

    move-result-object v9

    goto :goto_53

    .line 216
    :cond_4f
    :goto_4f
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->retryText()Ljava/lang/String;

    move-result-object v9

    :goto_53
    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 218
    if-eqz p4, :cond_64

    if-eqz v0, :cond_5f

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->historyOnText()Ljava/lang/String;

    move-result-object v8

    goto :goto_68

    :cond_5f
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->historyOffText()Ljava/lang/String;

    move-result-object v8

    goto :goto_68

    .line 219
    :cond_64
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->historyUnknownText()Ljava/lang/String;

    move-result-object v8

    .line 220
    :goto_68
    const-string v9, "\n"

    if-eqz p5, :cond_85

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->stopFailedText()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 221
    :cond_85
    if-eqz p8, :cond_a0

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->clearFailedText()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 222
    :cond_a0
    if-eqz p9, :cond_bb

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->cacheFailedText()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 223
    :cond_bb
    if-nez p2, :cond_dc

    .line 224
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->status:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->unavailableText()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 225
    return-void

    .line 227
    :cond_dc
    iget v10, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->pid:I

    if-eqz v10, :cond_e6

    iget v10, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->pid:I

    if-eq v1, v10, :cond_e6

    iput-boolean v5, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->restarted:Z

    .line 228
    :cond_e6
    const-string v10, "start"

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_f6

    const-string v11, "clear"

    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_f8

    :cond_f6
    iput-boolean v4, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->restarted:Z

    .line 229
    :cond_f8
    iput v1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->pid:I

    .line 230
    cmp-long v1, p6, v6

    if-lez v1, :cond_103

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->sysOnText()Ljava/lang/String;

    move-result-object v11

    goto :goto_107

    :cond_103
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->sysOffText()Ljava/lang/String;

    move-result-object v11

    :goto_107
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v12, " \u00b7 "

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 231
    iget-boolean v11, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->restarted:Z

    if-eqz v11, :cond_13b

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->restartedText()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 232
    :cond_13b
    if-nez p12, :cond_166

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-lez v1, :cond_145

    move v10, v5

    goto :goto_146

    :cond_145
    move v10, v4

    :goto_146
    if-ne v2, v10, :cond_14d

    if-lez v1, :cond_14b

    move v4, v5

    :cond_14b
    if-eq v0, v4, :cond_166

    .line 233
    :cond_14d
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->incompleteText()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 234
    :cond_166
    const-string v0, "rows"

    invoke-virtual {v3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 235
    const-string v1, "lost"

    invoke-virtual {v3, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    const-string v4, "gaps"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    const-string v10, "sampled"

    invoke-virtual {v3, v10}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v10

    .line 236
    if-nez v0, :cond_185

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->emptyText()Ljava/lang/String;

    move-result-object v0

    goto :goto_197

    .line 237
    :cond_185
    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->retainedText()Ljava/lang/String;

    move-result-object v13

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v12, v13, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_197
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 238
    const-string v8, "flagged"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 239
    if-lez v8, :cond_1db

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->flaggedText()Ljava/lang/String;

    move-result-object v13

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v12, v13, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 240
    :cond_1db
    const-string v8, "incidentSaved"

    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1fe

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->anomalyText()Ljava/lang/String;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 241
    :cond_1fe
    add-long v12, v1, v4

    add-long/2addr v12, v10

    cmp-long v3, v12, v6

    if-lez v3, :cond_234

    .line 242
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->lostText()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v1, v2, v4}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3, v6, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 243
    :cond_234
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    return-void

    .line 211
    :cond_23a
    :goto_23a
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 10

    .line 50
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 51
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->titleText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 52
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 53
    :cond_18
    if-eqz p1, :cond_2a

    .line 54
    const-string v0, "pid"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->pid:I

    .line 55
    const-string v0, "restarted"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->restarted:Z

    .line 57
    :cond_2a
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 58
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 59
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 60
    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->dp(I)I

    move-result v2

    const/16 v5, 0x20

    invoke-direct {p0, v5}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 61
    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 62
    new-instance v2, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 67
    new-instance v2, Lcom/samsung/android/settings/extended/ui/K4Page;

    invoke-direct {v2, p0}, Lcom/samsung/android/settings/extended/ui/K4Page;-><init>(Landroid/app/Activity;)V

    .line 68
    invoke-virtual {v2, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->window(Landroid/widget/LinearLayout;)V

    .line 69
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->titleText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lcom/samsung/android/settings/extended/ui/K4Page;->title(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 70
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v3

    const/16 v4, 0x3e8

    const/4 v5, 0x0

    if-eq v3, v4, :cond_8b

    .line 71
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->headingText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Page;->category(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 72
    invoke-virtual {v2, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->ownerText()Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x10

    invoke-virtual {v2, v0, v1, v3, v5}, Lcom/samsung/android/settings/extended/ui/K4Page;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 73
    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->setContentView(Landroid/view/View;)V

    .line 74
    return-void

    .line 76
    :cond_8b
    const-string v3, "s_title"

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->language()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/samsung/android/settings/extended/ui/K4PathText;->word(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lcom/samsung/android/settings/extended/ui/K4Page;->category(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 77
    invoke-virtual {v2, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->checkingText()Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0xf

    invoke-virtual {v2, v3, v4, v6, v5}, Lcom/samsung/android/settings/extended/ui/K4Page;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->happened:Landroid/widget/TextView;

    .line 78
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->headingText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lcom/samsung/android/settings/extended/ui/K4Page;->category(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 79
    invoke-virtual {v2, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 80
    new-instance v4, Landroid/widget/Switch;

    invoke-direct {v4, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->capture:Landroid/widget/Switch;

    .line 81
    iget-object v4, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->capture:Landroid/widget/Switch;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->recordText()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 82
    iget-object v4, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->capture:Landroid/widget/Switch;

    const/high16 v7, 0x41900000    # 18.0f

    invoke-virtual {v4, v7}, Landroid/widget/Switch;->setTextSize(F)V

    .line 83
    iget-object v4, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->capture:Landroid/widget/Switch;

    const/16 v7, 0x38

    invoke-direct {p0, v7}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->dp(I)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/Switch;->setMinHeight(I)V

    .line 84
    iget-object v4, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->capture:Landroid/widget/Switch;

    invoke-virtual {v2, v4}, Lcom/samsung/android/settings/extended/ui/K4Page;->row(Landroid/widget/TextView;)V

    .line 85
    iget-object v4, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->capture:Landroid/widget/Switch;

    invoke-virtual {v4, v5}, Landroid/widget/Switch;->setEnabled(Z)V

    .line 86
    iget-object v4, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->capture:Landroid/widget/Switch;

    new-instance v7, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda3;

    invoke-direct {v7, p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda3;-><init>(Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;)V

    invoke-virtual {v4, v7}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 91
    iget-object v4, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->capture:Landroid/widget/Switch;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    invoke-virtual {v2, v3}, Lcom/samsung/android/settings/extended/ui/K4Page;->divider(Landroid/widget/LinearLayout;)V

    .line 93
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->checkingText()Ljava/lang/String;

    move-result-object v4

    const/16 v7, 0xe

    invoke-virtual {v2, v3, v4, v7, v1}, Lcom/samsung/android/settings/extended/ui/K4Page;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->status:Landroid/widget/TextView;

    .line 94
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setAccessibilityLiveRegion(I)V

    .line 95
    invoke-virtual {v2, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 96
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->persistenceText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v6, v5}, Lcom/samsung/android/settings/extended/ui/K4Page;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 97
    invoke-virtual {v2, v3}, Lcom/samsung/android/settings/extended/ui/K4Page;->divider(Landroid/widget/LinearLayout;)V

    .line 98
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->contentsText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v7, v1}, Lcom/samsung/android/settings/extended/ui/K4Page;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    .line 99
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->share:Landroid/widget/Button;

    .line 100
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->share:Landroid/widget/Button;

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setEnabled(Z)V

    .line 101
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->share:Landroid/widget/Button;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->shareText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 102
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->share:Landroid/widget/Button;

    new-instance v4, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda4;-><init>(Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->share:Landroid/widget/Button;

    invoke-virtual {v2, v0, v3, v1}, Lcom/samsung/android/settings/extended/ui/K4Page;->button(Landroid/widget/LinearLayout;Landroid/widget/Button;Z)V

    .line 104
    new-instance v3, Landroid/widget/ProgressBar;

    const/4 v4, 0x0

    const v6, 0x1010078

    invoke-direct {v3, p0, v4, v6}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->working:Landroid/widget/ProgressBar;

    .line 105
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->working:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 106
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->working:Landroid/widget/ProgressBar;

    invoke-virtual {v2}, Lcom/samsung/android/settings/extended/ui/K4Page;->accent()I

    move-result v4

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    .line 107
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->working:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v0, v3}, Lcom/samsung/android/settings/extended/ui/K4Page;->progress(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 108
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->clear:Landroid/widget/Button;

    .line 109
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->clear:Landroid/widget/Button;

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->clearText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 110
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->clear:Landroid/widget/Button;

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setEnabled(Z)V

    .line 111
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->clear:Landroid/widget/Button;

    new-instance v4, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda5;

    invoke-direct {v4, p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity$$ExternalSyntheticLambda5;-><init>(Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->clear:Landroid/widget/Button;

    invoke-virtual {v2, v0, v3, v5}, Lcom/samsung/android/settings/extended/ui/K4Page;->button(Landroid/widget/LinearLayout;Landroid/widget/Button;Z)V

    .line 113
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->retentionText()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xd

    invoke-virtual {v2, v0, v3, v4, v1}, Lcom/samsung/android/settings/extended/ui/K4Page;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v0

    .line 114
    const/16 v1, 0x18

    invoke-direct {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v1, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 115
    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->setContentView(Landroid/view/View;)V

    .line 116
    sput-object p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->current:Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;

    .line 117
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->renderExport()V

    .line 118
    return-void
.end method

.method public onDestroy()V
    .registers 2

    .line 121
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->current:Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;

    if-ne v0, p0, :cond_7

    const/4 v0, 0x0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->current:Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;

    .line 122
    :cond_7
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 123
    return-void
.end method

.method public onNavigateUp()Z
    .registers 2

    .line 126
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->finish()V

    .line 127
    const/4 v0, 0x1

    return v0
.end method

.method public onPause()V
    .registers 2

    .line 157
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->foreground:Z

    .line 158
    iget v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->pauseCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->pauseCount:I

    .line 159
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 160
    return-void
.end method

.method public onResume()V
    .registers 3

    .line 148
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 149
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->foreground:Z

    .line 150
    iget-boolean v1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->interrupted:Z

    if-eqz v1, :cond_18

    .line 151
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->interrupted:Z

    .line 152
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->interruptedText()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 154
    :cond_18
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->capture:Landroid/widget/Switch;

    if-eqz v0, :cond_21

    const-string v0, "status"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->request(Ljava/lang/String;)V

    .line 155
    :cond_21
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    .line 143
    const-string v0, "pid"

    iget v1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->pid:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 144
    const-string v0, "restarted"

    iget-boolean v1, p0, Lcom/samsung/android/settings/extended/ui/K4DiagnosticsActivity;->restarted:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 145
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 146
    return-void
.end method
