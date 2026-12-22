#!/usr/bin/env python3
"""Exercise the actual Abyss provider and ledger parser on the host. Pass the module root."""
from pathlib import Path
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET


STUBS = {
    "android.content.ContentProvider": """
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
public abstract class ContentProvider {
    public abstract boolean onCreate();
    public abstract Bundle call(String method, String arg, Bundle in);
    public abstract Cursor query(Uri u, String[] p, String s, String[] a, String o);
    public abstract String getType(Uri u);
    public abstract Uri insert(Uri u, ContentValues v);
    public abstract int delete(Uri u, String s, String[] a);
    public abstract int update(Uri u, ContentValues v, String s, String[] a);
}""",
    "android.content.ContentValues": "public class ContentValues {}",
    "android.database.Cursor": "public interface Cursor {}",
    "android.net.Uri": "public class Uri {}",
    "android.os.Binder": """
public class Binder {
    public static int caller = 1000;
    public static int getCallingUid() { return caller; }
}""",
    "android.os.Process": """
public class Process {
    public static int uid = 1000;
    public static int myUid() { return uid; }
}""",
    "android.os.Bundle": """
public final class Bundle {
    public final java.util.Map<String,Object> fields = new java.util.HashMap<>();
    public void putLong(String key, long v) { fields.put(key, v); }
    public void putDouble(String key, double v) { fields.put(key, v); }
    public void putBoolean(String key, boolean v) { fields.put(key, v); }
    public long getLong(String key, long fallback) {
        Object v = fields.get(key);
        return v instanceof Long ? (Long)v : fallback;
    }
    public double getDouble(String key, double fallback) {
        Object v = fields.get(key);
        return v instanceof Double ? (Double)v : fallback;
    }
}""",
    "org.ichthys.abyss.Enter": """
final class Enter {
    static int reads;
    static String mode = "off";
    static String state() { reads++; return mode; }
}""",
}

TEST = r'''
import android.os.Bundle;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Map;

public class ProviderTest {
    static final BatteryProvider provider = new BatteryProvider();
    static final long day = 86400000L, midnight = 20000L * day;
    static int checks;

    static Bundle window(long from, long until) {
        Bundle in = new Bundle();
        in.putLong("start_ms", from);
        in.putLong("end_ms", until);
        return in;
    }

    static void denied(String label, String method, Bundle in) {
        int reads = Enter.reads;
        if (provider.call(method, null, in) != null || reads != Enter.reads)
            throw new AssertionError(label + " got access or read the ledger");
        checks++;
    }

    static void expect(String label, Bundle in, Double factor, double mah, long ms,
                       boolean partial, Double percent) {
        if (factor != null) in.putDouble("percent_per_mah", factor);
        Bundle got = provider.call("usage", null, in);
        Map<String,Object> wanted = new java.util.HashMap<>();
        wanted.put("mah", mah);
        wanted.put("duration_ms", ms);
        wanted.put("partial", partial);
        if (percent != null) wanted.put("percent", percent);
        if (got == null || !wanted.equals(got.fields))
            throw new AssertionError(label + " expected " + wanted + " got "
                    + (got == null ? null : got.fields));
        checks++;
    }

    static String row(long start, long duration, int mah) {
        return "{\"version\":1,\"start_ms\":" + start + ",\"duration_ms\":" + duration
                + ",\"measured_mah\":" + mah + ",\"parts\":{\"screen\":{\"mah\":" + mah + "}}}\n";
    }

    public static void main(String[] args) throws Exception {
        if (!provider.onCreate()) throw new AssertionError("provider unavailable");
        Bundle valid = window(midnight, midnight + day);
        for (int uid : new int[]{0, 1001, 101000}) {
            android.os.Binder.caller = uid;
            denied("caller " + uid, "usage", valid);
            android.os.Binder.caller = 1000;
            android.os.Process.uid = uid;
            denied("process " + uid, "usage", valid);
            android.os.Process.uid = 1000;
        }
        denied("null method", null, valid);
        denied("unknown method", "records", valid);
        denied("null extras", "usage", null);
        denied("missing both", "usage", new Bundle());
        Bundle one = new Bundle();
        one.putLong("end_ms", 5);
        denied("missing start", "usage", one);
        one = new Bundle();
        one.putLong("start_ms", 1);
        denied("missing end", "usage", one);
        denied("negative", "usage", window(-1, 1));
        denied("reversed", "usage", window(2, 1));
        denied("empty window", "usage", window(1, 1));
        expect("empty ledger", window(0, midnight), null, 0, 0, false, null);

        Path ledger = Path.of("energy.jsonl");
        String rows = row(midnight - 1000, 4000, 8) + row(midnight + 3000, 5000, 10);
        Files.writeString(ledger, rows);
        expect("yesterday", window(midnight-day, midnight), 0.125, 2, 1000, false, 0.3);
        expect("today", valid, 0.125, 16, 8000, false, 2.0);
        expect("both days", window(midnight-day, midnight+day), 0.125, 18, 9000, false, 2.3);
        expect("end exclusive", window(0, midnight-1000), 0.125, 0, 0, false, 0.0);
        expect("no stock scale", window(midnight, midnight+day), null, 16, 8000, false, null);
        for (double bad : new double[]{-1, Double.NaN, Double.POSITIVE_INFINITY, Double.NEGATIVE_INFINITY})
            expect("bad scale " + bad, valid, bad, 16, 8000, false, null);
        expect("stock scale", valid, 0.025, 16, 8000, false, 0.4);
        expect("no residual", valid, 0.0, 16, 8000, false, 0.0);
        expect("full", valid, 6.25, 16, 8000, false, 100.0);

        Files.writeString(ledger, rows + "{broken\n");
        expect("partial", valid, 0.125, 16, 8000, true, 2.0);
        Files.writeString(ledger, rows + row(midnight+7000, 2000, 4));
        expect("overlap", valid, 0.125, 18, 9000, true, 2.3);
        Files.writeString(ledger, rows);
        Path snapshot = Path.of("energy_live.json");
        Files.writeString(snapshot, row(midnight+3000, 5000, 99));
        expect("final wins", valid, 0.125, 16, 8000, false, 2.0);
        Files.writeString(snapshot, row(midnight+8000, 1000, 2));
        expect("interrupted", valid, 0.125, 18, 9000, false, 2.3);
        Enter.mode = "on";
        expect("live excluded", valid, 0.125, 16, 8000, false, 2.0);
        expect("cap", valid, 7.0, 16, 8000, false, 100.0);
        expect("finite factor overflow", valid, Double.MAX_VALUE, 16, 8000, false, 100.0);
        System.out.println("BatteryProvider.call: " + checks + " host checks passed");
    }
}
'''


