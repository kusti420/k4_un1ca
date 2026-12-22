"""Offline regression for wrapper-backed dex verification results."""
from concurrent.futures import ThreadPoolExecutor
import os
from threading import Barrier
from pathlib import Path
import tempfile
import zipfile
from unittest.mock import patch

from verify_dex import ApexCache, Runner, prune


def check_apex(root):
    # Independent verifier processes can finish extracting the same key
    # after another process has already begun consuming its files.
    package = root / "test.apex"
    with zipfile.ZipFile(package, "w") as archive:
        archive.writestr("apex_manifest.pb", b"fixture")
        archive.writestr("apex_payload.img", bytes(2048))
    cache = ApexCache(str(root))
    cache.debugfs = "/bin/true"
    out = str(Path(cache.dir) / "fixture")
    with zipfile.ZipFile(package) as archive:
        for i in range(2):
            assert cache._extract(archive, "apex_payload.img", out) == out
            if i == 0:
                reader = open(Path(out) / "apex_manifest.pb", "rb")
    with reader:
        assert os.path.samefile(reader.fileno(), Path(out) / "apex_manifest.pb")
    assert (Path(out) / ".done").is_file()
    scratch = Path(cache.dir) / "fixture.tmp123"
    scratch.mkdir()
    stale = Path(cache.dir) / "stale"
    stale.mkdir()
    prune(str(root))
    assert not stale.exists() and scratch.exists() and Path(out).exists()
    print("PASS concurrent APEX publication retains active reader")


def check(root):
    check_apex(root)
    apex = root / "system/system/apex"
    apex.mkdir(parents=True)
    for name in ("art", "runtime", "i18n", "os.statsd", "tzdata"):
        (apex / f"com.android.{name}.apex").write_bytes(name.encode())
    host = root / "classes.dex"
    host.write_bytes(b"unchanged dex")
    job = dict(host=str(host), device="/system/app/test.apk", mode="app", files=[], args=[])

    # Force two successful jobs to reach publication before either renames.
    runner = Runner("/bin/true", str(root / "cache"), 1)
    barrier = Barrier(2, timeout=5)
    replace = os.replace

    def publish(source, target):
        barrier.wait()
        replace(source, target)

    try:
        with patch("verify_dex.os.replace", publish), ThreadPoolExecutor(2) as pool:
            results = list(pool.map(runner.run, [job, job]))
        assert all(not result["cached"] for result in results)
        assert runner.run(job)["cached"]
        assert len(list(Path(runner.cache_dir).iterdir())) == 1
        print("PASS concurrent publication")
    finally:
        runner.cleanup()

    def key(tool):
        runner = Runner(str(tool), str(root / "cache"), 1)
        try:
            return runner.key(job)
        finally:
            runner.cleanup()

    wrapper = Path(__file__).with_name("art_dex2oat64")
    with patch.dict(os.environ, WORK_DIR=str(root), QEMU_AARCH64="/bin/false"):
        original = key(wrapper)
        native = key("/bin/true")
        assert original == key(wrapper)
        for package in sorted(apex.glob("*.apex")):
            data = package.read_bytes()
            package.write_bytes(data.upper())
            assert key(wrapper) != original, package.name
            assert key("/bin/true") == native
            package.write_bytes(data)
            assert key(wrapper) == original
            print("PASS", package.name)


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as work:
        check(Path(work))
