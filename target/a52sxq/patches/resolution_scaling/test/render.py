"""Render normalized component dimensions. Each row is an edge or length in native pixels."""
import sys
from pathlib import Path
from xml.etree import ElementTree as ET

labels = {
    'VolumeStar': 'panel-top',
    'HomeClock': 'left top right bottom',
    'Ichthys': 'left top right bottom background row-top row-padding-end',
    'Shoal': 'wide circle collapsed detail',
    'Power': 'icon-width icon-height Abyss-button modules NetLog brightness-left brightness-right',
    'Slim': 'panel sidebar thumbnail card Home-trigger Home-touch lock-bottom lock-side Now-Bar',
    'Bars': 'camera-margin status-height corner-padding bottom-radius top-radius notification system stroke cutout-top cutout-radius safe-height',
}
modes = {1080:'#225599',720:'#13805b',540:'#aa4422'}
rows = {}
for line in Path(sys.argv[1]).read_text().splitlines():
    if not line.startswith('geometry '):
        continue
    _,name,width,*values = line.split()
    key = (name,int(width))
    points = tuple(map(int,values))
    if rows.setdefault(key,points) != points or len(points)!=len(labels[name].split()):
        raise ValueError(f'unstable or incomplete {key}')
out = Path(sys.argv[2])
out.mkdir(exist_ok=True,parents=True)
for name, names in labels.items():
    edges = names.split()
    svg = ET.Element('svg',xmlns='http://www.w3.org/2000/svg',width='1500',height=str(65+len(edges)*55))
    ET.SubElement(svg,'rect',width='100%',height='100%',fill='white')
    ET.SubElement(svg,'text',x='12',y='25').text=name+'    /    normalized to 1080 × 2400'
    for i,edge in enumerate(edges):
        y=55+i*55
        ET.SubElement(svg,'text',x='12',y=str(y+12)).text=edge
        for j,(w,color) in enumerate(modes.items()):
            length=rows[name,w][i]*1080/w
            if abs(length-rows[name,1080][i])>4:
                raise ValueError(f'{name} {edge} {w} normalized {length} expected {rows[name,1080][i]}')
            ET.SubElement(svg,'rect',x='200',y=str(y+j*13-9),width=str(length/2),height='8',fill=color)
            ET.SubElement(svg,'text',x=str(210+length/2),y=str(y+j*13),fill=color,
                          attrib={'font-size':'11'}).text=f'{w}   {length:g}'
    ET.ElementTree(svg).write(out/(name+'.svg'),encoding='utf-8')
print(sum(len(x.split()) for x in labels.values()), 'modeled edges and lengths rendered at 1080, 720, 540')
