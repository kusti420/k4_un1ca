package com.android.systemui.recents.slim;

import android.app.ActivityManager;
import android.app.ActivityOptions;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.UserHandle;
import android.util.Log;

import com.android.systemui.shared.recents.model.ThumbnailData;
import com.android.systemui.shared.system.ActivityManagerWrapper;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * The platform side of the panel (RecentPanelView.CardLoader / getThumbnail / removeApplication and
 * RecentController.startApplication on IchthysOS). SystemUI holds REAL_GET_TASKS, REMOVE_TASKS,
 * START_TASKS_FROM_RECENTS and MANAGE_ACTIVITY_TASKS (customize.sh checks the manifest). Thumbnails and removal go
 * through SystemUI's own ActivityManagerWrapper (linked, checked by customize.sh); the hidden framework calls are made
 * by reflection, each with a public-API fallback.
 */
final class SlimTasks {
    private static final String TAG = "SlimRecents";

    private SlimTasks() {}

    static final class Item {
        int persistentId;
        // The foreground user whose recents supplied the card, distinct from a work profile.
        int owner = -1;
        int userId = -1;
        String pkg;
        String identifier;
        CharSequence label;
        Intent intent;
        /** The task's own colour (ActivityManager.TaskDescription primary colour), 0 = none. */
        int color;
        Drawable icon;
        boolean top;
        int state;
        /** recent_panel_favorites lists this task's identifier: close all leaves it. */
        boolean favorite;
        /** The now-playing app: the track is its label, the album art its icon, the art's colour its card's. */
        boolean media;
        // A redacted snapshot stays blank until a new list is loaded after unlock.
        boolean redacted;
        /** TaskDescription.dockable: the split-screen option is offered. */
        boolean dockable = true;
    }

    /** What the panel asks the loader for (RecentPanelView's settings at the time the list loads). */
    static final class Request {
        int max;
        Set<String> blacklist;
        Set<String> favorites;
        Map<String, Integer> states;
        int mode;
        int firstExpanded;
        int owner;
        Context settingsContext;
        String iconPack;
        long labelVersion;
    }

    /** The cards for this load. */
    static final class Result {
        final List<Item> items = new ArrayList<>();
    }

    // The hidden members used on every open, looked up once (reflection lookups were part of every load).
    private static boolean sLooked;
    private static Method sCurrentUser, sAtmGetRecent;
    private static Object sAtm;
    private static java.lang.reflect.Field sUserId, sDisplayId, sTaskId, sIsVisible, sSupportsMultiWindow;
    private static Method sWindowingMode, sActivityType;
    private static Method sStartFromRecents, sRemoveTask;

    private static synchronized void lookUp() {
        if (sLooked) return;
        sLooked = true;
        try {
            sCurrentUser = ActivityManager.class.getMethod("getCurrentUser");
        } catch (Throwable t) {
            Log.w(TAG, "ActivityManager.getCurrentUser", t);
        }
        try {
            Class<?> atm = Class.forName("android.app.ActivityTaskManager");
            sAtm = atm.getMethod("getInstance").invoke(null);
            sAtmGetRecent = atm.getMethod("getRecentTasks", int.class, int.class, int.class);
        } catch (Throwable t) {
            Log.w(TAG, "ActivityTaskManager.getRecentTasks", t);
        }
        try {
            Class<?> ti = Class.forName("android.app.TaskInfo");
            sUserId = field(ti, "userId");
            sDisplayId = field(ti, "displayId");
            sTaskId = field(ti, "taskId");
            sIsVisible = field(ti, "isVisible");
            sSupportsMultiWindow = field(ti, "supportsMultiWindow");
            sWindowingMode = ti.getMethod("getWindowingMode");
            sActivityType = ti.getMethod("getActivityType");
        } catch (Throwable t) {
            Log.w(TAG, "TaskInfo", t);
        }
        try {
            Class<?> iatm = Class.forName("android.app.IActivityTaskManager");
            sStartFromRecents = iatm.getMethod("startActivityFromRecents", int.class, Bundle.class);
            sRemoveTask = iatm.getMethod("removeTask", int.class);
        } catch (Throwable t) {
            Log.w(TAG, "IActivityTaskManager", t);
        }
    }

    private static java.lang.reflect.Field field(Class<?> c, String name) {
        try {
            return c.getField(name);
        } catch (Throwable t) {
            Log.w(TAG, "TaskInfo." + name, t);
            return null;
        }
    }

