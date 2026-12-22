"""Both Wi-Fi consumers must honor a disabled switch left behind by migration."""
import fw_rescue as fw
import retry_budget as dp


def check():
    originals = (dp.MOCK, fw.MOCK)
    failures = []
    for old, current, expected in (
        ("", "", "enabled"), ("1", "", "enabled"), ("0", "", "off"),
        ("", "0", "off"), ("1", "0", "off"), ("0", "1", "enabled"),
        ("error", "", "unknown"), ("error", "0", "off"), ("error", "1", "enabled"),
    ):
        legacy = "exit 1" if old == "error" else f'echo "{old}"; exit 0'
        props = f'''    getprop)
        case "$1" in
            persist.sys.k''4.wifiwatch) {legacy} ;;
            persist.sys.wifi_dp_watchdog) echo "{current}"; exit 0 ;;
        esac
'''
        for mod, mock in zip((dp, fw), originals):
            assert mock.count("    getprop)\n") == 1
            mod.MOCK = mock.replace("    getprop)\n", props)
        events, calls = dp.simulate(dp.WATCHDOG, "net_wifi", 60)
        states, notices, _ = fw.replay("combined", fw.STUCK, end=760, source=fw.RESCUE.read_text())
        if expected == "enabled":
            ok = calls == ["50 connectivity reevaluate 143", "50 wifi disable", "53 wifi enable"] and len(notices) == 1
        else:
            ok = not calls and not notices and events[-1][1] == expected and states[-1] == expected
        print(old, current, expected, events, calls, states, len(notices))
        if not ok:
            failures.append((old, current))
    dp.MOCK, fw.MOCK = originals
    assert not failures, failures


if __name__ == "__main__":
    check()
