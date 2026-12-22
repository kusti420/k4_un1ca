package com.android.systemui.samsung.quicksetting.shoal;

/** Host test of ShoalSplitRules (run.sh): how split_quick_panel is read, restored and how often it is put back. */
public final class SplitTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    public static void main(String[] args) {
        // SettingsHelper.isPanelSplit: getIntForUser(key, 1) != 0
        check(!ShoalSplitRules.isSplit("0"), "0 = together");
        check(!ShoalSplitRules.isSplit(" 0 "), "0 with blanks");
        check(ShoalSplitRules.isSplit("1"), "1 = split");
        check(ShoalSplitRules.isSplit("2"), "any other number = split");
        check(ShoalSplitRules.isSplit(null), "unset = Samsung's default, split");
        check(ShoalSplitRules.isSplit(""), "empty reads as the default");
        check(ShoalSplitRules.isSplit("true"), "not a number reads as the default");

        check("1".equals(ShoalSplitRules.restored("default")), "unset before = Samsung's default");
        check("1".equals(ShoalSplitRules.restored(null)), "no copy = Samsung's default");
        check("0".equals(ShoalSplitRules.restored("0")), "together before stays together");
        check("1".equals(ShoalSplitRules.restored("1")), "split before");

        // a single change is corrected; so are a few in a row
        ShoalSplitRules r = new ShoalSplitRules();
        long t = 5_000;
        for (int i = 0; i < ShoalSplitRules.BUDGET; i++) check(r.mayCorrect(t + i * 400L), "correction " + i);
        // ...but a writer that keeps at it is left alone for a while, then answered again
        long refused = t + ShoalSplitRules.BUDGET * 400L;
        check(!r.mayCorrect(refused), "over budget");
        check(r.resting(refused + 1), "resting");
        check(!r.mayCorrect(refused + ShoalSplitRules.REST_MS - 1), "still resting");
        check(r.mayCorrect(refused + ShoalSplitRules.REST_MS), "after the rest");
        check(!r.resting(refused + ShoalSplitRules.REST_MS), "rest over");
        // changes spread out never run out
        r = new ShoalSplitRules();
        for (int i = 0; i < 50; i++) {
            check(r.mayCorrect(1_000 + i * (ShoalSplitRules.WINDOW_MS / ShoalSplitRules.BUDGET + 1)), "spread " + i);
        }
        // time zero is a time like any other
        r = new ShoalSplitRules();
        for (int i = 0; i < ShoalSplitRules.BUDGET; i++) check(r.mayCorrect(0), "at zero " + i);
        check(!r.mayCorrect(0), "over budget at zero");

        if (failures > 0) {
            System.out.println("SplitTest: " + failures + " failure(s)");
            System.exit(1);
        }
        System.out.println("SplitTest: ok");
    }
}
