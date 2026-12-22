"""Run the storage generator and replay quota failures against its control flow."""
from pathlib import Path
import subprocess
import sys
import tempfile

patch = Path("customize.sh").read_text().split("PYEOF' ||", 1)[1].split("\n", 1)[1].split("\nPYEOF", 1)[0]
fixture = """.method public static schedNextLimitReset()V
    const/16 v2, 0x32d
    const-wide/32 v2, 0x5265c00
    invoke-virtual {v0, v1}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I
.end method
.method public static setDailyQuota(Z)Z
    const-string v1, "/sys/block/zram0/writeback_limit"
    if-eqz p0, :cond_b
    goto :goto_7
    :cond_b
    mul-int/lit8 p0, v4, 0x3
    goto :goto_6

    :catch_3
    const-string v0, "Failed to read quota from /sys/block/zram0/writeback_limit"

    invoke-static {v5, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6
    add-int/2addr v3, v4

    invoke-static {p0, v3}, Ljava/lang/Math;->min(II)I

    move-result p0

    :goto_7
    # boot path
.end method
"""
with tempfile.TemporaryDirectory() as tmp:
    server = Path(tmp) / "smali/com/android/server"
    server.mkdir(parents=True)
    manager = server / "NandswapManager.smali"
    helper = server / "SecNandswapQuota.smali"
    original = Path(sys.argv[1]).read_text() if len(sys.argv) > 1 else fixture
    manager.write_text(original)
    cmd = [sys.executable, "-c", patch, tmp]
    subprocess.run(cmd, check=True)
    nm, quota = manager.read_text(), helper.read_text()
    subprocess.run(cmd, check=True)
    assert (nm, quota) == (manager.read_text(), helper.read_text())
    if len(sys.argv) == 3:
        dex = Path(tmp) / "quota.dex"
        subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-Xmx1g", "-cp", sys.argv[2],
                        "com.android.tools.smali.smali.Main", "assemble", "-a", "34", "-j", "1",
                        "-o", dex, server], check=True)
        assert dex.read_bytes().startswith(b"dex\n")
        print("Manager and helper assembled")
    manager.write_text(original.replace("add-int/2addr v3, v4", "add-int/2addr v3, v2"))
    drift = subprocess.run(cmd, capture_output=True, text=True)

daily = nm.split("setDailyQuota(Z)Z\n", 1)[1].split(".end method", 1)[0]
run = quota.split(".method public run()V", 1)[1]
guard = "const/4 v0, 0x0\n\n    return v0" in daily.split(":catch_3\n    const-string", 1)[1].split(":goto_6", 1)[0]
checked = "->writeQuota(Ljava/lang/String;I)Z\n\n    move-result v0\n\n    return v0" in daily
commits = "->setDailyQuota(Z)Z\n\n    move-result v2\n\n    if-eqz v2, :cond_wait\n\n    sput-wide v0" in run
assert "0x5265c00" in run and "0x36ee80" in run and "JobScheduler;" not in quota
assert "mul-int/lit8 p0, v4, 0x3" in daily and "Math;->min(II)I" in daily
assert "goto :goto_7" in daily and daily.split("\n    :goto_7\n")[1] in original

def replay(balance, fault):
    last, attempts = 0, []
    for hour in range(1, 49):
        if hour - last < 24:
            continue
        issue = fault if hour == 24 else ""
        if issue == "read" and guard:
            attempts.append((hour, balance))
            continue
        target = min(300, (0 if issue == "read" else balance) + 100)
        if issue not in ("open", "write"):
            # A close error occurs after the sysfs store.
            balance = target
        attempts.append((hour, balance))
        if issue in ("open", "write") and checked and commits:
            continue
        last = hour
    return attempts

cases = {"read": (200, [(24, 200), (25, 300)]),
         "write": (200, [(24, 200), (25, 300)]),
         "open": (0, [(24, 0), (25, 100)]),
         "close": (0, [(24, 100), (48, 200)]),
         "success": (150, [(24, 250), (48, 300)])}
results = {k: replay(v[0], k) for k, v in cases.items()}
print(results)
assert results == {k: v[1] for k, v in cases.items()}
assert guard and checked and commits and run.count("sput-wide") == 1
writer = quota.split(".method public static writeQuota", 1)[1].split(".end method", 1)[0]
assert writer.count("Os;->write(") == 1 and writer.count("->closeQuietly(") == 2
assert "if-ne v2, v3, :failed" in writer and ":failed\n    const/4 v0, 0x0\n\n    return v0" in writer
assert drift.returncode and "quota" in drift.stderr
assert "move-result v2\n    :try_end" in writer and ".catch Ljava/lang/Exception; {:try_start .. :try_end} :error" in writer
assert "if-ne v2, v3, :failed\n\n    const/4 v0, 0x1\n\n    return v0" in writer
assert "return" not in writer.split(":error\n    move-exception", 1)[1].split(":failed", 1)[0]