    static Object taskService() throws Exception {
        return Class.forName("android.app.ActivityTaskManager").getMethod("getService").invoke(null);
    }

    static int currentUser() {
        lookUp();
        try {
            return (Integer) sCurrentUser.invoke(null);
        } catch (Throwable t) {
            return -1;
        }
    }

    @SuppressWarnings("unchecked")
    private static List<ActivityManager.RecentTaskInfo> recent(ActivityManager am, int user, int max) {
        if (user < 0) return null;
        lookUp();
        try {
            Object r = sAtmGetRecent.invoke(sAtm, max, ActivityManager.RECENT_IGNORE_UNAVAILABLE, user);
            if (r instanceof List) return (List<ActivityManager.RecentTaskInfo>) r;
        } catch (Throwable t) {
            Log.w(TAG, "ActivityTaskManager.getRecentTasks", t);
        }
        return am.getRecentTasks(max, ActivityManager.RECENT_IGNORE_UNAVAILABLE);
    }

    private static int userOf(ActivityManager.RecentTaskInfo info) {
        try {
            return sUserId.getInt(info);
        } catch (Throwable t) {
            return -1;
        }
    }

    /**
     * Label and icon per activity, user and icon pack, kept between opens (resolveActivity, loadLabel and loadIcon
     * per task were most of a load). An app's entries go when it changes (SlimPanel's package receiver).
     */
    static final SlimLabelCache<Object[], SlimIcons> labels = new SlimLabelCache<>();

    static Context forUser(Context c, int user) {
        if (user < 0) return null;
        if (user == android.os.Process.myUid() / 100000) return c;
        try {
            UserHandle h = UserHandle.getUserHandleForUid(user * 100000);
            return (Context) Context.class.getMethod("createContextAsUser", UserHandle.class, int.class).invoke(c, h, 0);
        } catch (Throwable t) {
            return null;
        }
    }

    /** The task on screen, as far as the running-task list tells (SlimLogic.screenTask). */
    static final class Running {
        boolean known;
        int id = SlimLogic.UNKNOWN;
        String pkg;
        int type = SlimLogic.UNKNOWN;
    }

    private static int intField(Object o, java.lang.reflect.Field f) {
        try {
            return f.getInt(o);
        } catch (Throwable t) {
            return SlimLogic.UNKNOWN;
        }
    }

    private static int intCall(Object o, Method m) {
        try {
            return (Integer) m.invoke(o);
        } catch (Throwable t) {
            return SlimLogic.UNKNOWN;
        }
    }

    private static int visible(Object o) {
        try {
            return sIsVisible.getBoolean(o) ? 1 : 0;
        } catch (Throwable t) {
            return -1;
        }
    }

    /** RecentPanelView.getRunningTask (getRunningTasks(10)), the first task on screen of the main display; logged. */
    static Running onScreen(ActivityManager am) {
        lookUp();
        Running r = new Running();
        try {
            List<ActivityManager.RunningTaskInfo> list = am.getRunningTasks(10);
            if (list == null || list.isEmpty()) {
                Log.d(TAG, "running tasks: none");
                return r;
            }
            int n = list.size();
            StringBuilder log = new StringBuilder();
            int pick = -1;
            // Keep the five diagnostic rows, then stop as soon as the first eligible task is known.
            for (int i = 0; i < n && (i < 5 || pick < 0); i++) {
                ActivityManager.RunningTaskInfo t = list.get(i);
                int display = intField(t, sDisplayId);
                int mode = intCall(t, sWindowingMode);
                int vis = visible(t);
                boolean selected = pick < 0 && SlimLogic.isScreenTask(display, mode, vis);
                if (i >= 5 && !selected) continue;
                int id = intField(t, sTaskId);
                int type = intCall(t, sActivityType);
                String pkg = t.baseActivity != null ? t.baseActivity.getPackageName() : null;
                if (i < 5) {
                    log.append(i > 0 ? ", " : "").append(id).append(' ').append(pkg)
                            .append(" (display ").append(display).append(", mode ").append(mode)
                            .append(", type ").append(type).append(", visible ").append(vis).append(')');
                }
                if (selected) {
                    pick = i;
                    r.known = true;
                    r.id = id;
                    r.pkg = pkg;
                    r.type = type;
                }
            }
            if (pick < 0) {
                Log.d(TAG, "running tasks: none on screen of " + n + ": " + log);
                return r;
            }
            Log.d(TAG, "running tasks (" + n + "): " + log + "; on screen: #" + pick + " task " + r.id + " " + r.pkg);
        } catch (Throwable t) {
            Log.w(TAG, "getRunningTasks", t);
        }
        return r;
    }

