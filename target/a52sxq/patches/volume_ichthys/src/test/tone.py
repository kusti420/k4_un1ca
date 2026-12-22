"""Replay the panel and key-tone gates, including the two installer hook signatures."""
from pathlib import Path
import re
import subprocess
import tempfile

src = Path(__file__).resolve().parents[1]
patch = (src.parent / "customize.sh").read_text()
hooks = dict(re=re, MARK="# volume_ichthys", HELPER="LOneUiVolume;")
exec(patch[patch.index("def method("):patch.index("def need(")], hooks)
exec(patch[patch.index("def hook_sound("):patch.index("svdi = read(")], hooks)
for sig in ("onPlaySound(IZ)V", "onPlaySound(IZI)V"):
    assert f'hook_sound(t, "{sig}")' in patch
    body = "    # ACTION_PLAY_SOUND_ON ->isFromKey(Z)\n    return-void"
    out = hooks["hook_sound"](f".method public {sig}\n    .locals 2\n{body}\n.end method", sig)
    assert "invoke-static {p1, p2}, LOneUiVolume;->onPlaySound(IZ)I" in out
    assert "if-gez v0, :volume_ichthys_sound\n\n    return-void" in out
    assert "p3" not in out and out.endswith(body + "\n.end method")

java = (src / "com/android/systemui/volume/oneui/OneUiVolume.java").read_text()
methods = java[java.index("/** true = handled here"):java.index("static boolean isOn()")]
test = """
class Tone {
    static boolean overlay, interactive, star, aod, visible, blocked;
    static Tone sCallbacks, sState = new Tone(), sController = sState;
    static boolean isOn() { return overlay; }
    static boolean isInteractive() { return interactive; }
    static boolean isDialogVisible() { return visible; }
    boolean isVolumeStarEnabled() { return star; }
    boolean aodEnabled() { return aod; }
    int activeStream = 2;
    Tone value() { return this; }
    static class SamsungStreams { static int STREAM_MUSIC=3, STREAM_VOICE_CALL=0, STREAM_ASSISTANT=16; }
    static class UiCombinedState { static boolean isAnyOpenNow() { return false; } }
    static class VolumePanelState {
        boolean isAnimating() { return blocked; }
        boolean isQpVolumeBarEnabled() { return false; }
    }
    static VolumePanelState oneUiStoreState() { return new VolumePanelState(); }
    int shows;
    void dispatchShowRequested(int reason, boolean locked, int mode) { shows++; }
    static void fail(Throwable t) { throw new AssertionError(t); }

""" + methods + """
    // Model Samsung's non-IoT reducer. Neither hook should force sound through Zen.
    static boolean plays(int flag, boolean showing, boolean zen) {
        return flag >= 0 && (flag == 0 || showing) && !zen;
    }
    public static void main(String[] args) {
        int failures = 0;
        for (int mask=0; mask<128; mask++) {
            sCallbacks = (mask & 1) != 0 ? sState : null;
            overlay = (mask & 2) != 0;
            interactive = (mask & 4) != 0;
            star = (mask & 8) != 0;
            aod = (mask & 16) != 0;
            visible = (mask & 32) != 0;
            blocked = (mask & 64) != 0;
            boolean custom = sCallbacks != null && overlay && interactive && !star && !aod;
            sState.shows = 0;
            assert onShowRequested(null,1,false,0) == custom;
            assert sState.shows == (custom && !blocked ? 1 : 0);
            assert onPlaySound(2,false) == 0;
            int flag = onPlaySound(2,true);
            if (flag != (custom ? (visible ? 0 : -1) : 1)) {
                System.out.println("star="+star+" aod="+aod+" interactive="+interactive+
                        " visible="+visible+" flag="+flag);
                failures++;
            }
            assert !plays(flag,true,true);
            if (custom) assert plays(flag,false,false) == visible;
        }
        assert failures == 0 : failures + " wrong key flags";
        System.out.println("PASS 128 ownership states, key/non-key, Zen model, both sound hooks");
    }
}
"""
with tempfile.TemporaryDirectory() as work:
    path = Path(work) / "Tone.java"
    path.write_text(test)
    subprocess.run(["java", "-ea", str(path)], check=True)