def main(module):
    app = module / "app"
    manifest = ET.parse(app / "AndroidManifest.xml").getroot()
    android = "{http://schemas.android.com/apk/res/android}"
    providers = [p for p in manifest.findall("application/provider")
                 if p.get(android + "name") == ".BatteryProvider"]
    if (manifest.get(android + "sharedUserId") != "android.uid.system"
            or len(providers) != 1 or providers[0].get(android + "exported") != "false"
            or providers[0].get(android + "authorities") != "org.ichthys.abyss.energy"):
        raise SystemExit("Unexpected BatteryProvider manifest access or authority")
    src = app / "src/org/ichthys/abyss"
    provider = (src / "BatteryProvider.java").read_text()
    ledger = 'new File("/data/misc/abyss/out")'
    if provider.count(ledger) != 1:
        raise SystemExit("Expected exactly one BatteryProvider ledger path")
    with tempfile.TemporaryDirectory(prefix="abyss-provider-") as work:
        root = Path(work)
        for name, body in {**STUBS, "org.ichthys.abyss.ProviderTest": TEST}.items():
            package, cls = name.rsplit(".", 1)
            (root / (cls + ".java")).write_text(f"package {package};\n{body}\n")
        # Only the filesystem root changes. Compile the production parser and period logic as-is.
        (root / "BatteryProvider.java").write_text('new File(".")'.join(provider.split(ledger)))
        sources = [src / (name + ".java") for name in ("ModJson", "BatterySession", "BatteryPeriod")]
        subprocess.run(["javac", "-J-XX:ActiveProcessorCount=1", "-J-Xmx256m", "-d", ".",
                        *sources, *sorted(root.glob("*.java"))], cwd=root, check=True)
        subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-Xmx128m", "-cp", ".",
                        "org.ichthys.abyss.ProviderTest"], cwd=root, check=True)


if __name__ == "__main__":
    main(Path(sys.argv[1]).resolve())
