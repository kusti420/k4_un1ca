package com.samsung.android.settings.extended.ui;

import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.Reader;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * One snapshot of who holds the screen, taken when the user asks for it. The window, input,
 * activity and shell dumps are reduced to fixed words here; no title, class or package leaves.
 */
final class K4Freeze {
    private K4Freeze() {}
    private static final String NA = "unavailable";
    static long boxMillis = 5000;           // per dump; dumpsys itself stops after 3 s
    private static final int CAP = 4 << 20, TOP = 8;

    private static void put(StringBuilder out, String key, String value) {
        out.append(key).append('=').append(value).append('\n');
    }

    static String snapshot() { return snapshot(new File("/")); }

    static String snapshot(File root) {
        StringBuilder out = new StringBuilder();
        input(out, dump(root, "input"));
        window(out, dump(root, "window", "displays"));
        resumed(out, dump(root, "activity", "activities"));
        put(out, "freeze_transition", transition(dump(root, "activity", "service",
                "com.android.systemui/.SystemUIService", "WMShell")));
        return out.toString();
    }

    /** Null unless the whole dump arrived in time. */
    private static String dump(File root, String... args) {
        String[] command = new String[args.length + 3];
        command[0] = new File(root, "system/bin/dumpsys").getAbsolutePath();
        command[1] = "-t";
        command[2] = "3";
        System.arraycopy(args, 0, command, 3, args.length);
        Process dump = null;
        try {
            Process started = new ProcessBuilder(command).redirectErrorStream(true).start();
            dump = started;
            StringBuilder text = new StringBuilder();
            boolean[] complete = {false};
            Thread reader = new Thread(() -> {
                try (Reader in = new InputStreamReader(started.getInputStream(), StandardCharsets.UTF_8)) {
                    char[] buffer = new char[8192];
                    int n;
                    while ((n = in.read(buffer)) >= 0) {
                        if (text.length() + n > CAP) return;
                        text.append(buffer, 0, n);
                    }
                    complete[0] = started.waitFor() == 0;
                } catch (IOException | RuntimeException | InterruptedException ignored) {}
            }, "k4-freeze");
            reader.setDaemon(true);
            reader.start();
            reader.join(boxMillis);
            // join() publishes what the reader wrote only once it has ended.
            if (reader.isAlive() || !complete[0] || text.indexOf("DUMP TIMEOUT") >= 0) return null;
            return text.toString();
        } catch (IOException | RuntimeException failure) {
            return null;
        } catch (InterruptedException interrupted) {
            Thread.currentThread().interrupt();
            return null;
        } finally {
            if (dump != null) dump.destroyForcibly();
        }
    }

    // A window's or activity's name to a fixed word. Anything unlisted is "other".
    private static String word(String name) {
        if (name.startsWith("[Gesture Monitor]")) return "monitor";
        if (name.equals("recents_animation_input_consumer")) return "recents_input";
        if (name.equals("pip_input_consumer")) return "pip_input";
        int slash = name.indexOf('/');
        if (slash < 0) {
            switch (name) {
                case "NotificationShade": return "shade";
                case "StatusBar": return "statusbar";
                case "NavigationBar0": return "navbar";
                case "InputMethod": return "keyboard";
                case "Bouncer": return "bouncer";
                case "RecentsTransitionOverlay": return "recents";
                case "ShellDropTarget": case "BackPanelController": case "SecondaryHomeHandle0":
                case "EdgeLightingWindow": return "systemui";
                case "com.samsung.android.wallpaper.live.layered.LayeredWallpaperService":
                case "com.android.systemui.ImageWallpaper": return "wallpaper";
                default: return "other";
            }
        }
        String rest = name.substring(slash + 1);
        switch (name.substring(0, slash)) {
            case "com.sec.android.app.launcher":
                if (rest.endsWith("RecentsActivity")) return "recents";
                return rest.endsWith("CocktailBarService") ? "edge_panel" : "launcher";
            case "com.android.systemui": return "systemui";
            case "com.android.settings": return "settings";
            case "com.sec.android.app.camera": return "camera";
            case "com.sec.android.gallery3d": return "gallery";
            default: return "other";
        }
    }

