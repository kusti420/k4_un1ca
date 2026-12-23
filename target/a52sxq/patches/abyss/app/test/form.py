"""Replay the settings activity's result and rotation paths without Android."""
from pathlib import Path
import subprocess
import tempfile

app = Path(__file__).resolve().parents[1] / "src/org/ichthys/abyss"
activity = (app / "ModuleSettingsActivity.java").read_text()
ui = (app / "ModuleUi.java").read_text()


def section(source, start, end):
    i = source.index(start)
    return source[i:source.index(end, i) + len(end)]


installer = (app / "ModuleInstallActivity.java").read_text()
result = section(installer, "setResult(RESULT_OK", ";")
callback = section(activity, "mPage.registerResult(Page.INSTALL_UPDATE", ");\n        Page.Group").split("\n        Page.Group")[0]
retain = "Object onRetainNonConfigurationInstance() { return null; }"
restore = ""
draft = ""
if "public Object onRetainNonConfigurationInstance()" in activity:
    retain = section(activity, "private static final class Draft", "public Object onRetainNonConfigurationInstance()")
    retain += section(activity, "public Object onRetainNonConfigurationInstance()", "\n    }").split("()", 1)[1]
    retain = retain.replace("@Override", "")
    restore = section(activity, "Object previous = getLastNonConfigurationInstance();", "mForm = new ModuleUi.SettingsForm").split("mForm =")[0]
    draft = section(ui, "Map<String, Object> draft()", "\n        }")

trial = """
import java.util.*;
class Trial {
    static final int RESULT_OK = -1;
    static final String EXTRA_ID = "id";
    static class ModuleSettingsActivity { static final String EXTRA_ID = Trial.EXTRA_ID; }
    static class Intent {
        Map<String,String> extras = new HashMap<>();
        Intent putExtra(String key,String value) { extras.put(key,value); return this; }
        String getStringExtra(String key) { return extras.get(key); }
    }
    static class Job { ModuleStore.Installed spec = new ModuleStore.Installed(); }
    void setResult(int code) { setResult(code,null); }
    void setResult(int code, Intent data) { mPage.handler.onResult(code,data); }
    void installed(String id) {
        Job job = new Job();
        job.spec.id = id;
        SEND_RESULT
    }
    static class Page {
        static final int INSTALL_UPDATE = 1;
        interface Result { void onResult(int code, Intent data); }
        Result handler;
        void registerResult(int request, Result result) { handler = result; }
    }
    static class ModuleStore {
        static class Installed {
            String id = "module", version = "1";
            String version() { return version; }
            Map<String,Object> install = new HashMap<>(Map.of("tree_sha256","a".repeat(64),"installed_at_ms",10L));
        }
    }
    static class Field {
        Field s = this;
        String key;
        record Edit(String getText) {}
        Edit edit;
        boolean isSecret() { return "secret".equals(key); }
        Field(String key, String edit) { this.key=key; this.edit=new Edit(edit); }
    }
    static class Form {
        List<Field> mFields = List.of(new Field("empty",""), new Field("number","1."),
                new Field("secret","hidden"));
        boolean enabled;
        Map<String,Object> values() { return new HashMap<>(Map.of("enabled",enabled)); }
        DRAFT
    }
    boolean mBusy;
    Map<String,Object> mBaseline = Map.of("enabled",false);
    Form mForm = new Form();
    Page mPage = new Page();
    ModuleStore.Installed mMod = new ModuleStore.Installed();
    Object last;
    boolean recreated;
    Object getLastNonConfigurationInstance() { return last; }
    void recreate() { recreated=true; }
    RETAIN
    void register() { CALLBACK }
    Map<String,Object> restore() {
        Map<String,Object> start = Map.of("enabled",false);
        RESTORE
        return start;
    }
    public static void main(String[] args) {
        Trial a = new Trial();
        a.register();
        a.mForm.enabled=true;
        a.installed("other");
        a.last=a.onRetainNonConfigurationInstance();
        if(a.recreated || a.mBusy || !Boolean.TRUE.equals(a.restore().get("enabled")))
            throw new AssertionError("unrelated install discarded draft");
        a.installed("module");
        if(!a.recreated || a.onRetainNonConfigurationInstance()!=null)
            throw new AssertionError("same revision reinstall retained draft");
        Trial t = new Trial();
        t.register();
        t.mForm.enabled=true;
        t.mPage.handler.onResult(0,null);
        if(t.recreated || !t.mForm.enabled) throw new AssertionError("cancel discarded draft");
        t.last=t.onRetainNonConfigurationInstance();
        if(!t.restore().equals(Map.of("enabled",true,"empty","","number","1.")))
            throw new AssertionError("rotation lost edits or leaked secret");
        t.mBaseline=Map.of("enabled",true);
        t.last=t.onRetainNonConfigurationInstance();
        if(!t.restore().equals(Map.of("enabled",false))) throw new AssertionError("stale draft");
        t.last=t.onRetainNonConfigurationInstance();
        t.mMod.id="other";
        if(!t.restore().equals(Map.of("enabled",false))) throw new AssertionError("different module");
        t.mMod.id="module";
        t.mMod.version="2";
        if(!t.restore().equals(Map.of("enabled",false))) throw new AssertionError("new version");
        t.mMod.version="1";
        t.mMod.install.put("tree_sha256","b".repeat(64));
        if(!t.restore().equals(Map.of("enabled",false))) throw new AssertionError("new schema");
        t.mMod.install.put("tree_sha256","a".repeat(64));
        t.mMod.install.put("installed_at_ms",11L);
        if(!t.restore().equals(Map.of("enabled",false))) throw new AssertionError("reinstall");
        t.mPage.handler.onResult(RESULT_OK,null);
        if(!t.recreated || t.onRetainNonConfigurationInstance()!=null)
            throw new AssertionError("successful update retained draft");
        System.out.println("Module draft cancellation, rotation and revision boundaries passed");
    }
}
""".replace("SEND_RESULT", result).replace("DRAFT", draft).replace("RETAIN", retain).replace("CALLBACK", callback).replace("RESTORE", restore)
with tempfile.TemporaryDirectory() as d:
    source = Path(d) / "Trial.java"
    source.write_text(trial)
    subprocess.run(["java", "-XX:ActiveProcessorCount=1", source], check=True)

