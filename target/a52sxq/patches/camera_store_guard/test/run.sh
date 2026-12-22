#!/usr/bin/env bash
# Replay the real guard with simulated package paths. No device or package access.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
sed "s|/system/priv-app/|$tmp/|g" camera_guard > "$tmp/guard"
mapfile -t rows < <(grep '^guard com\.' "$tmp/guard")
[[ ${#rows[@]} == 3 ]]
for row in "${rows[@]}"; do
    file=${row##* }
    mkdir -p "$(dirname "$file")"
    touch "$file"
done
pm() {
    case "$1" in
        path)
            [[ "$2" == "$changed" ]] || { echo "package:$SYS"; return; }
            case "$outcome" in
                outage|absent|unresolved) return 1 ;;
                empty) return 0 ;;
                partial) echo 'package:/data/app/test/base.apk'; return 1 ;;
                unexpected) echo 'package:/product/app/test/base.apk'; return ;;
                malformed) echo 'Error: package service unavailable'; return ;;
            esac
            if [[ -s "$tmp/calls" ]]; then
                case "$outcome" in
                    partial_verify) echo "package:$SYS"; return 1 ;;
                    restored) echo "package:$SYS"; return ;;
                    unknown) return 1 ;;
                esac
            fi
            if [[ "$outcome" == expanded ]]; then
                echo 'package:/mnt/expand/volume/app/test/base.apk'
            else
                echo 'package:/data/app/test/base.apk'
            fi
            echo 'package:/data/app/test/split.apk' ;;
        list)
            [[ "$*" == "list packages --user 0 $changed" ]] || return 88
            case "$outcome" in
                outage) return 1 ;;
                absent) return 0 ;;
                *) echo "package:$changed" ;;
            esac ;;
        uninstall-system-updates) echo "$2" >> "$tmp/calls"; return "$status" ;;
        *) exit 88 ;;
    esac
}
log() { echo "$*"; }
failed=0
for row in "${rows[@]}" 'guard unrelated other'; do
    read -r _ changed _ <<< "$row"
    for status in 0 1; do
        for outcome in restored expanded unchanged unknown partial_verify outage absent unresolved empty partial unexpected malformed; do
            : > "$tmp/calls"
            (set +o pipefail; source "$tmp/guard") > "$tmp/result"
            if [[ "$changed" == unrelated ]]; then
                [[ ! -s "$tmp/calls" && ! -s "$tmp/result" ]]
                continue
            fi
            case "$outcome" in
                restored|expanded|unchanged|unknown|partial_verify) [[ $(cat "$tmp/calls") == "$changed" ]] ;;
                *) if [[ -s "$tmp/calls" ]]; then
                       echo "$changed $outcome unexpected rollback"
                       failed=$((failed+1))
                   fi ;;
            esac
            case "$outcome" in
                restored) expected="removed the update of $changed" ;;
                unchanged|expanded) expected="could not remove the update of $changed" ;;
                absent) expected="$changed absent for user 0" ;;
                outage|unresolved|empty|partial|unexpected|malformed) expected="could not resolve $changed" ;;
                partial_verify|unknown) expected="could not verify removal of $changed" ;;
            esac
            if ! grep -Fq "$expected" "$tmp/result"; then
                echo "$changed status=$status expected=$outcome got $(cat "$tmp/result")"
                failed=$((failed+1))
            fi
        done
    done
done
[[ "$failed" == 0 ]]
echo '96 Store guard path and status combinations passed'
