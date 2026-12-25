package com.samsung.android.settings.extended.ui;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.regex.Pattern;
import java.util.zip.GZIPInputStream;

/**
 * Reads debuggerd's native crash record, which holds every thread. Only function and library names of
 * system and vendor code come out: no memory, registers, arguments, thread names or messages.
 * It says in which function a thread stood, never who held a lock. No Android classes.
 */
final class K4Tomb {
    int pid, crashed;
    String signal = "unknown";
    final Map<Integer,List<String>> threads = new TreeMap<>();
    static final int LIMIT = 8*1024*1024;

    private interface Field { void at(int number, long value, byte[] data) throws IOException; }

    private static void fields(byte[] b, Field out) throws IOException {
        int[] i = {0};
        while (i[0] < b.length) {
            long key = number(b,i);
            int field = (int)(key >>> 3), kind = (int)(key & 7);
            if (field == 0) throw new IOException("field");
            if (kind == 0) { out.at(field,number(b,i),null); continue; }
            long size = kind == 2 ? number(b,i) : kind == 1 ? 8 : kind == 5 ? 4 : -1;
            if (size < 0 || size > b.length-i[0]) throw new IOException("size");
            byte[] part = java.util.Arrays.copyOfRange(b,i[0],i[0]+(int)size);
            i[0] += (int)size;
            out.at(field,0,part);
        }
    }
    private static long number(byte[] b, int[] i) throws IOException {
        long r = 0;
        for (int shift = 0; shift < 70; shift += 7) {
            if (i[0] >= b.length) throw new IOException("end");
            byte c = b[i[0]++];
            r |= (long)(c & 127) << shift;
            if (c >= 0) return r;
        }
        throw new IOException("number");
    }

    private static final Pattern PLACE = Pattern.compile("/(system|system_ext|vendor|product|odm|apex)/.*");
    private static final Pattern NAME = Pattern.compile("[A-Za-z0-9_.@+-]{1,90}");
    private static final Pattern FUNCTION = Pattern.compile("[A-Za-z0-9_:~<>*&, ()\\[\\]-]{1,300}");
    private static String frame(byte[] b) throws IOException {
        String[] s = {"",""};
        fields(b,(n,v,d) -> {
            if (n == 4 && d != null) s[0] = new String(d,StandardCharsets.UTF_8);
            if (n == 6 && d != null) s[1] = new String(d,StandardCharsets.UTF_8);
        });
        String file = s[1].substring(s[1].lastIndexOf('/')+1);
        if (!PLACE.matcher(s[1]).matches() || !NAME.matcher(file).matches()) return "other_library";
        // Without the arguments: the name is enough to find the place.
        int cut = s[0].indexOf('(');
        String function = cut > 0 ? s[0].substring(0,cut) : s[0];
        return file+" "+(FUNCTION.matcher(function).matches() ? function : "unnamed");
    }

    static K4Tomb parse(byte[] b) {
        K4Tomb t = new K4Tomb();
        try {
            fields(b,(n,v,d) -> {
                if (n == 5 && d == null) t.pid = (int)v;
                if (n == 6 && d == null) t.crashed = (int)v;
                if (n == 10 && d != null) fields(d,(f,x,y) -> {
                    if (f == 2 && y != null) { String s = new String(y,StandardCharsets.UTF_8); if (s.matches("SIG[A-Z0-9]{2,10}")) t.signal = s; }
                });
                if (n == 16 && d != null) fields(d,(f,x,y) -> {
                    if (f != 2 || y == null) return;
                    int[] id = {0};
                    List<String> frames = new ArrayList<>();
                    fields(y,(a,p,q) -> {
                        if (a == 1 && q == null) id[0] = (int)p;
                        if (a == 4 && q != null && frames.size() < 64) frames.add(frame(q));
                    });
                    t.threads.put(id[0],frames);
                });
            });
        } catch (IOException | RuntimeException damaged) { return null; }   // K4Paths.crash() counts and names it
        return t.pid > 0 && !t.threads.isEmpty() ? t : null;
    }

    /** DropBox wraps the record in a message with a count of dropped ones; older entries are bare or packed. */
    static K4Tomb entry(InputStream in) throws IOException {
        byte[] raw = all(in);
        if (raw.length > 2 && raw[0] == 0x1f && raw[1] == (byte)0x8b) {
            try { raw = all(new GZIPInputStream(new ByteArrayInputStream(raw))); }
            catch (IOException cut) { return null; }   // one damaged record must not hide the next
        }
        K4Tomb bare = parse(raw);
        if (bare != null) return bare;
        byte[][] inner = {null};
        try { fields(raw,(n,v,d) -> { if (n == 1 && d != null) inner[0] = d; }); }
        catch (IOException damaged) { return null; }   // K4Paths.crash() counts and names it
        return inner[0] == null ? null : parse(inner[0]);
    }
    private static byte[] all(InputStream in) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] part = new byte[16384];
        for (int n; (n = in.read(part)) > 0;) {
            out.write(part,0,n);
            if (out.size() > LIMIT) throw new IOException("too large");
        }
        return out.toByteArray();
    }

    private static final Pattern PLUMBING = Pattern.compile("(libc|libc\\+\\+|libutils|libhidlbase|libbinder|libbinder_ndk|linker64)\\.so .*|other_library");
    private static String own(List<String> frames) {
        for (String f : frames) if (!PLUMBING.matcher(f).matches()) return f;
        return null;
    }
    String text() {
        StringBuilder s = new StringBuilder("signal="+signal+" threads="+threads.size()+"\ncrashed thread, innermost first\n");
        List<String> frames = threads.getOrDefault(crashed,new ArrayList<>());
        for (int i = 0; i < Math.min(8,frames.size()); i++) s.append("  ").append(frames.get(i)).append('\n');
        s.append("where the other threads stood (first function outside the system's basic libraries)\n");
        Map<String,Integer> places = new TreeMap<>();
        for (Map.Entry<Integer,List<String>> t : threads.entrySet()) {
            String place = t.getKey() == crashed ? null : own(t.getValue());
            if (place != null) places.merge(place,1,Integer::sum);
        }
        int left = 30;
        for (Map.Entry<String,Integer> p : places.entrySet()) if (left-- > 0) s.append("  ").append(p.getValue()).append("x ").append(p.getKey()).append('\n');
        return s.toString();
    }
}
