#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
python3 -B test/summary_fit.py
python3 -B test/pin_name.py
resource=system/priv-app/SecSettings/SecSettings.apk/res
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
export APKTOOL_DIR=$scratch MODPATH=$PWD
mkdir -p "$scratch/$resource/values"
DECODE_APK() { [[ $1 == system && $2 == system/priv-app/SecSettings/SecSettings.apk ]]; }
ABORT() { echo "$*" >&2; exit 1; }
source customize.sh
source customize.sh
python3 - "$scratch/$resource" <<'PY'
import re,sys
sys.dont_write_bytecode=True
from pathlib import Path
import xml.etree.ElementTree as ET
root=Path(sys.argv[1])
patches=Path.cwd().parent
def read(path):
    return (patches/path).read_text()
repo=patches.parents[2]
sys.path.insert(0,str(Path.cwd()/'test'))
import keys
defaults,arrays,translated,unknown=keys.collect(repo)
assert not unknown,('referenced but never defined',unknown)
assert not set(keys.EXEMPT)-set(defaults)-set(arrays),('stale exemption',set(keys.EXEMPT)-set(defaults)-set(arrays))
wanted=keys.required(defaults,arrays,translated)
signature=r"%(?:[0-9]+\$)?[-0-9.]*[sdf]|%%|%|\\n|https?://[\w./?=&-]+|/cache/recovery/[a-z.-]+|libGLESv2_adreno\.so|/vendor|lib64/|lib/"
def tags(node):
    return sorted((c.tag,sorted(c.attrib.items())) for c in node.iter() if c is not node)
shared=ET.parse(repo/keys.SHARED/'values/strings.xml')
markup={x.attrib['name']:tags(x) for x in shared.findall('string')}
problems=[]
for lang in keys.LANGS+keys.PARTIAL:
    path=root/('values-'+lang)/'a52sxq_labels.xml'
    if not path.exists():
        problems.append('%s: no pack, %d untranslated: %s'%(lang,len(wanted[lang]),' '.join(sorted(wanted[lang]))))
        continue
    xml=ET.parse(path).getroot()
    names=[x.attrib['name'] for x in xml]
    assert len(set(names))==len(names),(lang,'duplicate',{k for k in names if names.count(k)>1})
    missing,extra=wanted[lang]-set(names),set(names)-wanted[lang]
    if missing and lang in keys.PARTIAL:
        print('%s: %d texts stay English: %s'%(lang,len(missing),' '.join(sorted(missing))))
    elif missing:
        problems.append('%s: %d untranslated: %s'%(lang,len(missing),' '.join(sorted(missing))))
    if extra:
        problems.append('%s: %d keys nobody adds, or another module translates: %s'%(lang,len(extra),' '.join(sorted(extra))))
    for node in xml:
        k=node.attrib['name']
        if k not in wanted[lang]:
            continue
        if node.tag=='string':
            v=''.join(node.itertext())
            assert k in defaults and v.strip(),(lang,k)
            assert not re.search(r"""(?<!\\)['"]""",v) or (v.startswith('"') and v.endswith('"')),(lang,k,'unescaped quote')
            assert sorted(re.findall(signature,v))==sorted(re.findall(signature,defaults[k])),(lang,k,'placeholders',v)
            assert tags(node)==markup.get(k,[]),(lang,k,'markup')
        else:
            items=[i.text for i in node]
            assert node.tag=='string-array' and len(items)==len(arrays[k]) and all(items),(lang,k)
            assert len(set(items))==len(set(arrays[k])),(lang,k,'two list entries read the same')
installed=re.findall(r'for lang in (.+); do',Path('customize.sh').read_text())[0].split()
if sorted(installed)!=sorted(keys.LANGS+keys.PARTIAL):
    problems.append('customize.sh installs only %s'%installed)
problems+=map(str,keys.copies(repo,defaults)+keys.java_gaps(repo))
assert not problems,'untranslated or surplus keys\n'+'\n'.join(problems)

# Properties of particular texts.
for lang in keys.LANGS+keys.PARTIAL:
    xml=ET.parse(root/('values-'+lang)/'a52sxq_labels.xml')
    strings={x.attrib['name']:x.text for x in xml.findall('string')}
    found={x.attrib['name']:[i.text for i in x] for x in xml.findall('string-array')}
    for k in ('sec_ext_oneui6_volume_title','sec_ext_oneui6_volume_summary'):
        assert strings[k]!=defaults[k],(lang,k)
    title=strings['sec_ext_oneui6_volume_title']
    assert 'One UI' in title and 'IchthysOS' in title,lang
    for value,source in zip(found['sec_ext_gpu_driver_entries'],arrays['sec_ext_gpu_driver_entries']):
        assert value.split()[0]==source.split()[0] and value!=source and re.findall(r"20[0-9]{2}",value)==re.findall(r"20[0-9]{2}",source)
    delays=found['sec_ext_adaptive_delay_entries']
    if lang=='ar':
        assert delays==['ثانية واحدة','1.5 ثانية','ثانيتان','2.5 ثانية','3 ثوانٍ']
        continue
    assert [float(re.search(r'[0-9.,]+',v).group().replace(',','.')) for v in delays]==[1,1.5,2,2.5,3]
PY
# An earlier patch must not be overwritten when its resource file differs.
collision="$scratch/$resource/values-tr/a52sxq_labels.xml"
echo other > "$collision"
if (source customize.sh) 2>/dev/null; then
    echo "Unexpectedly accepted a conflicting translation" >&2
    exit 1
fi
grep -qx other "$collision"
echo 'Settings locale resources passed'
