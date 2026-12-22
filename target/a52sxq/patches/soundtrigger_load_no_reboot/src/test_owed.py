"""Run production restart decisions with fake uptime, audio signals and counting HALs."""
from pathlib import Path
import re
import subprocess
import tempfile

source = (Path(__file__).parent / "com/samsung/android/server/soundtrigger/SoundTriggerLoadRetry.java").read_text()
methods = []
for name in ("onPlayback", "onRecording", "detached", "owe", "callState", "callBySignals", "signalWillReport", "listenerSaysCall",
             "currentMode", "noCall", "setSignal", "updateUnknown", "onMode", "onCallSignals",
             "resync", "owedCheck", "rebootAll"):
    method, = re.findall(r"^    (?:private|public) static \w+ " + name + r"\(.*?^    }", source, re.M | re.S)
    methods.append(method)
fields = re.findall(r"^    private static (?:final long (?:CALL_END_DELAY_MS|POLL_MS|OWED_CHECK_MS|AUDIO_ONLY_MAX_MS|NORMAL_GRACE_MS|UNKNOWN_FALLBACK_MS)|[^;\n]+ s(?:AudioOnlySince|OwedSeenFree|Episode|CheckedEpisode)\b).*?;", source, re.M)
watch = source[source.index("            AudioManager am = sAm;", source.index("sModeWatched = true;")):
               source.index("            if (!sScreenWatched)")]
