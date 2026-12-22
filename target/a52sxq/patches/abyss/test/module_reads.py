"""Run the entry app's read guard against a real ModuleStore and check both UI exits."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[1] / "app/src"
app = src / "org/ichthys/abyss"
settings = (app / "ModuleSettingsActivity.java").read_text()
install = (app / "ModuleInstallActivity.java").read_text()
signature = "    static Map<String, Object> readForForm("
# Use the actual guard. Replay the original direct read when testing the pre-fix tree.
if signature in settings:
    start = settings.index(signature)
    method = settings[start:settings.index("\n    }", start)+6]
else:
    assert "mStore.readSettings(mSpec)" in settings
    method = signature + "ModuleStore store, ModuleSpec spec) { return store.readSettings(spec); }"

ui = (app / "ModuleUi.java").read_text()
start = ui.index("        Map<String, Object> values() {")
form = ui[start:ui.index("        /** Shows each field", start)]
trial = r"""
package org.ichthys.abyss;
import java.io.File;
import java.util.*;
import java.nio.file.*;
class ReadTrial {
    static final String TAG = "test";
    static class Log { static void w(String tag, String message, Throwable cause) {} }
    METHOD
    static class Input {
        String text;
        boolean isChecked() { return true; }
        String getText() { return text; }
        int indexOfChild(Object child) { throw new AssertionError(); }
        Object findViewById(int id) { throw new AssertionError(); }
        int getCheckedRadioButtonId() { throw new AssertionError(); }
    }
    static class Field {
        boolean unset;
        ModuleSpec.Setting s;
        Input edit, toggle, group;
        List<Input> checks;
        List<String> groupValues;
    }
    List<Field> mFields = new ArrayList<>();
    FORM
    public static void main(String[] args) throws Exception {
        ModuleStore store = new ModuleStore(new File(args[0]));
        ModuleSpec spec = ModuleSpec.parse(
            "{ id = \"trial\"; name = \"Trial\"; version = \"1.0.0\"; api = 1; runtime = \"pure\"; "
            + "category = \"music\"; about = \"Test\"; menu = \"menu.nix\"; "
            + "settings.enabled = { type = \"bool\"; label = \"Enabled\"; default = false; }; "
            + "settings.note = { type = \"text\"; label = \"Note\"; default = \"note\"; }; }",
            Set.of("abyss-app.nix", "menu.nix"),
            p -> "{ menu = 1; start = \"s\"; screens.s = { items = [ { label = \"A\"; goto = \"s\"; } ]; }; }",
            Set.of());
        Path file = store.settingsFile(spec.id).toPath();
        if (!readForForm(store, spec).isEmpty()) throw new AssertionError("fresh settings");
        Files.createDirectories(file.getParent());
        Files.writeString(file, "ENABLED=true\n");
        var perms = Files.getPosixFilePermissions(file);
        try {
            Files.setPosixFilePermissions(file, Set.of());
            if (!Files.isReadable(file) && readForForm(store, spec) != null)
                throw new AssertionError("unreadable file produced editable defaults");
        } finally {
            Files.setPosixFilePermissions(file, perms);
        }
        if (!Boolean.TRUE.equals(readForForm(store, spec).get("enabled"))
                || !"ENABLED=true\n".equals(Files.readString(file)))
            throw new AssertionError("saved choice lost");
        // A previous enum can share the new boolean's env key. Unknown values
        // must not masquerade as an explicit opt-out and defeat the new default.
        for (String invalid : List.of("auto", "0", "FALSE", "", "not-a-bool")) {
            Files.writeString(file, "ENABLED=" + invalid + "\n");
            if (readForForm(store, spec).containsKey("enabled"))
                throw new AssertionError("invalid boolean became a choice: " + invalid);
        }
        for (boolean choice : new boolean[]{true, false}) {
            for (String line : List.of("ENABLED=" + choice, "ENABLED= " + choice + " ",
                    " ENABLED = \"" + choice + "\" ", "ENABLED=\" " + choice + " \"")) {
                Files.writeString(file, line + "\n");
                if (!Boolean.valueOf(choice).equals(readForForm(store, spec).get("enabled")))
                    throw new AssertionError("lost saved boolean: " + line);
            }
        }
        String note = "  text=with \"quotes\" and $signs  ";
        store.save(null, spec, store.readSettings(spec), Map.of("note", note, "enabled", false), false, 1);
        if (!note.equals(readForForm(store, spec).get("note")))
            throw new AssertionError("quoted text changed");
        ReadTrial form = new ReadTrial();
        Field toggle = new Field(), field = new Field();
        toggle.s = spec.setting("enabled");
        toggle.toggle = new Input();
        field.s = spec.setting("note");
        field.edit = new Input();
        form.mFields.addAll(List.of(toggle, field));
        for (String value : List.of(note, "   ", "city", " city", "city ")) {
            store.save(null, spec, store.readSettings(spec),
                    Map.of("note", value, "enabled", false), false, 1);
            var before = readForForm(store, spec);
            field.edit.text = field.s.envValue(before.get("note"));
            store.save(null, spec, before, form.values(), false, 2);
            var after = readForForm(store, spec);
            if (!value.equals(after.get("note")) || !Boolean.TRUE.equals(after.get("enabled")))
                throw new AssertionError("switch changed note [" + value + "] to [" + after.get("note") + "]");
        }
        field.edit.text = "";
        if (!"".equals(form.draft().get("note")) || form.values().containsKey("note"))
            throw new AssertionError("clear must reset on save and stay empty in draft");
        store.save(null, spec, store.readSettings(spec), form.values(), false, 3);
        if (!"note".equals(readForForm(store, spec).get("note"))) throw new AssertionError("reset");
        field.s = new ModuleSpec.Setting();
        field.s.type = "number";
        field.s.key = "count";
        field.edit.text = " 42 ";
        if (!Long.valueOf(42).equals(form.values().get("count"))
                || !" 42 ".equals(form.draft().get("count"))) throw new AssertionError("numeric draft");
        Files.delete(file);
        Files.createDirectory(file);
        if (readForForm(store, spec) != null) throw new AssertionError("directory treated as missing");
    }
}
""".replace("METHOD", method).replace("FORM", form)
with tempfile.TemporaryDirectory() as tmp:
    java = Path(tmp) / "ReadTrial.java"
    java.write_text(trial)
    subprocess.run(["javac", "-J-XX:ActiveProcessorCount=1", "--release", "17", "-d", tmp,
                    *sorted((src / "com/android/internal/ichthys/config").glob("*.java")),
                    *(app / (n + ".java") for n in
                      ["ModuleStore", "ModuleSpec", "ModulePackage", "ModJson", "SshSig"]), java],
                   check=True)
    subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-cp", tmp,
                    "org.ichthys.abyss.ReadTrial", tmp], check=True)

for source, call, error in [
        (settings, "readForForm(mStore, mSpec)", "mod_unreadable"),
        (install, "ModuleSettingsActivity.readForForm(store, spec)", "refuse(")]:
    snippet = source[source.index(call):source.index("new ModuleUi.SettingsForm")]
    guard = snippet[snippet.index("if (start == null) {"):].split("}", 1)[0]
    assert error in guard and "return;" in guard
    assert "start);" in source[source.index("new ModuleUi.SettingsForm"):].splitlines()[0]
print("Abyss module settings: read error blocks save and update, defaults, saved choices and quoted text preserved")
