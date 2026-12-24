package android.util.apk;

import java.io.*;
import java.nio.*;
import java.nio.channels.FileChannel;
import java.security.*;
import java.util.*;

/** HostTest [APK]: against a sequential reference, against the digest signed in a real APK, and the failure paths. */
public class HostTest {
    static class Mem implements DataSource {
        final byte[] b; int failAt = -1; RuntimeException crash;
        Mem(byte[] b) { this.b = b; }
        public long size() { return b.length; }
        public void feedIntoDataDigester(DataDigester d, long off, int size) throws IOException, DigestException {
            if (off >> 20 == failAt) { if (crash != null) throw crash; throw new IOException("read error"); }
            d.consume(ByteBuffer.wrap(b, (int) off, size));
        }
    }
    static class Part implements DataSource {
        final FileChannel c; final long pos, len;
        Part(FileChannel c, long pos, long len) { this.c = c; this.pos = pos; this.len = len; }
        public long size() { return len; }
        public void feedIntoDataDigester(DataDigester d, long off, int size) throws IOException, DigestException {
            d.consume(c.map(FileChannel.MapMode.READ_ONLY, pos + off, size));
        }
    }
    /** The scheme as the APK Signature Scheme v2 text defines it, one thread. */
    static byte[][] reference(int[] algs, DataSource[] in) throws Exception {
        byte[][] out = new byte[algs.length][];
        for (int a = 0; a < algs.length; a++) {
            MessageDigest md = MessageDigest.getInstance(algs[a] == 1 ? "SHA-256" : "SHA-512");
            ByteArrayOutputStream all = new ByteArrayOutputStream(); int n = 0;
            for (DataSource s : in) for (long o = 0; o < s.size(); o += 1 << 20, n++) {
                int size = (int) Math.min(1 << 20, s.size() - o);
                md.update(ByteBuffer.allocate(5).order(ByteOrder.LITTLE_ENDIAN).put((byte) 0xa5).putInt(size).array());
                s.feedIntoDataDigester(md::update, o, size); all.write(md.digest());
            }
            md.update(ByteBuffer.allocate(5).order(ByteOrder.LITTLE_ENDIAN).put((byte) 0x5a).putInt(n).array());
            out[a] = md.digest(all.toByteArray());
        }
        return out;
    }
    static void ok(boolean c, String what) { if (!c) { System.out.println("FAIL " + what); System.exit(1); } System.out.println("ok   " + what); }

    static byte[] lp(ByteBuffer b) { byte[] r = new byte[b.getInt()]; b.get(r); return r; }
    static ByteBuffer le(byte[] b) { return ByteBuffer.wrap(b).order(ByteOrder.LITTLE_ENDIAN); }

    static void apk(String path) throws Exception {
        try (RandomAccessFile f = new RandomAccessFile(path, "r")) {
            FileChannel c = f.getChannel(); long len = f.length();
            byte[] tail = new byte[(int) Math.min(len, 65557)]; f.seek(len - tail.length); f.readFully(tail);
            int e = tail.length - 22; while (le(tail).getInt(e) != 0x06054b50) e--;
            long eocd = len - tail.length + e, cd = le(tail).getInt(e + 16) & 0xffffffffL;
            byte[] foot = new byte[24]; f.seek(cd - 24); f.readFully(foot);
            long size = le(foot).getLong(0), block = cd - size - 8;
            byte[] body = new byte[(int) size - 24]; f.seek(block + 8); f.readFully(body);
            byte[] end = Arrays.copyOfRange(tail, e, tail.length); le(end).putInt(16, (int) block);
            DataSource[] in = {new Part(c, 0, block), new Part(c, cd, eocd - cd), new Mem(end)};
            int checked = 0;
            for (ByteBuffer b = le(body); b.hasRemaining();) {
                long n = b.getLong(); int id = b.getInt(); byte[] v = new byte[(int) n - 4]; b.get(v);
                if (id != 0x7109871a && id != 0xf05368c0) continue;
                ByteBuffer digests = le(lp(le(lp(le(lp(le(lp(le(v)))))))));
                while (digests.hasRemaining()) {
                    ByteBuffer d = le(lp(digests)); int alg = d.getInt(); byte[] signed = lp(d);
                    int a = alg == 0x101 || alg == 0x103 || alg == 0x201 || alg == 0x301 ? 1 : alg == 0x102 || alg == 0x104 || alg == 0x202 ? 2 : 0;
                    if (a == 0) continue;
                    ok(Arrays.equals(signed, ParallelChunkDigests.compute(new int[] {a}, in, 4)[0]), "signed digest of the real APK, algorithm 0x" + Integer.toHexString(alg));
                    checked++;
                }
            }
            ok(checked > 0, "real APK had a digest to compare");
            for (int t = 1; t <= 4; t *= 2) {
                long best = Long.MAX_VALUE;
                for (int i = 0; i < 4; i++) { long s = System.nanoTime(); if (t == 1) reference(new int[] {2}, in); else ParallelChunkDigests.compute(new int[] {2}, in, t); best = Math.min(best, System.nanoTime() - s); }
                System.out.println("PC ranking only, not a phone number: SHA-512, " + t + " thread(s) " + best / 1000000 + " ms");
            }
        }
    }