    private static final Pattern FOCUSED = Pattern.compile("displayId=0, name='(.*)'");
    private static final Pattern SIZE = Pattern.compile("logicalSize=([0-9]{1,6})x([0-9]{1,6})");
    private static final Pattern WINDOW = Pattern.compile(
            "[0-9]+: name=(.*?), id=[0-9-]+, .*?inputConfig=([A-Z0-9_x |]*),.*?touchableRegion=([^a-zA-Z]*|<empty>)");
    private static final Pattern RECT = Pattern.compile(
            "\\[(-?[0-9]{1,7}),(-?[0-9]{1,7})\\]\\[(-?[0-9]{1,7}),(-?[0-9]{1,7})\\]");

    // "abc1234 com.example/.Main" and "[Gesture Monitor] x" both occur.
    private static String unhashed(String name) { return name.replaceFirst("^[0-9a-f]{4,10} ", ""); }

    private static void input(StringBuilder out, String dump) {
        String focus = NA;
        StringBuilder top = new StringBuilder();
        int found = 0;
        boolean listed = false, more = false;
        int at = dump == null ? -1 : dump.indexOf("Input Dispatcher State:");
        if (at >= 0) {
            String[] lines = dump.substring(at).split("\n");
            boolean focusNext = false, first = false, windows = false;
            long width = 0, height = 0;
            for (String raw : lines) {
                String line = raw.trim();
                if (focusNext) {
                    Matcher m = FOCUSED.matcher(line);
                    focus = m.matches() ? word(unhashed(m.group(1))) : line.equals("<none>") ? "none" : focus;
                    focusNext = false;
                }
                if (line.startsWith("FocusedWindows:")) {
                    if (line.endsWith("<none>")) focus = "none"; else focusNext = true;
                }
                if (line.startsWith("Display: ")) { first = line.equals("Display: 0"); windows = false; }
                Matcher size = SIZE.matcher(line);
                if (first && size.matches()) {
                    width = Long.parseLong(size.group(1));
                    height = Long.parseLong(size.group(2));
                }
                if (first && line.equals("Windows:")) { windows = listed = width > 0; continue; }
                if (!windows) continue;
                // The list ends at the next section; transform matrices sit between the entries.
                if (!line.isEmpty() && Character.isLetter(line.charAt(0)) && !line.startsWith("transform")) {
                    windows = false;
                    continue;
                }
                Matcher w = WINDOW.matcher(line);
                if (!w.lookingAt()) continue;
                String config = w.group(2);
                if (config.contains("NOT_VISIBLE") || config.contains("NOT_TOUCHABLE")
                        || config.contains("NO_INPUT_CHANNEL") || config.contains("SPY")) continue;
                Matcher r = RECT.matcher(w.group(3));
                boolean any = false, full = false;
                while (r.find()) {
                    any = true;
                    full |= Long.parseLong(r.group(1)) <= 0 && Long.parseLong(r.group(2)) <= 0
                            && Long.parseLong(r.group(3)) >= width && Long.parseLong(r.group(4)) >= height;
                }
                if (!any) continue;
                if (found == TOP) { more = true; continue; }
                boolean overlay = config.contains("TRUSTED_OVERLAY");
                String who = word(unhashed(w.group(1)));
                // Only a system window is believed when it is named like one.
                if (!overlay && w.group(1).indexOf('/') < 0 && (who.equals("shade") || who.equals("statusbar")
                        || who.equals("navbar") || who.equals("systemui"))) who = "other";
                put(top, "freeze_top" + (++found), who + (full ? "_full" : "_part")
                        + (config.contains("NOT_FOCUSABLE") ? "_nofocus" : "_focus")
                        + (overlay ? "_overlay" : "_window"));
            }
        }
        put(out, "freeze_input_focus", focus);
        if (found == 0) put(out, "freeze_top", listed ? "none" : NA);
        out.append(top);
        if (more) put(out, "freeze_top_more", "yes");
    }

