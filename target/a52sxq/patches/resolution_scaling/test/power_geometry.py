"""Source-backed dimensions only. Pass checkout root as argv[1]."""
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

def need(s, pattern):
    m = re.search(pattern, s)
    if not m:
        raise ValueError(f'missing geometry contract {pattern}')
    return m

def main(root):
    patches = root / 'target/a52sxq/patches'
    app = patches / 'abyss/app'
    src = app / 'src/org/ichthys/abyss'
    if 'configChanges' in (app / 'AndroidManifest.xml').read_text():
        raise ValueError('review Abyss activity recreation')
    page, enter, mod, net, sections = [(src / (n+'.java')).read_text() for n in
        ('Page','EnterCountdownActivity','ModuleUi','NetLogActivity','Sections')]
    for content in (page, enter):
        need(content, r'return Math.round\(v \* (?:a\.)?getResources\(\).getDisplayMetrics\(\).density\);')
    need(mod, r'TypedValue.applyDimension\(TypedValue.COMPLEX_UNIT_DIP, v,\s*c.getResources\(\).getDisplayMetrics\(\)\)')
    need(sections, r'g.slider\(R.string.brightness_title, PROP_BRIGHTNESS')
    def val(s, pattern):
        return int(need(s, pattern).group(1))
    outer = val(page, r'mCol.setPadding\(dp\((\d+)\)')
    inner = val(page, r'LinearLayout column\(\)\s*\{[^}]*?r.setPadding\(dp\((\d+)\)')
    slider = page.split('LinearLayout slider(')[1].split('r.addView(bar, l)')[0]
    need(slider, r'LinearLayout r = column\(\);')
    edges = [val(slider, r'l.setMargin'+edge+r'\(-dp\((\d+)\)\);') for edge in ('Start','End')]
    button = val(enter, r'mButton.setMinHeight\(dp\((\d+)\)\)')
    inset = val(mod, r'col.setPadding\(dp\(a, (\d+)\)')
    pad = val(net, r'int pad = \(int\) \((\d+) \* getResources\(\).getDisplayMetrics\(\).density\);')
    icon = ET.parse(patches/'abyss/power_menu/k4_ic_do_abyss.xml').getroot()
    dims = [icon.attrib['{http://schemas.android.com/apk/res/android}'+key] for key in ('width','height')]
    def layout(w, dpi):
        def px(v):
            return int(v*dpi/160+.5)
        def size(s):
            m = re.fullmatch(r'(\d+(?:\.\d+)?)(dp|px)', s)
            if not m:
                raise ValueError(s)
            return px(float(m[1])) if m[2]=='dp' else int(float(m[1]))
        left, right = [px(outer)+px(inner)-px(e) for e in edges]
        return dict(power_icon=tuple(map(size,dims)), abyss_button=(px(button),),
                    modules=(int(inset*dpi/160),), netlog=(int(pad*dpi/160),),
                    brightness=(left,w-right))
    for w in (1080,720,540):
        print('geometry Power', w, *(v for points in layout(w,w*450//1080).values() for v in points))
    count=0
    for density in (360,420,480):
        ref = layout(1080,density)
        for width in (720,540,1080):
            current = layout(width,density*width//1080)
            for name, points in current.items():
                for x,y in zip(points,ref[name],strict=True):
                    if abs(x-y*width/1080)>1:
                        raise ValueError(f'{name} drift at {width} {density=} got {x} expected {y*width/1080}')
                    count+=1
    print(f'Power and Abyss geometry {count} dimensions compared at proportional dpi')
    need((patches/'popup_caption_change_fix/customize.sh').read_text(),
         r'invoke-virtual \{p0, p1, p2, p3, p4\}, """ \+ VM \+ "->onTaskChanging')
    need((patches/'aod_brightness_slider/customize.sh').read_text(),
         r'<SecPreference android:title="@string/sec_ext_aod_brightness_title"')
    print('Delegated checks only: caption task info forwarded, AOD brightness stock row. No donor rendering.')

if __name__ == '__main__':
    main(Path(sys.argv[1]))
