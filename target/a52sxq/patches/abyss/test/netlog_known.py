#!/usr/bin/env python3
"""The exported network log masks the phone's own values. When one source of them cannot be asked there is no export:
the caller gets the source's name, the log one line, neither with a value. When all answer, every value is masked."""
import argparse, subprocess, tempfile
from pathlib import Path

SRC = Path(__file__).resolve().parents[1] / "app/src/org/ichthys/abyss/NetLog.java"
STUBS = {
    "android/content/Context": "public class Context { public static String refused = \"\"; public static <T> T ask(String n, T v) { if (refused.equals(n)) throw new SecurityException(\"private-value\"); return v; }"
        " public <T> T getSystemService(Class<T> c) { try { return c.getDeclaredConstructor().newInstance(); } catch (ReflectiveOperationException e) { throw new AssertionError(e); } } public Object getContentResolver() { return null; } }",
    "android/net/wifi/WifiConfiguration": "public class WifiConfiguration { public String SSID = \"\\\"home net\\\"\"; }",
    "android/net/wifi/WifiInfo": "public class WifiInfo { public String getSSID() { return \"home net\"; } }",
    "android/net/wifi/WifiManager": "public class WifiManager { public static class Ap { public String getSsid() { return \"my hotspot\"; } } public java.util.List<WifiConfiguration> getConfiguredNetworks() { return android.content.Context.ask(\"wifi_names\", java.util.List.of(new WifiConfiguration())); }"
        " public WifiInfo getConnectionInfo() { return new WifiInfo(); } public Ap getSoftApConfiguration() { return android.content.Context.ask(\"hotspot_name\", new Ap()); } }",
    "android/provider/Settings": "public class Settings { static class B { public static String getString(Object r, String k) { return android.content.Context.ask(\"device_name\", \"my phone\"); } } public static class Global extends B {} public static class Secure extends B {} public static class System extends B {} }",
    "android/telephony/TelephonyManager": "public class TelephonyManager { public String getImei(int s) { return android.content.Context.ask(\"sim_values\", \"350000000000001\"); } public TelephonyManager createForSubscriptionId(int i) { return this; } public String getSubscriberId() { return \"248010000000001\"; } public String getLine1Number() { return null; } }",
    "android/telephony/SubscriptionInfo": "public class SubscriptionInfo { public int getSubscriptionId() { return 1; } public String getIccId() { return \"893720000001\"; } public String getNumber() { return null; } }",
    "android/telephony/SubscriptionManager": "public class SubscriptionManager { public java.util.List<SubscriptionInfo> getActiveSubscriptionInfoList() { return java.util.List.of(new SubscriptionInfo()); } }",
    "android/os/Build": "public class Build { public static String getSerial() { return android.content.Context.ask(\"serial\", \"SERIAL01\"); } }",
    "android/accounts/Account": "public class Account { public String name = \"me at home\"; }",
    "android/accounts/AccountManager": "public class AccountManager { public static AccountManager get(android.content.Context c) { return android.content.Context.ask(\"accounts\", new AccountManager()); } public Account[] getAccounts() { return new Account[] {new Account()}; } }",
    "android/net/Uri": "public class Uri { public static String encode(String s) { return java.net.URLEncoder.encode(s, java.nio.charset.StandardCharsets.UTF_8); } }",
    "android/util/Log": "public class Log { public static int w(String t, String s) { System.out.println(t + \"|\" + s); return 0; } }",
}

SOURCES = ["wifi_names", "hotspot_name", "device_name", "sim_values", "serial", "accounts"]
VALUES = ["home net", "my hotspot", "my phone", "350000000000001", "893720000001", "248010000000001", "SERIAL01", "me at home"]

def main():
    p = argparse.ArgumentParser(); p.add_argument("--source", type=Path, default=SRC); a = p.parse_args()
    s = a.source.read_text()
    body = s[s.index("    static Pattern known(Context c)"):s.index("    /** One zip of everything recorded")]
    with tempfile.TemporaryDirectory() as t:
        t = Path(t)
        for n, c in STUBS.items():
            f = t / f"{n}.java"; f.parent.mkdir(parents=True, exist_ok=True)
            f.write_text(f"package {n.rpartition('/')[0].replace('/', '.')};\n{c}\n")
        (t / "T.java").write_text("import android.content.Context; import android.net.Uri; import java.io.IOException; import java.util.regex.Pattern;\npublic class T {\n" + body +
            "    public static void main(String[] a) throws Exception { Context.refused = a[0]; try { new java.io.StringReader(\"\").read(); Pattern p = known(new Context());"
            " for (int i = 1; i < a.length; i++) System.out.println(\"export|\" + p.matcher(a[i]).replaceAll(\"<hidden>\")); }"
            " catch (IOException e) { System.out.println(\"none|\" + e.getMessage()); } }\n}\n")
        subprocess.run(["javac", "-nowarn", "-d", t / "o", *t.rglob("*.java")], check=True)
        run = lambda refused: subprocess.run(["java", "-cp", t / "o", "T", refused, *VALUES], check=True, capture_output=True, text=True).stdout.splitlines()
        assert run("") == ["export|<hidden>"] * len(VALUES), run("")
        wrong = []
        for name in SOURCES:
            want = [f"K4CAUSE|K4CAUSE action=netlog_export step=masking/{name} expected=values_to_mask got=SecurityException waiting_on=none since=unknown last_good=unknown src=abyss", f"none|{name}"]
            if run(name) != want: wrong.append((name, run(name)))
        assert not wrong, f"exported with readable values: {wrong}"
    print("PASS: all values masked when every source answers; no export and one reason for each of", len(SOURCES), "sources that does not")

main()
