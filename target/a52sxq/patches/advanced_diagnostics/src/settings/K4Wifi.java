package com.samsung.android.settings.extended.ui;

import android.content.Context;
import android.net.wifi.WifiConfiguration;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import java.util.List;
import java.util.TreeSet;

/** Export worker only: Wi-Fi as it is now, as fixed words and counts. No network name, BSSID or
 * address is ever read into the report. Runs as Settings (system uid), which may list saved networks. */
final class K4Wifi {
    private K4Wifi() {}
    private static final String UNKNOWN = "unknown";

    static void summary(Context c, StringBuilder out) {
        WifiManager wifi = null;
        try { wifi = c.getSystemService(WifiManager.class); }
        catch (RuntimeException | LinkageError unavailable) { /* every line says unknown */ }
        String state = UNKNOWN, supplicant = UNKNOWN, speed = UNKNOWN;
        int current = -1;
        try {
            int raw = wifi.getWifiState();
            state = raw == 0 ? "disabling" : raw == 1 ? "off" : raw == 2 ? "enabling" : raw == 3 ? "on" : UNKNOWN;
        } catch (RuntimeException | LinkageError unavailable) { /* unknown */ }
        try {
            WifiInfo info = wifi.getConnectionInfo();
            supplicant = word(String.valueOf(info.getSupplicantState()));
            speed = speed(info.getLinkSpeed());
            current = info.getNetworkId();
        } catch (RuntimeException | LinkageError unavailable) { /* unknown */ }
        out.append("wifi_switch=").append(state).append('\n');
        out.append("wifi_supplicant=").append(supplicant).append('\n');
        out.append("wifi_link_speed=").append(speed).append('\n');
        saved(wifi,current,out);
    }

    private static void saved(WifiManager wifi, int current, StringBuilder out) {
        String disabled = UNKNOWN, reason = UNKNOWN;
        int temporary = 0, permanent = 0, unread = 0;
        TreeSet<String> reasons = new TreeSet<>();
        try {
            @SuppressWarnings("deprecation")
            List<WifiConfiguration> networks = wifi.getConfiguredNetworks();
            // An empty list is also what a refused caller gets.
            out.append("wifi_saved=").append(networks.size()).append('\n');
            for (WifiConfiguration network : networks) {
                try {
                    Object status = call(network,"getNetworkSelectionStatus");
                    int kind = (Integer) call(status,"getNetworkSelectionStatus");
                    String why = "none";
                    if (kind == 1 || kind == 2) {
                        why = reasonWord((Integer) call(status,"getNetworkSelectionDisableReason"),status);
                        if (kind == 1) temporary++; else permanent++;
                        reasons.add(why);
                    }
                    if (current >= 0 && network.networkId == current) {
                        disabled = kind == 0 ? "no" : kind == 1 ? "temporary" : kind == 2 ? "permanent" : UNKNOWN;
                        reason = why;
                    }
                } catch (ReflectiveOperationException | RuntimeException unavailable) { unread++; }
            }
        } catch (RuntimeException | LinkageError unavailable) {
            out.append("wifi_saved=unknown\n");
            return;
        }
        out.append("wifi_current_disabled=").append(current < 0 ? "no_current_network" : disabled).append('\n');
        out.append("wifi_current_disabled_reason=").append(current < 0 ? "no_current_network" : reason).append('\n');
        out.append("wifi_disabled_temporary=").append(temporary).append('\n');
        out.append("wifi_disabled_permanent=").append(permanent).append('\n');
        out.append("wifi_disabled_reasons=").append(reasons.isEmpty() ? "none" : String.join(",",reasons)).append('\n');
        if (unread > 0) out.append("wifi_saved_unread=").append(unread).append('\n');
    }

    private static Object call(Object target, String method) throws ReflectiveOperationException {
        return target.getClass().getMethod(method).invoke(target);
    }

    // The framework's own name for a reason, such as NETWORK_SELECTION_DISABLED_DHCP_FAILURE.
    private static String reasonWord(int reason, Object status) {
        try {
            return word(String.valueOf(status.getClass()
                    .getMethod("getNetworkSelectionDisableReasonString",int.class).invoke(null,reason))
                    .replace("NETWORK_SELECTION_",""));
        } catch (ReflectiveOperationException | RuntimeException unavailable) {
            return reason >= 0 && reason <= 999 ? "reason_"+reason : UNKNOWN;
        }
    }

    // Framework constants only: capitals, digits and underscores.
    static String word(String raw) {
        return raw != null && raw.matches("[A-Z][A-Z0-9_]{1,60}") ? raw.toLowerCase(java.util.Locale.ROOT) : UNKNOWN;
    }

    static String speed(int mbps) {
        return mbps <= 0 ? UNKNOWN : mbps < 10 ? "below_10" : mbps < 50 ? "10_to_49" : mbps < 200 ? "50_to_199" : "200_or_more";
    }
}