    private static boolean dockable(ActivityManager.RecentTaskInfo info) {
        try {
            boolean smw = sSupportsMultiWindow.getBoolean(info);
            int mode = (Integer) sWindowingMode.invoke(info);
            int type = (Integer) sActivityType.invoke(info);
            int display = sDisplayId.getInt(info);
            return SlimLogic.dockable(smw, mode, type, display);
        } catch (Throwable t) {
            Log.w(TAG, "dockable test for task " + info.persistentId + ", offering split", t);
            return true;
        }
    }

    /**
     * Background thread. RecentPanelView.CardLoader: the cards in list order (first = bottom), states holding the
     * expand states remembered from the last time.
     */
    static Result load(Context c, Request rq) {
        Result result = new Result();
        List<Item> out = result.items;
        ActivityManager am = c.getSystemService(ActivityManager.class);
        int user = rq.owner;
        if (user < 0 || currentUser() != user) return result;
        List<ActivityManager.RecentTaskInfo> tasks = recent(am, user, SlimLogic.requestCount(rq.max));
        if (tasks == null || tasks.isEmpty()) return result;

        Running running = onScreen(am);

        String[] pkgs = packages(tasks);
        // Home and overview are not app cards. Ignore only their exact live ID.
        if (running.known && running.id >= 0 && (running.type == SlimLogic.ACTIVITY_TYPE_HOME
                || running.type == SlimLogic.ACTIVITY_TYPE_RECENTS)) {
            for (int i = 0; i < tasks.size(); i++) {
                ActivityManager.RecentTaskInfo task = tasks.get(i);
                if (task != null && task.persistentId == running.id) pkgs[i] = null;
            }
        }
        boolean visibleWithoutPackage = false;
        // Ranking and preview suppression expect the visible task at index zero.
        if (running.known && running.id >= 0 && running.type != SlimLogic.ACTIVITY_TYPE_HOME
                && running.type != SlimLogic.ACTIVITY_TYPE_RECENTS) {
            for (int i = 0; i < tasks.size(); i++) {
                ActivityManager.RecentTaskInfo task = tasks.get(i);
                if (task == null || task.persistentId != running.id) continue;
                if (pkgs[i] == null) {
                    visibleWithoutPackage = true;
                    continue;
                }
                visibleWithoutPackage = false;
                if (i > 0) {
                    tasks = new ArrayList<>(tasks);
                    tasks.add(0, tasks.remove(i));
                    pkgs = packages(tasks);
                }
                break;
            }
        }
        boolean firstIsTop = !visibleWithoutPackage && SlimLogic.isTopTask(running.known, running.id, running.pkg, running.type,
                tasks.get(0) != null ? tasks.get(0).persistentId : -1, pkgs[0]);
        int[] ids = new int[pkgs.length];
        for (int i = 0; i < ids.length; i++) ids[i] = tasks.get(i) != null ? tasks.get(i).persistentId : -1;
        // An unusable row must not reserve a real task ID.
        int[] usableIds = ids.clone();
        for (int i = 0; i < ids.length; i++) if (pkgs[i] == null) usableIds[i] = -1;
        boolean[] first = SlimLogic.firstOccurrences(usableIds);
        for (int i = 0; i < first.length; i++) {
            if (pkgs[i] != null && !first[i]) {
                Log.w(TAG, "task " + ids[i] + " (" + pkgs[i] + ") is in the system's list twice, second entry dropped");
                pkgs[i] = null;
            }
        }
        SlimMedia media = SlimMedia.playing(c);
        // MediaSessionManager.getActiveSessions(null) queries the process user, including for global-priority sessions.
        int mediaUser = android.os.Process.myUid() / 100000;
        String[] identifiers = rq.favorites == null || rq.favorites.isEmpty() ? null : new String[pkgs.length];
        boolean[] favorite = new boolean[pkgs.length], playing = new boolean[pkgs.length];
        for (int i = 0; i < pkgs.length; i++) {
            if (pkgs[i] == null) continue;
            if (identifiers != null) {
                ActivityManager.RecentTaskInfo info = tasks.get(i);
                ComponentName cn = info.origActivity != null ? info.origActivity : info.baseIntent.getComponent();
                identifiers[i] = identifier(cn, pkgs[i]);
                favorite[i] = rq.favorites.contains(identifiers[i]);
            }
            playing[i] = media != null && media.pkg != null && media.pkg.equalsIgnoreCase(pkgs[i])
                    && userOf(tasks.get(i)) == mediaUser;
        }
        int[] rank = SlimLogic.recencyRanks(pkgs, firstIsTop, rq.blacklist);
        // The sidebar shares the parsed pack. Resolve it as the user who selected it.
        SlimIcons icons = rq.settingsContext == null ? null
                : SlimIcons.load(rq.settingsContext, rq.iconPack, rq.labelVersion);
        StringBuilder cards = new StringBuilder(), expand = new StringBuilder();
        int[] order = SlimLogic.order(pkgs, firstIsTop, rq.blacklist, favorite, playing, rq.firstExpanded, rq.max);
        for (int index : order) {
            if (!playing[index]) continue;
            if (!media.readMetadata()) {
                // A failed session read historically removes its card priority as well as its decoration.
                java.util.Arrays.fill(playing, false);
                order = SlimLogic.order(pkgs, firstIsTop, rq.blacklist, favorite, playing, rq.firstExpanded, rq.max);
            }
            break;
        }
        for (int index : order) {
            ActivityManager.RecentTaskInfo info = tasks.get(index);
            try {
                Item it = new Item();
                it.persistentId = info.persistentId;
                it.owner = user;
                it.userId = userOf(info);
                it.pkg = pkgs[index];
                Intent intent = launchIntent(info);
                it.intent = intent;
                ComponentName cn = intent.getComponent();
                it.identifier = identifiers != null ? identifiers[index] : identifier(cn, it.pkg);
                it.favorite = favorite[index];
                it.media = playing[index];
                it.dockable = dockable(info);

                String shortComponent = cn != null ? cn.flattenToShortString() : null;
                String key = SlimLogic.labelKey(it.userId, shortComponent, it.pkg, rq.iconPack);
                Object[] known = labels.get(rq.labelVersion, key);
                if (known == null) {
                    Context owner = forUser(c, it.userId);
                    if (owner == null) {
                        // Keep the task description and a generic icon if its profile cannot be resolved.
                        known = new Object[] {null, c.getPackageManager().getDefaultActivityIcon()};
                    } else {
                        PackageManager pm = owner.getPackageManager();
                        ActivityInfo ai = null;
                        try {
                            ResolveInfo ri = pm.resolveActivity(intent, 0);
                            if (ri != null) ai = ri.activityInfo;
                        } catch (Throwable t) {
                            Log.w(TAG, "resolveActivity " + it.pkg, t);
                        }
                        CharSequence appLabel = ai != null ? ai.loadLabel(pm) : null;
                        Drawable icon;
                        try {
                            icon = ai != null ? ai.loadIcon(pm) : pm.getApplicationIcon(it.pkg);
                        } catch (Throwable t) {
                            icon = pm.getDefaultActivityIcon();
                        }
                        if (icons != null && cn != null) icon = icons.icon(c, cn, icon);
                        known = new Object[] {appLabel, icon};
                        labels.put(rq.labelVersion, key, known);
                    }
                }
                CharSequence label = info.taskDescription != null ? info.taskDescription.getLabel() : null;
                if (label == null || label.length() == 0) label = (CharSequence) known[0];
                if (label == null || label.length() == 0) label = it.pkg;
                it.label = label;
                if (info.taskDescription != null) it.color = info.taskDescription.getPrimaryColor();
                // a card's own copy: the cached drawable is shared between opens
                Drawable icon = (Drawable) known[1];
                Drawable.ConstantState cs = icon != null ? icon.getConstantState() : null;
                it.icon = cs != null ? cs.newDrawable(c.getResources()) : icon;
                if (it.media) {
                    // getCardTitle / getCardIcon / getCardBackgroundColor for the now-playing app
                    if (media.track != null) it.label = media.track;
                    if (media.art != null) it.icon = new android.graphics.drawable.BitmapDrawable(c.getResources(), media.art);
                    if (media.color != 0) it.color = media.color;
                }
                it.top = index == 0 && firstIsTop;
                Integer old = rq.states.get(it.identifier);
                it.state = SlimLogic.systemState(old == null ? SlimLogic.STATE_UNKNOWN : old, it.top,
                        it.top ? 0 : rank[index], rq.mode, rq.firstExpanded);
                out.add(it);
                cards.append(cards.length() > 0 ? ", " : "").append(it.persistentId).append(' ')
                        .append(shortComponent != null ? shortComponent : it.pkg).append(it.top ? " (top)" : "")
                        .append(it.favorite ? " (favourite)" : "").append(it.media ? " (playing)" : "");
                expand.append(expand.length() > 0 ? ", " : "").append(it.persistentId).append(' ')
                        .append(SlimLogic.expandReason(it.state, rq.mode, rq.firstExpanded));
            } catch (Throwable t) {
                Log.w(TAG, "task " + pkgs[index], t);
            }
        }
        // the panel shows them bottom to top
        Log.d(TAG, "cards (" + out.size() + " of " + tasks.size() + " tasks, user " + user + "): " + cards);
        Log.d(TAG, "expand: mode " + rq.mode + ", newest " + rq.firstExpanded + ", top task "
                + (firstIsTop ? String.valueOf(ids[0]) : "none (newest task " + ids[0] + " is not on screen)") + "; "
                + expand + " (a preview shows once its snapshot is there)");
        return result;
    }

