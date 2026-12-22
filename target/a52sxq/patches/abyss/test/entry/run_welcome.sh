#!/usr/bin/env bash
# Host test of the welcome-back card data (WelcomeBack) and the going-dark hand-over text
# (GoDarkHandoff.json). Stub the Android context with the actual welcome label resources.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
out="${TMPDIR:-/tmp}/abyss-welcome-test.$$"
mkdir -p "$out/stub"
trap 'rm -rf "$out"' EXIT
src="${ABYSS_ENTRY_SRC:-$here/../../app/src/org/ichthys/abyss}"
# GoDarkHandoff without its Android half: json() and btWord() only.
python3 - "$src/GoDarkHandoff.java" "$out/stub/GoDarkHandoff.java" << 'PY'
import re, sys
s = open(sys.argv[1]).read()
body = re.search(r"(    static String json\(.*?\n    }\n)", s, re.S).group(1)
open(sys.argv[2], "w").write("package org.ichthys.abyss;\nfinal class GoDarkHandoff {\n" + body + "}\n")
PY
# Mirror Context.getString formatting with the requested language rather than the host default.
python3 - "$here/../../app/res" "$out/stub" <<'PYRES'
import json, re, sys, xml.etree.ElementTree as ET
from pathlib import Path
res, stub = map(Path, sys.argv[1:])
rows = []
for lang in ("en", "ar", "de", "es", "fr", "ja", "ru", "tr"):
    path = res / ("values" if lang == "en" else "values-" + lang) / "strings_return.xml"
    strings = {item.attrib["name"]: item.text for item in ET.parse(path).findall("string")}
    placeholders = {key: sorted(re.findall(r"%[0-9]+[$][ds]", val)) for key, val in strings.items()}
    if lang == "en":
        expected = placeholders
    for key in expected.keys() | placeholders.keys():
        if expected.get(key) != placeholders.get(key):
            raise SystemExit(f"{path}: missing or mismatched {key}")
    rows.append(f'case "{lang}": texts = new String[] ' + '{' +
                ','.join(json.dumps(strings[k]) for k in sorted(expected)) + '}; break;')
fields = ''.join(f'public static final int {k} = {i};\n' for i, k in enumerate(sorted(expected)))
(stub / "R.java").write_text("package org.ichthys.abyss; final class R { static final class string {"
                             + fields + "}}")
(stub / "Context.java").write_text("""
package android.content;
import java.util.Locale;
public class Context {
    private final String[] texts;
    private final Locale locale;
    public Context(String lang) {
        locale = Locale.forLanguageTag(lang);
        switch (lang) {
""" + "\n".join(rows) + """
            default: throw new AssertionError(lang);
        }
    }
    public String getString(int id) { return texts[id]; }
    public String getString(int id, Object... args) { return String.format(locale, texts[id], args); }
}
""")
PYRES
# Exercise the actual visibility condition used on each visit, with Android views omitted.
python3 - "$src/EntryActivity.java" "$out/stub/WelcomeGate.java" <<'GATE'
import sys
from pathlib import Path
source = Path(sys.argv[1]).read_text()
entry = source.split("private void refreshWelcome()", 1)[1]
helpers = source[source.index("    private static String readSmall"):source.index("    private String time(")]
card = entry.split("WelcomeBack.Card c = ", 1)[1].split(";", 1)[0]
card = card.replace("WelcomeBack.LEDGER", "ledger").replace("WelcomeBack.LIVE", "live")
gate = entry.split("mWelcomeCol.removeAllViews();", 1)[1].split("mWelcomeCard.setVisibility(View.GONE);", 1)[0]
Path(sys.argv[2]).write_text("""package org.ichthys.abyss;
final class WelcomeGate {
""" + helpers + """
    static WelcomeBack.Card read(String ledger, String live, boolean running) {
        return """ + card + """;
    }
    static boolean visible(WelcomeBack.Card c, boolean running, long seen) {
""" + gate + """return false;
        }
        return true;
    }
}
""")
GATE
javac -encoding UTF-8 -d "$out" -Xlint:all "$src/ModJson.java" "$src/BatterySession.java" "$src/WelcomeBack.java" "$out/stub/"*.java "$here/WelcomeBackTest.java"
java -cp "$out" org.ichthys.abyss.WelcomeBackTest
