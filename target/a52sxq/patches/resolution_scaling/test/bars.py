"""Offline geometry contracts. Arguments: checkout, optional historical or fresh capture root."""
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

target = Path(sys.argv[1]) / 'target/a52sxq'
patch = target / 'patches'
src = lambda name: (patch/name/'customize.sh').read_text()
dim = {n.get('name'): n.text for n in ET.parse(target/'overlay/values/dimens.xml').iter('dimen')}
cut = ET.parse(target/'overlay/values/strings.xml').findtext("string[@name='config_mainBuiltInDisplayCutout']")
assert cut.endswith('@dp')
top, radius = map(float,re.search(r'M 0,([.\d]+) a ([.\d]+),',cut).groups())
ratio = float(dim['status_bar_scale_garden_fixed_ratio'])
assert .75 <= ratio <= 1
assert all(x in src('resolution_scaling') for x in ('invoke-static {p0, p1, p4}', 'mul-float/2addr v0, p3','div-float/2addr v0, v1'))
assert 'mul-int/lit8' in src('statusbar_icon_size') and '0x9' in src('statusbar_icon_size')
stroke = re.findall(r'camera_protection_stroke_width">([^<]+)',src('resolution_systemui_misc'))[-1]
def model(w):
    scale=w/1080
    def px(value):
        return int(float(value[:-2])*{'dp':450/160*scale,'mm':409.432/25.4*scale,'px':1}[value[-2:]]+.5)
    d = {k:px(dim[k]) for k in ('status_bar_camera_top_margin','status_bar_height_portrait','status_bar_indicator_corner_padding','rounded_corner_radius_bottom','rounded_corner_radius_top')}
    d.update(notif=int(px('18dp')*ratio),system=int(px('15dp')*ratio)*9//8,
             stroke=px(stroke),cutoutTop=px(str(top)+'dp'),cutoutRadius=px(str(radius)+'dp'))
    d['safeHeight']=max(d['status_bar_height_portrait'],px(str(top+2*radius)+'dp'))
    return d

def compare(base,cur,w,tol):
    for key,v in base.items():
        delta=abs(cur[key]*1080/w-v)
        if delta>tol:
            raise ValueError(f'{key} width={w} native delta={delta:g}px')
for w in (1080,720,540,1080):
    print(w,model(w))
    compare(model(1080),model(w),w,2)
bad=model(720)
bad['stroke']=model(1080)['stroke']
try:
    compare(model(1080),bad,720,2)
except ValueError as e:
    if 'stroke' not in str(e): raise
    print('Rejected planted stale stroke',e)
else:
    raise RuntimeError('missed stale stroke')

if len(sys.argv)>2:
    for m,w in [('native',1080),('hd',720),('low',540),('native2',1080)]:
        tree=ET.parse(Path(sys.argv[2])/m/'home.xml')
        edges={}
        rectangles=[]
        for name in ('recent_apps','back','home','status_bar','status_bar_contents','clock','battery'):
            n,=tree.findall(f".//node[@resource-id='com.android.systemui:id/{name}']")
            l,t,r,b=map(int,re.findall(r'-?\d+',n.get('bounds')))
            assert 0<=l<r<=w and 0<=t<b<=w*2400//1080
            rectangles.append(f'<rect x="{l}" y="{t}" width="{r-l}" height="{b-t}" fill="none" stroke="#235bad"><title>{name}</title></rect>')
            edges.update({f'{name}.{k}':v for k,v in zip('ltrb',(l,t,r,b)) if (name,k)!=('clock','r')})
        assert edges['status_bar.r']==w
        assert edges['status_bar.b']==model(w)['safeHeight']
        assert edges['status_bar_contents.t']==model(w)['status_bar_camera_top_margin']
        if m=='native': base=edges
        compare(base,edges,w,3)
        print(m,len(edges),'captured edges checked (variable clock text end excluded)')

        if len(sys.argv)>3:
            d=model(w)
            h=w*2400//1080
            radius_px=d['cutoutRadius']
            out=Path(sys.argv[3])
            out.mkdir(parents=True,exist_ok=True)
            shapes=[f'<svg xmlns="http://www.w3.org/2000/svg" width="1080" height="2400" viewBox="0 0 {w} {h}">',
                    f'<rect width="{w}" height="{h}" rx="{d["rounded_corner_radius_top"]}" fill="white" stroke="black"/>',
                    *rectangles,
                    f'<circle cx="{w//2}" cy="{d["cutoutTop"]+radius_px}" r="{radius_px}" fill="black"/>',
                    '</svg>']
            (out/f'bars-{m}.svg').write_text('\n'.join(shapes))
else:
    print('Model only. Capture replay not requested.')
for w in (1080,720,540):
    print('geometry Bars', w, *model(w).values())
