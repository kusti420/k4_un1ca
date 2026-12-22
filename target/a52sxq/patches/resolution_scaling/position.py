"""Install the adapter only on the named SoundAssistant preference file."""
from pathlib import Path
import shutil
import sys

def install(root):
    path, = root.glob('smali*/android/app/ContextImpl.smali')
    text = path.read_text()
    signature = '.method public whitelist getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;'
    start = text.index(signature)
    end = text.index('.end method', start)
    body = text[start:end]
    tail = '''    invoke-virtual {p0, v1, p2}, Landroid/app/ContextImpl;->getSharedPreferences(Ljava/io/File;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0'''
    new = '''    invoke-virtual {p0, v1, p2}, Landroid/app/ContextImpl;->getSharedPreferences(Ljava/io/File;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string/jumbo v2, "volumestar_preference"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :k4_volume_raw

    invoke-static {p0, v1}, Landroid/app/VolumePosition;->wrap(Landroid/content/Context;Landroid/content/SharedPreferences;)Landroid/content/SharedPreferences;

    move-result-object v1

    :k4_volume_raw
    return-object v1'''
    if body.count(new) != 1:
        if (body.count(tail) != 1 or '.locals 3\n' not in body or
                'VolumePosition;' in text or ':k4_volume_raw' in body):
            raise ValueError('unexpected ContextImpl preference dispatch')
        text = text[:start] + body.replace(tail, new) + text[end:]
    src = Path(__file__).parent / 'smali/android/app'
    files = sorted(src.glob('VolumePosition*.smali'))
    if len(files) != 3 or ' wrap(' not in (src/'VolumePosition.smali').read_text():
        raise ValueError('regenerate VolumePosition')
    for prior in root.glob('smali*/android/app/VolumePosition*.smali'):
        if prior.parent != path.parent or prior.name not in {f.name for f in files}:
            raise ValueError(f'conflicting class {prior}')
    for f in files:
        shutil.copyfile(f, path.parent/f.name)
    path.write_text(text)

if __name__ == '__main__':
    install(Path(sys.argv[1]))
