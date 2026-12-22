"""Replay pinned visual observations on the host. No transcript or frame is saved.

Run fair-run 1 1 python3 -B appproof.py --self-test. Exit 0 confirms the
expected historical symptoms, 2 means incomplete. Screens alone do not
establish ROM cause, saved image pixels, actual file length or user settings.
"""
import argparse
import hashlib
import os
from pathlib import Path
import re
import subprocess

ROOT = Path.home() / 'agents/oneui9-reports/attachments'
# Baseline row -> message, attachment filename, independent SHA-256, observation.
CASES = {
    20: ('10710', 'd451b77a97014961e09a25a6d5519dee7e91bab74faaa6c39470ec509074f5c0.jpg',
         '3a5a17335596c7deb07b309564354cbb557d528a6f41648813a4784179856444',
         'bixby_unavailable'),
    26: ('10770', '391b58543bbbceb1419e817fdae67249eab1710ccfcfe6cd20f66c00f6159c0e.mp4',
         'c152f62e8f61a2ab9fda4b673a778d00531d3f2d696ecf5c8356573d8ee07177',
         'remaster_black_preview'),
    32: ('11247', 'f563d65e1f060769754a0160548c3dcf1c0f365d1a2830b831d86d2262d6e260.mp4',
         'db0dc499ad3771b3a607daf7cbf66c7e8f6a2ca4954bd8eb5a32ac0cd68dc4fc',
         'share_zero_byte_label'),
}


def command(args, data=None):
    return subprocess.run(args, input=data, stdout=subprocess.PIPE,
                          stderr=subprocess.DEVNULL, check=True, timeout=12,
                          env=dict(os.environ, OMP_THREAD_LIMIT='1')).stdout


def frame(path, second, filters='null', gray=False):
    return command(['ffmpeg', '-nostdin', '-loglevel', 'error', '-threads', '1',
                    '-filter_threads', '1', '-ss', str(second), '-i', str(path),
                    '-vf', filters, '-frames:v', '1', '-threads', '1', '-f',
                    'rawvideo' if gray else 'image2pipe', '-vcodec',
                    'rawvideo' if gray else 'png', '-'])


def text(image, mode=11):
    return command(['tesseract', 'stdin', 'stdout', '--psm', str(mode)], image).lower()


def split_black(pixels):
    # Downsample the center band to 24 by 32. Exclude divider and edges.
    if len(pixels) != 24 * 32:
        return False
    return (all(max(pixels[i::24]) > 30 for i in range(2, 11))
            and all(max(pixels[i::24]) <= 4 for i in range(13, 23)))


def bixby(labels):
    return b"can't use bixby" in labels and b"bixby isn't available on your device" in labels


def empty_dialog(labels):
    return sum(bool(re.search(rb'(?m)^0 ?b$', s)) and b'file' in s for s in labels) >= 2


def observe(row, base=ROOT):
    _, name, digest, _ = CASES[row]
    path = Path(base) / name
    if not 0 < path.stat().st_size < 5000000:
        raise ValueError('size')
    data = path.read_bytes()
    if hashlib.sha256(data).hexdigest() != digest:
        raise ValueError('digest')
    if row == 20:
        labels = text(data)
        return (bixby(labels) and not bixby(labels.replace(b"isn't", b"is"))
                and not bixby(labels.replace(b"can't", b"can")))
    if row == 32:
        # The transfer dialog, not the file itself, reports the size.
        labels = [text(frame(path, sec, 'crop=200:114:140:262,scale=800:456'), 6)
                  for sec in (6, 7, 8)]
        return (empty_dialog(labels) and not empty_dialog([s.replace(b'0', b'10') for s in labels])
                and not empty_dialog([s.replace(b'file', b'') for s in labels]))
    if row == 26:
        if b'remaster' not in text(frame(path, 3)):
            return False
        for sec in (21, 22):
            labels = text(frame(path, sec))
            band = frame(path, sec, 'crop=576:450:0:415,scale=24:32,format=gray', True)
            if b'after' not in labels or b'save' not in labels or not split_black(band):
                return False
            # Copy the original onto both sides, then blacken both sides.
            left = b''.join(band[i:i+12]*2 for i in range(0, len(band), 24))
            if split_black(left) or split_black(bytes(len(band))):
                return False
        return True
    raise ValueError('unknown row')


def replay(row, root=ROOT):
    if not observe(row, root):
        raise ValueError('incomplete visual evidence')
    return CASES[row][-1]


def self_test():
    split = (bytes([95])*12 + bytes(12))*32
    if not split_black(split) or any(map(split_black, (split[:-1], bytes(768), bytes([95])*768))):
        raise AssertionError('split controls')
    for s, expected in ((b'0b', True), (b'10b', False), (b'0 bytes sent', False)):
        if bool(re.search(rb'(?m)^0 ?b$', s)) != expected:
            raise AssertionError('size label controls')


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--base', type=Path, default=ROOT)
    parser.add_argument('--self-test', action='store_true')
    args = parser.parse_args()
    if args.self_test:
        self_test()
    failed = False
    for row, (msg, _, _, label) in CASES.items():
        try:
            ok = replay(row, args.base) == label
        except (ValueError, OSError, subprocess.SubprocessError):
            ok = False
        failed |= not ok
        print(row, msg, label, 'OBSERVED' if ok else 'INCOMPLETE')
    return 2 if failed else 0


if __name__ == '__main__':
    raise SystemExit(main())
