"""Generate a host activity shell with the production staging and copy methods."""
from pathlib import Path
import re
import sys

source = Path(sys.argv[1]).read_text()
stage = "\n".join(re.findall(r"^    private String\[\] stage\w*\(.*?^    }", source, re.M | re.S))
mkdir = source[source.index("    private static boolean mkdir("):source.index("    private static void chmod(")]
copy = source[source.index("    private static long copy("):source.index("    @Override", source.index("    private static long copy("))]
Path(sys.argv[2]).write_text("""package com.samsung.android.settings.display.gpudriver;
import java.io.*;
import java.util.*;
import java.util.concurrent.*;
import java.lang.management.*;
import java.util.zip.*;
import java.nio.file.*;

class GpuDriverActivity {
    final GpuDriverModel mModel;
    GpuDriverActivity(File root) {
        mModel = new GpuDriverModel(new GpuDriverHostTest.MapProps(), root);
    }
    // The wording is gpu_label.py's; here the stored label comes back as it is.
    static class GpuDriverPreferenceController {
        static String display(Object context, int kind, String label) { return label; }
    }
    static class Uri extends ByteArrayInputStream {
        final String name;
        Uri(String name, byte[] bytes) { super(bytes); this.name = name; }
    }
    GpuDriverActivity getContentResolver() { return this; }
    InputStream openInputStream(Uri uri) { return uri; }
    String displayName(Uri uri) { return uri.name; }
    static void chmod(File f, int mode) {}
    String[] fail(String code, String detail) { return new String[] {null, code}; }

""" + stage + mkdir + copy + """
    static byte[] archive(File root, String version) throws IOException {
        GpuDriverHostTest.tmp = root;
        File set = GpuDriverHostTest.set(version, version);
        ByteArrayOutputStream data = new ByteArrayOutputStream();
        try (ZipOutputStream zip = new ZipOutputStream(data)) {
            for (String file : GpuDriverPackage.REQUIRED) {
                zip.putNextEntry(new ZipEntry(file));
                Files.copy(new File(set, file).toPath(), zip);
                zip.closeEntry();
            }
        }
        return data.toByteArray();
    }
    static void check(boolean ok, String why) {
        if (!ok) throw new AssertionError(why);
    }
    public static void main(String[] args) throws Exception {
        File root = new File(args[0], "gpu-import");
        GpuDriverActivity first = new GpuDriverActivity(root);
        GpuDriverActivity second = new GpuDriverActivity(root);
        File incoming = first.mModel.incoming();
        File stale = new File(incoming, ".tmp-orphan");
        check(stale.mkdirs(), "create orphan");
        Files.write(new File(stale, "src.zip").toPath(), new byte[]{1});
        byte[] zip = archive(root, "V@0849.0");
        byte[] other = archive(root, "V@0863.0");
        CountDownLatch copying = new CountDownLatch(1);
        CountDownLatch resume = new CountDownLatch(1);
        Uri paused = new Uri("first", zip) {
            public int read(byte[] b, int off, int len) {
                copying.countDown();
                try {
                    check(resume.await(15, TimeUnit.SECONDS), "first writer stuck");
                } catch (InterruptedException e) { throw new AssertionError(e); }
                return super.read(b, off, len);
            }
        };
        FutureTask<String[]> a = new FutureTask<>(() -> first.stage(paused));
        FutureTask<String[]> b = new FutureTask<>(() -> second.stage(new Uri("second", other)));
        Thread writer = new Thread(a);
        writer.start();
        try {
            check(copying.await(10, TimeUnit.SECONDS), "first writer never opened output");
            check(!stale.exists(), "orphan left after next import");
            Thread worker = new Thread(b);
            worker.start();
            long until = System.nanoTime() + TimeUnit.SECONDS.toNanos(10);
            // Only release the open ZIP when the competing import has finished or is
            // blocked on our first writer. Ignore unrelated class loading monitors.
            ThreadMXBean threads = ManagementFactory.getThreadMXBean();
            while (!b.isDone()) {
                ThreadInfo info = threads.getThreadInfo(worker.getId());
                if (info != null && info.getThreadState() == Thread.State.BLOCKED
                        && info.getLockOwnerId() == writer.getId()) break;
                check(System.nanoTime() < until, "second writer made no progress");
                Thread.sleep(1);
            }
        } finally {
            resume.countDown();
        }
        String[] one = a.get(10, TimeUnit.SECONDS);
        String[] two = b.get(10, TimeUnit.SECONDS);
        check(one[0] != null, "first import lost during second import: " + one[1]);
        check(two[0] != null, "second import failed: " + two[1]);
        check(first.stage(new Uri("second", other))[1].equals("duplicate"), "duplicate accepted");
        check(second.stage(new Uri("bad", new byte[]{1}))[1].equals("not_zip"), "invalid input");
        String[] retry = second.stage(new Uri("retry", archive(root, "V@0850.0")));
        check(retry[0] != null, "retry after malformed input failed");
        for (String id : new String[]{one[0], two[0], retry[0]}) {
            File dir = new File(incoming, id);
            check(new File(dir, "ready").isFile(), "missing ready");
            check(GpuDriverPackage.check(dir).error == null, "bad staged driver");
        }
        check(incoming.list().length == 3, "leaked import or lost ready driver");
        System.out.println("GPU simultaneous imports, orphan cleanup, duplicate and retry after failure passed");
    }
}
""")
