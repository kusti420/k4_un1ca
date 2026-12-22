"""Run NetLog's ZIP writer on the host. Replace Android services and identifier lookups only."""
from pathlib import Path
import subprocess
import tempfile

root = Path(__file__).resolve().parents[1]
src = (root / "app/src/org/ichthys/abyss/NetLog.java").read_text()
src = src[:src.index("import android.")] + src[src.index("import java.io.BufferedReader;"):]
src = src[:src.index("    static boolean isOn(")] + src[src.index("    static String now("):]
src = src[:src.index("    static Pattern known(")] + """
    static Pattern known(Context c) {
        if (c.eraseDuringExport) clear(c);
        return null;
    }
    static class Context {
        boolean eraseDuringExport;
        File getCacheDir() { return new File("cache"); }
        File getFilesDir() { return new File("files"); }
    }
""" + src[src.index("    /** One zip of everything recorded"):]
src = src.replace("android.net.InetAddresses.isNumericAddress", "unusedAddress")
src = src[:src.rindex("}")] + """
    static boolean unusedAddress(String s) { throw new AssertionError(s); }
    static String read(File zip) throws IOException {
        try (java.util.zip.ZipFile z = new java.util.zip.ZipFile(zip)) {
            return new String(z.getInputStream(z.getEntry("main.log")).readAllBytes(), StandardCharsets.UTF_8);
        }
    }
    public static void main(String[] args) throws Exception {
        Context c = new Context();
        File log = new File(dir(c), "main.log");
        java.nio.file.Files.writeString(log.toPath(), "first");
        File first = export(c, "one");
        java.nio.file.Files.writeString(log.toPath(), "second");
        File second = export(c, "two");
        assert !first.equals(second) && first.isFile() : "previous share lost";
        assert read(first).trim().equals("first") && read(second).trim().equals("second");
        assert second.getName().matches("netlog-[0-9-]+[.]zip");
        first.setLastModified(System.currentTimeMillis() - 172800000L);
        File last = export(c, "three");
        assert !first.exists() && second.exists();
        for (int i = 0; i < 5; i++) last = export(c, "again");
        assert last.getParentFile().list().length == 3 && read(last).trim().equals("second");
        Locale.setDefault(Locale.US);
        assert displaySize(99L).equals("99 B");
        assert displaySize(1536L).equals("1.5 KiB");
        assert displaySize(1048576L).equals("1.0 MiB");
        Locale.setDefault(Locale.GERMANY);
        assert displaySize(1536L).equals("1,5 KiB");
        c.eraseDuringExport = true;
        try {
            export(c, "cancel");
            throw new AssertionError("export survived erase");
        } catch (IOException expected) {
            assert expected.getMessage().matches("Export cancell?ed");
        }
        assert !last.exists() && !log.exists();
    }
}
"""
with tempfile.TemporaryDirectory() as work:
    Path(work, "NetLog.java").write_text(src)
    subprocess.run(["javac", "-d", ".", "NetLog.java"], cwd=work, check=True)
    subprocess.run(["java", "-ea", "org.ichthys.abyss.NetLog"], cwd=work, check=True)
print("network log ZIP retention and erase passed")
