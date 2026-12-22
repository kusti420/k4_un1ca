"""Replay the Save result with real file reads and a recording document provider."""
from pathlib import Path
import re
import subprocess
import xml.etree.ElementTree as ET
import tempfile

src = Path(__file__).resolve().parents[2] / "app/src/org/ichthys/abyss"
rows = (src / "CapturesRows.java").read_text()
captures = (src / "Captures.java").read_text()


def section(text, start, end):
    return text[text.index(start):text.index(end, text.index(start))]


# Use owner|title records in place of JSON. Preserve load, Loaded, owner filter,
# text serialization and the complete result handler.
code = r'''
import java.io.*;
import java.util.*;
import java.util.function.*;
import java.nio.*;
import java.nio.charset.*;
import java.nio.file.*;

class Export {
    static String events;
    static String mode;
    static final String TAG = "test";
    static class Log { static void w(String tag, String msg, Throwable... t) {} }
    static class Uri {}
    record Intent(Uri getData) {}
    static class R {
        static class string {
            static final int captures_write_failed = 1, captures_saved_to_file = 2,
                    captures_unreadable = 3;
        }
    }
    static class Toast {
        static final int LENGTH_SHORT = 0;
        static Toast makeText(Activity a, Object value, int duration) {
            events += value instanceof Integer ? "fail " : value;
            return new Toast();
        }
        void show() {}
    }
    static class Activity {
        static final int RESULT_OK = -1;
        Activity getContentResolver() { return this; }
        String getString(int resource, int count) { return "saved=" + count + " "; }
        OutputStream openOutputStream(Uri uri, String access) throws IOException {
            events += access + " ";
            if (mode.equals("null")) return null;
            if (mode.equals("open")) throw new SecurityException();
            return new ByteArrayOutputStream() {
                public void write(byte[] bytes) throws IOException {
                    if (mode.equals("write")) throw new IOException();
                    events += new String(bytes, StandardCharsets.UTF_8);
                }
                public void close() throws IOException {
                    events += "close ";
                    if (mode.equals("close")) throw new IOException();
                }
            };
        }
    }
    static class Captures {
        static final String FILE = "source";
''' + section(captures, "    private static final int MAX_SHOWN", ";") + r''';
        static Item parse(String raw, int start, int end) {
            String[] pair = raw.split("[|]");
            return new Item(start, end, "", pair[1], 0, pair[0]);
        }
''' + section(captures, "    static final class Item", "    /** {@link #owner} of") + section(
    captures, "    static final class Loaded", "    /** One JSON line") + captures[captures.index(
    "    static String asText"):] + '''
    final Activity mA = new Activity();
    final java.util.function.Supplier<Predicate<Captures.Item>> mFilter = () -> of("music");
''' + section(rows, "    static Predicate<Captures.Item> of", "    /** Adds the group") + rows[
    rows.index("    private void onSaved"):rows.rindex("}")] + r'''
    public static void main(String[] args) throws Exception {
        Path source = Path.of(Captures.FILE);
        Export page = new Export();
        for (int n : new int[]{1999, 2000, 2001}) {
            StringBuilder history = new StringBuilder();
            for (int i = 0; i < n; i++) history.append("music|song").append(i).append('\n');
            Files.writeString(source, history + "other|private\n");
            String shown = Captures.asText(Captures.load(page.mFilter).items);
            int size = Math.min(n, Captures.MAX_SHOWN);
            StringBuilder expected = new StringBuilder();
            for (int i = n - 1; i >= n - size; i--) expected.append("song").append(i).append('\n');
            if (!shown.equals(expected.toString())) throw new AssertionError("share " + n);
            mode = "success";
            events = "";
            page.onSaved(Activity.RESULT_OK, new Intent(new Uri()));
            if (!events.equals("wt " + shown + "close saved=" + size + " "))
                throw new AssertionError("unchanged save " + n);
            // A new capture during the picker must be in Save, outside the displayed snapshot.
            Files.writeString(source, "music|new\n", StandardOpenOption.APPEND);
            events = "";
            page.onSaved(Activity.RESULT_OK, new Intent(new Uri()));
            int saved = Math.min(n + 1, Captures.MAX_SHOWN);
            expected.setLength(0);
            expected.append("wt new\n");
            for (int i = n - 1; i > n - saved; i--) expected.append("song").append(i).append('\n');
            expected.append("close saved=").append(saved).append(' ');
            if (!events.equals(expected.toString())) throw new AssertionError("save " + n);
        }
        System.out.println("PASS newest matching captures: share and picker refresh at 1999, 2000, 2001");
        int failures = 0;
        for (String scenario : List.of("read","close","write","null","open","cancel","nodata",
                                        "nouri","empty","missing","success")) {
            mode = scenario;
            events = "";
            Files.writeString(source, "music|Üks\nother|Other\nmusic|Kaks\n");
            if (Captures.load(page.mFilter).items.size() != 2) throw new AssertionError();
            if (mode.equals("read")) {
                Files.delete(source);
                Files.createDirectory(source);
                if (!Captures.load(page.mFilter).error) throw new AssertionError();
            }
            if (mode.equals("empty")) Files.writeString(source, "");
            if (mode.equals("missing")) Files.delete(source);
            page.onSaved(mode.equals("cancel") ? 0 : Activity.RESULT_OK,
                    mode.equals("nodata") ? null : new Intent(mode.equals("nouri") ? null : new Uri()));
            String expected = switch(mode) {
                case "read" -> "fail ";
                case "open","null" -> "wt fail ";
                case "close" -> "wt Kaks\nÜks\nclose fail ";
                case "write" -> "wt close fail ";
                case "empty","missing" -> "wt close saved=0 ";
                case "success" -> "wt Kaks\nÜks\nclose saved=2 ";
                default -> "";
            };
            if (!events.equals(expected)) {
                System.out.println(mode + " unexpected " + events.replace("\n","/"));
                failures++;
            }
            Files.deleteIfExists(source);
        }
        if (failures != 0) throw new AssertionError(failures + " export failures");
        System.out.println("Capture export passed 11 scenarios");
    }
}
'''
with tempfile.TemporaryDirectory() as folder:
    Path(folder, "Export.java").write_text(code)
    subprocess.run(["javac", "Export.java"], cwd=folder, check=True)
    subprocess.run(["java", "Export"], cwd=folder, check=True)

