"""Production K4Radio against telephony fakes and a radio log with planted private data. No SDK or phone."""
import subprocess
import tempfile
from pathlib import Path

SRC = Path(__file__).resolve().parents[1]/'src/settings/K4Radio.java'
STUBS = {
'android.content.ContentResolver': 'public class ContentResolver{}',
'android.content.Context': '''public class Context{
 public ContentResolver getContentResolver(){return null;}
 public <T> T getSystemService(Class<T> c){return c.cast(new android.telephony.TelephonyManager(-1));}
}''',
'android.os.SystemClock': 'public class SystemClock{public static long elapsedRealtime(){return 5000;}}',
'android.provider.Settings': '''public class Settings{public static class Global{
 public static int getInt(android.content.ContentResolver r,String k,int d){return d;}}}''',
'android.telephony.SubscriptionManager': '''public class SubscriptionManager{
 public static int[] subs={3,8}; public static int data=8;
 public static int getSubscriptionId(int slot){return subs[slot];}
 public static int getDefaultDataSubscriptionId(){return data;}
 public static int getSlotIndex(int sub){for(int i=0;i<2;i++)if(sub>=0&&subs[i]==sub)return i;return -1;}
}''',
'android.telephony.TelephonyManager': '''public class TelephonyManager{
 public static int modems=2; public static boolean denied; final int sub;
 public TelephonyManager(int s){sub=s;}
 public int getActiveModemCount(){return modems;}
 public TelephonyManager createForSubscriptionId(int s){return new TelephonyManager(s);}
 int guard(int v){if(denied)throw new SecurityException("PRIVATE");return v;}
 public boolean isDataEnabledForReason(int r){return guard(r)!=3||sub!=8;}
 public long getAllowedNetworkTypesForReason(int r){return guard(r)==1?(1L<<12):(1L<<12)|(1L<<19)|(1L<<2);}
 public int getDataNetworkType(){return guard(sub==8?3:13);}
 public int getVoiceNetworkType(){return guard(sub==8?15:13);}
 public int getDataState(){return guard(sub==8?0:2);}
 public boolean isImsRegistered(){return guard(sub)==3;}
}''',
}
HARNESS = r'''
package com.samsung.android.settings.extended.ui;
import java.io.*; import java.util.*;
import android.telephony.*;
public class RadioHarness {
  static void has(String text,String... wanted){for(String w:wanted)if(!Arrays.asList(text.split("\n")).contains(w))throw new AssertionError("missing "+w+" in\n"+text);}
  static void is(String message,String wanted){String got=K4Radio.event(message);if(!Objects.equals(got,wanted))throw new AssertionError(message+" -> "+got);}
  public static void main(String[] a) throws Exception {
    // libsec-ril: a refused modem restart (hub 462) must be told from an accepted one.
    is("CP Force Reset(1)","cp_reset_sent");
    is("ioctl(RESET) error(-1) errno = 13","cp_reset_refused errno=13");
    is("Could not connect to qmi driver, errno 61","cp_reset_refused errno=61");
    is("!@Force CP RESET by MNR","cp_reset_by_network");
    is("!@Force CP Reset by CP Request","cp_reset_by_modem");
    is("!@Force CP RESET by User","cp_reset_by_user");
    // telephony-common: who took the data connection down (hub 463).
    is("onTearDown: reason=DATA_DISABLED","data_teardown reason=DATA_DISABLED");
    is("doRecovery(): restarting radio","data_recovery step=radio_restart");
    is("doRecovery(): modem reset","data_recovery step=modem_reset");
    is("doRecovery(): cleanup all connections","data_recovery step=data_cleanup");
    is("doRecovery(): get data call list","data_recovery step=call_list");
    is("[0412]> SETUP_DATA_CALL,reason=NORMAL,apn=private.apn [PHONE1]","ril_setup_data_call dir=sent slot=1");
    is("[0412]< SETUP_DATA_CALL DataCallResponse: { cause=33 addresses=[10.1.2.3/32] } [PHONE1]","ril_setup_data_call dir=got slot=1 cause=33");
    is("[0413]< RADIO_POWER error: com.android.internal.telephony.CommandException: RADIO_NOT_AVAILABLE [PHONE0]","ril_radio_power dir=got slot=0 error=RADIO_NOT_AVAILABLE");
    is("[UNSL]< UNSOL_MODEM_RESTART PRIVATE reason [PHONE0]","ril_unsol_modem_restart dir=got slot=0");
    // Requests that carry identity are not on the list at all.
    for(String s:new String[]{"[0001]< GET_IMSI 248011234567890 [SUB0]","[0002]> DIAL +37255512345 [SUB0]","[0003]< GET_SIM_STATUS iccid=89372011234567890123 [SUB0]","[0004]< OPERATOR {PRIVATE, PRIV, 24801} [SUB0]","gibberish +37255512345"}) is(s,null);

    StringBuilder log=new StringBuilder("--------- beginning of radio\n");
    log.append("         1000010.250  1234  1300 D RILJ    : ignored: clock too short\n");
    log.append("      1700000010.250  1234  1300 D RILJ    : [0412]> SETUP_DATA_CALL,apn=private.apn,user=PRIVATE [PHONE1]\n");
    log.append("      1700000011.500  1001  1234  1300 D DN-2-C  : onTearDown: reason=RAT_NOT_ALLOWED imsi=248011234567890\n");
    log.append("      1700000012.000  1234  1300 E RILD    : ioctl(RESET) error(-1) errno = 13\n");
    log.append("      1700000013.000  1234  1300 D RILJ    : [0002]> DIAL +37255512345 [PHONE0]\n");
    String text=K4Radio.parse(new BufferedReader(new StringReader(log.toString())),1700000000000L);
    has(text,"radio_log=received","radio_lines=4","radio_first_ms=10250","radio_last_ms=13000","radio_events_omitted=0",
        "count_cp_reset_refused=1","10250\tril_setup_data_call dir=sent slot=1","11500\tdata_teardown reason=RAT_NOT_ALLOWED","12000\tcp_reset_refused errno=13");
    for(String secret:new String[]{"PRIVATE","private","248011","37255","DIAL"}) if(text.contains(secret)) throw new AssertionError("leaked "+secret);
    // The newest events stay; the loss is counted.
    StringBuilder many=new StringBuilder();
    for(int i=0;i<K4Radio.MAX_EVENTS+5;i++) many.append("1700000").append(100+i).append(".000 1 1 D RILC : CP Force Reset(1)\n");
    text=K4Radio.parse(new BufferedReader(new StringReader(many.toString())),1700000000000L);
    has(text,"radio_events_omitted=5","count_cp_reset_sent=305","404000\tcp_reset_sent");
    has(K4Radio.parse(new BufferedReader(new StringReader("logcat: denied\n")),0),"radio_log=unavailable");

    // No logcat on this host: the snapshot must survive that.
    android.content.Context c=new android.content.Context();
    text=K4Radio.summary(c);
    has(text,"radio_log=unavailable","data_slot=1","slot0_sim=active","slot0_data_radio=4g","slot0_ims=on","slot0_allowed_user=3g,4g,5g","slot0_allowed_power=4g",
        "slot1_data_radio=3g","slot1_voice_radio=3g","slot1_data_state=disconnected","slot1_data_thermal=off","slot1_data_user=on","slot1_ims=off");
    SubscriptionManager.subs[1]=-1; SubscriptionManager.data=3;
    has(K4Radio.summary(c),"data_slot=0","slot0_sim=active","slot1_sim=absent");
    TelephonyManager.modems=1; SubscriptionManager.subs[1]=8;
    has(K4Radio.summary(c),"slot0_sim=active","slot1_sim=absent");
    SubscriptionManager.subs[0]=-1; SubscriptionManager.data=-1;
    has(K4Radio.summary(c),"data_slot=none","slot0_sim=absent","slot1_sim=absent");
    SubscriptionManager.subs[0]=3; TelephonyManager.denied=true; text=K4Radio.summary(c);
    has(text,"slot0_data_user=unknown","slot0_data_radio=unknown","slot0_ims=unknown");
    if(text.contains("PRIVATE")) throw new AssertionError("leak");
  }
}
'''
with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    files = [SRC]
    for name, source in STUBS.items():
        path = root.joinpath(*name.split('.')).with_suffix('.java')
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(f'package {name.rpartition(".")[0]};\n{source}')
        files.append(path)
    (root/'RadioHarness.java').write_text(HARNESS)
    subprocess.run(['javac','--release','11','-nowarn','-d',root,*files,root/'RadioHarness.java'],check=True)
    subprocess.run(['java','-cp',root,'com.samsung.android.settings.extended.ui.RadioHarness'],check=True)
print('radio: labels, private data, limits, single, dual and empty slots, denied access')