    /**
     * Background thread. RecentController.openLastAppPanelToggle, read fresh from the system rather than from the
     * cards: a second press can arrive before the panel has listed anything. Null (logged) when there is none.
     */
    static Item previous(Context c, Set<String> blacklist, int user) {
        ActivityManager am = c.getSystemService(ActivityManager.class);
        List<ActivityManager.RecentTaskInfo> tasks = recent(am, user, SlimLogic.requestCount(SlimLogic.MAX_MAX_APPS));
        if (tasks == null || tasks.isEmpty()) {
            Log.d(TAG, "previous app: no recent tasks");
            return null;
        }
        Running running = onScreen(am);
        String[] pkgs = packages(tasks);
        boolean firstIsTop = SlimLogic.isTopTask(running.known, running.id, running.pkg, running.type,
                tasks.get(0) != null ? tasks.get(0).persistentId : -1, pkgs[0]);
        // Match the panel: only the first usable row can represent a task.
        java.util.HashSet<Integer> seen = new java.util.HashSet<>();
        for (int i = 0; i < tasks.size(); i++) {
            if (pkgs[i] != null && !seen.add(tasks.get(i).persistentId)) pkgs[i] = null;
        }
        // A visible task can trail a different document of the same package.
        // Prefer its exact ID over package matching when present in recents.
        boolean skipFirst = firstIsTop;
        if (running.known && running.id >= 0) {
            for (int i = 0; i < tasks.size(); i++) {
                ActivityManager.RecentTaskInfo candidate = tasks.get(i);
                if (candidate != null && candidate.persistentId == running.id) {
                    pkgs[i] = null;
                    firstIsTop = i == 0;
                    skipFirst = false;
                }
            }
        }
        int index = SlimLogic.previousIndex(pkgs, skipFirst, blacklist);
        if (index < 0) {
            Log.d(TAG, "previous app: none (" + tasks.size() + " tasks, newest " + pkgs[0]
                    + (firstIsTop ? " on screen)" : ")"));
            return null;
        }
        ActivityManager.RecentTaskInfo info = tasks.get(index);
        Item it = new Item();
        it.persistentId = info.persistentId;
        it.userId = userOf(info);
        it.pkg = pkgs[index];
        it.intent = launchIntent(info);
        Log.d(TAG, "previous app: task " + it.persistentId + " " + it.pkg + " (newest " + pkgs[0]
                + (firstIsTop ? " is on screen)" : " is not on screen)"));
        return it;
    }