    public static void main(String[] x) throws Exception {
        Random r = new Random(7); int[][] algs = {{1}, {2}, {1, 2}};
        for (int i = 0; i < 40; i++) {
            int[] n = {(15 << 20) + r.nextInt(6 << 20) + (i % 4 == 0 ? 1 << 20 : 0), i % 5 == 0 ? 0 : r.nextInt(3 << 20), 22 + r.nextInt(300)};
            if (i % 3 == 0) n[0] = 17 << 20;
            Mem[] in = new Mem[3]; for (int k = 0; k < 3; k++) { in[k] = new Mem(new byte[n[k]]); r.nextBytes(in[k].b); }
            int[] a = algs[i % 3]; byte[][] want = reference(a, in), got = ParallelChunkDigests.compute(a, in, 2 + i % 3);
            if (got == null || !Arrays.deepEquals(want, got)) ok(false, "random input " + i);
            in[i % 2 == 0 ? 0 : 2].b[r.nextInt(22)] ^= 1;
            if (Arrays.deepEquals(want, ParallelChunkDigests.compute(a, in, 4))) ok(false, "one flipped bit unnoticed " + i);
        }
        ok(true, "40 random inputs equal the reference; one flipped bit is always seen");
        Mem big = new Mem(new byte[20 << 20]), small = new Mem(new byte[15 << 20]);
        ok(ParallelChunkDigests.compute(new int[] {1}, new DataSource[] {small}, 4) == null, "small file: stock loop");
        ok(ParallelChunkDigests.compute(new int[] {1}, new DataSource[] {big}, 1) == null, "one CPU: stock loop");
        for (int at : new int[] {0, 7, 19}) {
            big.failAt = at; big.crash = null; Throwable t = null;
            try { ParallelChunkDigests.compute(new int[] {2}, new DataSource[] {big}, 4); } catch (Throwable e) { t = e; }
            ok(t instanceof DigestException && t.getCause() instanceof IOException, "read error in chunk " + at + " is refused");
            big.crash = new IllegalStateException("x"); t = null;
            try { ParallelChunkDigests.compute(new int[] {2}, new DataSource[] {big}, 4); } catch (Throwable e) { t = e; }
            ok(t == big.crash, "crash in chunk " + at + " reaches the caller");
        }
        big.failAt = -1; Thread.currentThread().interrupt();
        ok(Arrays.deepEquals(reference(new int[] {2}, new DataSource[] {big}), ParallelChunkDigests.compute(new int[] {2}, new DataSource[] {big}, 4)) && Thread.interrupted(), "interrupted caller: full result, flag kept");
        boolean threads = false; for (Thread t : Thread.getAllStackTraces().keySet()) threads |= t.getName().startsWith("ApkDigest");
        ok(!threads, "no thread left behind");
        if (x.length > 0) apk(x[0]);
    }
}
