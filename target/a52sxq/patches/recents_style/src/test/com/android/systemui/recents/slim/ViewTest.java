package com.android.systemui.recents.slim;

import android.content.Context;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.List;

/** The real SlimCardView and SlimSidebar on the small Android stand-ins of test/fake. */
public final class ViewTest {
    private static int checks, failures;

    private static void check(boolean ok, String what) {
        checks++;
        if (!ok) {
            failures++;
            System.err.println("FAIL " + what);
        }
    }

    private static final class Host implements SlimCardView.Host, SlimSidebar.Host {
        int dismissed, split, drop, open;
        public void open(SlimCardView c) { open++; }
        public void dismissed(SlimCardView c) { dismissed++; }
        public void info(SlimCardView c) {}
        public void kill(SlimCardView c) {}
        public void split(SlimCardView c) { split++; }
        public void splitDrop(SlimCardView c, float y) { drop++; }
        public void pin(SlimCardView c) {}
        public void favorite(SlimCardView c) {}
        public void expandChanged(SlimCardView c, boolean e) {}
        public void optionsShown(SlimCardView c) {}
        public void wantsThumbnail(SlimCardView c) {}
        public void sidebarLaunched() {}
        public void exit() {}
        public void fail(Throwable t) { throw new AssertionError(t); }
    }

    private static SlimCardView card(Host host) {
        return new SlimCardView(new Context(), new SlimTasks.Item(), new SlimTheme(), false, 8,
                SlimLogic.MODE_AUTO, false, host);
    }

    private static <T> void collect(View v, Class<T> type, List<T> out) {
        if (type.isInstance(v)) out.add(type.cast(v));
        if (v instanceof ViewGroup) {
            for (View child : ((ViewGroup) v).children) collect(child, type, out);
        }
    }

    private static View splitButton(SlimCardView card) {
        card.performLongClick();
        List<View> all = new ArrayList<>();
        collect(card, View.class, all);
        for (View v : all) {
            if (String.valueOf(v.getContentDescription()).startsWith("Split screen")) return v;
        }
        throw new AssertionError("no split button");
    }

    private static boolean offers(SlimCardView card) {
        AccessibilityNodeInfo info = new AccessibilityNodeInfo();
        card.onInitializeAccessibilityNodeInfo(info);
        return info.actions.contains(AccessibilityNodeInfo.AccessibilityAction.ACTION_DISMISS);
    }

    private static void finishAnimations() {
        while (!ViewPropertyAnimator.PENDING.isEmpty()) ViewPropertyAnimator.PENDING.poll().run();
    }

    private static void dismissAction() {
        Host host = new Host();
        SlimCardView c = card(host);
        check(offers(c), "card offers ACTION_DISMISS");
        check(c.performAccessibilityAction(AccessibilityNodeInfo.ACTION_DISMISS, null), "dismiss is handled");
        check(host.dismissed == 0, "removal waits for the swipe's animation, as a swipe does");
        check(!offers(c), "a leaving card offers no dismiss");
        check(!c.performAccessibilityAction(AccessibilityNodeInfo.ACTION_DISMISS, null), "a second dismiss is refused");
        finishAnimations();
        check(host.dismissed == 1 && host.open == 0, "dismiss ends in Host.dismissed() exactly once, got " + host.dismissed);
        check(!c.performAccessibilityAction(16, null), "other actions stay with the view");
    }

    private static void splitAction() {
        Host host = new Host();
        SlimCardView c = card(host);
        View button = splitButton(c);
        check(button.performClick() && host.split == 1 && host.drop == 0, "a click splits once, got " + host.split);
        check(!c.optionsVisible(), "a click closes the options");

        host.split = 0;
        button = splitButton(c);
        button.dispatchTouchEvent(new MotionEvent(MotionEvent.ACTION_DOWN, 0, 100));
        button.dispatchTouchEvent(new MotionEvent(MotionEvent.ACTION_UP, 0, 101));
        check(host.split == 1 && host.drop == 0, "a tap splits exactly once, got " + host.split);
        check(!c.optionsVisible(), "a tap closes the options");

        host.split = 0;
        button = splitButton(c);
        button.dispatchTouchEvent(new MotionEvent(MotionEvent.ACTION_DOWN, 0, 100));
        button.dispatchTouchEvent(new MotionEvent(MotionEvent.ACTION_MOVE, 0, 400));
        button.dispatchTouchEvent(new MotionEvent(MotionEvent.ACTION_UP, 0, 400));
        check(host.drop == 1 && host.split == 0, "a drag still drops and does not click");

        host.drop = 0;
        button = splitButton(c);
        button.dispatchTouchEvent(new MotionEvent(MotionEvent.ACTION_DOWN, 0, 100));
        button.dispatchTouchEvent(new MotionEvent(MotionEvent.ACTION_CANCEL, 0, 100));
        check(host.drop == 0 && host.split == 0, "a cancelled touch does nothing");
    }

