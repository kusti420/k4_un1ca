#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export PYTHONDONTWRITEBYTECODE=1
out="${1:-${SRC_DIR:-$(cd ../../../.. && pwd)}/out}"
if [[ $# == 0 && ! -d "$out" ]]; then out="$HOME/agents/claude-handoff/oneui9-205-private/out"; fi
test -s "$out/tools/bin/apktool.jar" || { echo "Missing apktool input"; exit 2; }
tmp=$(mktemp -d)
trap 'rm -r "$tmp"' EXIT
timeout 120 javac --release 11 -d "$tmp" src/ui/History.java test/HistoryTest.java src/ui/Geometry.java test/GeometryTest.java
timeout 120 java -cp "$tmp" com.android.systemui.k4.HistoryTest
timeout 120 java -cp "$tmp" com.android.systemui.k4.GeometryTest
python3 -B test/test_activity.py
# Keep the unittest progress stream separate from JVM startup diagnostics.
# Verify the exact number of launches too. A missing run cannot drop a banner.
host_suite() {
    local log="$tmp/jvm.stderr"
    python3 -B "$1" 2>"$log" | sed -E 's/^Ran ([0-9]+) tests in [0-9.]+s$/Ran \1 tests in host JVM/' || {
        cat "$log" >&2
        return 1
    }
    python3 -B - "$log" "$2" <<'CHECK'
import os, re, sys
from pathlib import Path
options = os.environb.get(b'JAVA_TOOL_OPTIONS', b'')
expected = b''
resource = re.compile(rb'-XX:ActiveProcessorCount=[1-9][0-9]*|-Xmx[1-9][0-9]*[mMgG]|-XX:\+UseSerialGC')
if options and all(resource.fullmatch(part) for part in options.split(b' ')):
    expected = (b'Picked up JAVA_TOOL_OPTIONS: ' + options + b'\n') * int(sys.argv[2])
actual = Path(sys.argv[1]).read_bytes()
if actual != expected:
    sys.stderr.buffer.write(actual)
    sys.exit('unexpected host JVM diagnostics')
CHECK
}
host_suite test/test_report.py 1
host_suite test/test_triage.py 0
host_suite test/test_trace.py 14
bash test/test-boot.sh
python3 -B test/reports/score.py --self-test
for check in test_components.py test_words.py test_reset_cause.py test_last_lines.py test_state.py test_wake.py test_media.py test_failures.py test_art.py test_freeze.py test_wifi_export.py test_network.py test_data_cause.py test_sims.py test_radio.py test_moments.py test_flow.py test_inputs.py test_anr.py test_audio.py test_watch.py test_events.py test_persist.py test_paths.py test_session.py; do python3 -B "test/$check"; done
if [[ ${K4_BENCH:-0} == 1 ]]; then python3 -B test/bench_events.py; fi
timeout 120 javac --release 11 -d "$tmp" src/ui/K4{Rules,Catalog}.java test/{Replay,RulesTest}.java
timeout 120 java -cp "$tmp" com.android.systemui.k4.RulesTest
bash test/replay.sh "$tmp"
APKTOOL_JAR="$out/tools/bin/apktool.jar" src/build.sh --check
python3 -B test/check_patch.py "$out"
