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

import android.app.PendingIntent;
import android.content.Intent;
import android.service.quicksettings.Tile;
import android.service.quicksettings.TileService;
import android.util.Log;

/**
 * Quick-settings tile "Mark problem". One tap writes the log line "K4MARK: mark" (an external log keeper that follows
 * that tag, k4logkeeper mark.sh, stamps its logs) and, when the built-in network debug log ({@link NetLog}) is
 * recording, takes a snapshot of the network state there. While that log is off, the tap opens its screen
 * ({@link NetLogActivity}); a long press always does (ACTION_QS_TILE_PREFERENCES in the manifest).
 */
public class MarkTile extends TileService {
    @Override
    public void onStartListening() {
        Tile t = getQsTile();
        if (t == null) return;
        t.setState(NetLog.isOn(this) ? Tile.STATE_ACTIVE : Tile.STATE_INACTIVE);
        t.updateTile();
    }

    @Override
    public void onClick() {
        Log.i("K4MARK", "mark");
        if (NetLog.isOn(this)) {
            NetLogService.requestMark(this);
            return;
        }
        Intent i = new Intent(this, NetLogActivity.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        startActivityAndCollapse(PendingIntent.getActivity(this, 0, i, PendingIntent.FLAG_IMMUTABLE));
    }
}
