#!/usr/bin/env bash
set -eu
SRC_DIR=$(realpath "$(dirname "$0")/../../../../..")
root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT
source <(sed -n '/^SAVE_OTA_ZIP()/,/^)/p' "$SRC_DIR/scripts/utils/install_utils.sh")
LOG() { :; }
LOGE() { echo "$*" >&2; }
EVAL() { eval "$1"; }
PUBLIC_KEY_PATH="${1:-}/aosp_testkey.x509.pem"
PRIVATE_KEY_PATH="${1:-}/aosp_testkey.pk8"
python3 - "$root/sample.zip" <<'PY'
import sys, zipfile, subprocess
with zipfile.ZipFile(sys.argv[1], 'w') as archive:
    archive.writestr('META-INF/com/google/android/updater-script',
        'update_dynamic_partitions(package_extract_file("dynamic_partitions_op_list"));\n'
        'block_image_update(map_partition("vendor"), package_extract_file("vendor.transfer.list"), "vendor.new.dat.br", "vendor.patch.dat");')
    archive.writestr('dynamic_partitions_op_list', 'remove_all_groups\nadd_group group 8192\nadd vendor group\nresize vendor 4096\n')
    archive.writestr('vendor.transfer.list', '4\n1\n0\n0\nnew 2,0,1\n')
    archive.writestr('vendor.new.dat.br', subprocess.check_output(['brotli','-c'], input=bytes(4096)))
    archive.writestr('fixture.bin', b'PAYLOAD_TEST')
    archive.writestr('vendor.patch.dat', b'')
    for entry in ['google/android/update-binary','android/metadata']:
        archive.writestr('META-INF/com/'+entry, b'fixture')
PY
# Out-of-order destinations are legal. Only deltas may leave gaps.
python3 -B - "$SRC_DIR/scripts/internal" <<'RANGES'
import io, sys
sys.path.insert(0, sys.argv[1])
from verify_ota_zip import check_full_groups, stream_sizes
# A pair can exceed its group even when each partition fits independently.
ops = [line.split() for line in ("remove_all_groups", "add_group group 8192",
       "add system group", "add vendor group", "resize system 4096", "resize vendor 4096")]
check_full_groups(ops, {"system": 1, "vendor": 1})
ops[1][2] = "4096"
try:
    check_full_groups(ops, {"system": 1, "vendor": 1})
except ValueError as exc:
    assert "exceeds capacity" in str(exc)
    print("PASS exact group limit and one-block overflow")
else:
    raise AssertionError("combined group overflow accepted")
data = (b'4\n3\n0\n0\nstash sha 2,0,1\nmove sha 2,4,5 1 2,0,1\n'
        b'zero 2,1,2\nerase 2,2,3\nnew 2,3,4\nfree sha\n')
assert stream_sizes(io.BytesIO(data), 5) == (4096, 0)
# Every destination is covered but a new partition has no old blocks.
for command in (b'move sha 2,0,1 1 2,1,2', b'bsdiff 0 128 abc def 2,0,1 1 2,1,2',
                b'imgdiff 0 128 abc def 2,0,1 1 2,1,2', b'stash sha 2,1,2\nnew 2,0,1',
                b'new 2,0,1\nfree sha'):
    listing = b'4\n2\n0\n0\n' + command + b'\nnew 2,1,2\n'
    stream_sizes(io.BytesIO(listing), 2)
    try:
        stream_sizes(io.BytesIO(listing), 2, True)
    except ValueError as exc:
        assert 'source' in str(exc), exc
    else:
        raise AssertionError(f'full partition accepted {command!r}')
print("PASS source operations limited to existing partitions")
try:
    stream_sizes(io.BytesIO(b'4\n1\n0\n0\nnew 2,0,1\n'), 5, True)
except ValueError:
    print("PASS unchanged gap allowed only in delta")
else:
    raise AssertionError("incomplete full partition accepted")
RANGES
failed=0
check() {
    local mode=$1 expected=$2 actual=ok
    local dir="$root/$kind $mode"
    TMP_DIR=$dir/work
    mkdir -p "$TMP_DIR"
    TARGET_ZIP=$dir/target.zip
    SOURCE_ZIP=$dir/source.zip
    OUTPUT_FILE=$dir/result.zip
    DEBUG=true
    ROM_IS_OFFICIAL=false
    cp "$root/sample.zip" "$TMP_DIR/rom.zip"
    printf original > "$OUTPUT_FILE"
    case $mode in
        missing) OUTPUT_FILE=$dir/missing/result.zip;;
        directory) rm "$OUTPUT_FILE"; mkdir "$OUTPUT_FILE";;
        target) TARGET_ZIP=$OUTPUT_FILE;;
        link) ln "$OUTPUT_FILE" "$TARGET_ZIP";;
        scratch) OUTPUT_FILE=$TMP_DIR/output.zip; printf original > "$OUTPUT_FILE";;
        incomplete) zip -qd "$TMP_DIR/rom.zip" META-INF/com/android/metadata;;
        delta-omit|delta-remove-write|delta-remove-core|delta-duplicate|delta-no-size|delta-late-add|delta-unknown|delta-valid-remove|missing-group|wrong-group|repeat-group|repeat-add|late-reset|too-small|late-add|unknown-op|same-layout|same-full|same-update|same-empty|early-full|early-grow|late-shrink|wrong-direction|wrong-size|valid-shrink|missing-ops|valid-delta|omitted|wrong-map|wrong-patch|double|no-op|missing-core|overlap|overflow|hole|count|missing-resize|empty-data|empty-patch|short|long|bad-br|patch-overrun|raw-short|bad-range)
            python3 - "$TMP_DIR/rom.zip" "$mode" <<'PYZIP'
