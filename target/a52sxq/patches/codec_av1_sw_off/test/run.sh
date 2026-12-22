#!/usr/bin/env bash
# No device needed. Pass a decoded framework class to exercise the exact ROM input.
set -eu
MODPATH="$(cd "$(dirname "$0")/.." && pwd)"
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
WORK_DIR="$T/work"
APKTOOL_DIR="$T/apktool"
jar="$APKTOOL_DIR/system/framework/framework.jar"
media="$jar/smali_classes3/android/media"
file="$media/MediaCodecList.smali"
xml="$WORK_DIR/product/etc/media_codecs_c2.xml"
mkdir -p "$media" "$(dirname "$xml")" "$WORK_DIR/system/system/apex"
touch "$WORK_DIR/system/system/apex/com.google.android.media.swcodec_compressed.apex"
cp "${1:-$MODPATH/test/fixture.txt}" "$file"
LOG() { echo "$*"; }
ABORT() { echo "$*" >&2; exit 1; }
DECODE_APK() { [[ "$*" == "system system/framework/framework.jar" ]] || exit 1; }
DELETE_FROM_WORK_DIR() { [[ "$*" == "product etc/media_codecs_c2.xml" ]] || exit 1; rm "$xml"; }
SET_METADATA() { :; }
EVAL() { eval "$1"; }
apply_module() { ( source "$MODPATH/customize.sh" ); }
apply_module
[[ ! -e "$xml" ]] || ABORT "global XML still disables native AVIF"
python3 -I - "$file" <<'PYTHON'
"""Replay the inserted discovery instructions over native names and an alias."""
from pathlib import Path
import re
import sys

source = Path(sys.argv[1]).read_text()
assert source.count('sget-object p1, Landroid/media/MediaCodecList;->sDiscoveryCodecInfos:') == 1
assert source.count('sget-object p1, Landroid/media/MediaCodecList;->sRegularCodecInfos:') == 1
assert 'sget-object v0, Landroid/media/MediaCodecList;->sAllCodecInfos:' in source
assert 'findCodecByName(Ljava/lang/String;)I' in source
assert 'aget-object p0, v0, p0' in source
assert ':goto_1\n    add-int/lit8 v4, v4, 0x1' in source
begin = source.index('invoke-virtual {v3, v5}')
end = source.index('invoke-virtual {v5}, Landroid/media/MediaCodecInfo;->makeRegular()')
steps = [s.strip() for s in source[begin:end].splitlines() if s.strip()]
for register, field in [(2, 'Regular'), (3, 'All'), (8, 'Discovery')]:
    start = source.index(f'invoke-virtual {{v{register}, v1}}, Ljava/util/ArrayList;->toArray')
    assert source.index(f'->s{field}CodecInfos:', start) < source.index('monitor-exit', start)
    assert source.index('sput-object', start) == source.index(
        f'sput-object v1, Landroid/media/MediaCodecList;->s{field}CodecInfos:', start)

dav = 'c2.android.av1-dav1d.decoder'
gav = 'c2.android.av1.decoder'
native = ['c2.qti.avc.decoder', dav, 'c2.android.av1.encoder', gav, 'alias',
          'c2.qti.vp9.decoder', 'c2.qti.av1.decoder', 'special']
lists = {2: [], 3: [], 8: []}
for name in native:
    canonical = dav if name == 'alias' else name
    for s in steps:
        add = re.fullmatch(r'invoke-virtual \{v(3|8), v5\}, Ljava/util/ArrayList;->add\(Ljava/lang/Object;\)Z', s)
        if add:
            lists[int(add[1])].append(name)
        elif s == 'invoke-virtual {v5}, Landroid/media/MediaCodecInfo;->getCanonicalName()Ljava/lang/String;':
            result = canonical
        elif s == 'move-result-object v6':
            v6 = result
        elif s.startswith('const-string/jumbo v7, '):
            v7 = s.split('"')[1]
        elif s == 'invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z':
            result = v7 == v6
        elif s == 'move-result v7':
            v7 = result
        elif s == 'if-nez v7, :goto_1':
            if v7:
                break
        else:
            raise AssertionError(s)
    else:
        if name != 'special':
            lists[2].append(name)
assert lists[3] == native
assert lists[8] == [native[i] for i in [0, 2, 5, 6, 7]]
assert lists[2] == lists[8][:-1]
print('Native indices preserved, discovery filtered, hardware and encoder retained')
PYTHON
cp "$file" "$T/applied"
cp "${2:-$MODPATH/test/legacy.txt}" "$xml"
apply_module
cmp "$file" "$T/applied"
[[ ! -e "$xml" ]] || ABORT "stale override survived"
echo '<!-- codec_av1_sw_off foreign -->' > "$xml"
if apply_module; then ABORT "accepted foreign override"; fi
grep -q foreign "$xml"
rm "$xml"
sed -i 's/sDiscoveryCodecInfos/sBroken/g' "$file"
if apply_module; then ABORT "accepted partial patch"; fi
cp "${1:-$MODPATH/test/fixture.txt}" "$file"
sed -i 's/\.locals 8/.locals 10/g' "$file"
if apply_module; then ABORT "accepted changed registers"; fi
rm "$WORK_DIR/system/system/apex/com.google.android.media.swcodec_compressed.apex"
cp "${1:-$MODPATH/test/fixture.txt}" "$file"
if apply_module; then ABORT "accepted missing swcodec"; fi
echo 'codec_av1_sw_off tests passed'
