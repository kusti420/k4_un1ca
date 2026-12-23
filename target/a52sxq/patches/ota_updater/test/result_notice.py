#!/usr/bin/env python3
"""The result notification and the failure sentence: the real announce/failureText/alert on the host, and the strings."""
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET

module = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]
src = (module / "src/com/android/systemupdater/DownloadService.java").read_text()
VERSION = "9.3.242.1234567"


def method(signature):
    at = src.find(signature)
    assert at >= 0, "no " + signature
    depth = 0
    for i in range(src.index("{", at), len(src)):
        depth += {"{": 1, "}": -1}.get(src[i], 0)
        if depth == 0:
            return src[at:i + 1]
    raise AssertionError("unbalanced " + signature)


def strings(folder):
    found = {}
    for f in (module / "res" / folder).glob("*.xml"):
        for e in ET.parse(f).getroot().findall("string"):
            found[e.get("name")] = (e.text or "").replace("\\'", "'")
    return found


KEYS = sorted(k for k in strings("values") if k.startswith("ota_result_") or k == "ota_last_update_failed")
assert "ota_result_still" in KEYS, "no result strings"
problems = []
locales = sorted(p.name for p in (module / "res").glob("values*") if (p / "strings.xml").exists())
for folder in locales:
    have, base = strings(folder), strings("values")
    for key in KEYS:
        if key not in have:
            problems.append(f"{folder}: {key} missing")
        elif re.findall(r"%[\d$]*[a-z]", have[key]) != re.findall(r"%[\d$]*[a-z]", base[key]):
            problems.append(f"{folder}: {key} placeholders differ")
    if problems:
        continue
    # BigTextStyle shows the whole body up to about 450 characters; a title is one line.
    reason = max((have[k] for k in ("ota_result_battery", "ota_result_file", "ota_result_installer")), key=len)
    body = "\n".join((have["ota_last_update_failed"] % VERSION, have["ota_result_still"] % VERSION,
                      reason, have["ota_result_again"]))
    if len(body) > 400 or len(have["ota_result_ok"] % VERSION) > 400:
        problems.append(f"{folder}: body too long ({len(body)})")
    for key in ("ota_result_fail_title", "ota_result_ok_title"):
        if len(have[key]) > 50:
            problems.append(f"{folder}: {key} too long for one line")
assert not problems, problems
print("PASS result strings:", len(KEYS), "keys,", len(locales), "languages, placeholders and lengths")

