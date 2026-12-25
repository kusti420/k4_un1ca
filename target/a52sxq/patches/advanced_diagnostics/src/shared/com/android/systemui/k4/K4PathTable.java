package com.android.systemui.k4;

/**
 * The actions whose path is recorded. Compile-time constant: both APKs inline it, no class ships.
 * One line per action: name | source | flags | steps in order.
 * Step: name:who delivers it:longest wait in ms while the phone is awake (0 = a person decides, never overdue)[:opt].
 * Sources: log (camera log, read once after camera use), boot (events log), ui (callbacks in SystemUI).
 * Limits are far above an ordinary try (a camera exposure alone may last 30 s): past one is a failure.
 * Flag detail: exported, never failed and never shown first: not every shot mode writes all its steps.
 */
public final class K4PathTable {
    private K4PathTable() {}
    public static final String TABLE =
        "text_scan|log||tap:person:0 request:camera_app:10000 sequence:camera_app:10000 accepted:camera_hal:10000"
        + " capture_started:camera_hal:60000 captured:camera_hal:60000 image_sent:camera_hal:60000"
        + " image_received:camera_app:30000 done:camera_app:30000\n"
        + "photo|log||request:person:0 sequence:camera_app:10000 accepted:camera_hal:10000"
        + " capture_started:camera_hal:60000 captured:camera_hal:60000 image_sent:camera_hal:60000"
        + " image_received:camera_app:30000 done:camera_app:30000\n"
        + "camera_hal|log|detail|queued:camera_app:0 submitted:camera_hal:60000 snapshot:camera_hal:60000 jpeg:camera_hal:60000\n"
        + "call_start|ui||dialing:person:0 alerting:radio:30000:opt answered:person:0\n"
        + "call_answer|ui||ringing:radio:0 answered:person:0\n"
        + "call_end|ui||ending:person:0 ended:radio:15000 idle:phone_service:30000\n"
        + "audio_release|ui||ended:radio:0 audio_normal:audio_service:15000\n"
        + "bt_audio|ui||connecting:person:0 connected:bluetooth:60000\n"
        + "bt_call|ui||connecting:person:0 connected:bluetooth:60000\n"
        + "wifi|ui||connecting:person:0 address:wifi:60000:opt connected:wifi:60000\n"
        + "nfc_on|ui||turning_on:person:0 on:nfc_service:95000\n"
        + "nfc_off|ui||turning_off:person:0 off:nfc_service:30000\n"
        + "install|ui||created:person:0 installed:person:0\n"
        + "unlock|ui||unlocked:person:0\n"
        + "boot|boot|detail|started:system:0 preloaded:system:0 system:system:0 packages:system:0 activities:system:0 screen:system:0\n";
}
