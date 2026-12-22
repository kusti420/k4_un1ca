"""Count actual tile lookups by compiling the icon update and paint diagnostics with a fake tile."""
import pathlib
import subprocess
import sys

source = pathlib.Path(sys.argv[1]).read_text()
tmp = pathlib.Path(sys.argv[2])
def span(start, end):
    a = source.index(start)
    return source[a:source.index(end, a)]

update = span('iconKey = ic;', 'if (icon != null) startIcon')
draw = span('ShoalIcons.paint(canvas, d, cx, cy,', '// == /GEOMETRY ==')
helpers = span('private boolean iconLog', 'private void setIcon')
probe = """
class IconWork {
    static final class Log {
        static int update, drawn;
        static void i(String tag,String msg) {
            if (msg.startsWith("custom icon drawn ")) drawn++;
            else if (msg.startsWith("custom icon ")) update++;
            else throw new AssertionError(msg);
        }
    }
    static class ShoalQs { static String TAG; }
    static class ShoalIcons { static void paint(Object... args) {} }
    final IconWork tile=this, d=this, ic=this, s=this;
    int state,size,room,density,contentColor,reads;
    float cx,cy;
    float[] box,lastGlyphBox;
    String label,spec;
    Object iconKey,canvas;
    int getWidth(){return 1;} int getHeight(){return 1;}
    int getIntrinsicWidth(){return 1;} int getIntrinsicHeight(){return 1;}
    int getAlpha(){return 255;} boolean isVisible(){return true;}
    String getTileSpec(){reads++;return spec;}
    void update(){ UPDATE }
    void draw(){ DRAW }
    HELPERS
    public static void main(String[] args) {
        for (String name : new String[]{"wifi","custom(com.samsung.test)","custom(com.sec.test)"}) {
            IconWork v=new IconWork();
            v.spec=name;
            v.update();
            v.reads=0;
            for(int i=0;i<60;i++) v.draw();
            if(v.reads!=0 || Log.update!=0 || Log.drawn!=0)
                throw new AssertionError(name+" repeated draw lookups="+v.reads);
        }
        IconWork c=new IconWork();
        c.spec="custom(org.example)";
        for(int i=1;i<=2;i++) {
            c.update();
            for(int j=0;j<60;j++) c.draw();
            if(Log.update!=i || Log.drawn!=i) throw new AssertionError("custom replacement "+i);
        }
        IconWork late=new IconWork();
        late.update(); late.draw();
        late.spec=c.spec;
        late.draw(); late.draw();
        if(Log.drawn!=3) throw new AssertionError("spec assigned after icon");
    }
}
""".replace('UPDATE', update).replace('DRAW', draw).replace('HELPERS', helpers)
java = tmp / 'IconWork.java'
java.write_text(probe)
subprocess.run(['javac', '-d', str(tmp), str(java)], check=True)
subprocess.run(['java', '-cp', str(tmp), 'IconWork'], check=True)
