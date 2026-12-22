import android.bluetooth.BluetoothAdapter;
import android.content.Context;
import android.os.Queue;
import com.samsung.android.server.audio.BtHeadSar;
import java.util.*;

/**
 * The states and events of the head SAR backoff.
 *   Ear (owner AudioDeviceBroker):              EAR_ON, EAR_OFF
 *   Bluetooth (owner BluetoothManagerService):  BT_ON (12); BT_NOT_ON (10 off, 11 turning on, 13 turning off)
 *   OFF_QUIET  Bluetooth not on: events only change what is remembered
 *   ON_NORMAL  controller has 26 00
 *   ON_BACKOFF controller has 26 01
 */
public class StateTest {
    static Context ctx;
    static int failed, run;

    static void boot() {
        BluetoothAdapter.exists = true; BluetoothAdapter.processDead = false; BluetoothAdapter.fault = null;
        BluetoothAdapter.state = 10; BluetoothAdapter.calls = 0; BluetoothAdapter.hci.clear();
        ctx = new Context();
        BtHeadSar.start(ctx);
        if (!BluetoothAdapter.ACTION_STATE_CHANGED.equals(ctx.action) || ctx.scheduler == null)
            throw new AssertionError("receiver must listen to the adapter state on the helper's own thread");
    }
    static void ear(boolean on) { BtHeadSar.setEar(on); Queue.drain(); }
    static void bt(int... states) {
        for (int s : states) { BluetoothAdapter.state = s; ctx.broadcast(s); Queue.drain(); }
    }
    static final int[] ON = {11, 12}, OFF = {13, 10};

    static void expect(String name, Integer... want) {
        run++;
        List<Integer> got = new ArrayList<>(BluetoothAdapter.hci);
        if (got.equals(Arrays.asList(want))) { System.out.println("ok   " + name + " " + got); return; }
        failed++;
        System.out.println("FAIL " + name + ": sent " + got + ", expected " + Arrays.asList(want));
    }
    static void noCall(String name) {
        run++;
        if (BluetoothAdapter.calls == 0) { System.out.println("ok   " + name + " (no call)"); return; }
        failed++;
        System.out.println("FAIL " + name + ": " + BluetoothAdapter.calls + " calls");
    }

    public static void main(String[] a) {
        boot(); bt(ON); expect("BT_ON without a call: current state once", 0);
        ear(true); expect("EAR_ON", 0, 1);
        ear(false); expect("EAR_OFF", 0, 1, 0);

        boot(); bt(ON); ear(true); ear(true); ear(false); ear(false);
        expect("a repeated ear event sends nothing", 0, 1, 0);

        boot(); bt(ON); ear(true); ear(false); ear(true); ear(false);
        expect("earpiece, speaker or headset, earpiece, end of call", 0, 1, 0, 1, 0);

        boot(); ear(true); ear(false); noCall("Bluetooth off for the whole call");
        bt(ON); expect("BT_ON after that call", 0);

        boot(); ear(true); bt(ON); expect("BT_ON during a call at the ear", 1);
        ear(false); expect("end of that call", 1, 0);

        boot(); bt(ON); ear(true); bt(OFF); ear(false); expect("Bluetooth off during the call", 0, 1);
        bt(ON); expect("on again after the call: 26 00", 0, 1, 0);

        boot(); bt(ON); ear(true); bt(OFF); bt(ON); expect("airplane mode on and off during the call", 0, 1, 1);

        boot(); bt(ON); ear(true); BluetoothAdapter.processDead = true; ear(false);
        expect("EAR_OFF while the Bluetooth process is dead", 0, 1);
        bt(OFF); BluetoothAdapter.processDead = false; bt(ON); expect("process restarted: current state once", 0, 1, 0);

        boot(); bt(ON); ear(true); bt(OFF); bt(ON); expect("process restarted at the ear", 0, 1, 1);

        boot(); bt(11, 12, 12); ear(true); bt(12);
        expect("BT_ON also broadcast to a work profile: no second send", 0, 1);

        boot(); bt(ON); ear(true); bt(13, 13, 10, 10, 11, 11, 12, 12);
        expect("user switch with a work profile", 0, 1, 1);

        boot(); BtHeadSar.setEar(true); BtHeadSar.setEar(false); BtHeadSar.setEar(true);
        run++;
        if (BluetoothAdapter.calls != 0) { failed++; System.out.println("FAIL setEar called Bluetooth itself"); }
        BluetoothAdapter.state = 12; ctx.broadcast(12); Queue.drain();
        expect("busy helper thread: order kept, last state sent", 1);

        boot(); BluetoothAdapter.exists = false; bt(ON); ear(true); ear(false); noCall("no Bluetooth adapter");

        for (Throwable t : new Throwable[] {new SecurityException("x"), new NoSuchMethodError("x")}) {
            boot(); BluetoothAdapter.fault = t; bt(ON); ear(true);
            BluetoothAdapter.fault = null; ear(false);
            expect(t.getClass().getSimpleName() + " from Bluetooth does not end system_server", 0);
        }
        System.out.println(run + " cases, " + failed + " failed");
        if (failed != 0) System.exit(1);
    }
}
