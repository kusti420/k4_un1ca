package com.android.systemui.samsung.quicksetting.shoal;

import java.util.Locale;

final class ShoalPanelLabels {
    private ShoalPanelLabels() {}

    static String format(String english, Object... args) {
        return String.format(Locale.getDefault(), text(english), args);
    }

    static String text(String english) {
        switch (english) {
            case "Notes":
                return choose(english, "Notlar", "メモ", "الملاحظات", "Notizen", "Notas", "Заметки", "Notes");
            case "Notes you pin here stay one swipe away, on every screen.":
                return choose(english, "Buraya sabitlediğiniz notlara her ekrandan tek kaydırmayla ulaşın.", "ここに固定したメモは、どの画面からでもスワイプして確認できます。", "يمكنك الوصول إلى الملاحظات المثبتة هنا بتمريرة واحدة من أي شاشة.", "Hier angeheftete Notizen erreichst du von jedem Bildschirm aus mit einer Wischgeste.", "Desliza el dedo desde cualquier pantalla para ver las notas que fijes aquí.", "Закреплённые здесь заметки доступны одним смахиванием с любого экрана.", "Les notes épinglées ici restent accessibles d’un balayage, sur tous les écrans.");
            case "Older notes stay separate if we can’t verify who owns them.":
                return choose(english, "Kime ait olduğu doğrulanamayan eski notlar ayrı tutulur.",
                        "所有者を確認できない以前のメモは、別に保管されます。",
                        "تُحفظ الملاحظات القديمة بشكل منفصل إذا تعذّر التحقق من مالكها.",
                        "Ältere Notizen bleiben getrennt, wenn ihre Zuordnung unklar ist.",
                        "Las notas antiguas se guardan aparte si no podemos verificar a quién pertenecen.",
                        "Старые заметки хранятся отдельно, если не удалось подтвердить, кому они принадлежат.", "Les anciennes notes restent à part si leur propriétaire ne peut pas être vérifié.");
            case "Pinned · unlock to read":
                return choose(english, "Sabitlendi · okumak için kilidi açın", "固定済み · ロックを解除して表示", "مثبتة · افتح القفل للقراءة", "Angeheftet · Zum Lesen entsperren", "Fijada · Desbloquea para leer", "Закреплено · Разблокируйте для чтения", "Épinglée · déverrouillez pour lire");
            case "Readable on the lock screen":
                return choose(english, "Kilit ekranında okunabilir", "ロック画面で表示", "يمكن قراءتها على شاشة القفل", "Auf Sperrbildschirm lesbar", "Visible en la pantalla de bloqueo", "Видно на экране блокировки", "Lisible sur l’écran verrouillé");
            case "Pinned":
                return choose(english, "Sabitlendi", "固定済み", "مثبتة", "Angeheftet", "Fijada", "Закреплено", "Épinglée");
            case "Copied":
                return choose(english, "Kopyalandı", "コピーしました", "تم النسخ", "Kopiert", "Copiado", "Скопировано", "Copié");
            case "Tick":
                return choose(english, "İşaretle", "チェック", "تحديد", "Abhaken", "Marcar", "Отметить", "Cocher");
            case "Unpin":
                return choose(english, "Kaldır", "固定解除", "إلغاء التثبيت", "Lösen", "Desfijar", "Открепить", "Désépingler");
            case "Pin":
                return choose(english, "Sabitle", "固定", "تثبيت", "Anheften", "Fijar", "Закрепить", "Épingler");
            case "Copy":
                return choose(english, "Kopyala", "コピー", "نسخ", "Kopieren", "Copiar", "Копировать", "Copier");
            case "Share":
                return choose(english, "Paylaş", "共有", "مشاركة", "Teilen", "Compartir", "Поделиться", "Partager");
            case "Hide locked":
                return choose(english, "Kilitliyken gizle", "ロック時に隠す", "إخفاء عند القفل", "Gesperrt ausblenden", "Ocultar al bloquear", "Скрыть при блокировке", "Masquer si verrouillé");
            case "On lock":
                return choose(english, "Kilitliyken göster", "ロック時に表示", "عرض عند القفل", "Gesperrt anzeigen", "Mostrar al bloquear", "Показать при блокировке", "Afficher si verrouillé");
            case "Delete":
                return choose(english, "Sil", "削除", "حذف", "Löschen", "Eliminar", "Удалить", "Supprimer");
            case "Note, unlock to read":
                return choose(english, "Not, okumak için kilidi açın", "メモ、ロックを解除して表示", "ملاحظة، افتح القفل للقراءة", "Notiz, zum Lesen entsperren", "Nota, desbloquea para leer", "Заметка, разблокируйте для чтения", "Note, déverrouillez pour lire");
            case "Clipboard":
                return choose(english, "Pano", "クリップボード", "الحافظة", "Zwischenablage", "Portapapeles", "Буфер обмена", "Presse-papiers");
            case "Dismiss":
                return choose(english, "Kapat", "閉じる", "إغلاق", "Schließen", "Cerrar", "Закрыть", "Fermer");
            case "Undo":
                return choose(english, "Geri al", "元に戻す", "تراجع", "Rückgängig", "Deshacer", "Отменить", "Annuler");
            case "Unlock to read":
                return choose(english, "Okumak için kilidi açın", "ロックを解除して表示", "افتح القفل للقراءة", "Zum Lesen entsperren", "Desbloquea para leer", "Разблокируйте для чтения", "Déverrouillez pour lire");
            case "Pin something…":
                return choose(english, "Bir şey sabitleyin…", "メモを固定…", "ثبّت ملاحظة…", "Etwas anheften…", "Fija una nota…", "Закрепите заметку…", "Épinglez une note…");
            case "Checklist item":
                return choose(english, "Liste öğesi", "チェック項目", "عنصر قائمة التحقق", "Listeneintrag", "Elemento de la lista", "Пункт списка", "Élément de la liste");
            case "Stop editing":
                return choose(english, "Düzenlemeyi durdur", "編集を終了", "إنهاء التعديل", "Bearbeitung beenden", "Dejar de editar", "Завершить редактирование", "Arrêter la modification");
            case "Color":
                return choose(english, "Renk", "色", "اللون", "Farbe", "Color", "Цвет", "Couleur");
            case "Keep at the top":
                return choose(english, "En üstte tut", "上部に固定", "إبقاء في الأعلى", "Oben anheften", "Mantener arriba", "Закрепить вверху", "Garder en haut");
            case "✓  Done":
                return choose(english, "✓  Bitti", "✓  完了", "✓  تم", "✓  Fertig", "✓  Hecho", "✓  Готово", "✓  Terminé");
            case "Could not save. Try again.":
                return choose(english, "Kaydedilemedi. Tekrar deneyin.", "保存できませんでした。もう一度お試しください。", "تعذر الحفظ. حاول مجددًا.", "Speichern fehlgeschlagen. Erneut versuchen.", "No se pudo guardar. Inténtalo otra vez.", "Не удалось сохранить. Повторите попытку.", "Échec de l’enregistrement. Réessayez.");
            case "Finish this note first":
                return choose(english, "Önce bu notu bitirin", "先にこのメモを完了してください", "أكمل هذه الملاحظة أولًا", "Zuerst diese Notiz abschließen", "Primero termina esta nota", "Сначала завершите эту заметку", "Terminez d’abord cette note");
            case "No color":
                return choose(english, "Renksiz", "色なし", "بدون لون", "Keine Farbe", "Sin color", "Без цвета", "Sans couleur");
            case "Removed “%1$s”":
                return choose(english, "“%1$s” kaldırıldı", "「%1$s」を削除しました", "تم حذف «%1$s»", "„%1$s“ entfernt", "Se eliminó «%1$s»", "Удалено «%1$s»", "« %1$s » supprimé");
            case "Limit of %1$s notes reached.":
                return choose(english, "%1$s not sınırına ulaşıldı.", "メモの上限（%1$s件）に達しました。", "بلغت الحد الأقصى للملاحظات (%1$s).", "Höchstzahl von %1$s Notizen erreicht.", "Has alcanzado el límite de %1$s notas.", "Достигнут предел заметок (%1$s).", "Limite de %1$s notes atteinte.");
            case "Color %1$s":
                return choose(english, "Renk %1$s", "色 %1$s", "اللون %1$s", "Farbe %1$s", "Color %1$s", "Цвет %1$s", "Couleur %1$s");
            case "Notes page":
                return choose(english, "Notlar sayfası", "メモページ", "صفحة الملاحظات", "Notizseite", "Página de notas", "Страница заметок", "Page des notes");
            case "Quick settings tiles, page %1$s of %2$s":
                return choose(english, "Hızlı ayar kutucukları, %2$s sayfadan %1$s. sayfa", "クイック設定タイル、全%2$sページ中%1$sページ目", "مربعات الإعدادات السريعة، الصفحة %1$s من %2$s", "Schnelleinstellungen, Seite %1$s von %2$s", "Ajustes rápidos, página %1$s de %2$s", "Плитки быстрых настроек, страница %1$s из %2$s", "Raccourcis, page %1$s sur %2$s");
            case "Page %1$s of %2$s":
                return choose(english, "%2$s sayfadan %1$s. sayfa", "全%2$sページ中%1$sページ目", "الصفحة %1$s من %2$s", "Seite %1$s von %2$s", "Página %1$s de %2$s", "Страница %1$s из %2$s", "Page %1$s sur %2$s");
            case "Page left":
                return choose(english, "Soldaki sayfa", "左のページ", "الصفحة اليسرى", "Seite links", "Página izquierda", "Страница слева", "Page de gauche");
            case "Page right":
                return choose(english, "Sağdaki sayfa", "右のページ", "الصفحة اليمنى", "Seite rechts", "Página derecha", "Страница справа", "Page de droite");
            case "Tab":
                return choose(english, "Sekme", "タブ", "علامة تبويب", "Tab", "Pestaña", "Вкладка", "Onglet");
            case "%1$s, junction %2$s":
                return choose(english, "%1$s, bağlantı %2$s", "%1$s、接続位置%2$s", "%1$s، نقطة الربط %2$s", "%1$s, Verbindung %2$s", "%1$s, unión %2$s", "%1$s, соединение %2$s", "%1$s, jonction %2$s");
            case "Junction %1$s, empty":
                return choose(english, "Bağlantı %1$s, boş", "接続位置%1$s、空き", "نقطة الربط %1$s، فارغة", "Verbindung %1$s, leer", "Unión %1$s, vacía", "Соединение %1$s, пусто", "Jonction %1$s, vide");
            case "Tap to edit tiles":
                return choose(english, "Kutucukları düzenlemek için dokunun", "タップしてタイルを編集", "انقر لتعديل المربعات", "Zum Bearbeiten der Kacheln tippen", "Toca para editar los botones", "Нажмите для изменения плиток", "Appuyez pour modifier les boutons");
            case "Done":
                return choose(english, "Bitti", "完了", "تم", "Fertig", "Hecho", "Готово", "Terminé");
            case "Expanded":
                return choose(english, "Geniş", "展開時", "موسّع", "Erweitert", "Ampliado", "Полная", "Développé");
            case "Collapsed":
                return choose(english, "Dar", "折りたたみ時", "مصغّر", "Kompakt", "Compacto", "Краткая", "Réduit");
            case "Tiles":
                return choose(english, "Kutucuklar", "タイル", "المربعات", "Kacheln", "Botones", "Плитки", "Boutons");
            case "Follow expanded panel":
                return choose(english, "Geniş paneli izle", "展開時と連動", "اتباع اللوحة الموسّعة", "Wie erweitert", "Igual que ampliado", "Как в полной", "Suivre le panneau développé");
            case "These are the first tiles of the expanded panel. Add, move or remove one to give this panel tiles of its own.":
                return choose(english, "Bunlar geniş panelin ilk kutucuklarıdır. Bu paneli özelleştirmek için bir kutucuk ekleyin, taşıyın veya kaldırın.", "展開時の先頭のタイルです。追加、移動、削除すると、このパネル専用の配置になります。", "هذه أول مربعات اللوحة الموسّعة. أضف مربعًا أو انقله أو أزله لتخصيص هذه اللوحة.", "Dies sind die ersten Kacheln der erweiterten Ansicht. Füge eine Kachel hinzu, verschiebe oder entferne sie für eine eigene Belegung.", "Son los primeros botones del panel ampliado. Añade, mueve o quita uno para personalizar este panel.", "Это первые плитки полной панели. Добавьте, переместите или удалите плитку, чтобы настроить эту панель отдельно.", "Voici les premiers boutons du panneau développé. Ajoutez, déplacez ou retirez-en un pour que ce panneau ait ses propres boutons.");
            case "no free place in the panel":
                return choose(english, "panelde yer yok", "空きがありません", "لا توجد مساحة في اللوحة", "kein Platz im Panel", "panel lleno", "нет места на панели", "aucune place libre dans le panneau");
            case "Per row":
                return choose(english, "Sırada", "各行", "لكل صف", "Pro Zeile", "Por fila", "В ряду", "Par ligne");
            case "Rows":
                return choose(english, "Satır", "行数", "الصفوف", "Zeilen", "Filas", "Ряды", "Lignes");
            case "Fewer tiles per row":
                return choose(english, "Satırda daha az kutucuk", "各行のタイルを減らす", "تقليل مربعات الصف", "Weniger Kacheln pro Zeile", "Menos botones por fila", "Меньше плиток в ряду", "Moins de boutons par ligne");
            case "More tiles per row":
                return choose(english, "Satırda daha çok kutucuk", "各行のタイルを増やす", "زيادة مربعات الصف", "Mehr Kacheln pro Zeile", "Más botones por fila", "Больше плиток в ряду", "Plus de boutons par ligne");
            case "Fewer rows":
                return choose(english, "Daha az satır", "行を減らす", "تقليل الصفوف", "Weniger Zeilen", "Menos filas", "Меньше рядов", "Moins de lignes");
            case "More rows":
                return choose(english, "Daha çok satır", "行を増やす", "زيادة الصفوف", "Mehr Zeilen", "Más filas", "Больше рядов", "Plus de lignes");
            case "%1$s, collapsed panel, place %2$d":
                return choose(english, "%1$s, dar panel, %2$d. konum", "%1$s、折りたたみ時、%2$d番目", "%1$s، اللوحة المصغّرة، الموضع %2$d", "%1$s, kompakte Ansicht, Platz %2$d", "%1$s, panel compacto, posición %2$d", "%1$s, краткая панель, место %2$d", "%1$s, panneau réduit, position %2$d");
            case "Collapsed panel, free place":
                return choose(english, "Dar panel, boş konum", "折りたたみ時、空き", "اللوحة المصغّرة، موضع فارغ", "Kompakte Ansicht, freier Platz", "Panel compacto, posición libre", "Краткая панель, свободное место", "Panneau réduit, place libre");
            case "Big tiles":
                return choose(english, "Büyük kutucuklar", "大きいタイル", "مربعات كبيرة", "Große Kacheln", "Grandes", "Крупные", "Grands");
            case "Circles":
                return choose(english, "Daireler", "円形", "دوائر", "Kreise", "Círculos", "Круги", "Cercles");
            case "drag to reorder":
                return choose(english, "sürükleyip sırala", "ドラッグで並べ替え", "اسحب للترتيب", "zum Sortieren ziehen", "arrastra para ordenar", "тяните для сортировки", "glissez pour réorganiser");
            case "Drop a tile here to make it big":
                return choose(english, "Büyütmek için buraya bırakın", "ここにドロップして拡大", "أفلت المربع هنا لتكبيره", "Zum Vergrößern hier ablegen", "Suelta aquí para ampliar", "Перетащите сюда для увеличения", "Déposez un bouton ici pour l’agrandir");
            case "Drop a tile here to make it a circle":
                return choose(english, "Daire için buraya bırakın", "ここにドロップして円形に変更", "أفلت المربع هنا ليصبح دائرة", "Für Kreisform hier ablegen", "Suelta aquí para crear un círculo", "Перетащите сюда для создания круга", "Déposez ici pour en faire un cercle");
            case "Hold a tile to move it. Tap one for its options.":
                return choose(english, "Taşımak için basılı tutun. Seçenekler için dokunun.", "長押しで移動、タップでオプションを表示します。", "اضغط مطولًا لنقل المربع. انقر لعرض الخيارات.", "Zum Verschieben gedrückt halten. Für Optionen antippen.", "Mantén pulsado para mover. Toca para ver opciones.", "Удерживайте для перемещения. Нажмите для настроек.", "Maintenez un bouton pour le déplacer. Appuyez dessus pour ses options.");
            case "%1$s is selected.":
                return choose(english, "%1$s seçildi.", "%1$sを選択しました。", "تم تحديد %1$s.", "%1$s ausgewählt.", "Selección: %1$s.", "Выбрано: %1$s.", "Sélection : %1$s.");
            case "%1$s is selected. The marked junctions can take it.":
                return choose(english, "%1$s seçildi. İşaretli bağlantılara yerleştirilebilir.", "%1$sを選択しました。印のある接続位置に配置できます。", "تم تحديد %1$s. يمكنك وضعه في نقاط الربط المميزة.", "%1$s ausgewählt. An markierten Verbindungen platzierbar.", "Selección: %1$s. Puedes colocarla en las uniones marcadas.", "Выбрано: %1$s. Можно поместить в отмеченные соединения.", "Sélection : %1$s. Les jonctions marquées peuvent l’accueillir.");
            case "Pick a tile below for junction %1$d.":
                return choose(english, "Bağlantı %1$d için aşağıdan bir kutucuk seçin.", "接続位置%1$dのタイルを下から選択してください。", "اختر مربعًا أدناه لنقطة الربط %1$d.", "Unten eine Kachel für Verbindung %1$d wählen.", "Elige abajo un botón para la unión %1$d.", "Выберите внизу плитку для соединения %1$d.", "Choisissez ci-dessous un bouton pour la jonction %1$d.");
            case "for junction %1$d":
                return choose(english, "bağlantı %1$d için", "接続位置%1$d用", "لنقطة الربط %1$d", "für Verbindung %1$d", "para unión %1$d", "для соединения %1$d", "pour la jonction %1$d");
            case "junction %1$d":
                return choose(english, "bağlantı %1$d", "接続位置%1$d", "نقطة الربط %1$d", "Verbindung %1$d", "unión %1$d", "соединение %1$d", "jonction %1$d");
            case "To junction":
                return choose(english, "Bağlantıya", "接続位置へ", "إلى نقطة ربط", "Zur Verbindung", "A la unión", "К соединению", "Vers jonction");
            case "Available":
                return choose(english, "Mevcut", "利用可能", "متاح", "Verfügbar", "Disponibles", "Доступно", "Disponibles");
            case "tap to add or drag up":
                return choose(english, "dokun veya yukarı sürükle", "タップで追加、または上にドラッグ", "انقر للإضافة أو اسحب لأعلى", "antippen oder hochziehen", "toca o arrastra arriba", "нажмите или тяните вверх", "appuyez ou faites glisser");
            case "drop here to remove":
                return choose(english, "kaldırmak için bırak", "ここにドロップして削除", "أفلت هنا للإزالة", "hier zum Entfernen ablegen", "suelta aquí para quitar", "сюда для удаления", "déposez ici pour retirer");
            case "All":
                return choose(english, "Tümü", "すべて", "الكل", "Alle", "Todos", "Все", "Tous");
            case "big tile, row %1$d left":
                return choose(english, "büyük kutucuk, %1$d. satır sol", "大きいタイル、%1$d行目左", "مربع كبير، الصف %1$d يسارًا", "große Kachel, Zeile %1$d links", "botón grande, fila %1$d izquierda", "крупная плитка, ряд %1$d слева", "grand bouton, ligne %1$d à gauche");
            case "big tile, row %1$d right":
                return choose(english, "büyük kutucuk, %1$d. satır sağ", "大きいタイル、%1$d行目右", "مربع كبير، الصف %1$d يمينًا", "große Kachel, Zeile %1$d rechts", "botón grande, fila %1$d derecha", "крупная плитка, ряд %1$d справа", "grand bouton, ligne %1$d à droite");
            case "circle, row %1$d":
                return choose(english, "daire, %1$d. satır", "円形、%1$d行目", "دائرة، الصف %1$d", "Kreis, Zeile %1$d", "círculo, fila %1$d", "круг, ряд %1$d", "cercle, ligne %1$d");
            case "collapsed panel, row %1$d":
                return choose(english, "dar panel, %1$d. satır", "折りたたみ時、%1$d行目", "اللوحة المصغّرة، الصف %1$d", "kompakte Ansicht, Zeile %1$d", "panel compacto, fila %1$d", "краткая панель, ряд %1$d", "panneau réduit, ligne %1$d");
            case "Make small":
                return choose(english, "Küçült", "縮小", "تصغير", "Kleiner", "Reducir", "Уменьшить", "Réduire");
            case "Make big":
                return choose(english, "Büyüt", "拡大", "تكبير", "Größer", "Ampliar", "Увеличить", "Agrandir");
            case "Deselect":
                return choose(english, "Seçimi kaldır", "選択解除", "إلغاء التحديد", "Abwählen", "Deseleccionar", "Снять выделение", "Désélectionner");
            case "Edit tiles":
                return choose(english, "Kutucukları düzenle", "タイルを編集", "تعديل المربعات", "Kacheln bearbeiten", "Editar botones", "Изменить плитки", "Modifier les boutons");
            case "Reset":
                return choose(english, "Sıfırla", "リセット", "إعادة ضبط", "Zurücksetzen", "Restablecer", "Сброс", "Réinitialiser");
            case "Reset all tiles?":
                return choose(english, "Tüm kutucuklar sıfırlansın mı?", "すべてのタイルをリセットしますか？", "هل تريد إعادة ضبط كل المربعات؟", "Alle Kacheln zurücksetzen?", "¿Restablecer todos los botones?", "Сбросить все плитки?", "Réinitialiser les boutons ?");
            case "All Quick Settings tiles will reset to the device’s original settings":
                return choose(english, "Tüm Hızlı Ayarlar kutucukları cihazın ilk ayarlarına dönecek", "すべてのクイック設定タイルが端末の初期設定に戻ります", "ستتم استعادة إعدادات الجهاز الأصلية لكل مربعات الإعدادات السريعة", "Alle Kacheln der Schnelleinstellungen werden auf die Gerätestandards zurückgesetzt", "Se restaurarán los ajustes originales de todos los botones de ajustes rápidos", "Все плитки быстрых настроек вернутся к исходным настройкам устройства", "Tous les boutons des raccourcis retrouveront les réglages d’origine de l’appareil");
            case "Add %1$s to the last position":
                return choose(english, "%1$s öğesini sona ekle", "%1$sを最後に追加", "إضافة %1$s إلى آخر موضع", "%1$s am Ende hinzufügen", "Añadir %1$s al final", "Добавить %1$s в конец", "Ajouter %1$s à la fin");
            case "Remove":
                return choose(english, "Kaldır", "削除", "إزالة", "Entfernen", "Quitar", "Удалить", "Retirer");
            case "Connectivity":
                return choose(english, "Bağlantılar", "接続", "الاتصال", "Verbindungen", "Conexiones", "Подключения", "Connexions");
            case "Utilities":
                return choose(english, "Araçlar", "ツール", "الأدوات", "Werkzeuge", "Utilidades", "Инструменты", "Outils");
            case "Display":
                return choose(english, "Ekran", "画面", "الشاشة", "Anzeige", "Pantalla", "Экран", "Écran");
            case "Privacy":
                return choose(english, "Gizlilik", "プライバシー", "الخصوصية", "Datenschutz", "Privacidad", "Конфиденциальность", "Confidentialité");
            case "Accessibility":
                return choose(english, "Erişilebilirlik", "ユーザー補助", "إمكانية الوصول", "Bedienungshilfen", "Accesibilidad", "Специальные возможности", "Accessibilité");
            case "From system apps":
                return choose(english, "Sistem uygulamalarından", "システムアプリ", "من تطبيقات النظام", "Aus System-Apps", "De apps del sistema", "Из системных приложений", "Applications système");
            case "From apps you installed":
                return choose(english, "Yüklediğiniz uygulamalardan", "インストール済みアプリ", "من التطبيقات المثبتة", "Aus installierten Apps", "De apps instaladas", "Из установленных приложений", "Applications installées");
            case "Unknown":
                return choose(english, "Bilinmiyor", "不明", "غير معروف", "Unbekannt", "Desconocido", "Неизвестно", "Inconnu");
            case "Open player":
                return choose(english, "Oynatıcıyı aç", "プレーヤーを開く", "فتح المشغّل",
                        "Player öffnen", "Abrir reproductor", "Открыть проигрыватель", "Ouvrir le lecteur");
            case "Close player":
                return choose(english, "Oynatıcıyı kapat", "プレーヤーを閉じる", "إغلاق المشغّل",
                        "Player schließen", "Cerrar reproductor", "Закрыть проигрыватель", "Fermer le lecteur");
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
