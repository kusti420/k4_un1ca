#!/usr/bin/env python3
"""K4Wifi: Wi-Fi state at export as fixed words and counts, no network name."""
import limits
import subprocess, sys, tempfile
from pathlib import Path

PACKAGE = 'com.samsung.android.settings.extended.ui'
FAKES = {
    'android.content.Context': 'public class Context{public Object wifi; public <T> T getSystemService(Class<T> c){return c.cast(wifi);}}',
    'android.net.wifi.WifiInfo': '''public class WifiInfo{public int id=2, speed=65; public String getSupplicantState(){return "COMPLETED";}
 public int getLinkSpeed(){return speed;} public int getNetworkId(){return id;} public String getSSID(){throw new AssertionError("name read");}}''',
    'android.net.wifi.WifiConfiguration': '''public class WifiConfiguration{
 public int networkId; public String SSID="PERSONAL_SSID", BSSID="aa:bb:cc:dd:ee:ff"; public Status status;
 public static class Status{int kind,why; public Status(int k,int w){kind=k;why=w;}
  public int getNetworkSelectionStatus(){return kind;} public int getNetworkSelectionDisableReason(){return why;}
  public static String getNetworkSelectionDisableReasonString(int r){return r==3?"NETWORK_SELECTION_DISABLED_DHCP_FAILURE":r==8?"NETWORK_SELECTION_DISABLED_BY_WRONG_PASSWORD":"PERSONAL_SSID x";}}
 public Status getNetworkSelectionStatus(){return status;}
 public WifiConfiguration(int id,int kind,int why){networkId=id;status=new Status(kind,why);}
}''',
    'android.net.wifi.WifiManager': '''public class WifiManager{
 public int state=3; public WifiInfo info=new WifiInfo(); public java.util.List<WifiConfiguration> list=new java.util.ArrayList<>(); public boolean deny;
 public int getWifiState(){return state;} public WifiInfo getConnectionInfo(){return info;}
 public java.util.List<WifiConfiguration> getConfiguredNetworks(){if(deny)throw new SecurityException();return list;}
}''',
}
TRIAL = '''
package ''' + PACKAGE + ''';
import android.content.Context;
import android.net.wifi.*;
public class Trial {
 static String run(Context c){StringBuilder out=new StringBuilder();K4Wifi.summary(c,out);
  for(String line:out.toString().split("\\n"))assert line.matches("wifi_[a-z_]+=[a-z0-9_,]+"):line;
  assert !out.toString().toLowerCase().contains("personal")&&!out.toString().contains("aa:bb");return out.toString();}
 public static void main(String[] a){
  Context c=new Context(); WifiManager w=new WifiManager(); c.wifi=w;
  w.list.add(new WifiConfiguration(1,2,8)); w.list.add(new WifiConfiguration(2,1,3)); w.list.add(new WifiConfiguration(3,0,0));
  String out=run(c);
  for(String want:new String[]{"wifi_switch=on","wifi_supplicant=completed","wifi_link_speed=50_to_199","wifi_saved=3",
    "wifi_current_disabled=temporary","wifi_current_disabled_reason=disabled_dhcp_failure","wifi_disabled_temporary=1",
    "wifi_disabled_permanent=1","wifi_disabled_reasons=disabled_by_wrong_password,disabled_dhcp_failure"})
   assert out.contains(want+"\\n"):want+" "+out;
  w.info.id=-1; w.info.speed=-1; w.list.clear(); w.list.add(new WifiConfiguration(1,1,99)); w.state=1;
  out=run(c);
  assert out.contains("wifi_switch=off")&&out.contains("wifi_current_disabled=no_current_network")
    &&out.contains("wifi_disabled_reasons=unknown")&&out.contains("wifi_link_speed=unknown"):out;
  w.deny=true; assert run(c).contains("wifi_saved=unknown");
  c.wifi=null; out=run(c); assert out.contains("wifi_switch=unknown")&&out.contains("wifi_saved=unknown"):out;
  System.out.println("K4Wifi export words verified");
 }
}
'''

def main():
    src = Path(__file__).resolve().parent.parent / 'src/settings/K4Wifi.java'
    with tempfile.TemporaryDirectory() as temp:
        root = Path(temp)
        for name, body in FAKES.items():
            f = root / (name.replace('.', '/') + '.java')
            f.parent.mkdir(parents=True, exist_ok=True)
            f.write_text('package ' + name.rsplit('.', 1)[0] + ';\n' + body)
        (root / 'Trial.java').write_text(TRIAL)
        limits.run(['javac', '--release', '11', '-d', temp, *root.rglob('*.java'), src], check=True)
        limits.run(['java', '-ea', '-cp', temp, PACKAGE + '.Trial'], check=True)

if __name__ == '__main__':
    main()
