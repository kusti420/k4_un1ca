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

import android.system.ErrnoException;
import android.system.Os;
import android.util.Log;

import org.json.JSONException;
import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.CharsetDecoder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Predicate;
import java.util.function.Supplier;

/**
 * /data/misc/abyss/out/captures.jsonl: what abyssd saved on Volume Down + Power in Abyss.
 * One JSON object per line: {"kind": "music", "line": "Artist - Title (Mix) (LABEL CATNO)",
 * "fields": {...}, "time_ms": ...} (abyssd capture.rs). Each capture is listed on the page of
 * the Abyss app it was made in ({@link #owner}).
 *
 * <p>Writers. abyssd appends while Abyss is active; this app rewrites the file (delete one,
 * clear all) only while Android runs. The framework, and with it this process, is stopped for
 * the whole time abyssd runs (abyss.rc), so the two never write at the same time. Rewrites are
 * atomic (temporary file in out/, fsync, rename), like abyssd's own state files.
 *
 * <p>Permissions. out/ is 02770 system:system (abyss.rc). abyssd runs as root, group system,
 * WITHOUT CAP_DAC_OVERRIDE, umask 007: its files are root:system 0660, which this app (uid system)
 * reads through the group. A file this app writes is system:system and must stay group-writable
 * (0660), or abyssd could no longer append to it: the app umask is 077, so it is chmod-ed.
 * SELinux: abyss/sepolicy/private/abyss_entry.te.
 */
final class Captures {
    private static final String TAG = "AbyssEntry";
    static final String DIR = "/data/misc/abyss/out";
    static final String FILE = DIR + "/captures.jsonl";
    private static final String TMP = DIR + "/captures.jsonl.entry-tmp";
    /** Guard against a runaway file: each page shows at most this many matching records. */
    private static final int MAX_SHOWN = 2000;

    /** A displayed record and its byte span, including the original line ending. */
    static final class Item {
        final int start;
        final int end;
        final String kind;
        final String line;
        /** Milliseconds since the epoch, or 0 when the line has no usable time. */
        final long tsMs;
        /** {@link #owner}: whose page lists it. */
        final String owner;

        Item(int start, int end, String kind, String line, long tsMs, String owner) {
            this.start = start;
            this.end = end;
            this.kind = kind;
            this.line = line;
            this.tsMs = tsMs;
            this.owner = owner;
        }
    }

    /** {@link #owner} of a capture made while the built-in music player played. */
    // Internal only. A module ID may be "music", but cannot contain a colon.
    static final String OWNER_MUSIC = "builtin:music";

    /**
     * Which Abyss app a capture belongs to (each app's page lists its own): fields.module (the
     * module id, if abyssd ever stamps it), else fields.source (both radio modules put their
     * module id there: gabb.ee's server sends source = "gabbee-radio", WeAreOne.FM's manifest
     * capture mapping sets source = "weareone-fm"), else {@link #OWNER_MUSIC} for kind "music"
     * (capture.rs MusicSource, the library player), else "".
     */
    static String owner(String kind, JSONObject fields) {
        if (fields != null) {
            for (String k : new String[] {"module", "source"}) {
                String v = fields.optString(k, "").trim();
                if (!v.isEmpty()) {
                    // An explicit source never belongs to the built-in player.
                    return OWNER_MUSIC.equals(v) ? "" : v;
                }
            }
        }
        return "music".equals(kind) ? OWNER_MUSIC : "";
    }

    /** Result of {@link #load}: items newest first, or {@code error} when the file is unreadable. */
    static final class Loaded {
        final byte[] source;
        final List<Item> items;
        final boolean error;

        Loaded(byte[] source, List<Item> items, boolean error) {
            this.source = source;
            this.items = items;
            this.error = error;
        }
    }

    private Captures() {}

    /** Only matching rows consume this page's limit. Keep the whole byte snapshot for deletion. */
    static Loaded load(Supplier<Predicate<Item>> filter) {
        List<Item> items = new ArrayList<>();
        byte[] source = scan(() -> {
            Predicate<Item> include = filter.get();
            return it -> {
                if (include.test(it)) items.add(it);
                return items.size() < MAX_SHOWN;
            };
        });
        return new Loaded(source == null ? new byte[0] : source, items, source == null);
    }

    /** One top-page refresh counts only the requested owners, without retaining any records. */
    static Map<String, Integer> counts(List<String> owners) {
        Map<String, Integer> counts = new HashMap<>();
        for (String owner : owners) counts.put(owner, 0);
        scan(() -> new Predicate<Item>() {
            int remaining = counts.size();

            @Override
            public boolean test(Item it) {
                Integer n = counts.get(it.owner);
                if (n != null && n < MAX_SHOWN) {
                    counts.put(it.owner, n + 1);
                    if (n + 1 == MAX_SHOWN) remaining--;
                }
                return remaining > 0;
            }
        });
        return counts;
    }

