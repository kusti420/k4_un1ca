"""Replay the capture reader, owner predicates, sharing and confirmed deletion on host files."""
import subprocess
import tempfile
from pathlib import Path

src = Path(__file__).resolve().parents[1] / 'app/src/org/ichthys/abyss'
captures = (src / 'Captures.java').read_text()
rows = (src / 'CapturesRows.java').read_text()
sections = (src / 'Sections.java').read_text()
spec = (src / 'ModuleSpec.java').read_text()
assert 'CapturesRows.of(Captures.OWNER_MUSIC)' in sections
assert 'CapturesRows.of(mMod.id)' in (src / 'ModuleSettingsActivity.java').read_text()
assert sections.count('Captures.counts(') == 1
pattern = next(line for line in spec.splitlines() if 'static final Pattern ID =' in line)
methods = rows[rows.index('    static Predicate<Captures.Item> of('):rows.index('    /** Adds the group')]
orphan = sections.split('installed = installedIds();', 1)[1].split('return it -> ', 1)[1].split(';', 1)[0]
fixture = r"""
import java.util.*;
import java.util.function.Predicate;
import java.util.regex.Pattern;
import java.nio.file.*;

class Log { static void w(String t, String s, Throwable... e) { throw new AssertionError(s); } }
class ErrnoException extends Exception {}
class Os {
    static void chmod(String path, int mode) throws ErrnoException {}
    static void rename(String from, String to) throws IOException {
        Files.move(Path.of(from), Path.of(to), StandardCopyOption.REPLACE_EXISTING);
    }
}
class JSONException extends Exception {}
// The stub supplies parsed fields. Real byte offsets, CRLF handling and splicing run unchanged.
class JSONObject {
    final String[] row;
    static int parsed;
    JSONObject(String s) throws JSONException { parsed++; row = s.split(":", 4); }
    boolean has(String k) { return false; }
    Object opt(String k) { return null; }
    JSONObject optJSONObject(String k) { return row.length == 1 ? null : this; }
    String optString(String k, String fallback) {
        if (k.equals("line")) return row[0];
        if (k.equals("kind")) return "music";
        if (k.equals("module") && row.length > 2) return row[1];
        if (k.equals("source") && row[0].equals("reserved")) return "builtin:music";
        if (k.equals("source") && row.length > 1) return row[row.length-1];
        return fallback;
    }
}
class Check {
    static Set<String> installed = new HashSet<>(Set.of("music", "radio"));
    static Set<String> installedIds() { return installed; }
    static boolean removed(Captures.Item it) { return ORPHAN; }
    ID_PATTERN
    METHODS
    public static void main(String[] args) throws Exception {
        assert ID.matcher("music").matches();
        assert !ID.matcher(Captures.OWNER_MUSIC).matches();
        assert Captures.owner("music", new JSONObject("reserved")).isEmpty();
        assert Captures.owner("radio", null).isEmpty();
        Path history = Path.of(Captures.FILE);
        for (int n : new int[]{1999, 2000, 2001}) {
            StringBuilder flood = new StringBuilder();
            for (int i = 0; i < n; i++) flood.append("channel").append(i).append(":radio\n");
            String prefix = "gone:retired\nplayer\r\n";
            Files.writeString(history, prefix + flood);
            JSONObject.parsed = 0;
            var summary = Captures.counts(List.of(Captures.OWNER_MUSIC, "radio", "empty"));
            assert JSONObject.parsed == n + 2 : "summary must scan the history once";
            assert summary.size() == 3 && summary.get("empty") == 0;
            assert summary.get(Captures.OWNER_MUSIC) == 1 : "lost player behind " + n + " radio rows";
            assert summary.get("radio") == Math.min(n, 2000);
            JSONObject.parsed = 0;
            assert Captures.counts(List.of("radio")).get("radio") == Math.min(n, 2000);
            assert JSONObject.parsed == (n < 2000 ? n + 2 : 2000) : "scan beyond all requested limits";
            Captures.Loaded radio = Captures.load(() -> of("radio"));
            assert radio.items.size() == Math.min(n, 2000);
            assert radio.items.get(0).line.equals("channel" + (n - 1));
            assert Captures.asText(Captures.load(() -> of(Captures.OWNER_MUSIC)).items).equals("player\n");
            assert Captures.asText(Captures.load(() -> Check::removed).items).equals("gone\n");
            assert Captures.remove(radio, radio.items);
            assert Files.readString(history).equals(prefix + (n > 2000 ? "channel0:radio\n" : ""));
        }
        System.out.println("PASS history: 1999, 2000, 2001 competing rows, counts, export and exact clear");
        Path file = Path.of(Captures.FILE);
        String data = "player\r\nsource:music\nmodule:music:radio\nother:radio\n";
        Files.writeString(file, data);
        Captures.Loaded snap = Captures.load(() -> it -> true);
        var counts = Captures.counts(List.of("radio", "music", Captures.OWNER_MUSIC));
        assert counts.get(Captures.OWNER_MUSIC) == 1 : "player mixed with module";
        assert counts.get("music") == 2 && counts.get("radio") == 1;
        List<Captures.Item> songs = new ArrayList<>(), module = new ArrayList<>();
        for (Captures.Item it : snap.items) {
            assert !removed(it);
            if (of(Captures.OWNER_MUSIC).test(it)) songs.add(it);
            if (of("music").test(it)) module.add(it);
        }
        assert Captures.asText(songs).equals("player\n");
        assert Captures.asText(module).equals("module\nsource\n");
        installed.remove("music");
        for (Captures.Item it : snap.items) assert removed(it) == module.contains(it);
        Files.writeString(file, "later\n", StandardOpenOption.APPEND);
        assert Captures.remove(snap, module);
        assert Files.readString(file).equals("player\r\nother:radio\nlater\n");
        Files.writeString(file, data);
        assert Captures.remove(snap, songs);
        assert Files.readString(file).equals(data.substring(data.indexOf("source")));
    }
}
""".replace('ID_PATTERN', pattern).replace('METHODS', methods).replace('ORPHAN', orphan)
with tempfile.TemporaryDirectory() as work:
    java = Path(work) / 'Check.java'
    source = captures[captures.index('import java.io.File;'):]
    java.write_text(source[:source.index('/**')] + fixture + source[source.index('final class Captures {'):].replace('"/data/misc/abyss/out"', '"."'))
    subprocess.run(['javac', '--release', '17', java.name], cwd=work, check=True)
    subprocess.run(['java', '-ea', 'Check'], cwd=work, check=True)
