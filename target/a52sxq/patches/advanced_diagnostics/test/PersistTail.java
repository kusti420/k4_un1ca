package com.android.systemui.k4;

import java.nio.file.Files;
import java.nio.file.Path;

/** Compare the real restore/export with a suffix built from complete source records. */
public class PersistTail {
    static String events(int bytes) {
        int count = bytes / 28;
        int off = bytes - count * 28;
        // Exact F-049 input, including the alternating states.
        boolean report = bytes == 61446;
        if (report) count = 2156;
        StringBuilder text = new StringBuilder();
        for (int i = 0; i < count; i++) {
            boolean dark = report ? i % 2 == 0 : i < off;
            text.append(123456789 + 1000 * i).append("\tscreen\t")
                    .append(dark ? "off" : "on").append("\tunknown\n");
        }
        assert text.length() == bytes;
        return text.toString();
    }

    static void check(Path dir, int limit, String older, String newest, String expected) throws Exception {
        K4Persist p = new K4Persist(dir.toFile());
        p.open("abc", 1000);
        if (!older.isEmpty()) Files.writeString(dir.resolve("cur.1"), older);
        Files.writeString(dir.resolve("cur.0"), newest);
        K4Persist next = new K4Persist(dir.toFile());
        String actual;
        if (limit == K4Persist.EXPORT) {
            next.open("def", 2000);
            actual = next.previous();
        } else {
            actual = next.open("abc", 1000);
        }
        assert actual.equals(expected) : limit + " older=" + older.length() + " newest=" + newest.length()
                + " expected " + expected.split("\n")[0] + " got " + actual.split("\n")[0];
        next.clear();
    }

    public static void main(String[] args) throws Exception {
        Path dir = Files.createDirectory(Path.of(args[0]));
        String prefix = "123456788\tscreen\ton\tunknown\n";
        for (int limit : new int[]{K4Persist.EXPORT, K4Persist.RESTORE}) {
            for (int cut = 6; cut >= -1; cut--) boundary(dir, limit, prefix, cut);
            for (int cut = 7; cut <= 9; cut++) boundary(dir, limit, prefix, cut);
            // A torn final timestamp must neither become a record nor prefix one in the next segment.
            check(dir, limit, prefix + "12", prefix + "34", prefix + prefix);
        }
    }

    static void boundary(Path dir, int limit, String prefix, int cut) throws Exception {
        String records = events(limit + cut);
        String expected = cut > 0 ? records.substring(records.indexOf('\n') + 1) : records;
        String source = cut <= 0 ? prefix + records : records;
        check(dir, limit, "", source, expected);
        check(dir, limit, prefix, source, expected);
        int split = source.lastIndexOf('\n', source.length() - 2) + 1;
        check(dir, limit, source.substring(0, split), source.substring(split), expected);
    }
}