# Every localized action must describe the bounded list, including at the exact
# limit when we cannot know whether there is another matching capture.
assert "shareText(Captures.asText(mCaptures))" in rows
assert "R.string.captures_empty : R.string.captures_hint" in rows
limit = int(re.search(r"MAX_SHOWN = (\d+);", captures).group(1))
res = src.parents[3] / "res"
scope = {
    "values": ("Up to", "shown", "latest", "list"),
    "values-ar": ("بحد أقصى", "المعروض", "الأحدث", "القائمة"),
    "values-de": ("Bis zu", "Angezeigte", "Neueste", "Liste"),
    "values-es": ("Hasta", "visibles", "recientes", "lista"),
    "values-fr": ("Jusqu", "liste", "récentes", "liste"),
    "values-ja": ("最大", "表示分", "最新", "リスト"),
    "values-ru": ("До ", "список", "последние", "списке"),
    "values-tr": ("En fazla", "Görünenleri", "En yenileri", "Listede"),
}
errors = []
for path in sorted(res.glob("values*/strings.xml")):
    strings = {s.get("name"): s.text for s in ET.parse(path).findall("string")}
    locale = path.parent.name
    if locale not in scope and not any(k.startswith("captures_") for k in strings):
        continue
    if locale not in scope:
        errors.append(locale)
        continue
    bound, shown, latest, count = scope.pop(locale)
    hint = strings.get("captures_hint", "")
    if (bound not in hint or str(limit) not in re.sub(r"[., ]", "", hint)
            or count not in strings.get("captures_count", "")
            or shown not in strings.get("captures_share_all", "")
            or latest not in strings.get("captures_save_file", "")):
        errors.append(locale)
assert not errors and not scope, f"Unclear capture limits or actions in {errors}, missing {list(scope)}"
print("PASS localized scope for displayed Share and refreshed Save")