import sys, zipfile, subprocess
path, mode = sys.argv[1:]
with zipfile.ZipFile(path) as archive:
    entries = {name: archive.read(name) for name in archive.namelist()}
script = 'META-INF/com/google/android/updater-script'
ops = 'dynamic_partitions_op_list'
if mode.startswith('delta-'):
    entries['build_info.txt'] = b'device=a52sxq\nincremental=1796920354\n'
    entries[ops] = {
        'delta-omit': b'# Grow partition system from 4096 to 8192\nresize system 8192\n',
        'delta-remove-write': b'remove vendor\n',
        'delta-remove-core': b'remove system\n',
        'delta-duplicate': b'remove system_ext\nremove system_ext\n',
        'delta-no-size': b'add vendor group\n',
        'delta-late-add': b'# Grow partition vendor from 0 to 4096\nresize vendor 4096\nadd vendor group\n',
        'delta-unknown': b'resizee vendor 4096\n',
        'delta-valid-remove': b'remove system_ext\n',
    }[mode]
elif mode == 'missing-group':
    entries[ops] = entries[ops].replace(b'add_group group 8192\n', b'')
elif mode == 'wrong-group':
    entries[ops] = entries[ops].replace(b'add vendor group', b'add vendor missing')
elif mode == 'repeat-group':
    entries[ops] += b'add_group group 8192\n'
elif mode == 'repeat-add':
    entries[ops] += b'add vendor group\n'
elif mode == 'late-reset':
    entries[ops] += b'remove_all_groups\n'
elif mode == 'too-small':
    entries[ops] = entries[ops].replace(b'group 8192', b'group 2048')
elif mode == 'late-add':
    entries[ops] = entries[ops].replace(b'add vendor group\n', b'') + b'add vendor group\n'
elif mode == 'unknown-op':
    entries[ops] += b'bad_operation vendor\n'
elif mode.startswith('same-'):
    entries[ops] = b'# Unchanged dynamic partition layout\n' if mode != 'same-empty' else b''
    entries['build_info.txt'] = b'device=a52sxq\nincremental=1796920354\n'
    if mode == 'same-full':
        entries['build_info.txt'] = b'device=a52sxq\nincremental=0\n'
    if mode != 'same-update':
        entries[script] = entries[script].splitlines()[1]
elif mode in ('early-full', 'early-grow', 'late-shrink', 'wrong-direction', 'wrong-size', 'valid-shrink'):
    if mode in ('valid-shrink', 'late-shrink'):
        entries[ops] = b'# Shrink partition vendor from 8192 to 4096\nresize vendor 4096\n'
    elif mode == 'wrong-direction':
        entries[ops] = b'# Grow partition vendor from 8192 to 4096\nresize vendor 4096\n'
    elif mode == 'wrong-size':
        entries[ops] = b'# Grow partition vendor from 4096 to 12288\nresize vendor 8192\n'
    elif mode == 'early-grow':
        entries[ops] = b'# Grow partition vendor from 4096 to 8192\nresize vendor 8192\n'
    if mode in ('early-full', 'early-grow', 'valid-shrink'):
        entries[script] = b'\n'.join(reversed(entries[script].splitlines()))
elif mode == 'missing-ops':
    del entries[ops]
    entries[script] = entries[script].splitlines()[1]
elif mode == 'valid-delta':
    entries[ops] = b'# Grow partition vendor from 4096 to 8192\nresize vendor 8192\n'
    entries['build_info.txt'] = b'device=a52sxq\nincremental=1\n'
elif mode == 'omitted':
    entries[ops] += b'add system group\nresize system 4096\n'
elif mode == 'wrong-map':
    entries[script] = entries[script].replace(b'map_partition("vendor")', b'map_partition("system")')
elif mode == 'wrong-patch':
    entries['system.patch.dat'] = b'patch'
    entries['system.transfer.list'] = entries['vendor.transfer.list']
    entries[script] = entries[script].replace(b'vendor.patch.dat', b'system.patch.dat')
elif mode == 'double':
    entries[script] += entries[script].splitlines()[1]
elif mode == 'no-op':
    entries[script] = entries[script].splitlines()[1]
elif mode == 'missing-core':
    entries['build_info.txt'] = b'device=a52sxq\nincremental=0\n'
elif mode == 'overlap':
    entries['vendor.transfer.list'] += b'erase 2,0,1\n'
