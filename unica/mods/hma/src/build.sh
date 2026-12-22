#!/usr/bin/env bash
# Regenerates ../smali/system/framework/framework.jar/0002-Keep-the-Hide-My-Applist-list-in-system-properties.patch:
#   - new class HideAppListStore (Java source here: javac + d8 + baksmali, stubs/ only declares the hidden
#     SystemProperties methods it calls),
#   - HideAppListUtils (as 0001 creates it) reads / writes the list through HideAppListStore instead of
#     Settings.Secure sec_ext_hma_list (app-readable, see HideAppListStore).
# The patch is applied after 0001 (patches run in name order). Run this after changing HideAppListStore.java.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../.." && pwd)}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
PDIR="$HERE/../smali/system/framework/framework.jar"
P1="$PDIR/0001-Introduce-HideAppListUtils.patch"
P2="$PDIR/0002-Keep-the-Hide-My-Applist-list-in-system-properties.patch"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls" "$TMP/dex"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/stubs" $(find "$HERE/stubs" -name '*.java')
javac -nowarn -source 11 -target 11 -cp "$JAR:$TMP/stubs" -d "$TMP/cls" $(find "$HERE/com" -name '*.java')
"$BT/d8" --min-api 34 --lib "$JAR" --classpath "$TMP/stubs" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
[ "$(cd "$TMP/smali" && find . -type f)" = "./com/samsung/android/core/compat/HideAppListStore.smali" ] || { echo "unexpected class set" >&2; exit 1; }

python3 - "$P1" "$P2" "$TMP" << 'PYEOF'
import os, re, subprocess, sys
p1, p2, tmp = sys.argv[1:4]
CLS = "smali_classes7/com/samsung/android/core/compat/"
text = open(p1).read()
m = re.search(r"^diff --git a/" + re.escape(CLS + "HideAppListUtils.smali") + r" .*?^@@ [^\n]*\n(.*?)(?=^diff --git|^-- \n)", text, re.S | re.M)
assert m, "HideAppListUtils.smali not in 0001"
lines = m.group(1).split("\n")
assert all(l.startswith("+") for l in lines if l), "0001 does not create the file as plain additions"
src = "\n".join(l[1:] for l in lines if l or True).rstrip("\n") + "\n"
old = src

def sub(s, a, b):
    assert s.count(a) == 1, "anchor not unique/found: %r" % a[:60]
    return s.replace(a, b)

# getApps(ContentResolver): the Settings.Secure read -> the property store
src = sub(src, '''    const-string v0, "sec_ext_hma_list"

    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
''', '''    invoke-static {}, Lcom/samsung/android/core/compat/HideAppListStore;->read()Ljava/lang/String;

    move-result-object p0
''')
# putAppsForUser: the Settings.Secure write -> the property store
src = sub(src, '''    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, ","

    invoke-static {p1, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "sec_ext_hma_list"

    invoke-static {p0, p3, p1, p2}, Landroid/provider/Settings$Secure;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z
''', '''    const-string p1, ","

    invoke-static {p1, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/samsung/android/core/compat/HideAppListStore;->write(Ljava/lang/String;)Z
''')
assert "sec_ext_hma_list" not in src

# Expose the checked edit without changing the existing framework method signatures.
src += """
.method public static blacklist loadSelection()Ljava/util/Set;
    .locals 1

    sget-object v0, Lcom/samsung/android/core/compat/HideAppListUtils;->DEFAULT_VALUE:Ljava/lang/String;
    invoke-static {v0}, Lcom/samsung/android/core/compat/HideAppListStore;->load(Ljava/lang/String;)Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method

.method public static blacklist updateSelection(Ljava/lang/String;Z)Z
    .locals 1

    sget-object v0, Lcom/samsung/android/core/compat/HideAppListUtils;->DEFAULT_VALUE:Ljava/lang/String;
    invoke-static {v0, p0, p1}, Lcom/samsung/android/core/compat/HideAppListStore;->update(Ljava/lang/String;Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method
"""

work = os.path.join(tmp, "work")
for side, content in (("a", old), ("b", src)):
    d = os.path.join(work, side, CLS)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "HideAppListUtils.smali"), "w").write(content)
store = open(os.path.join(tmp, "smali/com/samsung/android/core/compat/HideAppListStore.smali")).read()
open(os.path.join(work, "b", CLS, "HideAppListStore.smali"), "w").write(store)
r = subprocess.run(["git", "diff", "--no-index", "--no-color", "a", "b"], cwd=work, capture_output=True, text=True)
assert r.returncode == 1, r.stderr
diff = re.sub(r"(?m)^(diff --git |--- |\+\+\+ )(.*)$", lambda m: m.group(1) + m.group(2).replace("a/a/", "a/").replace("b/b/", "b/").replace("a/b/", "a/"), r.stdout)
header = ("From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001\n"
          "From: kusti420\n"
          "Date: Wed, 25 Nov 2026 00:00:00 +0200\n"
          "Subject: [PATCH] Keep the Hide My Applist list in system properties\n\n"
          "The list was the Settings.Secure key sec_ext_hma_list, readable by any installed app. It is now kept in\n"
          "persist.sys.hma_list.N (hma_config_prop, readable by system_server and Settings only).\n---\n")
open(p2, "w").write(header + diff + "-- \n2.51.0\n\n")
PYEOF
echo "wrote ${P2#"$SRC_DIR"/}"
