"""WPSS build guard tests. Never modify real blobs or init scripts."""
import tempfile
from pathlib import Path
import unittest

from verify import check

VENDOR = Path(__file__).resolve().parent / "vendor"
RC = Path("etc/init/wifi_firmware.rc")


class TestLayout(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.vendor = Path(tmp.name)
        (self.vendor / "firmware").symlink_to(VENDOR / "firmware")
        (self.vendor / RC).parent.mkdir(parents=True)
        self.rc = (VENDOR / RC).read_text()

    def reject(self, text, error):
        self.assertNotEqual(text, self.rc)
        (self.vendor / RC).write_text(text)
        with self.assertRaisesRegex(ValueError, error):
            check(self.vendor)

    def test_complete(self):
        check(VENDOR)

    def test_swapped_payloads(self):
        text = self.rc.replace("rev2/wpss.b02 ", "rev2/wpss.swap ", 1)
        text = text.replace("rev2/wpss.b03 ", "rev2/wpss.b02 ", 1)
        self.reject(text.replace("rev2/wpss.swap ", "rev2/wpss.b03 "), "slot 2")

    def test_wrong_header(self):
        self.reject(self.rc.replace("a528b/rev2/wpss.b00 ", "a528b/rev11/wpss.b00 ", 1), "split header")

    def test_missing_trigger(self):
        self.reject(self.rc.replace("rp=11 ", "rp=12 "), "missing selectors")

    def test_wrong_model(self):
        self.reject(self.rc.replace("a528b/rev5/wpss.mdt ", "a528n/rev5/wpss.mdt "), "wrong firmware revision")

    def test_duplicate_destination(self):
        self.reject(self.rc.replace("/vendor/firmware/wpss.b02 bind", "/vendor/firmware/wpss.b03 bind", 1), "invalid mount")


if __name__ == "__main__":
    unittest.main()