elif mode == 'overflow':
    entries['vendor.transfer.list'] = b'4\n1\n0\n0\nnew 2,1,2\n'
elif mode == 'hole':
    entries['dynamic_partitions_op_list'] = entries['dynamic_partitions_op_list'].replace(b'4096', b'8192')
elif mode == 'missing-resize':
    entries['dynamic_partitions_op_list'] = b'remove_all_groups\nadd_group group 8192\nadd vendor group\n'
elif mode == 'count':
    entries['vendor.transfer.list'] = b'4\n2\n0\n0\nnew 2,0,1\n'
elif mode in ('short','long'):
    size = 4095 if mode == 'short' else 4097
    entries['vendor.new.dat.br'] = subprocess.check_output(['brotli','-c'], input=bytes(size))
elif mode == 'bad-br':
    entries['vendor.new.dat.br'] = entries['vendor.new.dat.br'][:-1]
elif mode == 'bad-range':
    entries['vendor.transfer.list'] = b'4\n1\n0\n0\nnew 4,0,1\n'
elif mode == 'raw-short':
    del entries['vendor.new.dat.br']
    entries['vendor.new.dat'] = bytes(4095)
    script = 'META-INF/com/google/android/updater-script'
    entries[script] = entries[script].replace(b'.dat.br', b'.dat')
elif mode == 'patch-overrun':
    entries['vendor.patch.dat'] = bytes(128)
    entries['dynamic_partitions_op_list'] = b'# Grow partition vendor from 4096 to 8192\nresize vendor 8192\n'
    entries['vendor.transfer.list'] = b'4\n2\n0\n0\nnew 2,0,1\nbsdiff 1 128 abc def 2,1,2 1 2,0,1\n'
elif mode == 'empty-data':
    entries['vendor.new.dat.br'] = b''
else:
    entries['dynamic_partitions_op_list'] = b'# Grow partition vendor from 4096 to 8192\nresize vendor 8192\n'
    entries['vendor.transfer.list'] = b'4\n2\n0\n0\nnew 2,0,1\nbsdiff 0 128 abc def 2,1,2 1 2,0,1\n'
with zipfile.ZipFile(path, 'w') as archive:
    for name, data in entries.items():
        archive.writestr(name, data)
PYZIP
            ;;
        no-data) zip -qd "$TMP_DIR/rom.zip" vendor.new.dat.br;;
        no-list) zip -qd "$TMP_DIR/rom.zip" vendor.transfer.list;;
        no-patch) zip -qd "$TMP_DIR/rom.zip" vendor.patch.dat;;
        damage) sed -i 's/PAYLOAD_TEST/PAYLOAD_FAIL/' "$TMP_DIR/rom.zip";;
        duplicate) python3 -c 'import sys,zipfile; zipfile.ZipFile(sys.argv[1],"a").writestr("vendor.patch.dat",b"duplicate")' "$TMP_DIR/rom.zip";;
        official) ROM_IS_OFFICIAL=true;;
        source) SOURCE_ZIP=$OUTPUT_FILE;;
        corrupt) printf partial > "$TMP_DIR/rom.zip";;
        signing|empty|partial|real) DEBUG=false;;
    esac
    if (
        signapk() {
            case $mode in
                signing|official) printf partial > "$5"; return 1;;
                empty) : > "$5";;
                partial) printf partial > "$5";;
                real) command signapk "$@";;
            esac
        }
        source "$root/finish"
    ); then
        if [[ ! -f $OUTPUT_FILE ]] || ! unzip -tq "$OUTPUT_FILE" >/dev/null 2>&1; then actual=false-success; fi
    else
        actual=reject
        if [[ $mode != missing && $mode != directory ]] && ! printf original | cmp -s - "$OUTPUT_FILE"; then actual=clobbered; fi
    fi
    if compgen -G "$dir/.ota-*" >/dev/null; then actual=leak; fi
    echo "$kind $mode expected=$expected actual=$actual"
    if [[ $actual != "$expected" ]]; then failed=1; fi
}
for kind in full incremental; do
    sed '1,/7z a -tzip -mx=3/d' "$SRC_DIR/scripts/internal/build_${kind}_ota_zip.sh" > "$root/finish"
    test -s "$root/finish"
    check debug ok
    check same-layout ok
    check valid-delta ok
    check delta-valid-remove ok
    check valid-shrink ok
    for scenario in delta-omit delta-remove-write delta-remove-core delta-duplicate delta-no-size delta-late-add delta-unknown missing-group wrong-group repeat-group repeat-add late-reset too-small late-add unknown-op missing directory target link scratch incomplete same-full same-update same-empty early-full early-grow late-shrink wrong-direction wrong-size missing-ops omitted wrong-map wrong-patch double no-op missing-core overlap overflow hole count missing-resize short long bad-br patch-overrun raw-short bad-range empty-data empty-patch no-data no-list no-patch damage duplicate corrupt signing official empty partial; do check "$scenario" reject; done
    if [[ $kind == incremental ]]; then check source reject; fi
    if [[ $# -gt 0 ]]; then check real ok; fi
done
exit "$failed"
