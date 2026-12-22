#!/usr/bin/env bash
# Replay the real selector and sampler with deterministic counters, time and routes.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
{
cat <<'JAVA'
import java.util.*;
import java.io.File;
class Active {
    record Network(String iface, int transport) {}
    record LinkProperties(String name) { String getInterfaceName() { return name; } }
    record NetworkCapabilities(int transport, List<Network> underlays) {
        static final int TRANSPORT_VPN=4, TRANSPORT_WIFI=1, NET_CAPABILITY_INTERNET=12;
        boolean hasCapability(int c) { return c == NET_CAPABILITY_INTERNET; }
        boolean hasTransport(int t) { return transport == t; }
        List<Network> getUnderlyingNetworks() { return underlays; }
    }
    static final Network cell=new Network("rmnet0",0), wifi=new Network("wlan0",1), vpn=new Network("tun0",4);
    record ConnectivityManager(Network active, Network[] visible, List<Network> underlays) {
        Network getActiveNetwork() { return active; }
        Network[] getAllNetworks() { return visible; }
        NetworkCapabilities getNetworkCapabilities(Network n) {
            return Arrays.asList(visible).contains(n) ? new NetworkCapabilities(n.transport(),underlays) : null;
        }
        LinkProperties getLinkProperties(Network n) { return new LinkProperties(n.iface()); }
    }
    ConnectivityManager cm;
    ConnectivityManager getSystemService(Class<?> type) { return cm; }
    File dir = new File(".");
    boolean running;
    Network sending;
    String alert;
    int tick;
    class Thread {
        void sleep(long ms) throws InterruptedException { if (++tick == 4) throw new InterruptedException(); }
    }
    final Thread Thread = new Thread();
    class SystemClock { long elapsedRealtime() { return 30000L + tick * 1000; } }
    final SystemClock SystemClock = new SystemClock();
    static class NetLog {
        static void cap(File owner,File f) {}
        static String now() { return ""; }
        static void append(File owner,File f,String msg) { if (msg.contains("sampler error")) throw new AssertionError(msg); }
    }
    Map<String,long[]> counters() {
        int tx = new int[]{0,3,5,5}[tick];
        return Map.of(cell.iface(),new long[]{0,sending==cell?tx:0,0,0},
                      wifi.iface(),new long[]{0,sending==wifi?tx:0,0,0});
    }
    void mark(String type,String msg) { alert = msg; }
    int errors, tests;
    void check(Network active,List<Network> underlays,Network expected,Network... visible) {
        cm = new ConnectivityManager(active,visible,underlays);
        String iface = expected == null ? null : expected.iface();
        String selected = physicalDefault();
        for (Network source : List.of(cell,wifi)) {
            sending=source; alert=null; tick=-1; running=true;
            sample();
            String want = source == expected ? "default="+iface+" tx+5 rx+0 in 3 s" : null;
            tests++;
            if (!Objects.equals(selected,iface) || !Objects.equals(alert,want)) {
                errors++;
                System.err.println("expected "+iface+" selected "+selected+" sending "+source+" alert "+alert);
            }
        }
    }
    void run() {
        check(cell,null,cell,wifi,cell);
        check(cell,null,cell,cell,wifi);
        check(wifi,null,wifi,cell,wifi);
        check(null,null,null,cell,wifi);
        check(cell,null,null,wifi);
        check(vpn,List.of(cell),cell,vpn,wifi,cell);
        check(vpn,List.of(wifi),wifi,cell,vpn,wifi);
        check(vpn,null,null,vpn,cell);
        check(vpn,List.of(),null,vpn,wifi);
        check(vpn,List.of(wifi,cell),null,cell,wifi,vpn);
        check(vpn,List.of(cell),null,wifi,vpn);
        check(vpn,List.of(vpn),null,vpn,cell);
        if (errors>0) throw new AssertionError(errors+" of "+tests+" active network replays failed");
        System.out.println(tests+" active network replays passed");
    }
    public static void main(String[] args) { new Active().run(); }
JAVA
sed -n '/private String physicalDefault()/,/\/\/ ---- path probe/p' src/org/ichthys/abyss/NetLogService.java
echo '}'
} > "$tmp/Active.java"
java -XX:ActiveProcessorCount=1 "$tmp/Active.java"