test = """
import java.util.*;
import java.util.concurrent.atomic.AtomicLong;
class Replay {
    static long now, sUnknownSince, sSignalsUnknownSince;
    static int sMode, restarts, MODE_UNKNOWN=-1, CALL_STATE_UNKNOWN=-1;
    static boolean sTelBusy,sVoicePlayback,sVoiceRecording,sSignalsUnknown,sTelFailed,sAudioSignalsFailed;
    static boolean sRecordingWatched=true,sPlaybackWatched=true;
    static Object sLock=new Object(), SIGNALS=new Object(), RESYNC=new Object(), OWED_CHECK=new Object();
    static String TAG="", ENFORCER_TAG="";
    static class SystemClock {static long uptimeMillis(){return now;}}
    static Map<Object,Object> sPending=new HashMap<>(), sCallbacks=new HashMap<>();
    static class Slog {static void i(String a,String b){} static void w(String a,String b){} static void e(String a,String b,Throwable... t){}}
    static boolean sAudioActive, sPlaybackReady, sRecordingReady;
    static Object AUDIO_STARTED=new Object(), AUDIO_STOPPED=new Object(), sStateHandler=new Object();
    static class AudioAttributes {
        static final int USAGE_VOICE_COMMUNICATION=2, USAGE_VOICE_COMMUNICATION_SIGNALLING=3,
                USAGE_NOTIFICATION_RINGTONE=6;
        int getUsage(){return USAGE_VOICE_COMMUNICATION;}
    }
    static class MediaRecorder {
        static class AudioSource {static final int VOICE_CALL=4, VOICE_COMMUNICATION=7, VOICE_UPLINK=2, VOICE_DOWNLINK=3;}
    }
    static class AudioRecordingConfiguration {
        boolean isClientSilenced(){return false;}
        int getClientAudioSource(){return MediaRecorder.AudioSource.VOICE_COMMUNICATION;}
    }
    static class AudioPlaybackConfiguration {
        boolean isActive(){return true;}
        AudioAttributes getAudioAttributes(){return new AudioAttributes();}
    }
    static class AudioManager {
        static final int MODE_NORMAL=0;
        int getMode(){return 0;}
        int playbackRegs, recordingRegs, playbackReads, recordingReads;
        String fault;
        static class AudioPlaybackCallback {public void onPlaybackConfigChanged(List<AudioPlaybackConfiguration> c){}}
        static class AudioRecordingCallback {public void onRecordingConfigChanged(List<AudioRecordingConfiguration> c){}}
        void registerAudioPlaybackCallback(AudioPlaybackCallback cb,Object h){playbackRegs++;}
        void registerAudioRecordingCallback(AudioRecordingCallback cb,Object h){recordingRegs++;}
        List<AudioPlaybackConfiguration> getActivePlaybackConfigurations(){
            if (++playbackReads==1 && fault.startsWith("play")) throw new IllegalStateException();
            return fault.equals("play") ? List.of(new AudioPlaybackConfiguration()) : List.of();
        }
        List<AudioRecordingConfiguration> getActiveRecordingConfigurations(){
            if (++recordingReads==1 && fault.startsWith("record")) throw new IllegalStateException();
            return fault.equals("record") ? List.of(new AudioRecordingConfiguration()) : List.of();
        }
    }
    static void watch(){
        boolean retry=false;
        Throwable why=null;
""" + watch + """
        updateUnknown();
    }
    static void retry(String fault){
        sPlaybackWatched=sRecordingWatched=false;
        sAm.fault=fault;
        watch();
        if (!sSignalsUnknown || noCall(0)) throw new AssertionError("initial unknown");
        boolean callback = fault.endsWith("Callback");
        if (callback) {
            if (fault.startsWith("play")) onPlayback(List.of(new AudioPlaybackConfiguration()));
            else onRecording(List.of(new AudioRecordingConfiguration()));
        }
        watch();
        watch();
        if (sSignalsUnknown || noCall(0)!=fault.endsWith("Idle") || sAm.playbackRegs!=1 || sAm.recordingRegs!=1
                || sAm.playbackReads!=(!callback && fault.startsWith("play")?2:1)
                || sAm.recordingReads!=(!callback && fault.startsWith("record")?2:1))
            throw new AssertionError(fault+" noCall="+noCall(0)+" reads="+sAm.playbackReads+"/"+sAm.recordingReads);
        onRecording(List.of());
        onPlayback(List.of());
        if (!noCall(0)) throw new AssertionError("callback did not clear");
    }
    static AudioManager sAm=new AudioManager();
    static class Handler {
        void post(Object o){if(o==SIGNALS)onCallSignals();}
        boolean hasCallbacks(Object o){return false;}
        void removeCallbacks(Object o){}
        void postDelayed(Object o,long delay){}
    }
    static Handler sHandler=new Handler();
    static void ensureHandlerLocked(){}
    static void hold(long delay){}
    static class SoundTriggerHalWatchdog {void reboot(){restarts++;}}
    static class SoundTriggerHalEnforcer {
        SoundTriggerHalWatchdog mUnderlying=new SoundTriggerHalWatchdog();
        void reboot(){mUnderlying.reboot();}
    }
    static class Hung {SoundTriggerHalWatchdog hal;}
    static class SubCall {int state;}
    static Map<Integer,SubCall> sSubCalls=new HashMap<>();
    static Map<SoundTriggerHalEnforcer,Boolean> sOwed=new IdentityHashMap<>();
    static Map<Object,Hung> sHung=new IdentityHashMap<>();
""" + "\n".join(fields+methods) + """
    public static void main(String[] args) {
        if(args[0].startsWith("init")){retry(args[0].substring(4)); return;}
        setSignal(1,true);
        owe(new SoundTriggerHalEnforcer(),"first");
        now=60000; owedCheck();
        now=65000;
        switch(args[0]){
            case "drain": case "refill":
                setSignal(1,false);
                now=95000; resync();
                if(restarts!=1 || !sOwed.isEmpty())throw new AssertionError("debt not drained");
                restarts=0;
                if(args[0].equals("drain")){now=120000; owedCheck();now=1900000;}
                setSignal(1,true); owe(new SoundTriggerHalEnforcer(),"second"); break;
            case "detach": detached(sOwed.keySet().iterator().next()); owe(new SoundTriggerHalEnforcer(),"new"); break;
            case "mode": onMode(3); onMode(0); break;
            case "voice": setSignal(2,true); setSignal(2,false); break;
            case "tel": setSignal(0,true); setSignal(0,false); break;
            case "gap": setSignal(1,false); setSignal(1,true); break;
            case "unknown": sTelFailed=true; updateUnknown(); sTelFailed=false; updateUnknown(); break;
            case "recording": setSignal(2,true); break;
            case "continuous": break;
            default: throw new AssertionError();
        }
        if(now==65000 || now==95000){
            for(now=120000;now<1860000;now+=60000)owedCheck();
        } else now=1960000;
        owedCheck();
        int expected=args[0].equals("continuous") ? 1 : 0;
        if(restarts!=expected)throw new AssertionError(args[0]+" restarts="+restarts+" expected="+expected);
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp, "Replay.java")
    path.write_text(test)
    subprocess.run(["javac", "--release", "11", str(path)], check=True)
    failed = []
    for case in "drain refill detach gap mode tel voice unknown recording continuous initplay initrecord initplayIdle initrecordIdle initplayCallback initrecordCallback".split():
        result = subprocess.run(["java", "-cp", tmp, "Replay", case])
        if result.returncode:
            failed.append(case)
    if failed:
        raise SystemExit("Failed: " + ", ".join(failed))
    print("16/16 sound trigger restart controls passed")