fixture = r"""
import java.util.*;

public class Notice {
    static Map<String,String> prefs = new HashMap<>(), res = new LinkedHashMap<>();
    static class Context {
        <T> T getSystemService(Class<T> c) { return c.cast(manager); }
        Resources getResources() { return new Resources(); }
        String getPackageName() { return "p"; }
        String getString(int id, Object... a) {
            String v = new ArrayList<>(res.values()).get(id);
            return a.length == 0 ? v : String.format(v, a);
        }
    }
    static class Resources { int getIdentifier(String n, String t, String p) {
        int i = new ArrayList<>(res.keySet()).indexOf(n);
        if (i < 0) throw new AssertionError("no string " + n);
        return i;
    } }
    static class NotificationChannel { final String id; final int importance;
        String name;
        NotificationChannel(String i, String n, int imp) { id = i; name = n; importance = imp; }
        CharSequence getName() { return name; }
        void setName(CharSequence n) { name = n.toString(); } }
    static class NotificationManager {
        static final int IMPORTANCE_LOW = 2, IMPORTANCE_DEFAULT = 3;
        Map<String,NotificationChannel> channels = new HashMap<>(); List<Notification> posted = new ArrayList<>();
        boolean refuse;
        int writes;
        void createNotificationChannel(NotificationChannel c) { writes++; channels.put(c.id, c); }
        NotificationChannel getNotificationChannel(String id) { return channels.get(id); }
        void notify(int id, Notification n) { if (refuse) throw new SecurityException(); posted.add(n); }
    }
    static NotificationManager manager;
    static class Notification {
        String channel, title, text, big;
        static class BigTextStyle { String big; BigTextStyle bigText(String s) { big = s; return this; } }
        static class Builder {
            final Notification n = new Notification();
            Builder(Context c, String channel) { n.channel = channel; }
            Builder setSmallIcon(int i) { return this; }
            Builder setContentTitle(String s) { n.title = s; return this; }
            Builder setContentText(String s) { n.text = s; return this; }
            Builder setStyle(BigTextStyle s) { n.big = s.big; return this; }
            Builder setAutoCancel(boolean b) { return this; }
            Builder setContentIntent(PendingIntent p) { return this; }
            Notification build() { return n; }
        }
    }
    static class Intent { Intent(Context c, Class<?> k) {} }
    static class MainActivity {}
    static class PendingIntent { static int FLAG_IMMUTABLE, FLAG_UPDATE_CURRENT;
        static PendingIntent getActivity(Context c, int i, Intent t, int f) { return null; } }
    static class Prefs { String getString(String k, String d) { return Notice.prefs.getOrDefault(k, d); } }
    static class Ota { static Prefs prefs(Context c) { return new Prefs(); } static String currentVersion() { return "9.3.241"; } }
    static class Log { static void w(String a, String b, Throwable c) {} }
    static final String CHANNEL = "updates", RESULT_CHANNEL = "results";
    static final int RESULT = 5;
    static int updateIcon(Context c, boolean ready) { return 1; }
    static void updateChannel(Context c, boolean create) {}
    static void ensureChannel(Context c) { manager.createNotificationChannel(
            new NotificationChannel(CHANNEL, "", NotificationManager.IMPORTANCE_LOW)); }

    BODY

    static Notification run(String result, String why) {
        prefs.clear();
        prefs.put("result", result);
        if (why != null) prefs.put("result_why", why);
        manager = new NotificationManager();
        announce(new Context());
        if (manager.posted.size() != 1) throw new AssertionError("posted " + manager.posted.size());
        return manager.posted.get(0);
    }
    static void require(boolean ok, String what) { if (!ok) throw new AssertionError(what); }
    public static void main(String[] args) {
        STRINGS
        Notification n = run("fail:9.3.242", null);
        require(n.title.equals("Update not installed"), n.title);
        require(n.big.equals("The last update (9.3.242) was not installed.\nYour phone still runs version 9.3.241.\n"
                + "Open Software update to try again.") && n.big.equals(n.text), n.big);
        require(manager.channels.get(n.channel).importance == NotificationManager.IMPORTANCE_DEFAULT, "failure is quiet");
        n = run("fail:9.3.242", "ota_result_battery");
        require(n.big.contains("The battery was too low. Charge the phone first.\nOpen Software"), n.big);
        n = run("ok:9.3.242", null);
        require(n.title.equals("Software updated") && n.big.equals("Your phone now runs version 9.3.241."), n.big);
        require(manager.channels.get(n.channel).importance == NotificationManager.IMPORTANCE_LOW, "success makes a sound");
        manager = new NotificationManager();
        manager.refuse = true;
        announce(new Context()); // blocked by the system: the boot receiver must survive
        manager = new NotificationManager();
        refreshChannel(new Context());
        require(manager.writes == 0, "a language change created the result channel");
        manager.channels.put(RESULT_CHANNEL, new NotificationChannel(RESULT_CHANNEL, "Old", 3));
        refreshChannel(new Context());
        refreshChannel(new Context());
        require(manager.writes == 1 && manager.channels.get(RESULT_CHANNEL).name.equals("Update results"), "rename");
        System.out.println("PASS notification: failure, reason, quiet success, refused");
    }
}
"""
java = lambda s: '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'
english = strings("values")
table = "".join(f"res.put({java(k)}, {java(english[k])});\n" for k in KEYS)
body = "\n".join(method(s) for s in ("static String alert(", "static String failureText(", "static void announce(", "static void refreshChannel("))
body = body.replace("android.util.Log.", "Log.")
with tempfile.TemporaryDirectory() as d:
    source = Path(d) / "Notice.java"
    source.write_text(fixture.replace("BODY", body).replace("STRINGS", table))
    sys.exit(subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-Xmx96m", str(source)], timeout=60).returncode)
