"""Replay Notes card and fragment copy actions with a failing clipboard and deferred feedback."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / "com/android/systemui/samsung/quicksetting/shoal"
page = (src / "ShoalNotesPage.java").read_text()


def method(name):
    start = page.index("    private ", page.rindex("\n", 0, page.index(name)) + 1)
    return page[start:page.index("\n    }", start) + 6]


# Omit unrelated actions while preserving the original dispatch, guards and render calls.
card = method("void cardAction(")
card = (card[:card.index("case A_PIN:")] + card[card.index("case A_COPY:"):card.index("case A_SHARE:")]
        + card[card.rindex("\n        }"):])
fragment = method("void act(")
fragment = fragment[:fragment.index("case ShoalNotes.E_LINK:")] + fragment[fragment.index("default:"):]
helpers = page[page.index("    private ", page.rindex("\n", 0, page.index(" copy(String text"))+1):
               page.index("    /** refreshClipSuggestion")]
fixture = """
class Check {
    record Owner(int id) {}
    static Owner owner = new Owner(2);
    static class ShoalNotesStore {
        static Owner currentUser(Object c) { return mode.equals("switched") ? new Owner(9) : owner; }
    }
    static class ShoalNotes {
        static class Note { long id = 42; String text = "whole note"; }
        static class Entity { int kind; String value = "fragment"; }
    }
    static class ShoalMediaDock { static void guarded(Runnable r) { r.run(); } }
    static class ShoalQs { static String TAG = "test"; }
    static class Log { static void w(String tag, String msg, Throwable t) {} }
    static class ClipData { static String newPlainText(String label, String text) { return text; } }
    static class HapticFeedbackConstants { static int CONFIRM = 1; }
    class View { void performHapticFeedback(int kind) { confirms++; } }
    class ClipboardManager {
        void setPrimaryClip(String value) {
            attempts++;
            if (mode.equals("denied")) throw new SecurityException();
            clipboard = value;
        }
    }
    ClipboardManager getSystemService(Class<?> type) {
        if (mode.equals("lookup")) throw new IllegalStateException();
        return mode.equals("missing") ? null : new ClipboardManager();
    }
    Object getContext() { return this; }
    Check userContext = this, main = this;
    static String mode;
    String clipboard = "old";
    int confirms, attempts, timers;
    long copiedId = -1, heldId, shown = -1;
    boolean locked;
    static final int A_COPY = 2;
    boolean currentCard(ShoalNotes.Note n) { return true; } // user may switch after this check
    void render() { shown = copiedId; }
    Runnable timeout;
    void postDelayed(Runnable r, int delay) {
        if (delay != 1200) throw new AssertionError(delay);
        timers++;
        timeout = r;
    }
    void press(boolean card) {
        var note = new ShoalNotes.Note();
        if (card) cardAction(new View(), note, A_COPY);
        else act(new ShoalNotes.Entity(), note, new View());
    }
    boolean run(boolean card, String scenario) {
        mode = scenario;
        boolean ok = mode.equals("ok");
        if (mode.equals("retry")) {
            mode = "ok";
            press(card);
            mode = "missing";
            confirms = attempts = timers = 0;
            clipboard = "old";
        }
        press(card);
        boolean valid = clipboard.equals(ok ? (card ? "whole note" : "fragment") : "old")
            && attempts == (ok || mode.equals("denied") ? 1 : 0)
            && confirms == (ok ? 1 : 0) && timers == confirms
            && shown == (ok ? 42 : -1) && copiedId == shown;
        if (timeout != null) timeout.run();
        return valid && shown == -1 && copiedId == -1;
    }
    public static void main(String[] args) {
        int failed = 0;
        for (boolean card : new boolean[]{true, false})
            for (String scenario : new String[]{"missing","lookup","denied","switched","retry","ok"})
                if (!new Check().run(card, scenario)) {
                    System.err.println((card ? "card " : "fragment ") + scenario + " feedback mismatch");
                    failed++;
                }
        if (failed > 0) throw new AssertionError(failed + " failed copy cases");
        System.out.println("PASS Notes copy: card and fragment, 12 cases including expiry");
    }
"""
with tempfile.TemporaryDirectory() as work:
    java = Path(work) / "Check.java"
    java.write_text(fixture + card + fragment + method("void copied(") + helpers + "}")
    subprocess.run(["javac", "--release", "17", java.name], cwd=work, check=True)
    subprocess.run(["java", "Check"], cwd=work, check=True)
