"""After a failed install the offer screens must say so: the real renderReady/renderAvailable/offerBody on the host."""
from pathlib import Path
import subprocess
import sys
import tempfile

module = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]
src = (module / "src/com/android/systemupdater/MainActivity.java").read_text()


def method(signature):
    """The method that starts with signature, or '' when this source has none."""
    at = src.find(signature)
    if at < 0:
        return ""
    depth = 0
    for i in range(src.index("{", at), len(src)):
        depth += {"{": 1, "}": -1}.get(src[i], 0)
        if depth == 0:
            return src[at:i + 1]
    raise AssertionError("unbalanced " + signature)


fixture = r'''
import java.util.*;

public class Screens {
    static class View { static final int VISIBLE=0, GONE=8; void setVisibility(int v){} }
    static class Text { CharSequence text; void setText(CharSequence t){text=t;} }
    static class Bar { void setIndeterminate(boolean b){} void setProgress(int p){} }
    static class ConnectivityManager { boolean metered; boolean isActiveNetworkMetered(){return metered;} }
    static class Meta { String version="9.3.240", sha256="s1"; long size=100; }
    static class State { Ota.Reason error; }
    static class DownloadService { static class State extends Screens.State {}
        static String failureText(Screens s,String v){return "ota_last_update_failed(" + v + ")";} }
    static class Prefs { String result, sha; String getString(String k,String d){String v=k.equals("result") ? result : k.equals("result_sha") ? sha : null; return v!=null ? v : d;} }
    static class Ota {
        static Prefs prefs=new Prefs();
        static long part;
        static Prefs prefs(Screens s){return prefs;}
        static long reusableBytes(Screens s,Meta m){return part;}
        static boolean complete;
        static boolean recheckable(Screens s,Meta m){return complete;}
        static class Reason { boolean failed=true; String text(Screens s){return "NETWORK";} }
    }
    ConnectivityManager net=new ConnectivityManager();
    ConnectivityManager getSystemService(Class<?> c){return net;}
    Meta meta=new Meta();
    Text title=new Text(), remain=new Text(), percent=new Text();
    View progressContainer=new View(); Bar bar=new Bar();
    CharSequence shown;
    void setBody(CharSequence t){shown=t;}
    void showInfoMode(boolean b){} void resetSpeed(){} void subContent(String s,boolean i){}
    void buttons(String a,Runnable b,String c,Runnable d,boolean e,boolean f){}
    void finish(){} void confirmInstall(){} void confirmDownload(){}
    String sizes(long a,long b){return "";}
    String str(String n,Object...a){return n + (a.length > 0 ? "(" + a[0] + ")" : "");}

    static int failed;
    static void check(String what, CharSequence got, boolean said) {
        String g = String.valueOf(got);
        if (g.contains("ota_last_update_failed(9.3.240)") != said || g.startsWith("null")) {
            failed++; System.out.println("FAIL " + what + ": " + g);
        }
    }
    public static void main(String[] args) {
        String[][] results = {{"fail:9.3.240", "yes"}, {null, "no"}, {"ok:9.3.240", "no"},
                {"fail:9.3.239", "no"}};  // a newer build than the one that failed is offered
        for (String[] r : results) {
            Ota.prefs.result = r[0];
            boolean said = r[1].equals("yes");
            Screens s = new Screens();
            s.renderReady();
            check("ready, result " + r[0], s.shown, said);
            if (!s.shown.toString().contains("STR_FOTA_INSTALL_RESTART_PHONE")) { failed++; System.out.println("FAIL restart text lost"); }
            s = new Screens();
            s.renderAvailable(new DownloadService.State());
            if (said || s.shown != null) check("available, result " + r[0], s.shown, said);
        }
        Ota.prefs.result = "fail:9.3.240";
        for (String[] r : new String[][] {{"s1", "yes"}, {"s2", "no"}}) {  // s2: the version was published again
            Ota.prefs.sha = r[0];
            Screens p = new Screens();
            p.renderReady();
            check("ready, failed package " + r[0], p.shown, r[1].equals("yes"));
        }
        Ota.prefs.sha = null;
        Screens s = new Screens();
        DownloadService.State state = new DownloadService.State();
        state.error = new Ota.Reason();
        s.renderAvailable(state);
        check("available with a download error", s.shown, true);
        if (!s.shown.toString().contains("NETWORK")) { failed++; System.out.println("FAIL download error lost"); }
        // A complete file that is only checked: the reason of the last stop, and no word about mobile data.
        Ota.complete = s.net.metered = true;
        s.renderAvailable(state);
        if (!s.shown.toString().contains("NETWORK") || !s.shown.toString().contains("ota_recheck_body")
                || s.shown.toString().contains("MOBILE")) { failed++; System.out.println("FAIL recheck: " + s.shown); }
        System.out.println("failed-update screens: " + failed + " failures");
        System.exit(failed == 0 ? 0 : 1);
    }
BODY
}
'''
body = "\n".join(method(s) for s in ("private void renderReady()", "private void renderAvailable(",
                                     "private CharSequence offerBody("))
with tempfile.TemporaryDirectory() as d:
    source = Path(d) / "Screens.java"
    source.write_text(fixture.replace("BODY", body))
    sys.exit(subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-Xmx96m", str(source)], timeout=60).returncode)
