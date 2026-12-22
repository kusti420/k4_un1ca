"""Run the real legacy GPU migration and a two-boot hide-request replay."""
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

HERE = Path(__file__).resolve().parent
SCRIPT = HERE.parent / "gpudrv"
SOURCE = SCRIPT.read_text()
OLD = "k" + "4gpu"
LEGACY = b"m_first_12345678\nm_second_12345678\n"
BODY = (SOURCE[SOURCE.index('R="${GPUDRV_ROOT:-}"'):SOURCE.index('# Adreno file names')] +
        SOURCE[SOURCE.index('OLD_BASE="'):SOURCE.index('# Never replace a working hide list')])
RUN = BODY + r"""
sp() { printf '%s=%s\n' "$1" "$2" >> "$R/props"; }
cat() {
    if [ "$1" = "$OLD_BASE/hidden" ]; then
        case "$FAULT" in
            read) return 1 ;;
            short) head -1 "$1"; return 1 ;;
            silent) head -1 "$1"; return 0 ;;
        esac
    fi
    command cat "$@"
}
chmod() { [ "$FAULT" != chmod ] && command chmod "$@"; }
fsync() { [ "$FAULT" != fsync ] && sync "$1"; }
mv() {
    if [ "$FAULT" = rename ]; then return 1; fi
    if [ "$FAULT" = interrupt ]; then exit 77; fi
    command mv "$@" || return 1
    if [ "$FAULT" = published ]; then exit 77; fi
}
migrate_old_base
printf '%s\n' "$migrated_msg"
"""


class Migration(unittest.TestCase):
    def run_migration(self, root, fault="ok"):
        proc = subprocess.run(["sh", "-c", RUN], text=True, capture_output=True,
                              env=dict(os.environ, GPUDRV_ROOT=str(root), FAULT=fault))
        self.assertEqual(proc.returncode, 77 if fault in ("interrupt", "published") else 0, proc.stderr)
        return proc.stdout

    def test_retry(self):
        for fault in ("read", "short", "silent", "chmod", "fsync", "rename", "interrupt"):
            with self.subTest(fault=fault), tempfile.TemporaryDirectory() as tmp:
                root = Path(tmp)
                old = root / "data" / OLD / "hidden"
                new = root / "data/gpudrv/hidden"
                old.parent.mkdir(parents=True)
                (new.parent / "store").mkdir(parents=True)
                old.write_bytes(LEGACY)
                new.touch()
                msg = self.run_migration(root, fault)
                self.assertTrue(old.exists(), "only complete copy deleted")
                self.assertEqual(old.read_bytes(), LEGACY)
                self.assertEqual(new.read_bytes(), b"", "published an incomplete list")
                self.assertFalse((root / "props").exists(), "signalled completion on failure")
                if fault != "interrupt":
                    self.assertIn("hidden", msg)
                self.run_migration(root)
                self.assertEqual(new.read_bytes(), LEGACY)
                self.assertEqual(new.stat().st_mode & 0o777, 0o600)
                self.assertEqual((root / "props").read_text(), "sys.gpudrv.migrated=1\n")
                self.assertFalse(list(old.parent.iterdir()))
                self.assertEqual(sorted(p.name for p in new.parent.iterdir()), ["hidden", "store"])

    def test_interrupted_after_publication(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            old = root / "data" / OLD / "hidden"
            new = root / "data/gpudrv/hidden"
            old.parent.mkdir(parents=True)
            new.parent.mkdir(parents=True)
            old.write_bytes(LEGACY)
            self.run_migration(root, "published")
            self.assertEqual(old.read_bytes(), LEGACY)
            self.assertEqual(new.read_bytes(), LEGACY)
            self.assertFalse((root / "props").exists())
            self.run_migration(root, "read")
            self.assertEqual(new.read_bytes(), LEGACY)
            self.assertFalse(old.exists())
            self.assertEqual((root / "props").read_text(), "sys.gpudrv.migrated=1\n")

    def test_existing_destination_wins(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            old = root / "data" / OLD
            new = root / "data/gpudrv"
            (old / "store/u_kept").mkdir(parents=True)
            (new / "store/u_kept").mkdir(parents=True)
            (old / "store/u_kept/info").write_text("old")
            (new / "store/u_kept/info").write_text("new")
            (old / "hidden").write_bytes(LEGACY)
            (new / "hidden").write_text("current\n")
            self.run_migration(root, "read")
            self.assertEqual((new / "hidden").read_text(), "current\n")
            self.assertEqual((new / "store/u_kept/info").read_text(), "new")
            self.assertFalse(list(old.iterdir()))

    def test_boot_with_new_request(self):
        # Reuse the stock-driver and module fixtures without running the unrelated cases.
        prefix = (HERE / "run.sh").read_text().split('CASE="nothing installed"', 1)
        self.assertEqual(len(prefix), 2)
        replay = prefix[0] + r"""
CASE="legacy hidden list with an incoming hide"
device
for id in first second third visible; do ksu_module modules "$id" V@0849.0; done
old="$R/data/k""4gpu"
new="$R/data/gpudrv"
mkdir -p "$old" "$T/bin"
first=$(mslot first); second=$(mslot second); third=$(mslot third)
printf '%s\n' "$first" "$second" > "$old/hidden"
cp "$old/hidden" "$T/original"
touch "$new/incoming/$third.hide"
export BAD_LIST="$old/hidden" REAL_CAT="$(command -v cat)"
cat > "$T/bin/cat" <<'SH'
#!/bin/sh
if [ "$1" = "$BAD_LIST" ]; then head -1 "$1"; exit 1; fi
exec "$REAL_CAT" "$@"
SH
chmod +x "$T/bin/cat"
PATH="$T/bin:$PATH" boot
cmp -s "$old/hidden" "$T/original" || bad "legacy data lost"
eq "migration deferred" "$(prop sys.gpudrv.migrated)" ""
[ -f "$new/incoming/$third.hide" ] || bad "new request lost"
[ ! -s "$new/hidden" ] || bad "partial destination masks retry"
eq "only visible module while pending" "$(cut -f1 "$new/drivers")" "$(mslot visible)"
boot
eq "migration completed" "$(prop sys.gpudrv.migrated)" 1
[ ! -e "$new/incoming/$third.hide" ] || bad "new request left unconsumed"
eq "only visible module after retry" "$(cut -f1 "$new/drivers")" "$(mslot visible)"
printf '%s\n' "$third" >> "$T/original"
cmp -s "$new/hidden" "$T/original" || bad "missing or duplicated hide after retry"
[ "$FAIL" -eq 0 ]
"""
        proc = subprocess.run(["bash", "-c", replay, str(HERE / "run.sh")],
                              capture_output=True, text=True)
        self.assertEqual(proc.returncode, 0, proc.stdout + proc.stderr)


if __name__ == "__main__":
    result = unittest.TextTestRunner().run(unittest.defaultTestLoader.loadTestsFromTestCase(Migration))
    if not result.wasSuccessful() or result.testsRun != 4:
        raise SystemExit(1)
    print("GPU migration passed 8 fault retries, destination precedence and two-boot hide replay")