    private static final Pattern CURRENT = Pattern.compile(
            "(?m)^ *mCurrentFocus=(?:null|Window\\{[0-9a-f]+ u[0-9]+ (.*?)(?: EXITING)?\\})$");
    private static final Pattern CONSUMERS = Pattern.compile("(?m)^ *InputConsumers:\n((?: +name=.*\n)*)");
    private static final Pattern CONSUMER = Pattern.compile("name=([A-Za-z0-9_]+) ");

    private static void window(StringBuilder out, String dump) {
        String focus = NA, consumers = NA;
        if (dump != null) {
            Matcher m = CURRENT.matcher(dump);
            while (m.find()) {
                focus = m.group(1) == null ? "none" : word(m.group(1));
                if (m.group(1) != null) break;
            }
            LinkedHashSet<String> names = new LinkedHashSet<>();
            boolean section = false;
            Matcher list = CONSUMERS.matcher(dump);
            while (list.find()) {
                section = true;
                Matcher one = CONSUMER.matcher(list.group(1));
                while (one.find()) {
                    String name = one.group(1);
                    names.add(name.equals("recents_animation_input_consumer") ? "recents"
                            : name.equals("pip_input_consumer") ? "pip"
                            : name.equals("wallpaper_input_consumer") ? "wallpaper" : "other");
                }
            }
            // The section is printed only while something is registered.
            if (section || dump.contains("mCurrentFocus=")) consumers = names.isEmpty() ? "none" : join(names);
        }
        put(out, "freeze_focus", focus);
        put(out, "freeze_consumers", consumers);
    }

    private static final Pattern RESUMED = Pattern.compile(
            "(?m)^ *(?:topResumedActivity=|Resumed: |ResumedActivity: )ActivityRecord\\{[0-9a-f]+ u[0-9]+ ([^ /}]+/[^ }]+)");

    private static final Pattern RESUMED_LINE = Pattern.compile(
            "(?m)^ *(?:topResumedActivity=|Resumed: |ResumedActivity: )(?!null *$)");

    private static void resumed(StringBuilder out, String dump) {
        String value = NA;
        if (dump != null && dump.contains("Display #")) {
            LinkedHashSet<String> words = new LinkedHashSet<>();
            Matcher m = RESUMED.matcher(dump);
            while (m.find() && words.size() < 3) words.add(word(m.group(1)));
            // A resumed line in a form we cannot read is not "none".
            if (!words.isEmpty()) value = join(words);
            else if (!RESUMED_LINE.matcher(dump).find()) value = "none";
        }
        put(out, "freeze_resumed", value);
    }

    private static String join(Iterable<String> words) { return String.join("_", words); }

    // Idle only when the shell says so for every list; a format we do not know is unavailable.
    private static String transition(String dump) {
        int at = dump == null ? -1 : dump.indexOf("ShellTransitions");
        if (at < 0) return NA;
        String[] lines = dump.substring(at).split("\n");
        int pending = 0, ready = 0, tracks = 0;   // 1 empty, 2 busy
        for (int i = 0; i + 1 < lines.length; i++) {
            String line = lines[i].trim(), next = lines[i + 1].trim();
            if (line.equals("Pending Transitions:")) pending = next.equals("none") ? 1 : 2;
            else if (line.equals("Ready-during-sync Transitions:")) ready = next.equals("none") ? 1 : 2;
            if (next.startsWith("active=")) {
                if (!next.equals("active=null")) tracks = 2;
                else if (tracks == 0) tracks = 1;
            }
        }
        if (pending == 2 || ready == 2 || tracks == 2) return "running";
        return pending == 1 && ready == 1 && tracks == 1 ? "idle" : NA;
    }
}
