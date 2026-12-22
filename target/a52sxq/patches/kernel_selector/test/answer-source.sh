#!/bin/bash
# Keep the host-tested dispatch diagnostics in the actual packaged ELF.
set -eu
cd "$(dirname "$0")/../aroma"
sha256sum --status -c SHA256SUMS
for receipt in 'page=welcome action=ready' 'page=kernel action=ready' \
    'page=%s action=next source=%s key=%d' 'action=option source=touch row=%d' \
    'action=option source=key row=%d key=%d' 'mode=volkey action=select source=%s'; do
    grep -aFq "K4 AROMA $receipt" aroma_installer-arm64 || {
        echo "Missing AROMA diagnostic $receipt" >&2
        exit 1
    }
done
awk '/^viewbox\(/{welcome=NR} /^selectbox\(/{kernel=NR}
     /write\("\/tmp\/k4-kernel-choice"/{answer=NR; n++}
     END{exit !(welcome && welcome < kernel && kernel < answer && n == 1)}' aroma-config
