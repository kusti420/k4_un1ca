"""Run the details row against a listed module with incomplete metadata."""
from pathlib import Path
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parent
ui = (root.parent / "app/src/org/ichthys/abyss/ModuleSettingsActivity.java").read_text()
sample = (root / "module_reads.py").read_text()
manifest = sample.split("ModuleSpec.parse(")[1].split(",\n")[0].replace("trial", "radio-test")
menu = sample.split("p -> ")[1].split(",\n")[0]
expr = next(line.strip().rstrip(",") for line in ui.splitlines()
            if 'mMod.install.get("tree_sha256")' in line)
helper = ""
if "private static String treePreview(" in ui:
    start = ui.index("private static String treePreview(")
    helper = ui[start:ui.index("\n    }", start)+6]
trial = """
package org.ichthys.abyss;
import java.io.*;
import java.util.*;
import java.nio.file.*;
import static org.ichthys.abyss.ModuleStoreRace.*;
class Details {
    HELPER
    public static void main(String[] args) throws Exception {
        Files.createDirectory(Path.of("root"));
        ModuleStore db = new ModuleStore(new File("root"));
        db.install(pkg(false), spec("1"), Map.of("station","a"), "touch", null, 1, null);
        Path record = new File(db.get(ID).dir, "install.json").toPath();
        Path tree = record.getParent().resolve("tree");
        Files.writeString(tree.resolve("abyss-app.nix"), MANIFEST);
        Files.writeString(tree.resolve("menu.nix"), MENU);
        var fields = new LinkedHashMap<>(db.get(ID).install);
        String valid = "abcd1234".repeat(8);
        for (Object value : new Object[]{valid, "a".repeat(15), null, "", "a".repeat(16),
                                          "x".repeat(64), 123, "a".repeat(65)}) {
            if (value == null) fields.remove("tree_sha256");
            else fields.put("tree_sha256", value);
            String data = ModJson.write(fields);
            Files.writeString(record, data);
            var mMod = db.get(ID);
            mMod.spec();
            String preview = EXPR;
            String expected = valid.equals(value) ? valid.substring(0, 16) : "?";
            if (!preview.equals(expected) || db.list().size() != 1 || !Files.readString(record).equals(data))
                throw new AssertionError(preview);
        }
        System.out.println("Module details: valid preview and seven incomplete or invalid records passed");
    }
}
"""
with tempfile.TemporaryDirectory() as work:
    src = Path(work) / "Details.java"
    src.write_text(trial.replace("HELPER", helper).replace("EXPR", expr)
                   .replace("MANIFEST", manifest).replace("MENU", menu))
    subprocess.run(["javac", "-J-XX:ActiveProcessorCount=1", "--release", "17", "-cp",
                    sys.argv[1], "-d", sys.argv[1], src], check=True)
    subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-cp", sys.argv[1],
                    "org.ichthys.abyss.Details"], cwd=work, check=True)
