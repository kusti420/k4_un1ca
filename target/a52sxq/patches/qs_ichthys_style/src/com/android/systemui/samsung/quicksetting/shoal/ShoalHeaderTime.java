package com.android.systemui.samsung.quicksetting.shoal;

import java.text.DateFormat;
import java.text.FieldPosition;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import java.util.TimeZone;

/** Time labels for one header. Recreated when the view resets its locale, zone or clock format. */
final class ShoalHeaderTime {
    private final Calendar calendar;
    private final String[] secondLabels;
    private final String minuteTail;
    private final boolean use24;
    private final SimpleDateFormat timeFormat, dateFormat;
    private long lastSecond = Long.MIN_VALUE;
    private int lastDay = -1, lastMinute = -1;

    String time = "", seconds = "", date = "", description = "";

    ShoalHeaderTime(boolean use24, SimpleDateFormat timeFormat, SimpleDateFormat dateFormat,
                    String[] secondLabels) {
        this.secondLabels = secondLabels;
        this.minuteTail = timeFormat == null ? "" : minutePart(timeFormat, false);
        this.use24 = use24;
        this.timeFormat = timeFormat;
        this.dateFormat = dateFormat;
        // Both formatters use the header's current locale and zone. Reuse an existing Calendar.
        SimpleDateFormat available = timeFormat != null ? timeFormat : dateFormat;
        calendar = available != null ? available.getCalendar() : Calendar.getInstance();
    }

    private static String minutePart(SimpleDateFormat format, boolean prefix) {
        FieldPosition minute = new FieldPosition(DateFormat.MINUTE_FIELD);
        StringBuffer sample = format.format(new Date(0), new StringBuffer(), minute);
        return prefix ? sample.substring(0, minute.getEndIndex()) : sample.substring(minute.getEndIndex());
    }

    /** Reuse the full locale's seconds suffix where the existing digital hour/minute pattern matches. */
    static String[] secondLabels(SimpleDateFormat hm, String full, String digital, Locale locale) {
        SimpleDateFormat format = new SimpleDateFormat(full, locale);
        TimeZone utc = TimeZone.getTimeZone("UTC");
        format.setTimeZone(utc);
        SimpleDateFormat digitalHm = hm == null ? null : new SimpleDateFormat(hm.toPattern(), locale);
        if (digitalHm != null) digitalHm.setTimeZone(utc);
        if (digitalHm == null || !minutePart(digitalHm, true).equals(minutePart(format, true))) {
            // Some 24-hour patterns spell out the hour/minute units only when seconds are requested.
            // Keep the digital header and use the locale's independently defined minute/second separator.
            format = new SimpleDateFormat(digital, locale);
        }
        format.setTimeZone(utc);
        FieldPosition minute = new FieldPosition(DateFormat.MINUTE_FIELD);
        StringBuffer text = new StringBuffer();
        Date sample = new Date(0);
        String[] result = new String[60];
        for (int i = 0; i < result.length; i++) {
            sample.setTime(i * 1000L);
            text.setLength(0);
            format.format(sample, text, minute);
            int end = minute.getEndIndex();
            if (end == 0 || end >= text.length()) {
                throw new IllegalArgumentException("Expected minutes followed by seconds");
            }
            result[i] = text.substring(end);
        }
        return result;
    }

    String secondsAt(int second) {
        return secondLabels[second];
    }

    void update(long millis) {
        long second = Math.floorDiv(millis, 1000L);
        if (second == lastSecond) return;
        calendar.setTimeInMillis(millis);
        int day = calendar.get(Calendar.YEAR) * 1000 + calendar.get(Calendar.DAY_OF_YEAR);
        int hour = calendar.get(Calendar.HOUR_OF_DAY);
        int minute = calendar.get(Calendar.MINUTE);
        int minuteOfDay = hour * 60 + minute;
        if (day != lastDay || minuteOfDay != lastMinute) {
            Date instant = new Date(millis);
            if (day != lastDay) {
                try {
                    date = dateFormat == null ? "" : dateFormat.format(instant);
                } catch (Throwable ignored) {
                    date = "";
                }
            }
            try {
                time = timeFormat == null ? fallback(hour, minute) : timeFormat.format(instant);
            } catch (Throwable ignored) {
                time = fallback(hour, minute);
            }
            description = time + ", " + date;
            // Keep a trailing time unit following the seconds (e.g. Bulgarian "ч.").
            if (!minuteTail.isEmpty() && time.endsWith(minuteTail)) {
                time = time.substring(0, time.length() - minuteTail.length());
            }
            lastDay = day;
            lastMinute = minuteOfDay;
        }
        seconds = secondsAt(calendar.get(Calendar.SECOND));
        lastSecond = second;
    }

    private String fallback(int hour, int minute) {
        return (use24 ? two(hour) : Integer.toString((hour + 11) % 12 + 1)) + ":" + two(minute);
    }

    private static String two(int value) {
        return value < 10 ? "0" + value : Integer.toString(value);
    }
}