    /** Visit readable records newest first until the visitor returns false. Null means read failure.
     * Create the visitor once, only if there are records, so an empty history needs no module scan. */
    private static byte[] scan(Supplier<Predicate<Item>> startVisit) {
        byte[] source;
        try {
            source = Files.readAllBytes(new File(FILE).toPath());
        } catch (java.nio.file.NoSuchFileException e) {
            return new byte[0];
        } catch (IOException | SecurityException e) {
            Log.w(TAG, "read " + FILE, e);
            return null;
        }
        Predicate<Item> visit = null;
        CharsetDecoder utf8 = StandardCharsets.UTF_8.newDecoder();
        int end = source.length;
        while (end > 0) {
            int textEnd = end;
            if (source[textEnd - 1] == '\n') textEnd--;
            if (textEnd > 0 && source[textEnd - 1] == '\r') textEnd--;
            int start = textEnd;
            while (start > 0 && source[start - 1] != '\n' && source[start - 1] != '\r') start--;
            try {
                String raw = utf8.decode(ByteBuffer.wrap(source, start, textEnd - start)).toString();
                Item it = parse(raw, start, end);
                if (it != null) {
                    if (visit == null) visit = startVisit.get();
                    if (!visit.test(it)) break;
                }
            } catch (CharacterCodingException e) {
                Log.w(TAG, "skipping an invalid UTF-8 capture line");
            }
            end = start;
        }
        return source;
    }

    /** One JSON line, or null if it is blank, broken or has no text to show. */
    private static Item parse(String raw, int start, int end) {
        String t = raw.trim();
        if (t.isEmpty()) {
            return null;
        }
        try {
            JSONObject o = new JSONObject(t);
            String line = o.optString("line", "").trim();
            if (line.isEmpty()) {
                return null;
            }
            // abyssd writes time_ms (capture.rs); "ts" is the older name.
            Object ts = o.has("time_ms") ? o.opt("time_ms") : o.opt("ts");
            String kind = o.optString("kind", "");
            return new Item(start, end, kind, line, tsMillis(ts), owner(kind, o.optJSONObject("fields")));
        } catch (JSONException e) {
            Log.w(TAG, "skipping a broken captures line");
            return null;
        }
    }

    /**
     * abyssd's ts: Unix seconds or milliseconds (number or numeric string). Anything else
     * (e.g. no wall clock yet in Abyss) gives 0 and the row shows no time.
     */
    static long tsMillis(Object ts) {
        double v;
        if (ts instanceof Number) {
            v = ((Number) ts).doubleValue();
        } else if (ts instanceof String) {
            try {
                v = Double.parseDouble(((String) ts).trim());
            } catch (NumberFormatException e) {
                return 0;
            }
        } else {
            return 0;
        }
        if (!(v > 0)) {
            return 0;
        }
        // Below 1e11 it can only be seconds (1e11 s is the year 5138; 1e11 ms is 1973).
        return v < 1e11 ? (long) (v * 1000) : (long) v;
    }

    /** Remove exactly the confirmed rows from a still-current snapshot. An append on a new
     * line is independent of those rows and survives. Every other content change needs a refresh. */
    static synchronized boolean remove(Loaded shown, List<Item> selected) {
        if (shown.error || selected.isEmpty()) return false;
        File file = new File(FILE);
        File tmp = new File(TMP);
        try {
            byte[] current = Files.readAllBytes(file.toPath());
            int n = shown.source.length;
            if (current.length < n || !Arrays.equals(shown.source, 0, n, current, 0, n)) return false;
            if (current.length > n && n > 0 && current[n - 1] != '\n') return false;
            try (FileOutputStream out = new FileOutputStream(tmp)) {
                int from = 0;
                for (int i = selected.size() - 1; i >= 0; i--) {
                    Item it = selected.get(i);
                    if (it.start < from || it.end <= it.start || it.end > n) return false;
                    out.write(current, from, it.start - from);
                    from = it.end;
                }
                out.write(current, from, current.length - from);
                out.getFD().sync();
            }
            Os.chmod(TMP, 0660);
            if (!Arrays.equals(current, Files.readAllBytes(file.toPath()))) return false;
            Os.rename(TMP, FILE);
            return true;
        } catch (IOException | ErrnoException | SecurityException e) {
            Log.w(TAG, "change " + FILE, e);
            return false;
        } finally {
            tmp.delete();
        }
    }

    /** Plain text for share / save: one line per capture, newest first. */
    static String asText(List<Item> items) {
        StringBuilder sb = new StringBuilder();
        for (Item it : items) {
            sb.append(it.line).append('\n');
        }
        return sb.toString();
    }
}
