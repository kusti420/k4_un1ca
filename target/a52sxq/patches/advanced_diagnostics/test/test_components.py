"""apply.py refuses a component it declares whose class it does not install. A declared class
that is missing stops the whole app at start: "Unable to get provider". No SDK or phone."""
import importlib.util
import re
import shutil
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parents[1]


def module(root):
    spec = importlib.util.spec_from_file_location('k4_apply', root/'apply.py')
    loaded = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(loaded)
    return loaded


with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)/'module'
    root.mkdir()
    for name in ('apply.py', 'K4ReportProvider.smali'):
        shutil.copy(HERE/name, root/name)
    shutil.copytree(HERE/'generated', root/'generated')
    apply = module(root)
    apply.inventory()
    declared = re.findall(r'<(?:activity|receiver|provider|service) android:name="([^"]+)"',
                          apply.PROVIDER+apply.PAGE)
    assert {apply.ACTIVITY, apply.BOOT, apply.RADIO, apply.REPORT,
            'com.android.systemui.k4.K4Diagnostics'} <= set(declared), declared
    listing = root/'generated/sha256.txt'
    for name in declared:
        part = 'ui' if name.startswith('com.android.systemui.') else 'settings'
        path = part+'/'+name.replace('.', '/')+'.smali'
        smali = root/('K4ReportProvider.smali' if name == apply.REPORT else 'generated/'+path)
        kept, lines = smali.read_bytes(), listing.read_text()
        smali.unlink()
        listing.write_text(''.join(line for line in lines.splitlines(True) if not line.endswith('  '+path+'\n')))
        try:
            apply.inventory()
        except ValueError as refused:
            assert name in str(refused), f'{name} refused for another reason: {refused}'
        else:
            raise AssertionError(f'{name} is declared without its class and was accepted')
        smali.write_bytes(kept)
        listing.write_text(lines)
    apply.inventory()
print(f'components: {len(declared)} declared, each refused without its class')
