"""Offline regression for incomplete module discovery."""
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

SCRIPT = Path(__file__).with_name("apply_modules.sh")
STUBS = """
LOG_STEP_IN() { :; }
LOG_STEP_OUT() { :; }
IS_VALID_PARTITION_NAME() { [[ $1 == system ]]; }
SET_PROP() { echo PROP; }
APPLY_PATCH() { echo PATCH; }
find() {
    if [[ $1 == "$FAIL" ]]; then
        if [[ $PARTIAL == yes ]]; then command find "$@"; fi
        echo planted >&2
        return 2
    fi
    command find "$@"
}
sort() {
    local kind=modules
    if [[ $* == *n* ]]; then kind=patches; fi
    if [[ $FAIL == "$kind" ]]; then
        if [[ $PARTIAL == yes ]]; then command sort "$@"; else cat >/dev/null; fi
        echo planted >&2
        return 2
    fi
    command sort "$@"
}
"""


class Discovery(unittest.TestCase):
    def test_discovery(self):
        with tempfile.TemporaryDirectory() as work:
            root = Path(work)
            utils = root / "scripts/utils/module_utils.sh"
            utils.parent.mkdir(parents=True)
            utils.write_text(STUBS)
            mods = root / "mods"
            one = mods / "A one"
            jar = one / "smali/system/framework/services.jar"
            jar.mkdir(parents=True)
            (jar / "demo.patch").touch()
            (one / "system.prop").write_text("demo=yes\n")
            for folder in (mods / "z", mods / "disabled", one):
                (folder / "smali").mkdir(parents=True, exist_ok=True)
                (folder / "module.prop").write_text("name=test\nauthor=test\n")
                (folder / "customize.sh").write_text('echo "${MODPATH##*/}"\n')
            (mods / "disabled/disable").touch()

            def run(fail="", partial="no"):
                env = dict(os.environ, SRC_DIR=work, TARGET_OS_SINGLE_SYSTEM_IMAGE="qssi",
                           FAIL=str(fail), PARTIAL=partial)
                return subprocess.run(["bash", SCRIPT, mods], env=env, text=True,
                                      capture_output=True, timeout=10)

            ok = run()
            self.assertEqual(ok.returncode, 0, ok.stderr)
            self.assertEqual(ok.stdout.splitlines(), ["PROP", "A one", "PATCH", "z"])
            seen = set()
            for fault, prefix in [(mods, []), (one, []), (one / "smali", ["PROP", "A one"]),
                                  (jar, ["PROP", "A one"]), ("modules", []),
                                  ("patches", ["PROP", "A one"])]:
                for partial in ("no", "yes"):
                    with self.subTest(fault=fault, partial=partial):
                        seen.add((fault, partial))
                        bad = run(fault, partial)
                        self.assertIn("planted", bad.stderr)
                        self.assertNotEqual(bad.returncode, 0)
                        self.assertEqual(bad.stdout.splitlines(), prefix)
            self.assertEqual(len(seen), 12)
            (one / "customize.sh").write_text("false\n")
            self.assertNotEqual(run().returncode, 0)


if __name__ == "__main__":
    result = unittest.main(exit=False).result
    if not result.wasSuccessful() or result.testsRun != 1 or result.skipped:
        raise SystemExit(1)
    print("Module discovery passed 12 producer faults and 2 controls")
