/*
 * Copyright (C) 2026 IchthysOS
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package org.ichthys.abyss;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;

/**
 * The one screen of the network debug log ({@link NetLog}): switch, what is recorded, "Mark problem", "Share log"
 * and "Delete log". Opened by a long press on the "Mark problem" quick-settings tile, by its notification, and by a
 * tap on the tile while recording is off. Built in code: no new resources (resource ids of this app are inlined in
 * committed smali, see build.sh).
 */
public class NetLogActivity extends Activity {
    private TextView status;
    private Switch toggle;
    private final Handler ui = new Handler(Looper.getMainLooper());

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        setTitle(R.string.zzz_net_title);
        int pad = (int) (20 * getResources().getDisplayMetrics().density);
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(pad, pad, pad, pad);

        TextView about = new TextView(this);
        about.setTextSize(15);
        about.setText(getString(R.string.zzz_net_about, getString(R.string.zzz_net_mark)));
        col.addView(about);

        toggle = new Switch(this);
        toggle.setText(R.string.zzz_net_toggle);
        toggle.setTextSize(17);
        toggle.setPadding(0, pad, 0, pad / 2);
        toggle.setChecked(NetLog.isOn(this));
        toggle.setOnCheckedChangeListener((v, on) -> {
            NetLog.setOn(this, on);
            ui.postDelayed(this::refresh, 500);
        });
        col.addView(toggle);

        status = new TextView(this);
        status.setTextSize(14);
        status.setPadding(0, 0, 0, pad);
        col.addView(status);

        col.addView(button(getString(R.string.zzz_net_mark_now), () -> {
            if (!NetLog.isOn(this)) {
                toast(getString(R.string.zzz_net_turn_on));
                return;
            }
            NetLogService.requestMark(this);
            ui.postDelayed(this::refresh, 500);
        }));
        col.addView(button(getString(R.string.zzz_net_share), this::share));
        col.addView(button(getString(R.string.zzz_net_delete_log), () -> new AlertDialog.Builder(this)
                .setMessage(R.string.zzz_net_confirm)
                .setPositiveButton(R.string.zzz_net_delete, (d, w) -> {
                    boolean on = NetLog.isOn(this);
                    if (on) NetLog.setOn(this, false);
                    NetLog.clear(this);
                    toggle.setChecked(false);
                    refresh();
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show()));

        ScrollView scroll = new ScrollView(this);
        scroll.addView(col, new ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        scroll.setFitsSystemWindows(true);
        setContentView(scroll);
    }

    @Override
    protected void onResume() {
        super.onResume();
        refresh();
    }

    private Button button(String text, Runnable r) {
        Button b = new Button(this);
        b.setText(text);
        b.setAllCaps(false);
        b.setGravity(Gravity.CENTER);
        b.setOnClickListener(v -> r.run());
        return b;
    }

    private void toast(String s) {
        Toast.makeText(this, s, Toast.LENGTH_SHORT).show();
    }

    private void refresh() {
        File d = NetLog.dir(this);
        File stalls = new File(d, "stalls.log");
        String[] marks = new File(d, "marks").list();
        status.setText(getString(R.string.zzz_net_status,
                getString(NetLog.isOn(this) ? R.string.zzz_net_recording : R.string.zzz_net_off),
                NetLog.displaySize(NetLog.size(d)), NetLog.lines(stalls, "=== STALL"),
                NetLog.lines(stalls, "=== MARK"), marks == null ? 0 : marks.length));
    }

    private void share() {
        if (NetLog.size(NetLog.dir(this)) == 0) {
            toast(getString(R.string.zzz_net_empty));
            return;
        }
        toast(getString(R.string.zzz_net_preparing));
        String header = "K4_UN1CA network debug log\nbuild: " + Build.DISPLAY + "\nmodel: " + Build.MODEL + "\nkernel: "
                + System.getProperty("os.version") + "\nexported: " + NetLog.now() + "\nrecording: " + NetLog.isOn(this) + "\n";
        new Thread(() -> {
            try {
                File zip = NetLog.export(this, header);
                Uri uri = NetLogProvider.uri(zip.getName());
                ui.post(() -> {
                    Intent send = new Intent(Intent.ACTION_SEND).setType("application/zip")
                            .putExtra(Intent.EXTRA_STREAM, uri)
                            .putExtra(Intent.EXTRA_SUBJECT, zip.getName())
                            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                    startActivity(Intent.createChooser(send, getString(R.string.zzz_net_chooser, NetLog.displaySize(zip.length()))));
                });
            } catch (NetLog.Unmaskable e) {
                ui.post(() -> {
                    // A dialog: a toast cuts text after two lines.
                    if (!isFinishing() && !isDestroyed()) new AlertDialog.Builder(this)
                            .setMessage(getString(R.string.zzzzzzzz_net_unmasked, e.getMessage()))
                            .setPositiveButton(android.R.string.ok, null)
                            .show();
                });
            } catch (Exception e) {
                ui.post(() -> toast(getString(R.string.zzz_net_failed, e)));
            }
        }, "netlog-export").start();
    }
}
