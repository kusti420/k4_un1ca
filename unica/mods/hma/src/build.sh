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

# getApps(ContentResolver): the Settings.Secure read and the parse -> a copy of the store's cached set
# (callers add to / remove from what they get)
def method(s, sig):
    m = re.findall(r"^\.method [^\n]* " + re.escape(sig) + r"\n.*?^\.end method\n", s, re.S | re.M)
    assert len(m) == 1, "method not unique/found: " + sig
    return m[0]

get = method(src, "getApps(Landroid/content/ContentResolver;)Ljava/util/Set;")
assert get.count('"sec_ext_hma_list"') == 1 and get.count("    if-nez p0, :cond_0\n") == 1
src = sub(src, get, get[:get.index("    if-nez p0, :cond_0\n")] + '''    if-nez p0, :cond_0

    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0

    :cond_0
    new-instance p0, Ljava/util/HashSet;

    invoke-static {}, Lcom/samsung/android/core/compat/HideAppListUtils;->listedApps()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method
''')
# shouldHideAppList only looks at the set: no copy
should = method(src, "shouldHideAppList(Landroid/content/ContentResolver;Ljava/lang/String;)Z")
src = sub(src, should, sub(should, '''    invoke-static {p0}, Lcom/samsung/android/core/compat/HideAppListUtils;->getApps(Landroid/content/ContentResolver;)Ljava/util/Set;
''', '''    invoke-static {}, Lcom/samsung/android/core/compat/HideAppListUtils;->listedApps()Ljava/util/Set;
'''))
# The switch: system_server hands it in (SecHmaSwitch), because its package filter runs under the package lock and the
# Settings provider calls PackageManager under its own. -1 = not handed in: read Settings, as every other process does.
should = method(src, "shouldHideAppList(Landroid/content/ContentResolver;Ljava/lang/String;)Z")
src = sub(src, should, sub(sub(should, '''    const-string v1, "sec_ext_hma"
''', '''    sget v1, Lcom/samsung/android/core/compat/HideAppListUtils;->sSwitch:I

    if-gez v1, :switch_known

    const-string v1, "sec_ext_hma"
'''), '''    if-eq v1, v2, :cond_1
''', '''    :switch_known
    const/4 v2, 0x1

    if-eq v1, v2, :cond_1
'''))
direct = "# direct methods\n"
src = sub(src, direct, ".field private static volatile blacklist sSwitch:I = -0x1\n\n\n" + direct)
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
.method private static blacklist listedApps()Ljava/util/Set;
    .locals 1

    :try_start_0
    sget-object v0, Lcom/samsung/android/core/compat/HideAppListUtils;->DEFAULT_VALUE:Ljava/lang/String;
    invoke-static {v0}, Lcom/samsung/android/core/compat/HideAppListStore;->apps(Ljava/lang/String;)Ljava/util/Set;
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method

# Cheap first questions for services.jar: property reads only, no Settings or binder call.
.method public static blacklist isListed(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/samsung/android/core/compat/HideAppListUtils;->listedApps()Ljava/util/Set;
    move-result-object v0
    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static blacklist hasList()Z
    .locals 1

    invoke-static {}, Lcom/samsung/android/core/compat/HideAppListUtils;->listedApps()Ljava/util/Set;
    move-result-object v0
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z
    move-result v0
    xor-int/lit8 v0, v0, 0x1
    return v0
.end method

.method public static blacklist setSwitch(I)V
    .locals 0

    sput p0, Lcom/samsung/android/core/compat/HideAppListUtils;->sSwitch:I

    return-void
.end method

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

# services.jar/0002: SecHmaHome (services/), the home app per user for ComputerEngine.isCallerHome. 0001 calls it.
# Its stubs come first: android.jar has these classes without the hidden methods.
P3="$HERE/../smali/system/framework/services.jar/0002-Follow-the-home-app-outside-the-package-lock.patch"
mkdir -p "$TMP/sstubs" "$TMP/scls" "$TMP/sdex"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/sstubs" $(find "$HERE/services/stubs" -name '*.java')
javac -nowarn -source 11 -target 11 -cp "$TMP/sstubs:$JAR" -d "$TMP/scls" $(find "$HERE/services/com" -name '*.java')
"$BT/d8" --min-api 34 --lib "$JAR" --classpath "$TMP/sstubs" --output "$TMP/sdex" $(find "$TMP/scls" -name '*.class')
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d -o "$TMP/ssmali" "$TMP/sdex/classes.dex"
[ "$(cd "$TMP/ssmali" && find . -type f)" = "./com/samsung/android/server/util/SecHmaHome.smali" ] || { echo "unexpected services class set" >&2; exit 1; }
python3 - "$TMP/ssmali/com/samsung/android/server/util/SecHmaHome.smali" "$P3" << 'PYEOF'
import sys
lines = open(sys.argv[1]).read().rstrip("\n").split("\n")
name = "smali_classes2/com/samsung/android/server/util/SecHmaHome.smali"
open(sys.argv[2], "w").write(
    "From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001\n"
    "From: kusti420\n"
    "Date: Fri, 25 Dec 2026 00:00:00 +0200\n"
    "Subject: [PATCH] Follow the home app outside the package lock\n\n"
    "Generated by unica/mods/hma/src/build.sh from src/services. Called by 0001.\n---\n"
    "diff --git a/%s b/%s\nnew file mode 100644\n--- /dev/null\n+++ b/%s\n@@ -0,0 +1,%d @@\n"
    % (name, name, name, len(lines))
    + "".join("+" + l + "\n" for l in lines) + "-- \n2.51.0\n\n")
PYEOF
echo "wrote ${P3#"$SRC_DIR"/}"