# Exercise the real form, including binding and listeners. Programmatic initial
# checks happen before the user listener is attached, just as on Android.
spec = (app / "ModuleSpec.java").read_text()
# The sentences check() words, as they are in ModuleSpec; the form gets the English ones.
words = section(spec, "interface Words {", "\n    }") + "\n" + "\n".join(
    line for line in spec.splitlines() if line.startswith(("    static final Words ENGLISH", "    static final String "))) + "\n"
fields = """
import java.util.*;
import java.util.regex.Pattern;
class Fields {
    static class ModuleSpec {
        List<Setting> settings = new ArrayList<>();
        SETTING_CLASS
        FORMAT_METHOD
    }
    static class R {
        static class string { static int mod_no_settings, mod_on, mod_secret_not_set,
                mod_secret_later, mod_secret_honesty; }
        static class style { static int AbyssLabel; }
        static class color { static int abyss_text, abyss_dim; }
    }
    static class Context {
        int getColor(int id) { return id; }
        String getString(int id) { return ""; }
    }
    static class View {
        static int GONE=8, VISIBLE=0;
        static int generateViewId() { return 1; }
    }
    static class ViewGroup {
        Context getContext() { return new Context(); }
        void addView(Object v, int layout) {}
    }
    static ModuleSpec.Words words(Context c) { return ModuleSpec.ENGLISH; }
    static class TextView {
        Context getContext() { return new Context(); }
        String text="";
        void setText(Object t) { text=t.toString(); }
        void setTextColor(int c) {}
        void setTextSize(int unit, int size) {}
        void setVisibility(int visibility) {}
    }
    static class CompoundButton extends TextView {
        interface Listener { void changed(CompoundButton b, boolean checked); }
        Listener listener;
        boolean checked;
        boolean isChecked() { return checked; }
        void setChecked(boolean value) {
            if (value==checked) return;
            checked=value;
            if (listener!=null) listener.changed(this,value);
        }
        void setOnCheckedChangeListener(Listener l) { listener=l; }
    }
    static class Switch extends CompoundButton { Switch(Context c) {} }
    static class CheckBox extends CompoundButton { CheckBox(Context c) {} }
    static class RadioButton extends CompoundButton { RadioButton(Context c) {} void setId(int id) {} }
    static class RadioGroup {
        RadioGroup(Context c) {}
        void addView(Object v) {}
        void setOnCheckedChangeListener(java.util.function.BiConsumer<RadioGroup,Integer> l) {}
        int getCheckedRadioButtonId() { return -1; }
        Object findViewById(int id) { return null; }
        int indexOfChild(Object child) { return -1; }
    }
    static class EditText extends TextView {
        EditText(Context c) {}
        void setSingleLine(boolean v) {}
        void setInputType(int t) {}
        void setHint(Object hint) {}
        void setHintTextColor(int color) {}
        void setEnabled(boolean v) {}
        String getText() { return text; }
        void addTextChangedListener(TextWatcher watcher) {}
    }
    interface Editable {}
    interface TextWatcher {
        void beforeTextChanged(CharSequence a,int b,int c,int d);
        void onTextChanged(CharSequence a,int b,int c,int d);
        void afterTextChanged(Editable e);
    }
    static class InputType { static int TYPE_CLASS_TEXT, TYPE_TEXT_VARIATION_PASSWORD,
            TYPE_CLASS_NUMBER, TYPE_NUMBER_FLAG_DECIMAL, TYPE_NUMBER_FLAG_SIGNED, TYPE_TEXT_VARIATION_URI; }
    static class TypedValue { static int COMPLEX_UNIT_SP; }
    static void dim(ViewGroup parent,String text) {}
    static void text(ViewGroup parent,int style,String text,int size) {}
    static int lp(Context context,int size) { return size; }
    static TextView warn(ViewGroup parent,String text) { return new TextView(); }
    FORM_CLASS

    static int failures;
    static void check(ModuleSpec spec, SettingsForm form, String name,
                      Map<String,Object> expected, boolean valid) {
        SettingsForm restored=new SettingsForm(new ViewGroup(),spec,form.draft());
        for (SettingsForm f : List.of(form,restored)) {
            if (!expected.equals(f.values()) || f.validate()!=valid) {
                failures++;
                System.err.println(name+(f==form ? "" : " after rotation")
                        +" got "+f.values()+" valid="+f.validate());
            }
        }
    }
    public static void main(String[] args) {
        ModuleSpec spec=new ModuleSpec();
        ModuleSpec.Setting set=new ModuleSpec.Setting(), flag=new ModuleSpec.Setting();
        spec.settings.add(set);
        spec.settings.add(flag);
        set.type="set"; set.key="stations"; set.label="Stations"; set.optional=true; set.min=1.0;
        set.choices.add(new String[]{"a","A"});
        set.choices.add(new String[]{"b","B"});
        flag.type="bool"; flag.key="flag"; flag.label="Flag"; flag.optional=true;
        ViewGroup parent=new ViewGroup();
        SettingsForm f=new SettingsForm(parent,spec,Map.of());
        check(spec,f,"absent",Map.of(),true);
        f.mFields.get(1).toggle.setChecked(true);
        check(spec,f,"unrelated edit",Map.of("flag",true),true);
        f.mFields.get(1).toggle.setChecked(false);
        check(spec,f,"explicit off",Map.of("flag",false),true);
        f.mFields.get(0).checks.get(0).setChecked(true);
        check(spec,f,"selected",Map.of("stations",List.of("a"),"flag",false),true);
        Map<String,Object> selected=Map.of("stations",List.of("b"));
        f=new SettingsForm(parent,spec,selected);
        check(spec,f,"existing",selected,true);
        f.mFields.get(0).checks.get(1).setChecked(false);
        Map<String,Object> empty=Map.of("stations",List.of());
        check(spec,f,"cleared minimum",empty,false);
        set.min=0.0;
        check(spec,f,"allowed empty",empty,true);
        f=new SettingsForm(parent,spec,Map.of());
        f.mFields.get(0).checks.get(0).setChecked(true);
        f.mFields.get(0).checks.get(0).setChecked(false);
        check(spec,f,"explicit empty",empty,true);
        set.optional=false; set.min=1.0;
        check(spec,new SettingsForm(parent,spec,Map.of()),"required",empty,false);
        set.optional=true; set.def=List.of("a"); flag.def=true;
        check(spec,new SettingsForm(parent,spec,Map.of()),"defaults",
                Map.of("stations",List.of("a"),"flag",true),true);
        set.min=0.0;
        Map<String,Object> override=Map.of("stations",List.of(),"flag",false);
        check(spec,new SettingsForm(parent,spec,override),"override defaults",override,true);
        if (failures!=0) throw new AssertionError(failures+" form failures");
        System.out.println("Optional set and bool form values, validation and draft restoration passed");
    }
}
""".replace("SETTING_CLASS", words + section(spec, "static final class Setting {", "\n    }")).replace(
    "FORMAT_METHOD", section(spec, "static String fmt(Double d)", "\n    }")).replace(
    "FORM_CLASS", section(ui, "static final class SettingsForm {", "\n    }"))
with tempfile.TemporaryDirectory() as d:
    source = Path(d) / "Fields.java"
    source.write_text(fields)
    subprocess.run(["java", "-XX:ActiveProcessorCount=1", source], check=True)