    private static void sidebarWidth() {
        int bad = 0;
        String first = null;
        for (float density : new float[]{2f, 2.625f, 2.8125f, 3.5f}) {
            for (float font : new float[]{0.85f, 1f, 1.3f, 2f}) {
                for (int percent = 60; percent <= 200; percent += 5) {
                    for (boolean hide : new boolean[]{false, true}) {
                        Context c = new Context();
                        c.density = density;
                        c.fontScale = font;
                        c.packages.label = "A very long application name that never fits 很长的名字 اسم طويل جدا";
                        SlimSidebar bar = new SlimSidebar(c, new Host(), 0, percent / 100f, hide, -1, 0);
                        bar.setEntries(SlimSidebar.load(c, "a/.A|b/.B", null), 2000);
                        List<TextView> items = new ArrayList<>();
                        collect(bar, TextView.class, items);
                        int window = SlimSidebar.widthPx(density, percent / 100f);
                        check(items.size() == 2, "two items");
                        for (TextView tv : items) {
                            int width = tv.layoutParams.width;
                            if (width == ViewGroup.LayoutParams.MATCH_PARENT) width = window;
                            if (width != window) {
                                bad++;
                                if (first == null) {
                                    first = "item " + width + " px in a " + window + " px window, density " + density
                                            + ", font " + font + ", scale " + percent;
                                }
                            }
                            check(tv.singleLine && tv.ellipsize == android.text.TextUtils.TruncateAt.END,
                                    "one line, cut at the end with an ellipsis");
                            check(hide ? tv.textSize == 0 : tv.textSize > 0, "label size");
                        }
                    }
                }
            }
        }
        check(bad == 0, "sidebar item width follows its window: " + bad + " wrong, first: " + first);
    }

    private static void headerLines() {
        for (float density : new float[]{2.625f, 2.8125f, 3.375f}) {
            for (float font : new float[]{1f, 1.3f, 1.7f, 2f}) {
                Context c = new Context();
                c.density = density;
                c.fontScale = font;
                List<TextView> texts = new ArrayList<>();
                collect(new SlimCardView(c, new SlimTasks.Item(), new SlimTheme(), false, 8, SlimLogic.MODE_AUTO,
                        false, new Host()), TextView.class, texts);
                check(texts.size() == 1, "one app name in the card");
                TextView name = texts.get(0);
                int room = Math.round(SlimLogic.CARD_HEIGHT_DP * density) - name.getPaddingTop() - name.getPaddingBottom();
                String at = " at font " + font + ", density " + density;
                check(name.maxLines >= 1, "the app name has a line" + at);
                check(name.maxLines == 1 || name.maxLines * name.getLineHeight() <= room,
                        name.maxLines + " lines of " + name.getLineHeight() + " px in " + room + " px" + at);
                check(name.ellipsize == android.text.TextUtils.TruncateAt.END, "cut at the end with an ellipsis" + at);
                if (font == 2f) check(name.getLineHeight() <= room, "one line fits" + at);
            }
        }
    }

    private static AccessibilityNodeInfo node(View v) {
        AccessibilityNodeInfo info = new AccessibilityNodeInfo();
        if (v.delegate != null) v.delegate.onInitializeAccessibilityNodeInfo(v, info);
        return info;
    }

    private static View named(SlimCardView card, String start) {
        List<View> all = new ArrayList<>();
        collect(card, View.class, all);
        for (View v : all) {
            if (String.valueOf(v.getContentDescription()).startsWith(start)) return v;
        }
        throw new AssertionError("nothing named " + start);
    }

    /** TalkBack: the header button and the options are buttons, the preview says open or closed, a star is spoken. */
    private static void spokenState() {
        SlimTasks.Item item = new SlimTasks.Item();
        item.label = "Maps";
        SlimCardView c = new SlimCardView(new Context(), item, new SlimTheme(), false, 8,
                SlimLogic.MODE_AUTO, false, new Host());
        View icon = named(c, "Maps. ");
        check(icon.getStateDescription() == null, "not a favorite: no state");
        c.setFavorite(true);
        check("Favorite".contentEquals(String.valueOf(icon.getStateDescription())), "a favorite says so");
        c.setFavorite(false);
        check(icon.getStateDescription() == null, "state gone with the star");

        View split = splitButton(c);
        check("android.widget.Button".equals(node(split).className), "an option is a button");

        c = card(new Host());
        c.setThumbnail(new android.graphics.Bitmap());
        View expand = named(c, "Show or hide the preview");
        check("android.widget.Button".equals(node(expand).className), "the header button is a button");
        boolean open = c.isExpanded();
        AccessibilityNodeInfo.AccessibilityAction offered = open
                ? AccessibilityNodeInfo.AccessibilityAction.ACTION_COLLAPSE
                : AccessibilityNodeInfo.AccessibilityAction.ACTION_EXPAND;
        check(node(expand).actions.contains(offered), "offers the change of the preview");
        check(expand.delegate.performAccessibilityAction(expand, offered.getId(), null)
                && c.isExpanded() != open, "the action opens or closes the preview");
    }

    public static void main(String[] args) {
        spokenState();
        headerLines();
        dismissAction();
        splitAction();
        sidebarWidth();
        System.out.println("View test: " + checks + " checks, " + failures + " failures");
        if (failures != 0) System.exit(1);
    }
}
