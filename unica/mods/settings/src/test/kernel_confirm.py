#!/usr/bin/env python3
"""KernelSelectorActivity.confirm(), the real method bodies against stand-ins: the check of the active Tethering module
(up to 10 s) never runs on the main thread, the page can be left meanwhile, and each outcome opens its own dialog.
Usage: kernel_confirm.py <src dir> <tmp dir> <javac> <java>"""
import re
import subprocess
import sys
from pathlib import Path

src, tmp, javac, java = Path(sys.argv[1]).resolve(), Path(sys.argv[2]) / 'confirm', sys.argv[3], sys.argv[4]
text = (src / 'com/samsung/android/settings/extended/kernel/KernelSelectorActivity.java').read_text()
tmp.mkdir(parents=True)


def method(head):
    m = re.search(r'^    private void ' + head + r'\(.*?^    }', text, re.M | re.S)
    return m.group(0) if m else ''


constants = '\n'.join(re.findall(r'^    private static final (?:int|long) \w+ = [^;]+;', text, re.M))
(tmp / 'ConfirmUi.java').write_text("""
import java.util.*;
import java.util.concurrent.*;
interface Click { void on(Object d, int w); }
interface Gone { void on(Object d); }
class AlertDialog {
    boolean shown, dismissed, cancelable = true; String message; Click yes; Gone gone, cancel;
    void show() { if (ConfirmUi.dead) throw new RuntimeException("window of a closed page"); shown = true; }
    void dismiss() { dismissed = true; if (gone != null) gone.on(this); }
    void setOnDismissListener(Gone g) { gone = g; }
    void setOnCancelListener(Gone g) { cancel = g; }
    static class Builder {
        final AlertDialog d = new AlertDialog();
        Builder setTitle(String s) { return this; } Builder setMessage(String s) { d.message = s; return this; }
        Builder setPositiveButton(String s, Click c) { d.yes = c; return this; }
        Builder setNegativeButton(String s, Click c) { return this; }
        Object getContext() { return null; } AlertDialog create() { return d; }
    }
}
class ProgressDialog extends AlertDialog {
    ProgressDialog(Object c) {} void setMessage(String m) { message = m; } void setCancelable(boolean c) { cancelable = c; }
}
class Looper { static Looper getMainLooper() { return null; } }
class Handler {
    static final List<Runnable> later = new ArrayList<>();
    Handler(Looper l) {}
    boolean postDelayed(Runnable r, long ms) { later.add(r); return true; }
    void removeCallbacks(Runnable r) { later.remove(r); }
}
class KernelModel {
    static class Entry { final String id, label; Entry(String i) { id = label = i; } }
    final CountDownLatch go = new CountDownLatch(1);
    String answer, accepted; boolean fails, onMain; volatile int asked;
    boolean tetheringMatters(Entry e) { return e.id.startsWith("5.4"); }
    String tetheringBlock(Entry e) {
        asked++;
        if (!tetheringMatters(e)) return null;
        if (Thread.currentThread() == ConfirmUi.main) { onMain = true; return answer; }
        try { go.await(5, TimeUnit.SECONDS); } catch (InterruptedException x) { }
        return answer;
    }
    boolean moduleFails() { return fails; } Entry running() { return new Entry("6.12"); }
    void acceptTethering(String v) { accepted = v; }
}
public class ConfirmUi {
    static final Thread main = Thread.currentThread();
    static final BlockingQueue<Runnable> ui = new LinkedBlockingQueue<>();
    static boolean dead; static int bad;
    KernelModel mModel = new KernelModel(); AlertDialog mDialog; boolean mBusy, finished; int installs; String err;
    AlertDialog.Builder builder() { return new AlertDialog.Builder(); }
    String str(String n, Object... a) { return n; }
    void finish() { finished = true; } boolean isFinishing() { return finished; } boolean isDestroyed() { return dead; }
    void runOnUiThread(Runnable r) { ui.add(r); }
    void confirmInstall(KernelModel.Entry e) { installs++; }
    void error(String m) { err = m; }
""" + constants + '\n' + method('confirm') + '\n' + method('confirmChecked') + """
    static void check(boolean ok, String what) { if (!ok) { System.err.println("FAIL " + what); bad++; } }
    static ConfirmUi open(String id, String answer, boolean fails) {
        dead = false; ui.clear(); Handler.later.clear();
        ConfirmUi a = new ConfirmUi(); a.mModel.answer = answer; a.mModel.fails = fails;
        a.confirm(new KernelModel.Entry(id)); return a;
    }
    void answer() throws Exception { mModel.go.countDown(); Runnable r = ui.poll(5, TimeUnit.SECONDS); if (r != null) r.run(); }
    public static void main(String[] args) throws Exception {
        ConfirmUi a = open("6.12", null, false);
        check(a.installs == 1 && Handler.later.isEmpty(), "a kernel that needs no check opens its dialog at once");
        a = open("5.4", null, false);
        check(!a.mModel.onMain, "the module check runs on the main thread");
        if (a.mModel.onMain) System.exit(1);
        check(a.installs == 0 && Handler.later.size() == 1, "waits for the answer, spinner only when it takes long");
        AlertDialog wait = a.mDialog;
        Handler.later.get(0).run();
        check(wait.shown && wait.cancelable, "a long check shows a spinner that Back closes");
        a.answer();
        check(a.installs == 1 && wait.dismissed && !a.finished && Handler.later.isEmpty(), "no block: goes on to the install dialog");
        a = open("5.4", "374", false); a.answer();
        check(a.installs == 0 && "sec_ext_kernel_warn_tethering".equals(a.mDialog.message), "unknown module: warns");
        a.mDialog.yes.on(null, 0);
        check(a.installs == 1 && "374".equals(a.mModel.accepted) && !a.finished, "Switch anyway accepts this version");
        a = open("5.4", "374", true); a.answer();
        check(a.installs == 0 && "sec_ext_kernel_err_tethering_fails".equals(a.err), "module proven to fail: refused");
        a = open("5.4", null, false);
        Handler.later.get(0).run(); a.mDialog.cancel.on(null);
        check(a.finished, "Back during the check closes the page");
        a.answer();
        check(a.installs == 0, "a late answer opens nothing on a closed page");
        a = open("5.4", null, false); dead = true;
        Handler.later.get(0).run();
        check(!a.mDialog.shown, "the late spinner stays away from a destroyed page");
        a.answer();
        if (bad != 0) System.exit(1);
        System.out.println("Kernel confirm: module check off the main thread, 6 outcomes OK");
        System.exit(0);
    }
}
""")
out = tmp / 'out'
subprocess.run([javac, '--release', '11', '-nowarn', '-encoding', 'UTF-8', '-d', str(out), str(tmp / 'ConfirmUi.java')], check=True)
sys.exit(subprocess.run([java, '-cp', str(out), 'ConfirmUi']).returncode)
