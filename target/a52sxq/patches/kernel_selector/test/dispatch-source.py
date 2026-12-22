"""Replay AROMA input against real dispatch and image button handlers."""
import hashlib
from pathlib import Path
import re
import subprocess
import sys
import tempfile

root = Path(sys.argv[1]).resolve()
controls = root / 'src/controls'
dispatch = (controls / 'aroma_controls.c').read_text()
button = (controls / 'aroma_control_imgbutton.c').read_text()
print(root, hashlib.sha256((dispatch + button).encode()).hexdigest())


def extract(source, name):
    hits = re.findall(r'^dword ' + name + r'\([^;{}]*\)\s*\{.*?^\}', source, re.M | re.S)
    if len(hits) != 1:
        raise ValueError(f'{name}: expected one definition, found {len(hits)}')
    return hits[0]


# The fixture owns the event cursor. The real control owns pushed state,
# and the dispatcher alone owns completion, attribution and output.
code = r"""
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef uint32_t dword;
typedef unsigned char byte;
typedef struct { int d,k,x,y; dword msg; } ATEV;
typedef struct { byte pushed,touchmsg; } Button,*IMGBTNDP;
typedef struct {
 void *d;
 dword (*oninput)(void *,int,ATEV *);
 void (*ondraw)(void *);
 byte (*onfocus)(void *);
 void (*onblur)(void *);
} Control,*ACONTROLP;
typedef struct {
 int focusIndex,touchIndex,controln;
 ACONTROLP controls[1];
} Window,*AWINDOWP;
enum { ATEV_MESSAGE,ATEV_MENU,ATEV_BACK,ATEV_DOWN,ATEV_RIGHT,ATEV_UP,ATEV_LEFT,
       ATEV_SELECT,ATEV_MOUSEDN,ATEV_MOUSEUP,ATEV_MOUSEMV };
int on_dialog_window,aw_reopen_appearance;
#define aw_msg(m,d,l,h) ((m)|((d)<<8)|((l)<<16)|((h)<<24))
#define aw_gm(m) ((m)&255)
#define aw_gd(m) (((m)>>8)&255)
#define aw_gl(m) (((m)>>16)&255)
#define aw_showmenu(w) 0
#define aw_themes_submenu(w) 0
#define aw_touchoncontrol(c,x,y) ((x)>0)
#define vibrate(n) ((void)0)
#define ani_audio_play(s) ((void)0)
void aw_draw(void *w) {}
const char *events;
int atouch_wait(ATEV *a) {
 *a=(ATEV){.x=1,.k=999};
 switch (*events++) {
 case 'd': a->d=1; return ATEV_MOUSEDN;
 case 'u': return ATEV_MOUSEUP;
 case 'o': a->x=-1; return ATEV_MOUSEUP;
 case 'K': a->d=1; a->k=116; return ATEV_SELECT;
 case 'k': a->k=116; return ATEV_SELECT;
 case 'r': a->k=28; return ATEV_SELECT;
 case 'b': return ATEV_BACK;
 case 'm': a->msg=6; return ATEV_MESSAGE;
 default: exit(90);
 }
}
"""
code += extract(button, 'imgbtn_oninput') + '\n'
paged = 'aw_dispatch_page' in dispatch
if paged:
    code += extract(dispatch, 'aw_dispatch_page') + '\n'
code += extract(dispatch, 'aw_dispatch') + '\n'
if not paged:
    code += '#define aw_dispatch_page(w,p) aw_dispatch(w)\n'
code += r"""
int main(int argc,char **argv) {
 events=argv[2];
 Button button={.touchmsg=6};
 Control ctl={.d=&button,.oninput=imgbtn_oninput,.ondraw=aw_draw};
 Window win={0,-1,1,{&ctl}};
 dword msg=!strcmp(argv[1],"default") ? aw_dispatch(&win)
                                     : aw_dispatch_page(&win,argv[1]);
 if (*events) return 91;
 if (aw_gm(msg)!=atoi(argv[3])) return 92;
 return 0;
}
"""
cases = [('du','touch',0), ('doKk','key',116), ('Kk','key',116),
         ('r','key',28), ('m','message',0), ('b',None,0),
         ('dob',None,0), ('dom','message',0), ('Kb',None,0)]
failed = total = 0
with tempfile.TemporaryDirectory(dir=Path.home() / 'agents') as tmp:
    exe = Path(tmp) / 'dispatch'
    subprocess.run(['cc','-std=c11','-Wall','-x','c','-','-o',exe],
                   text=True, input=code, check=True)
    for page in ('kernel','welcome','default'):
        for events, source, key in cases:
            total += 1
            expected = ''
            if source and page != 'default':
                expected = f'K4 AROMA page={page} action=next source={source} key={key}\n'
            p = subprocess.run([exe,page,events,'6' if source else '5'],
                               text=True, capture_output=True, timeout=2)
            if (p.returncode,p.stdout,p.stderr) != (0,'',expected):
                failed += 1
                print(page, events, p.returncode, repr(p.stdout), repr(p.stderr),
                      'expected stderr', repr(expected))
print(f'{failed}/{total} failed, paged={paged}')
sys.exit(bool(failed))
