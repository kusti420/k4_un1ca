#!/usr/bin/env bash
# DmcService must not open a VaultKeeper client (5 s wait at every boot, see the patch), and every use of mVkm must be
# null-checked first. Arguments: [decoded services.jar dir]; default is the last decoded build in this checkout.
set -eu
HERE="$(cd "$(dirname "$0")/.." && pwd)"; TOP="$(cd "$HERE/../../../.." && pwd)"
SRC="${1:-${K4_SERVICES:-$TOP/out/target/a52sxq/apktool/system/framework/services.jar}}"
[ -f "$SRC/smali/com/android/server/DmcService.smali" ] || { echo "NOT TESTED: no decoded services.jar at $SRC"; exit 2; }
T="$(mktemp -d)"; trap 'rm -r -- "$T"' EXIT
mkdir -p "$T/smali/com/android/server"
cp "$SRC"/smali/com/android/server/DmcService*.smali "$T/smali/com/android/server/"
P="$HERE/smali/system/framework/services.jar/0001-DmcService-without-a-vault-client.patch"
if grep -q 'VaultKeeperManager;->getInstance' "$T"/smali/com/android/server/DmcService*.smali; then
    [ "${UNPATCHED:-0}" = 1 ] || patch -d "$T" -p1 -s -F0 < "$P"
fi
python3 - "$T"/smali/com/android/server/DmcService*.smali <<'PY'
import re,sys
bad=[];uses=0
for f in sys.argv[1:]:
    s=open(f).read()
    if 'VaultKeeperManager;->getInstance' in s: bad.append(f+': opens a VaultKeeper client')
    for m in re.findall(r'^\.method.*?^\.end method',s,re.M|re.S):
        L=[l.strip() for l in m.splitlines() if l.strip()]
        checked=False
        for i,l in enumerate(L):
            g=re.match(r'iget-object (\w+), \w+, Lcom/android/server/DmcService;->mVkm:',l)
            if g:
                uses+=1
                # the first instruction that touches the register must be the null check
                n=next((x for x in L[i+1:] if re.search(r'\b%s\b'%g[1],x)),'')
                if n.startswith('if-nez '+g[1]+','): checked=True
                elif not checked: bad.append('%s: unchecked mVkm in %s'%(f,L[0]))
if uses<4: bad.append('only %d uses of mVkm found, expected at least 4'%uses)
print('\n'.join(bad) or 'DmcService: no vault client, %d uses of mVkm null-checked'%uses)
sys.exit(bool(bad))
PY
