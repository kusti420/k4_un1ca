#!/usr/bin/env python3
"""Run the production updater on a local JVM with fake Android lifecycle and transport.

Only platform imports, the metadata origin and Android storage paths are substituted.
All queueing, read/write, digest, publication and cancellation code is the shipped Java.
"""
from pathlib import Path
import re
import subprocess
import tempfile

here = Path(__file__).resolve().parent
src = here.parent / "src/com/android/systemupdater"
with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    for name in ("DownloadService.java", "Ota.java", "CheckJobService.java", "BootReceiver.java"):
        code = (src / name).read_text()
        code = re.sub(r"^import (android\.|org\.json\.).*?;\n", "", code, flags=re.M)
        code = code.replace("package com.android.systemupdater;", """package com.android.systemupdater;
import com.android.systemupdater.DownloadTimeoutTest.*;""")
        code = code.replace("android.os.Process.myUid()", "Ownership.myUid()")
        code = code.replace("android.system.Os.", "Ownership.").replace("android.system.ErrnoException", "Ownership.ErrnoException")
        code = code.replace("android.os.Process.", "AndroidProcess.")
        code = code.replace("android.os.SystemClock.", "SystemClock.")
        code = code.replace("android.content.SharedPreferences", "SharedPreferences")
        code = code.replace("android.R.drawable.", "Drawable.").replace("android.util.Log.", "Log.")
        code = code.replace("= baseUrl();", '= "http://fixture/";')
        code = code.replace('"/data/ota_package"', '"ota"').replace('"/cache/recovery/openrecoveryscript"', '"unused-queue"')
        code = code.replace('new File("ota")', 'new FixtureDirectory("ota")')
        if name == "Ota.java":
            code += (here / "Ownership.java").read_text()
        (root / name).write_text(code)
    # Exercise the actual activity's state transitions, replacing only the Android widgets.
    activity = (src / "MainActivity.java").read_text()
    def section(start, end):
        first = activity.index(start)
        return activity[first:activity.index(end, first)]
    methods = (section("    private Ota.Meta meta;", "    private boolean checking;")
               + section("    private void check()", "    // ---- information screens")
               + section("    private void confirmDownload()", "    /** FotaMenuProvider"))
    fixture = (here / "DownloadTimeoutTest.java").read_text()
    assert fixture.count("// PRODUCTION_ACTIVITY") == 1
    (root / "DownloadTimeoutTest.java").write_text(fixture.replace("// PRODUCTION_ACTIVITY", methods))
    subprocess.run(["javac", "--release", "11", "-d", root, root / "DownloadTimeoutTest.java",
                    root / "DownloadService.java", root / "Ota.java", root / "CheckJobService.java", root / "BootReceiver.java"], check=True)
    for case in ("tight-queued", "roomy-queued", "rehash-queued", "script-queued",
                 "job-legacy-changed", "job-legacy-denied-changed", "job-legacy-reused", "job-legacy-roundtrip",
                 "older-alert", "older-denied", "older-rollback-alert", "unknown-alert",
                 "space-fresh", "space-resume", "offer-larger", "offer-digest", "offer-size", "offer-version", "offer-dialog",
                 "meter-before-service", "meter-after-meta", "meter-stable",
                 "meter-redelivery", "meter-route-change", "meter-unknown",
                 "offer-same", "offer-url", "offer-ready", "offer-redelivery", "offer-retry",
                 "offer-stale", "offer-missing", "offer-install", "offer-install-delay", "offer-pause",
                 "offer-detached", "offer-local", "offer-rehash", "reopen-empty", "reopen-invalid", "reopen-old", "reopen-new",
                 "stop-before-delivery", "stopped-zip", "stopped-partial", "rollback-zip", "rollback-partial",
                 "boot-part", "boot-invalid-part", "boot-stale-part", "boot-zip", "boot-damaged", "boot-bad-version", "boot-wrong-type",
                 "redelivered", "retry-metered", "retry-stop", "retry-exhaust", "tight-space", "after-rename", "progress-gate", "job-late-local-same", "job-late-local-change", "job-late-denied-same", "job-late-denied-change", "job-disk-change", "job-disk-same", "job-late-change", "job-late-same", "job-channel-change", "job-denied-change", "job-denied-same", "job-change", "job-same", "replacement-alert", "prior-alert", "matching-alert", "extra-full", "extra-resume", "short200", "short206", "wrong-end", "wrong-range", "wrong-total", "missing-range", "mixed-case", "replay-read-pause", "replay-read-timeout", "replay-pause", "replay-timeout", "parse-timeout", "parse-pause", "stream-timeout", "stream-pause", "zipstream-timeout", "zipstream-pause", "range-stop-timeout", "range-stop-pause", "disk-full", "disk-prefix", "http-503", "http-429", "http-416", "http-404", "rotate-build", "eof-retry", "metadata-timeout", "pause-resume", "hash-timeout", "publication-timeout",
                 "hash-mismatch", "replaced-range", "normal", "newer-alert", "deny-cancel", "deny-progress", "deny-ready", "deny-both",
                 "stale-build-part", "oversized-part", "complete-part", "eof-response", "removed-build"):
        work = root / case
        work.mkdir()
        subprocess.run(["java", "-ea", "-cp", root, "com.android.systemupdater.DownloadTimeoutTest", case],
                       cwd=work, timeout=12, check=True)
