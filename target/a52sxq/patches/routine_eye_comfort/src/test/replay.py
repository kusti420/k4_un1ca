from pathlib import Path
import tempfile,subprocess,re
here=Path(__file__).resolve().parent
# Catch a reverted listener hook even if the helper still passes in isolation.
patch = next(here.parent.parent.glob('0001-*.patch')).read_text()
header = patch.split('--- /dev/null', 1)[0]
for suffix, writers, readers in (
    ('', 5, 0), ('$3', 2, 0), ('$$ExternalSyntheticLambda3', 1, 0),
    ('$$ExternalSyntheticLambda4', 9, 0), ('$1', 0, 1), ('$$ExternalSyntheticLambda0', 0, 5),
):
    filename = '/EyeComfortRoutineActivity' + suffix + '.smali'
    sections = [chunk for chunk in header.split('+++ b/')[1:] if chunk.split('\n', 1)[0].endswith(filename)]
    if len(sections) != 1:
        raise ValueError(f'missing or duplicate {filename}')
    edits = [line for line in sections[0].splitlines() if line.startswith('+    invoke-static {')]
    receiver = 'p1' if suffix == '$1' else 'p0'
    for method, count in (('preview', writers), ('draftInt', readers)):
        calls = [line for line in edits if f'EyeComfortPreview;->{method}(' in line]
        if len(calls) != count or any('{' + receiver + ', ' not in line for line in calls):
            raise ValueError(f'{filename} expected {count} {method} calls via {receiver}')

gate = """+    invoke-static {p0, p1}, Lcom/samsung/android/settings/display/bixbyroutines/EyeComfortPreview;->previewSwitch(Lcom/samsung/android/settings/display/bixbyroutines/EyeComfortRoutineActivity;Z)Z
+    move-result v0
+    if-nez v0, :routine_confirmed
+    return-void
+    :routine_confirmed

     new-instance v0, Landroid/content/Intent;"""
if header.count(gate) != 1:
    raise ValueError('missing confirmed switch gate before the service request')

with tempfile.TemporaryDirectory() as d:
    f=Path(d)/'EyeComfortPreview.java'
    f.write_text(re.sub(r'^(?:package |import android\.).*?;','',(here.parent/'EyeComfortPreview.java').read_text(),flags=re.M))
    subprocess.run(['javac','-d',d,here/'Probe.java',f],check=True)
    subprocess.run(['java','-cp',d,'Probe'],check=True)
