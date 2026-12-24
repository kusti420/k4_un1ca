#!/usr/bin/env python3
"""Every library a built-in driver set links against is in the set or comes from the phone.

deps.py [set directory ...]   default: all v*/ of this patch. Reads the ELF files themselves (DT_NEEDED).
"""
from pathlib import Path
import struct
import sys

# What the A52s vendor, the VNDK and the system provide to these sets.
PLATFORM = set('''
libc.so libm.so libdl.so libdl_android.so liblog.so libc++.so libz.so libutils.so libcutils.so libbase.so libsync.so
libion.so libhardware.so libnativewindow.so libvndksupport.so libhidlbase.so libbinder_ndk.so libui.so libtinyxml2_1.so
libEGL.so libGLESv2.so libGLESv3.so libgralloc.qti.so libgralloctypes.so libgrallocutils.so libqdMetaData.so
libsdm-color.so libdisplayskuutils.so
android.hardware.graphics.mapper@2.0.so android.hardware.graphics.mapper@2.1.so android.hardware.graphics.mapper@3.0.so
android.hardware.graphics.mapper@4.0.so vendor.qti.hardware.display.mapper@2.0.so vendor.qti.hardware.display.mapper@3.0.so
vendor.qti.hardware.display.mapper@4.0.so vendor.qti.hardware.display.mapperextensions@1.0.so
vendor.qti.hardware.display.mapperextensions@1.1.so
'''.split())
# Known gaps: optional library, absent from the stock vendor as well; the drivers dlopen it if they can.
OPTIONAL = {'libadreno_app_profiles.so'}


def needed(path):
    d = path.read_bytes()
    assert d[:6] == b'\x7fELF\x02\x01', path
    phoff, = struct.unpack_from('<Q', d, 32)
    size, num = struct.unpack_from('<HH', d, 54)
    seg = [struct.unpack_from('<IIQQQQQQ', d, phoff + i * size) for i in range(num)]

    def offset(va):
        return next(va - s[3] + s[2] for s in seg if s[0] == 1 and s[3] <= va < s[3] + s[5])
    off, length = next((s[2], s[5]) for s in seg if s[0] == 2)
    tags = [struct.unpack_from('<qQ', d, off + i) for i in range(0, length, 16)]
    tab = offset(next(v for t, v in tags if t == 5))
    return [d[tab + v:d.index(b'\0', tab + v)].decode() for t, v in tags if t == 1]


def check(root):
    libs = {p.name: p for p in sorted((root / 'vendor/lib64').rglob('*.so'))}
    assert 'vulkan.adreno.so' in libs, f'no driver set in {root}'
    return [f'{root.name}: {name} needs {dep}' for name, path in libs.items() if name not in OPTIONAL
            for dep in needed(path) if dep not in libs and dep not in PLATFORM]


if __name__ == '__main__':
    here = Path(__file__).resolve().parents[1]
    roots = [Path(a) for a in sys.argv[1:]] or sorted(p for p in here.glob('v*') if p.is_dir())
    assert roots, 'no driver set'
    bad = [line for root in roots for line in check(root)]
    print('\n'.join(bad) or f'{len(roots)} driver sets: every library they link against is there')
    sys.exit(bool(bad))
