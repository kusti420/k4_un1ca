#!/usr/bin/env bash
# Host tests of the panel's non-UI rules (SlimLogic.java): the switch, the setting ranges, which edge and how wide,
# the top task, the card expand states, the list selection, the swipe decision. Nothing here is shipped.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
PKG=com/android/systemui/recents/slim
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
python3 "$HERE/replay/snap.py"
javac -nowarn -source 11 -target 11 -d "$TMP" "$HERE/../$PKG/SlimLogic.java" "$HERE/$PKG/LogicTest.java"
java -cp "$TMP" com.android.systemui.recents.slim.LogicTest
# Replays ported from review/weekly-dec10 (slim-thumbnail).
javac -nowarn -d "$TMP/thumb" "$HERE/../$PKG/SlimLogic.java" "$HERE/replay/ThumbFixture.java"
java -Djava.awt.headless=true -cp "$TMP/thumb" com.android.systemui.recents.slim.ThumbFixture
python3 "$HERE/replay/thumbs_cache.py"
# SlimLabelCache: versioned, access-ordered 45-entry label/icon cache (package, pack, locale, density, night, races)
javac -nowarn -source 11 -target 11 -d "$TMP" "$HERE/../$PKG/SlimLogic.java" "$HERE/../$PKG/SlimLabelCache.java" \
    "$HERE/$PKG/LabelFixture.java"
java -cp "$TMP" com.android.systemui.recents.slim.LabelFixture
python3 "$HERE/replay/profile.py"
python3 "$HERE/replay/package_users.py" "$HERE/../.."
python3 "$HERE/replay/keep.py"
python3 -B "$HERE/replay/rebind.py" >&2
python3 -B "$HERE/replay/hidden.py" >&2
python3 "$HERE/replay/user.py"
# The APK patch consumes these generated classes, even when the Java tests pass.
PANEL="$HERE/../../smali/$PKG/SlimPanel.smali"
grep -Fq -- 'SlimPanel;->mObserved:Z' "$PANEL"
grep -Fq -- 'Recents settings unavailable. Try again.' "$PANEL"
for call in 'watchProfileLocks()V' 'bindSettings()V' 'keepOpenTasks()Ljava/util/List;'; do
    grep -Fq -- "SlimPanel;->$call" "$PANEL" || { echo "Stale SlimPanel.smali missing $call" >&2; exit 1; }
done
# The real card and sidebar views on small Android stand-ins: TalkBack dismiss, split click, sidebar item width.
javac -nowarn -source 11 -target 11 -d "$TMP/views" $(find "$HERE/fake" -name '*.java') \
    "$HERE/../$PKG/SlimCardView.java" "$HERE/../$PKG/SlimSidebar.java" "$HERE/../$PKG/SlimLogic.java" \
    "$HERE/../$PKG/SlimText.java" "$HERE/$PKG/ViewTest.java"
java -cp "$TMP/views" com.android.systemui.recents.slim.ViewTest
python3 "$HERE/replay/launch.py"
python3 "$HERE/replay/favorite.py"
python3 "$HERE/replay/sidebar.py"
python3 -B "$HERE/replay/theme.py" >&2
SIDEBAR="$HERE/../../smali/$PKG/SlimSidebar.smali"
for call in 'currentUser()I' 'startForUser('; do
    grep -Fq -- "SlimTasks;->$call" "$SIDEBAR" || { echo "Stale SlimSidebar.smali missing $call" >&2; exit 1; }
done
python3 "$HERE/replay/text.py"
python3 -B "$HERE/replay/panel_text.py"
python3 -B "$HERE/replay/pinch.py"
