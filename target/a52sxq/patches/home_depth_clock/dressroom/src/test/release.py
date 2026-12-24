"""A closed Home editor keeps no picture alive, and a save that outlives it still gets its rendered thumbnail.

Every static of the helper classes that can hold a bitmap is filled, then HomeClock.end runs on the compiled classes.
A static added later is covered by itself. release.py [SRC_DIR_OF_COM] tests other sources."""
import os, pathlib, subprocess, sys, tempfile
HERE = pathlib.Path(__file__).resolve().parent
SRC = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else HERE.parent / "com"
SDK = pathlib.Path(os.environ.get("ANDROID_HOME", pathlib.Path.home() / "Android/Sdk"))
JAR = max(SDK.glob("platforms/android-*"), key=lambda p: [int(x) for x in p.name[8:].split("-")[0].split(".") if x.isdigit()]) / "android.jar"
TEST = """
package com.samsung.android.app.dressroom.homeclock;
import android.graphics.Bitmap;
import java.lang.ref.WeakReference;
import java.lang.reflect.*;
import java.util.*;
public class ReleaseTest {
    static sun.misc.Unsafe u;
    static <T> T make(Class<T> c) throws Exception { return c.cast(u.allocateInstance(c)); }
    static class Maker { Bitmap h; }
    static void set(Class<?> c, String n, Object v) throws Exception { Field f = c.getDeclaredField(n); f.setAccessible(true); f.set(null, v); }
    static List<Field> holders() throws Exception {
        List<Field> out = new ArrayList<>();
        for (Class<?> c : new Class<?>[] {EditXf.class, FrameSize.class, HomeClock.class, SavedFrame.class}) for (Field f : c.getDeclaredFields()) {
            f.setAccessible(true);
            if (Modifier.isStatic(f.getModifiers()) && (f.getType() == Bitmap.class || f.getType() == Object[].class
                    || f.getGenericType().getTypeName().endsWith(", android.graphics.Bitmap>"))) out.add(f);
        }
        return out;
    }
    static List<String> held() throws Exception {
        List<String> out = new ArrayList<>();
        for (Field f : holders()) { Object v = f.get(null); if (v instanceof Map ? !((Map<?, ?>) v).isEmpty() : v != null) out.add(f.getName()); }
        return out;
    }
    static void end(p8.a m) throws Exception {
        try { HomeClock.class.getMethod("end", p8.a.class).invoke(null, m); } catch (NoSuchMethodException e) { System.err.println("nothing runs when the editor closes"); }
    }
    @SuppressWarnings("unchecked")
    public static void main(String[] a) throws Exception {
        Field uf = sun.misc.Unsafe.class.getDeclaredField("theUnsafe"); uf.setAccessible(true); u = (sun.misc.Unsafe) uf.get(null);
        android.view.View view = make(android.view.View.class);
        int n = 0;
        for (Field f : holders()) { n++;
            if (f.getType() == Bitmap.class) f.set(null, make(Bitmap.class));
            else if (f.getType() == Object[].class) f.set(null, new Object[] {make(Bitmap.class)});
            else ((Map<Object, Object>) f.get(null)).put(view, make(Bitmap.class));
        }
        if (n < 4) throw new AssertionError("only " + n + " holders found");
        p8.a open = new p8.a(), old = new p8.a(); Maker maker = new Maker(); maker.h = make(Bitmap.class); Bitmap plain = make(Bitmap.class);
        set(HomeClock.class, "sMediator", new WeakReference<>(open)); set(EditXf.class, "sBaked", new WeakReference<Object>(maker));
        end(old);
        if (held().size() != n) throw new AssertionError("an earlier editor's close took the open editor's pictures: " + held());
        end(open);
        if (!held().isEmpty()) throw new AssertionError("still held after the editor closed: " + held());
        if (EditXf.thumbnail(maker, plain) != maker.h) throw new AssertionError("a save running at the close lost its picture");
        if (EditXf.thumbnail(new Maker(), plain) != plain) throw new AssertionError("another save got this picture");
        System.out.println("Home editor close: " + n + " picture holders released, running save keeps its picture");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    t = pathlib.Path(tmp); (t / "ReleaseTest.java").write_text(TEST)
    files = [str(p) for d in (SRC, HERE.parent / "stubs") for p in d.rglob("*.java")]
    subprocess.run(["javac", "-nowarn", "-Xlint:none", "-source", "11", "-target", "11", "-cp", str(JAR), "-d", tmp, tmp + "/ReleaseTest.java"] + files, check=True, stderr=subprocess.DEVNULL if len(sys.argv) < 2 else None)
    sys.exit(subprocess.run(["java", "-cp", "%s:%s" % (tmp, JAR), "com.samsung.android.app.dressroom.homeclock.ReleaseTest"]).returncode)
