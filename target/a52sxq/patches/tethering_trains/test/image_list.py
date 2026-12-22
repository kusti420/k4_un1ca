"""Private temporary protobufs only. Exercise the real CLI with optimizations on and off."""
from pathlib import Path
import subprocess
import sys
import tempfile

tool = Path(__file__).resolve().parents[1] / 'drop_active_apex.py'
target = 'com.android.tethering'


def field(num, data):
    n = len(data)
    return bytes([8*num+2]) + (bytes([n]) if n<128 else bytes([128+n%128,n//128])) + data


def entry(img, name):
    return field(1, field(1,img) + field(2,name))


a = entry(b'a'*140,b'com.android.art')
b = entry(b'img2',target.encode())
c = entry(b'img3',b'com.android.wifi')
cases = {
 'ok': (a+b+c, a+c),
 'missing': (a+c, None),
 'duplicate': (b+b, None),
 'truncated-sibling': (b+c[:-1], None),
 'truncated-header': (b+bytes([10,128]), None),
 'wrong-wire': (b+bytes([8,0]), None),
 'duplicate-key': (b+field(1,field(1,b'x')+field(2,b'foo')+field(2,b'bar')),None),
 'missing-name': (b+field(1,field(1,b'foo')),None),
 'empty-image': (b+entry(b'',b'foo'),None),
 'same-output': (a+b+c,None),
 'inspect': (a+b+c,None),
}
failed=0
with tempfile.TemporaryDirectory() as d:
    root=Path(d)
    for opt in [[],['-O']]:
        for label,(data,want) in cases.items():
            src=root/'active'
            dst=root/'out'
            dst.unlink(missing_ok=True)
            src.write_bytes(data)
            args=[] if label=='inspect' else [src if label=='same-output' else dst]
            r=subprocess.run([sys.executable,*opt,tool,src,target,*args],capture_output=True)
            ok=(r.returncode==0)==(want is not None or label=='inspect')
            ok &= (dst.read_bytes() if dst.exists() else None)==want and src.read_bytes()==data
            if label=='inspect':ok &= b'img2' in r.stdout and b'com.android.wifi' not in r.stdout
            if not ok:
                print('FAIL',opt,label)
                failed+=1
print(2*len(cases)-failed,'passed,',failed,'failed')
sys.exit(bool(failed))
