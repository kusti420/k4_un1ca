#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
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
from pathlib import Path
import xml.etree.ElementTree as ET
root=Path(sys.argv[1])
patches=Path.cwd().parent
def read(path):
    return (patches/path).read_text()
shared=patches.parents[2]/'unica/mods/settings/SecSettings.apk/res/values/strings.xml'
defaults={x.attrib['name']:x.text for x in ET.parse(shared).findall('string')
          if x.attrib['name'].startswith(('sec_ext_gpu_driver_', 'sec_ext_kernel_'))}
assert len(defaults)==85
keys=set(defaults)
for mod in ['aod_brightness_slider','hdr_brightness_toggle','pure_black_theme','hfr','recents_style','qs_ichthys_style']:
    script='settings.sh' if mod in ['recents_style','qs_ichthys_style'] else 'customize.sh'
    src=read(mod+'/'+script)
    for k in re.findall(r'^    \("((?:sec_ext_(?:shoal|slim_recents|aod_brightness|adaptive_delay|pure_black|hdr_brightness)|settings_aod_brightness)\w*)",\s*',src,re.M):
        if k.startswith('sec_ext_shoal_') and not k.endswith(('_title','_summary')):
            keys.update({k+'_title',k+'_summary'})
        else:
            keys.add(k)
volume=read('volume_ichthys/settings.sh')
volume_defaults=re.findall(r'^    \("(sec_ext_oneui6_volume_\w+)", "([^"]+)"\),$',volume,re.M)
assert sorted(k for k,_ in volume_defaults)==['sec_ext_oneui6_volume_summary','sec_ext_oneui6_volume_title']
for k,text in volume_defaults:
    assert volume.count('@string/'+k+'"')==1 and text.strip(), k
    defaults[k]=text
    keys.add(k)
assert len(keys)==154, sorted(keys)
assert 'ADAPTIVE_IDLE_CHOICES_MS="1000 1500 2000 2500 3000"' in read('hfr/customize.sh')
choices=read('aod_brightness_slider/customize.sh').split('CHOICES = (',1)[1].split('\n)',1)[0]
assert re.findall(r'\((\d+), "([^"]+)"\)',choices)==[
    ('0','Automatic'),('5','Automatic, brighter'),('1','Lowest'),('2','Low'),('3','Medium')]
driver={x.attrib['name']:[i.text for i in x] for x in ET.parse(shared.with_name('arrays.xml')).findall('string-array')}
assert driver['sec_ext_gpu_driver_values']==['530','530_55','849','863']
entries=driver['sec_ext_gpu_driver_entries']
assert entries==['V@0530.0 (stock, 2021)','V@0530.55.1 (stock, 2025)','V@0849.0 (Sep 2025, default)','V@0863.1 (Dec 2025)']
for lang in ['tr','ja','ar','de','ru','es']:
    xml=ET.parse(root/('values-'+lang)/'a52sxq_labels.xml')
    strings={x.attrib['name']:x.text for x in xml.findall('string')}
    names=[x.attrib['name'] for x in xml.findall('string')]
    assert len(strings)==len(names),(lang,'duplicate',{k for k in names if names.count(k)>1})
    assert set(strings)==keys,(lang,keys^set(strings))
    for k,text in volume_defaults:
        assert strings[k]!=text,(lang,k)
    title=strings['sec_ext_oneui6_volume_title']
    assert 'One UI' in title and 'IchthysOS' in title,lang
    for k,v in strings.items():
        assert v.strip(),(lang,k)
        expected=defaults.get(k,'%1$s' if k=='sec_ext_adaptive_delay_summary' else '')
        signature=r'%[0-9]+\$[sd]|%|\\n|/cache/recovery/[a-z.-]+|libGLESv2_adreno\.so|/vendor|lib64/|lib/'
        assert sorted(re.findall(signature,v))==sorted(re.findall(signature,expected)),(lang,k)
    assert '%1$s' in strings['sec_ext_adaptive_delay_summary']
    arrays={x.attrib['name']:[i.text for i in x] for x in xml.findall('string-array')}
    localized=arrays.pop('sec_ext_gpu_driver_entries')
    assert len(localized)==len(entries)
    for value,source in zip(localized,entries):
        assert value.split()[0]==source.split()[0] and value!=source and re.findall(r"20[0-9]{2}",value)==re.findall(r"20[0-9]{2}",source)
    assert len(xml.getroot())==157 and set(arrays)=={'sec_ext_aod_brightness_entries','sec_ext_adaptive_delay_entries'}
    assert all(len(a)==len(set(a))==5 and all(a) for a in arrays.values())
    if lang=='ar':
        assert arrays['sec_ext_adaptive_delay_entries']==['ثانية واحدة','1.5 ثانية','ثانيتان','2.5 ثانية','3 ثوانٍ']
        continue
    assert [float(re.search(r'[0-9.,]+',v).group().replace(',','.')) for v in arrays['sec_ext_adaptive_delay_entries']]==[1,1.5,2,2.5,3]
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
