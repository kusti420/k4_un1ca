#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cat > "$tmp/stock.xml" <<'XML'
<SysNodes>
    <SysNode Idx="0x2" Node="/sys/module/msm_performance/parameters/cpu_max_freq" />
    <SysNode Idx="0x3" Node="/sys/module/msm_performance/events/cpu_hotplug" />
    <SysNode Idx="0x5" Node="/sys/module/msm_performance/parameters/inst" />
</SysNodes>
XML
python3 -B hotplug.py "$tmp/stock.xml"
python3 -B fuse_passthrough.py
python3 -B top_app_share.py
