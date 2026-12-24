package com.android.systemui.k4;

/** The timeline's words, one list for the recorder (SystemUI, K4Events) and the export (Settings,
 * K4Report). They are compile-time constants: both APKs inline them and neither ships this class.
 * A word missing here is a lost line; test/test_words.py checks every writer and the PC reader. */
public final class K4Words {
    private K4Words() {}

    public static final String KEY = "standby_wifi|standby_why|standby|display|wifi_fw|wifi_dp|wifi_valid|wifi_restart|default_net|wifi_loss|"
            + "data_loss|data_cause|data_flow|sim[01]?_loss|mo_(sim|svc|radio|rej|sig)[01]|mo_(data|cause)[01]?|"
            + "mo_more_(data[01]?|(sim|svc|radio|rej)[01])|"
            + "log_(sim_error[01]|card[01]|radio[01]|radio_off[01]?|held[01]|sim_slots|modem|rild|read)|elapsed_ms|uptime_ms|suspend_ms|airplane|subscriptions|wifi|"
            + "wifi_network|data|sim[01]?|(radio|svc|ps|rej|pdn|rat|vrat)[01]|data_slot|data_on|screen|wake|call|battery|"
            + "sim_boot|wifi_off|wifi_rx|drain|charging|thermal|font_scale|rotation|tuning|touch_sensitivity|property|default_home|default_dialer|doze|"
            + "permission|abyss|dex|package_version|camera|hotspot|update|watch|status_icons|baseline|reboot|recorder";
    public static final String VALUE = "on|off|connected|disconnected|present|absent|interactive|active|idle|yes|no|partial|captive|cellular|"
            + "vpn|other|restarting|recovered|failed|low|normal|same|changed|good|bad|begin|end|ok|recovering|stuck|after_call|skipped|cut|"
            + "in|out|emergency|suspended|unavailable|none|charging|hotspot|call|audio|denied|(cause|reason|count)_[0-9]{1,6}(_ago_[0-9]{1,7})?|"
            + "(present|absent|error|on|off|unavailable|card_swap|sim_count_unreadable|cp_[a-z_]+|modem_[a-z_]+)_ago_[0-9]{1,7}|no_rx|unvalidated|level_([0-4]_ago_[0-9]{1,7}|unknown)_rat_([2-5]g|unknown)|"
            + "[2-5]g|wifi|unknown|[0-6]";
    // Keys whose value is a number: the two ends of a screen-on discharge interval (seconds, mAh, 0.1 C).
    public static final String COUNT_KEYS = "drain_s|drain_q0|drain_q1|drain_c0|drain_c1";
    // Keys with their own, narrower values.
    public static final String SCOPE_KEYS = "call_window|owner_foreground|camera_other|user_switch|"
            + "call_phase|audio_mode|mic_mute|comm_route|audio_gap";
    public static final String CALL_PHASE = "idle|ringing|offhook|unknown";
    public static final String AUDIO_MODE = "normal|ringtone|call|communication|other|unknown";
    public static final String MIC_MUTE = "on|off|unknown";
    public static final String COMM_ROUTE = "earpiece|speaker|wired|bluetooth|usb|other|none|unknown";
    public static final String AUDIO_GAP = "dropped|unknown";
    public static final String FLAG = "on|off|unknown";
    public static final String CAMERA = "active|observed_end|unknown";
    public static final String USER_SWITCH = "changed";
    // The freeze snapshot (K4Freeze): window and activity owners as words.
    public static final String FREEZE_KEYS = "freeze|freeze_(focus|input_focus|top|top[1-8]|top_more|consumers|resumed|transition)";
    private static final String OWNER = "launcher|recents|systemui|shade|statusbar|navbar|keyboard|wallpaper|bouncer|recents_input|pip_input|settings|camera|gallery|edge_panel|monitor|other";
    public static final String FREEZE_VALUE = "requested|saved|failed|yes|none|unavailable|idle|running|"
            + "(" + OWNER + ")_(full|part)_(focus|nofocus)_(overlay|window)|"
            + "(" + OWNER + "|pip)(_(" + OWNER + "|pip)){0,3}";
}
