"""Replay slider speech and dialog labels under successive locale changes."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2]
pkg = 'com.android.systemui.samsung.quicksetting.shoal'
path = src / pkg.replace('.', '/')
slider = (path/'ShoalBrightnessSlider.java').read_text()
dialogs = (path/'ShoalColorDialogs.java').read_text()
shared = ['Eye comfort shield', 'Scheduled', 'On', 'Off']
spoken = ['auto', 'Display brightness', 'Brightness', 'Adaptive brightness',
          'Minimum brightness on', 'Minimum brightness off']
controls = ['Color temperature', 'Schedule settings', 'Extra dim', 'Intensity',
            'Dimmer', 'Brighter', 'Keep on after restart', 'Hold volume keys to toggle',
            'Extra dim settings', 'Done']
for source, labels in [(slider, shared + spoken), (dialogs, shared + controls)]:
    code = ''.join(line for line in source.splitlines() if not line.strip().startswith(('*', '/')))
    for label in labels:
        if source is slider and label == 'auto':
            continue  # checked below: the slider shows no "auto" text
        literal = '"' + label + '"'
        assert code.count(literal) == source.count('ShoalBrightnessLabels.text(' + literal + ')') > 0, label
assert slider.count('ShoalBrightnessLabels.text("On")') == 2
# The Eye comfort pill sits beside the auto-brightness pill: its text comes from ShoalSteps.nightPillText (StepsTest),
# never an "auto" literal, which read as auto brightness (9.3.236 owner report).
slider_code = ''.join(line for line in slider.splitlines() if not line.strip().startswith(('*', '/')))
assert '"auto"' not in slider_code, 'Eye comfort pill labelled "auto"'
assert 'ShoalSteps.nightPillText(nightMode)' in slider_code
assert slider.count('ShoalBrightnessLabels.text("Off")') == 2
for switch, name in [('onOff', 'title'), ('keep', 'keepLabel'), ('shortcut', 'shortcutLabel')]:
    assert f'{switch}.setContentDescription({name});' in dialogs
assert "refreshLabels();" in slider.split("void restyle() {")[1].split("\n    }")[0]
refresh = slider.split("private void refreshLabels() {")[1].split("\n    }")[0]
probe = '''package %s;
import java.util.Locale;
class Probe {
    static class Context {}
    Context getContext() { return new Context(); }
    CharSequence label, title, autoLabel, speech;
    Locale labelLocale;
    int nightUpdates, stateUpdates, pillUpdates, lastLabelPercent;
    void updateState() { stateUpdates++; }
    void updatePills() { pillUpdates++; }
    void setContentDescription(CharSequence text) { speech = text; }
    void applyNight() { nightUpdates++; }
    String string(Context c, String key, String fallback) {
        return key.equals("accessibility_brightness") ? "stock-" + Locale.getDefault() : fallback;
    }
    void refreshLabels() { %s }

    public static void main(String[] args) {
        Probe instance = new Probe();
        int changes = 0;
        for (String tag : "en-US tr-TR ja-JP ar-EG de-AT es-MX ru-RU fr-FR it-IT en-GB".split(" ")) {
            Locale.setDefault(Locale.forLanguageTag(tag));
            instance.lastLabelPercent = 62;
            instance.refreshLabels();
            instance.refreshLabels();
            // a language change also rewrites the percent: the spoken state, the floor pill and the drawn value
            if (instance.stateUpdates != changes || instance.pillUpdates != changes
                    || instance.lastLabelPercent != (changes == 0 ? 62 : -1)) throw new AssertionError("percent " + tag);
            if (!instance.speech.equals("stock-" + Locale.getDefault())
                    || !instance.title.equals(ShoalBrightnessLabels.text("Brightness"))
                    || !instance.autoLabel.equals(ShoalBrightnessLabels.text("Adaptive brightness"))
                    || instance.nightUpdates != changes++) throw new AssertionError(tag);
            for (String label : args) System.out.println(ShoalBrightnessLabels.text(label));
        }
    }
}''' % (pkg, refresh)
with tempfile.TemporaryDirectory() as tmp:
    script = Path(tmp)/'Probe.java'
    script.write_text(probe)
    subprocess.run(['javac', '-encoding', 'UTF-8', '-d', tmp, path/'ShoalBrightnessLabels.java', script], check=True)
    labels = shared + spoken + controls + ['unknown']
    rows = subprocess.check_output(['java', '-cp', tmp, pkg+'.Probe', *labels], text=True).splitlines()
    n = len(labels)
    assert len(rows) == 10*n
    for i, status in enumerate(['Scheduled', 'Planlı', '予定', 'مجدول', 'Geplant', 'Programado', 'По расписанию', 'Programmé', 'Scheduled', 'Scheduled']):
        values = rows[i*n:(i+1)*n]
        assert values[1] == status and values[-1] == 'unknown'
        if i in (0, 8, 9):
            assert values == labels
        else:
            # French says "auto" for "auto"; every other label is translated.
            assert all(a.strip() and (a != b or (i, b) == (7, 'auto')) for a,b in zip(values[:-1], labels))
            assert len(set(values)) == n
print('PASS slider and dialog wiring, 20 labels and unknown key across 10 locale changes')