    private static String[] packages(List<ActivityManager.RecentTaskInfo> tasks) {
        String[] pkgs = new String[tasks.size()];
        for (int i = 0; i < pkgs.length; i++) {
            ActivityManager.RecentTaskInfo info = tasks.get(i);
            if (info == null || info.persistentId < 0) continue;
            ComponentName cn = info.baseIntent == null ? null : info.baseIntent.getComponent();
            pkgs[i] = cn != null ? cn.getPackageName() : info == null || info.baseIntent == null ? null
                    : info.baseIntent.getPackage();
        }
        return pkgs;
    }

    private static String identifier(ComponentName component, String pkg) {
        return SlimLogic.identifier(component != null ? component.flattenToString() : null, pkg);
    }

    private static Intent launchIntent(ActivityManager.RecentTaskInfo info) {
        Intent intent = new Intent(info.baseIntent);
        if (info.origActivity != null) intent.setComponent(info.origActivity);
        intent.setFlags((intent.getFlags() & ~Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED) | Intent.FLAG_ACTIVITY_NEW_TASK);
        return intent;
    }

    /**
     * RecentPanelView.removeApplication: ActivityManagerWrapper.removeTask, which is IActivityTaskManager.removeTask
     * (the task leaves recents and its process is killed when nothing else of it runs). Called here directly so the
     * system's answer can be logged; the wrapper (it drops the answer) is the fallback. Any thread.
     */
    static boolean remove(int taskId, String what, int owner) {
        return remove(taskId, what, owner, null, false);
    }

