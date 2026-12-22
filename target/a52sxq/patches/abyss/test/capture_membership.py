"""Count module scans in the real Advanced predicate and capture reader."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[1] / "app/src/org/ichthys/abyss"
sections = (src / "Sections.java").read_text()
rows = (src / "CapturesRows.java").read_text()
start = sections.index("new CapturesRows(p, ", sections.index("static void advanced("))
predicate = sections[start + len("new CapturesRows(p, "):sections.index(", true)", start)]
field, = [line for line in rows.splitlines() if line.endswith(" mFilter;")]
reader = (src / "Captures.java").read_text()
start = reader.index("    static Loaded load(")
method = reader[start:reader.index("    /** One JSON line", start)]
assert rows.count("Captures.load(mFilter)") == 2  # refresh and export
start = sections.index("    private static java.util.Set<String> installedIds()")
lookup = sections[start:sections.index("\n    }", start)+6]
music = next(line for line in reader.splitlines() if "static final String OWNER_MUSIC =" in line)
test = r"""
import java.util.*;
import java.util.function.*;
import java.io.*;
import java.nio.*;
import java.nio.charset.*;
import java.nio.file.*;
class Membership {
    static class Captures {
        MUSIC_DECL
        static final String FILE = "history", TAG = "";
        static final int MAX_SHOWN = 2000;
        record Item(String owner) {}
        record Loaded(byte[] source, List<Item> items, boolean error) {}
        static Item parse(String raw, int start, int end) { return new Item(raw); }
        METHOD
    }
    static class Log {
        static void w(String tag, String message, Throwable... t) { throw new AssertionError(message); }
    }
    static class ModuleStore {
        static final String ROOT = "";
        static int scans;
        static boolean present = true, unreadable;
        record Installed(String id) {}
        ModuleStore(File root) {}
        List<Installed> list() {
            scans++;
            if (unreadable) throw new IllegalStateException();
            return present ? List.of(new Installed("radio")) : List.of();
        }
    }
    LOOKUP
    FIELD
    Membership() { mFilter = PREDICATE; }
    List<Captures.Item> filter(List<Captures.Item> all) throws IOException {
        Files.write(Path.of(Captures.FILE), all.stream().map(Captures.Item::owner).toList());
        return Captures.load(mFilter).items;
    }
    void check(int n, int expect) throws IOException {
        ModuleStore.scans = 0;
        var all = new ArrayList<Captures.Item>();
        all.add(new Captures.Item(Captures.OWNER_MUSIC));
        all.add(new Captures.Item("removed"));
        all.addAll(Collections.nCopies(n, new Captures.Item("radio")));
        var result = filter(all);
        System.out.println(n + " records, scans=" + ModuleStore.scans + ", shown=" + result.size());
        if (result.size() != Math.min(expect + 1, 2000)
                || (expect < 2000 && !result.get(expect).owner.equals("removed"))
                || result.stream().anyMatch(x -> x.owner.equals(Captures.OWNER_MUSIC)))
            throw new AssertionError("incorrect capture membership");
        if (ModuleStore.scans != 1) throw new AssertionError("repeated module scan");
    }
    public static void main(String[] args) throws IOException {
        var page = new Membership();
        page.check(2000, 0);
        ModuleStore.present = false;
        page.check(100, 100);
        ModuleStore.present = true;
        page.check(1, 0);
        ModuleStore.unreadable = true;
        page.check(1999, 1999);
        page.check(2000, 2000);
        ModuleStore.scans = 0;
        if (!page.filter(List.of()).isEmpty() || ModuleStore.scans != 0)
            throw new AssertionError("empty input");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / "Membership.java"
    path.write_text(test.replace("MUSIC_DECL", music).replace("FIELD", field).replace("PREDICATE", predicate)
                    .replace("METHOD", method).replace("LOOKUP", lookup))
    subprocess.run(["java", str(path)], cwd=tmp, check=True)
