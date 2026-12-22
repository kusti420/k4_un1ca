package com.android.systemui.samsung.quicksetting.shoal;

/**
 * The header clock's pattern rules with no Android types (src/test StepsTest): the locale's own "Hm" / "hm" skeleton
 * (Clock.java:696-699, DateTimePatternGenerator), with the AM/PM marker taken out while status_bar_am_pm hides it (the
 * default, Clock.java:708-731), quoted literals kept.
 */
final class ShoalClockFormat {
    private ShoalClockFormat() {}

    /** Removes 'a' (outside quotes) and the spaces around it. */
    static String stripAmPm(String pattern) {
        if (pattern == null) return null;
        StringBuilder out = new StringBuilder();
        boolean quoted = false;
        for (int i = 0; i < pattern.length(); i++) {
            char ch = pattern.charAt(i);
            if (ch == '\'') quoted = !quoted;
            if (!quoted && ch == 'a') {
                // the whitespace (incl. narrow no-break spaces) next to the marker goes with it
                while (out.length() > 0 && Character.isSpaceChar(out.charAt(out.length() - 1))) {
                    out.setLength(out.length() - 1);
                }
                while (i + 1 < pattern.length() && Character.isSpaceChar(pattern.charAt(i + 1))) i++;
                continue;
            }
            out.append(ch);
        }
        return out.toString().trim();
    }
}
