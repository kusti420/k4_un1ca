#!/usr/bin/env python3
"""Run the production updater on a local JVM with fake Android lifecycle and transport.

Only platform imports, the metadata origin and Android storage paths are substituted.
All queueing, read/write, digest, publication and cancellation code is the shipped Java.
"""
from pathlib import Path
import os
import re
import subprocess
import tempfile

here = Path(__file__).resolve().parent
src = here.parent / "src/com/android/systemupdater"
with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    for name in ("DownloadService.java", "Ota.java", "CheckJobService.java", "BootReceiver.java", "InstallPower.java"):
        code = (src / name).read_text()
        code = re.sub(r"^import (android\.|org\.json\.).*?;\n", "", code, flags=re.M)
        code = code.replace("package com.android.systemupdater;", """package com.android.systemupdater;
import com.android.systemupdater.DownloadTimeoutTest.*;""")
        code = code.replace("android.os.Process.myUid()", "Ownership.myUid()")
        code = code.replace("android.system.OsConstants.", "Ownership.")
        code = code.replace("android.system.Os.", "Ownership.").replace("android.system.ErrnoException", "Ownership.ErrnoException")
        code = code.replace("android.os.Process.", "AndroidProcess.")
        code = code.replace("android.os.SystemClock.", "SystemClock.")
        code = code.replace("android.content.SharedPreferences", "SharedPreferences")
        code = code.replace("android.R.drawable.", "Drawable.").replace("android.util.Log.", "Log.")
        code = code.replace("= baseUrl();", '= "http://fixture/";')
        code = code.replace('"/data/ota_package"', '"ota"').replace('"/cache/recovery/openrecoveryscript"', '"unused-queue"')
        code = code.replace('new File("ota")', 'new FixtureDirectory("ota")')
        if name == "DownloadService.java":
            # The fixture ZIP has 5 MiB: flush it as often in proportion.
            code = code.replace("SYNC_EVERY = 64L << 20", "SYNC_EVERY = 1L << 20")
        if name == "Ota.java":
            code += (here / "Ownership.java").read_text()
        (root / name).write_text(code)
    # Exercise the actual activity's state transitions, replacing only the Android widgets.
    activity = (src / "MainActivity.java").read_text()
    def section(start, end):
        first = activity.index(start)
        return activity[first:activity.index(end, first)]
    # onCreate up to its first widget call: whether the screen is built at all.
    methods = (section("    @Override\n    protected void onCreate", "        getWindow()") + "        shown = true;\n    }\n"
               + section("    private Ota.Meta meta;", "    private boolean checking;")
               + section("    private void check()", "    // ---- information screens")
               + section("    private void confirmDownload()", "    /** FotaMenuProvider")
               + (section("    private void renderAvailable", "    private void renderReady")
                  + section("    private void setBody", "    // ---- shared chrome"))
               .replace("private void renderAvailable", "void drawAvailable")
               + section("    /** An offer screen says first", "    /** What's new"))
    fixture = (here / "DownloadTimeoutTest.java").read_text()
    assert fixture.count("// PRODUCTION_ACTIVITY") == 1
    (root / "DownloadTimeoutTest.java").write_text(fixture.replace("// PRODUCTION_ACTIVITY", methods))
    subprocess.run(["javac", "--release", "11", "-d", root, root / "DownloadTimeoutTest.java",
                    root / "DownloadService.java", root / "Ota.java", root / "CheckJobService.java", root / "BootReceiver.java", root / "InstallPower.java"], check=True)
    # The production code reads ro.build.version.rom_variant through getprop: stand in for it on PATH.
    getprop = root / "getprop"
    getprop.write_text('#!/bin/sh\n[ "$RUNNING_VARIANT" = unreadable ] && exit 1\n'
                       '[ "$1" = ro.build.version.rom_variant ] && echo "$RUNNING_VARIANT" || echo\n')
    getprop.chmod(0o755)
    env = dict(os.environ, PATH=f"{root}{os.pathsep}{os.environ['PATH']}", RUNNING_VARIANT="")
    env.pop("OFFER_VARIANT", None)
    env.pop("SECOND_USER", None)

    def replay(case, work, **variant):
        work.mkdir()
        subprocess.run(["java", "-ea", "-cp", root, "com.android.systemupdater.DownloadTimeoutTest", case],
                       cwd=work, env=dict(env, **variant), timeout=12, check=True)

    # What the screen, dialog and notification say after each way a download or install stops.
    failed = []
    for case in ("screen-network", "screen-io", "screen-damaged", "screen-pause", "screen-timeout", "screen-install"):
        try:
            replay(case, root / case)
        except subprocess.CalledProcessError:
            failed.append(case)
    assert not failed, f"wrong text on screen: {failed}"
    print("PASS screen texts: network, other, damaged, pause, time limit, install refusal")

    # (running variant, "variant" in ota.json or None for no field, offered)
    failed = []
    for number, (running, offer, offered) in enumerate((
            ("", None, True), ("", "", True), ("degoogled", "degoogled", True),
            ("degoogled", None, False), ("", "degoogled", False),
            ("", "future", False), ("degoogled", "future", False),
            ("future", None, False), ("future", "degoogled", False), ("unreadable", None, False))):
        variant = dict(RUNNING_VARIANT=running, EXPECT_OFFER=str(offered).lower())
        if offer is not None:
            variant["OFFER_VARIANT"] = offer
        try:
            replay("job-variant", root / f"variant-{number}", **variant)
        except subprocess.CalledProcessError:
            failed.append((running, offer))
    assert not failed, f"wrong offer for (running, offered) variants {failed}"
    print("PASS variants: 10 running/offered pairs over daily check, manual check, finished and queued download")

    # Every entry point as user 0 and as user 10, then files another account left unreadable in the shared directory.
    failed = []
    for name, case, extra in (("user-0", "job-user", {}), ("user-10", "job-user", {"SECOND_USER": "1"}),
                              ("zip", "job-unreadable-zip", {}), ("part", "job-unreadable-part", {})):
        try:
            replay(case, root / f"account-{name}", **extra)
        except subprocess.CalledProcessError:
            failed.append(name)
    assert not failed, f"system user rule or foreign file handling failed: {failed}"
    print("PASS user 0 and user 10 at every entry point; unreadable foreign zip and part replaced")

    failed = []
    for case in ("job-missed-screen", "job-missed-daily", "job-missed-download"):
        try:
            replay(case, root / case, BOOT="2")
        except (subprocess.CalledProcessError, subprocess.TimeoutExpired):
            failed.append(case)
    assert not failed, f"a missed boot broadcast was not made up for: {failed}"
    print("PASS missed BOOT_COMPLETED: screen, daily check and download finish the old job, one notice")

    failed = []
    for case in ("lost-link", "lost-process"):
        try:
            replay(case, root / case, BOOT="2")
        except (subprocess.CalledProcessError, subprocess.TimeoutExpired):
            failed.append(case)
    assert not failed, f"an interrupted download was not continued: {failed}"
    print("PASS connection closed early, process killed: the download continues with the bytes on disk")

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
        replay(case, root / case)