    static boolean remove(int taskId, String what, int owner, java.util.function.IntPredicate retryAllowed) {
        // Close all tracks dispatches. A swipe needs a positive reply before announcing success.
        return remove(taskId, what, owner, retryAllowed, true);
    }

    private static boolean remove(int taskId, String what, int owner,
            java.util.function.IntPredicate retryAllowed, boolean acceptDispatch) {
        // Check each dispatch, including retries and later entries in Close all.
        if (owner < 0 || currentUser() != owner) return false;
        lookUp();
        try {
            Object r = sRemoveTask.invoke(taskService(), taskId);
            boolean ok = Boolean.TRUE.equals(r);
            Log.d(TAG, "removeTask " + taskId + " (" + what + ") = " + ok);
            return ok;
        } catch (Throwable t) {
            Log.w(TAG, "IActivityTaskManager.removeTask " + taskId + " (" + what + "), using ActivityManagerWrapper", t);
        }
        if (retryAllowed != null && (currentUser() != owner || !retryAllowed.test(taskId))) return false;
        try {
            if (currentUser() != owner) return false;
            ActivityManagerWrapper.removeTask(taskId);
            Log.d(TAG, "removeTask " + taskId + " (" + what + ") through ActivityManagerWrapper");
            return acceptDispatch;    // The wrapper has no removal result.
        } catch (Throwable t) {
            Log.w(TAG, "removeTask " + taskId, t);
            return false;
        }
    }

    /** RecentController.startApplication: the recents start by persistent id, the base intent when that is refused. */
    /**
     * RecentController.getAnimation: the app scales up from 90 % and fades in over 150 ms while the old one fades out
     * (res/anim/slim_recents_app_enter / _exit, the original's recent_enter / recent_screen_fade_out). Basic options
     * when the animations are missing.
     */
    static Bundle launchOptions(Context c) {
        try {
            int enter = SlimRes.id(c, SlimRes.ANIM_ENTER, "anim"), exit = SlimRes.id(c, SlimRes.ANIM_EXIT, "anim");
            if (enter != 0 && exit != 0) return ActivityOptions.makeCustomAnimation(c, enter, exit).toBundle();
            Log.w(TAG, "launch animations missing");
        } catch (Throwable t) {
            Log.w(TAG, "launch animation", t);
        }
        return ActivityOptions.makeBasic().toBundle();
    }

    /** ContextImpl.startActivity uses the caller's user. Use the explicit user API for other profiles. */
    static void startForUser(Context c, int user, Intent intent, Bundle options) throws ReflectiveOperationException {
        if (user < 0) throw new IllegalArgumentException("Unknown task user");
        if (user == android.os.Process.myUid() / 100000) {
            c.startActivity(intent, options);
        } else {
            UserHandle target = UserHandle.getUserHandleForUid(user * 100000);
            Context.class.getMethod("startActivityAsUser", Intent.class, Bundle.class, UserHandle.class)
                    .invoke(c, intent, options, target);
        }
    }

    // Check the foreground user who requested the action, not the task's work profile.
    static void start(Context c, Item it, int owner) {
        start(c, it, owner, null);
    }

    static void start(Context c, Item it, int owner, java.util.function.BooleanSupplier allowed) {
        Bundle options = launchOptions(c);
        lookUp();
        try {
            if (owner < 0 || currentUser() != owner) return;
            if (allowed != null && !allowed.getAsBoolean()) return;
            Object r = sStartFromRecents.invoke(taskService(), it.persistentId, options);
            if (r instanceof Integer && SlimLogic.startSucceeded((Integer) r)) return;
            Log.w(TAG, "startActivityFromRecents(" + it.persistentId + ") = " + r);
        } catch (Throwable t) {
            Log.w(TAG, "startActivityFromRecents " + it.persistentId, t);
        }
        try {
            Intent intent = new Intent(it.intent);
            intent.addFlags(Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY | Intent.FLAG_ACTIVITY_NEW_TASK);
            if (currentUser() != owner) return;
            if (allowed != null && !allowed.getAsBoolean()) return;
            startForUser(c, it.userId, intent, options);
        } catch (Throwable t) {
            Log.e(TAG, "could not start " + it.pkg, t);
        }
    }
}
