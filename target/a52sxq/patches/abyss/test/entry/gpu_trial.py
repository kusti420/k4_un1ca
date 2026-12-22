"""Exercise the shared Enter.request path before any radio handoff."""
from pathlib import Path
import subprocess
import tempfile

base = Path(__file__).with_name("wifi_restore.py")
# Reuse the production entry, rollback and radio doubles without running
# the whole restore matrix twice.
source = base.read_text().split("with tempfile.TemporaryDirectory() as folder:")[0]
env = {"__file__": str(base)}
exec(compile(source, str(base), "exec"), env)
fixture = env["fixture"]
read = "static String get(String key, String fallback) { return fallback; }"
assert fixture.count(read) == 1
fixture = fixture.replace(read, """
    static String trial, rootfree, service;
    static String get(String key, String fallback) {
        switch(key) {
            case "persist.sys.gpudrv.trial": return trial;
            case "ro.gpudrv.rootfree": return rootfree;
            case "init.svc.gpudrv_settle": return service;
            default: return fallback;
        }
    }
""")
fixture = fixture[:fixture.index("    public static void main(")] + """
    public static void main(String[] args) {
        int count = 0;
        for (String root : new String[]{"0", "1", ""}) {
            for (String service : new String[]{"", "running", "stopped", "unknown"}) {
                for (String trial : new String[]{"testing", "ok", "pending", "failed", "", "unknown"}) {
                    Context c = fresh("keepInAirplane");
                    SystemProperties.rootfree = root;
                    SystemProperties.trial = trial;
                    SystemProperties.service = service;
                    int result = Enter.request(c);
                    boolean defer = root.equals("0") && trial.equals("testing") && (service.isEmpty() || service.equals("running"));
                    if (defer) {
                        if (result != Enter.FAILED || requests != 0 || shutdowns != 0 || writes != 0
                                || !saved.disk.isEmpty() || Enter.inFlight() || c.cm.calls != 0)
                            throw new AssertionError("entry during trial " + service);
                        SystemProperties.trial = "ok";
                        result = Enter.request(c);
                    }
                    if (result != Enter.STARTED || requests != 1)
                        throw new AssertionError(root + "/" + trial + "/" + service);
                    count++;
                }
            }
        }
        System.out.println("GPU trial entry controls passed " + count);
    }
"""
with tempfile.TemporaryDirectory() as folder:
    src = Path(folder) / "Restore.java"
    src.write_text(fixture + "static " + env["production"] + "static " + env["receiver"] + "}")
    subprocess.run(["javac", "-d", folder, src], check=True)
    subprocess.run(["java", "-cp", folder, "Restore"], cwd=folder, check=True)
