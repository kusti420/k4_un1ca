#!/usr/bin/env bash
# Every way out of DnsThread.run() must let the posted "close sockets" message run: finish() is followed by
# quitSafely(), never quit(). Usage: run.sh [decoded semwifi-service.jar folder]. NO_PATCH=1 skips the patch (must fail).
set -euo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
rel=com/samsung/android/server/wifi/wcm/DnsThread.smali
APKTOOL_DIR=$tmp
jar=$tmp/system/framework/semwifi-service.jar
mkdir -p "$jar/smali/$(dirname "$rel")"
DECODE_APK() { :; }
LOG() { :; }
ABORT() { echo "ABORT: $*"; exit 1; }
if [[ -n "${1:-}" ]]; then
    src=("$1"/smali*/"$rel")
    [[ ${#src[@]} == 1 && -f "${src[0]}" ]] || { echo "INCOMPLETE: no DnsThread.smali in $1"; exit 2; }
    cp "${src[0]}" "$jar/smali/$rel"
else
    {
        echo '.method public run()V'
        for _ in 1 2 3; do
            echo '    invoke-virtual {v0}, Lcom/samsung/android/server/wifi/wcm/DnsThread$DnsPingerHandler;->finish()V'
            echo '    invoke-virtual {v13}, Landroid/os/HandlerThread;->quit()Z'
            echo '    invoke-virtual {v13}, Landroid/os/HandlerThread;->interrupt()V'
        done
        echo '.end method'
    } > "$jar/smali/$rel"
fi
if [[ -z "${NO_PATCH:-}" ]]; then
    ( source "$here/customize.sh" )
    cp "$jar/smali/$rel" "$tmp/once"
    ( source "$here/customize.sh" ) > /dev/null
    cmp "$tmp/once" "$jar/smali/$rel" || { echo "FAIL: second run changes the file"; exit 1; }
fi
python3 - "$jar/smali/$rel" << 'PYEOF'
import re, sys
body = re.search(r"^\.method public run\(\)V\n.*?^\.end method", open(sys.argv[1]).read(), re.M | re.S).group(0)
ends = re.findall(r"HandlerThread;->(quit\w*)\(\)Z", body)
finish = body.count("DnsPingerHandler;->finish()V")
bad = [e for e in ends if e != "quitSafely"]
if bad or not finish or len(ends) != finish:
    sys.exit("FAIL: %d finish(), ends %s: pending socket close is thrown away" % (finish, ends))
print("PASS: %d exits close their sockets" % finish)
PYEOF
