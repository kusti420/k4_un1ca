"""Exercise the actual glyph cache and paint path with Android-style mutable drawable bounds."""
from pathlib import Path
import subprocess
import tempfile

package = "com.android.systemui.samsung.quicksetting.shoal"
src = Path(__file__).resolve().parents[2] / package.replace(".", "/")
stubs={
'android.graphics.Rect':'''public final class Rect {
 public int left,top,right,bottom;
 public Rect(int l,int t,int r,int b){left=l;top=t;right=r;bottom=b;}
 public int width(){return right-left;}
 public String toShortString(){return left+","+top+","+right+","+bottom;}
 public boolean equals(Object obj){return obj instanceof Rect && ((Rect)obj).toShortString().equals(toShortString());}
}''',
'android.graphics.Canvas':'''public class Canvas {
 public Bitmap bitmap; public int saves,tint,side; public float x,y; public int save(){return ++saves;}
 public Canvas(){} public Canvas(Bitmap b){bitmap=b;}
 public int saveLayer(float a,float b,float c,float d,Paint p){return ++saves;}
 public void translate(float x,float y){this.x=x;this.y=y;} public void restoreToCount(int save){saves=save-1;}
 public void drawRect(int a,int b,int c,int d,Paint p){tint=p.color;side=d;}
}''',
'android.graphics.Bitmap':'''public class Bitmap {
 public enum Config {ARGB_8888}
 public int[] pixels;
 public static Bitmap createBitmap(int w,int h,Config config){Bitmap b=new Bitmap(); b.pixels=new int[w*h];return b;}
 public void eraseColor(int c){java.util.Arrays.fill(pixels,c);}
 public void getPixels(int[] p,int o,int stride,int x,int y,int w,int h){System.arraycopy(pixels,0,p,0,pixels.length);}
}''',
'android.graphics.Paint':'public class Paint {public static int ANTI_ALIAS_FLAG=1;public Paint(int f){}public void setXfermode(Object o){}public int color;public void setColor(int c){color=c;}}',
'android.graphics.PorterDuff':'public class PorterDuff {public enum Mode {SRC_IN}}',
'android.graphics.PorterDuffXfermode':'public class PorterDuffXfermode {public PorterDuffXfermode(Object o){}}',
'android.util.Log':'public class Log {public static int w(Object... x){return 0;}}',
'android.os.SystemClock':'public class SystemClock {public static long now; public static long uptimeMillis(){return now;}}',
'android.os.SystemProperties':'public class SystemProperties {public static String get(String key,String def){return def;}}',
'android.content.res.Resources':'public class Resources {}',
'android.graphics.drawable.Animatable':'public interface Animatable {boolean isRunning();}',
'android.graphics.drawable.Drawable':'''import android.graphics.*;
public class Drawable {
 public static abstract class ConstantState {public abstract Drawable newDrawable(android.content.res.Resources r);}
 public ConstantState getConstantState(){return null;}
 private Rect bounds=new Rect(0,0,0,0); private int alpha=255;
 public void setBounds(int l,int t,int r,int b){setBounds(new Rect(l,t,r,b));}
 public void setBounds(Rect r){if(!r.equals(bounds)){
  // Drawable.setBounds invalidates the old non-empty bounds before changing them.
  if(bounds.right>bounds.left && bounds.bottom>bounds.top && cb instanceof Runnable)((Runnable)cb).run();
  bounds.left=r.left;bounds.top=r.top;bounds.right=r.right;bounds.bottom=r.bottom;onBoundsChange(bounds);}}
 protected void onBoundsChange(Rect r){}
 public Rect getBounds(){return bounds;} public Rect copyBounds(){return new Rect(bounds.left,bounds.top,bounds.right,bounds.bottom);}
 public int[] state={}; public int[] getState(){return state;}
 public int level,direction;
 public int getLevel(){return level;} public int getLayoutDirection(){return direction;}
 public Drawable getCurrent(){return this;}
 public int getAlpha(){return alpha;} public void setAlpha(int a){alpha=a;}
 public Object cb; public Object getCallback(){return cb;}
 public int getIntrinsicWidth(){return 42;}public int getIntrinsicHeight(){return 42;}
 public Drawable mutate(){return this;} public void draw(Canvas c){}
}''',
'android.graphics.drawable.DrawableWrapper':'''import android.graphics.*;
public class DrawableWrapper extends Drawable {
 Drawable inner; public DrawableWrapper(Drawable d){inner=d;d.cb=this;d.setBounds(getBounds());}
 public Drawable getDrawable(){return inner;}
 protected void onBoundsChange(Rect r){inner.setBounds(r);}
 public void draw(Canvas c){inner.draw(c);}
}''',
'android.graphics.drawable.AnimationDrawable':'''public class AnimationDrawable extends Drawable implements Animatable {
 public Drawable frame; public int getNumberOfFrames(){return 1;} public Drawable getFrame(int i){return frame;}
 public boolean isRunning(){return false;}
}''',
'com.airbnb.lottie.LottieDrawable':'public class LottieDrawable extends android.graphics.drawable.Drawable {public void setProgress(float f){}}'
}

probe = r"""package com.android.systemui.samsung.quicksetting.shoal;
import android.graphics.*;
import android.graphics.drawable.*;
import android.content.res.Resources;
import java.util.Arrays;

public class Probe {
    static int failures,checks;
    static Canvas failedCanvas;
    static class Glyph extends Drawable {
        int span=96, reads;
        boolean throwsOnce, cloneable;
        public ConstantState getConstantState(){
            if(!cloneable)return null;
            return new ConstantState(){public Drawable newDrawable(Resources r){return new Glyph();}};
        }
        public void draw(Canvas c){
            if(c.bitmap==null)return;
            reads++;
            if(throwsOnce){throwsOnce=false;failedCanvas=c;c.save();throw new IllegalStateException("software probe only");}
            if(getAlpha()==0)return;
            int side=getBounds().width();
            if(side!=192) throw new AssertionError("incorrect probe size");
            int edge=(192-span)/2;
            for(int y=edge;y<192-edge;y++)
                Arrays.fill(c.bitmap.pixels,y*192+edge,y*192+192-edge,0xff000000);
        }
    }
    static void report(boolean ok,String name,String details){
        System.out.println((ok?"PASS ":"FAIL ")+name+" "+details);
        checks++; if(!ok)failures++;
    }
    static float width(float[] box){return box==null?0:box[2]-box[0];}
    static void paint(Drawable d){
        Canvas c=new Canvas();
        ShoalIcons.paint(c,d,50,50,24,1,0xffffffff);
        if(c.saves!=0) throw new AssertionError("unbalanced successful draw");
    }
    public static void main(String[] args){

        Glyph stable=new Glyph();
        stable.setBounds(2,3,44,45);
        Rect old=stable.copyBounds();
        for(int i=0;i<60;i++)ShoalIcons.glyphBox(stable);
        report(stable.reads==1 && old.equals(stable.getBounds()),"stable","reads="+stable.reads);

        Glyph original=new Glyph();
        original.cloneable=true;
        Drawable owned=ShoalIcons.own(new DrawableWrapper(original),new Resources());
        original.setBounds(5,6,36,37);
        original.setAlpha(0);
        paint(owned);
        report(owned instanceof ShoalIcons.Owned && original.getBounds().width()==31 &&
               original.getAlpha()==0 && owned.getBounds().width()==40,"copyable","width="+owned.getBounds().width());

        Glyph frame=new Glyph();
        frame.setBounds(1,2,43,44);
        frame.throwsOnce=true;
        AnimationDrawable animation=new AnimationDrawable();
        animation.frame=frame;
        ShoalIcons.glyphBox(animation);
        report(frame.getBounds().equals(new Rect(1,2,43,44)),"frame-restored","frame="+frame.getBounds().toShortString());
        report(width(ShoalIcons.glyphBox(animation))==.5f,"frame-retry","reads="+frame.reads);

        report(failedCanvas!=null && failedCanvas.saves==0,"probe canvas","restore after nested save");
        class Moving extends Glyph implements Animatable {
            boolean running;
            public boolean isRunning(){return running;}
        }

        // Replay invalidation-driven frames while a non-running animated glyph is empty
        // or throws only on a software canvas. Its display draw must continue either way.
        class Late extends Moving {
            boolean failProbe;
            int display;
            public void draw(Canvas c) {
                if(c.bitmap==null)display++;
                throwsOnce=failProbe;
                super.draw(c);
            }
        }
        for(boolean fail:new boolean[]{false,true}) {
            Late late=new Late();
            late.failProbe=fail;
            late.span=0;
            int[] invalidates={0};
            late.cb=(Runnable)()->invalidates[0]++;
            int frames=0, callbacks=0;
            long time=android.os.SystemClock.now;
            for(int i=0;i<60;i++){
                android.os.SystemClock.now=time+i*8;
                invalidates[0]=0;
                paint(late);
                frames++; callbacks+=invalidates[0];
                if(invalidates[0]==0)break;
            }
            report(frames<=3 && late.reads==2 && callbacks<=3 && late.display==frames,
                   fail?"failed animated probe":"empty stopped animation",
                   "frames="+frames+" probes="+late.reads+" invalidations="+callbacks);
            late.failProbe=false;
            late.span=96;
            paint(late);
            report(late.display==frames+1,"late visible draw","paint even during probe backoff");
            if(fail) {
                late.running=true;
                report(ShoalIcons.glyphBox(late)==null,"running during backoff","skip");
                late.running=false;
            } else {
                android.os.SystemClock.now+=250;
            }
            report(width(ShoalIcons.glyphBox(late))==.5f,"late geometry",fail?"after animation":"after retry");
        }
        Moving moving=new Moving();
        float start=width(ShoalIcons.glyphBox(moving));
        moving.running=true;
        boolean skipped=ShoalIcons.glyphBox(moving)==null && moving.reads==1;
        moving.span=144;
        moving.running=false;
        report(start==.5f && skipped && width(ShoalIcons.glyphBox(moving))==.75f,
               "running animation","skip running, remeasure end");
        class Selected extends Glyph {
            Drawable selected=new Glyph();
            public Drawable getCurrent(){return selected;}
        }
        Selected selector=new Selected();
        ShoalIcons.glyphBox(selector);
        selector.selected=new Glyph();
        selector.span=144;
        report(width(ShoalIcons.glyphBox(selector))==.75f,"selected drawable","replacement");
        Glyph mutable=new Glyph();
        float[] first=ShoalIcons.glyphBox(mutable);
        mutable.state=new int[]{1};
        mutable.span=144;
        float[] next=ShoalIcons.glyphBox(mutable);
        paint(mutable);
        report(width(first)==.5f && width(next)==.75f && mutable.getBounds().width()==27,
               "state-change","measured="+width(next)+" canvas="+mutable.getBounds().width()+" glyph="+(.75*mutable.getBounds().width()));

        Glyph shared=new Glyph();
        Drawable wrapper=ShoalIcons.own(new DrawableWrapper(shared),new Resources());
        shared.setAlpha(0);
        paint(wrapper);
        paint(wrapper);
        report(shared.getAlpha()==255 && width(ShoalIcons.glyphBox(wrapper))==.5f &&
               shared.getBounds().width()==40,"uncloneable","alpha="+shared.getAlpha()+" canvas="+shared.getBounds().width()+" glyph="+(.5*shared.getBounds().width()));
        mutable.state[0]=2;mutable.span=96;
        report(width(ShoalIcons.glyphBox(mutable))==.5f,"state array reused","must use a snapshot");
        mutable.level=3;mutable.span=144;
        report(width(ShoalIcons.glyphBox(mutable))==.75f,"level change","mutable drawable");
        mutable.direction=1;mutable.span=96;
        report(width(ShoalIcons.glyphBox(mutable))==.5f,"layout direction","mirror-specific art");
        Glyph newFrame=new Glyph();newFrame.span=144;
        animation.frame=newFrame;
        report(width(ShoalIcons.glyphBox(animation))==.75f,"animation frame replaced","last frame");
        Glyph empty=new Glyph();empty.span=0;
        float[] absent=ShoalIcons.glyphBox(empty);empty.span=96;
        report(absent==null && width(ShoalIcons.glyphBox(empty))==.5f,"empty then loaded","no permanent blank");
        Glyph alwaysEmpty=new Glyph();alwaysEmpty.span=0;
        for(int i=0;i<60;i++)ShoalIcons.glyphBox(alwaysEmpty);
        report(alwaysEmpty.reads==2,"persistent blank","probe reads="+alwaysEmpty.reads);
        android.os.SystemClock.now+=1000;
        alwaysEmpty.span=96;
        report(width(ShoalIcons.glyphBox(alwaysEmpty))==.5f,"persistent blank recovery","retry after backoff");
        Glyph delayed=new Glyph();delayed.span=0;
        for(int i=0;i<3;i++)ShoalIcons.glyphBox(delayed);
        delayed.level++;delayed.span=96;
        report(width(ShoalIcons.glyphBox(delayed))==.5f,"changed during backoff","state overrides backoff");
        Glyph transientFailure=new Glyph();transientFailure.throwsOnce=true;
        transientFailure.setBounds(4,5,9,10);
        ShoalIcons.glyphBox(transientFailure);
        report(transientFailure.getBounds().equals(new Rect(4,5,9,10)) &&
               width(ShoalIcons.glyphBox(transientFailure))==.5f,"static draw retry","failed software draw");
        Glyph disturbed=new Glyph();
        Drawable sharedWrapper=new DrawableWrapper(disturbed);
        sharedWrapper.setBounds(0,0,9,9);disturbed.setBounds(5,6,36,37);
        disturbed.setAlpha(0);
        Rect prior=disturbed.copyBounds();
        float[] sharedBox=ShoalIcons.glyphBox(sharedWrapper);
        report(width(sharedBox)==.5f && disturbed.getBounds().equals(prior) && disturbed.getAlpha()==0 &&
               sharedWrapper.getBounds().width()==9,"shared probe","restore differing inner bounds and alpha");
        paint(sharedWrapper);
        report(disturbed.getBounds().width()==40 && disturbed.getAlpha()==255,
               "first visible shared paint","no undersized frame");
        ShoalIcons.glyphBox(sharedWrapper);
        disturbed.state=new int[]{1};disturbed.span=144;
        report(width(ShoalIcons.glyphBox(sharedWrapper))==.75f,"child state","same wrapper");
        Glyph fade=new Glyph();
        ShoalIcons.glyphBox(fade);
        fade.setAlpha(0);
        boolean invisible=ShoalIcons.glyphBox(fade)==null;
        fade.setAlpha(255);fade.span=144;
        report(invisible && width(ShoalIcons.glyphBox(fade))==.75f,"alpha","hidden then visible");
        Glyph exceptional=new Glyph(){
            public void draw(Canvas c){c.save();throw new IllegalStateException("broken renderer");}
        };
        exceptional.setBounds(3,4,50,51);
        Canvas destination=new Canvas();
        boolean threw=false;
        try{ShoalIcons.paint(destination,exceptional,50,50,24,1,0xffff1234,null);}
        catch(RuntimeException e){threw=true;}
        report(!threw && destination.saves==0 && exceptional.getBounds().equals(new Rect(3,4,50,51)),
                "paint exception","no broken canvas or SystemUI crash");
        Drawable throwingWrapper=new DrawableWrapper(exceptional);
        throwingWrapper.setBounds(2,2,8,8);
        exceptional.setBounds(4,4,8,8);
        exceptional.setAlpha(0);
        try{ShoalIcons.paint(destination,throwingWrapper,50,50,24,1,0xffff1234,null);}
        catch(RuntimeException e){threw=true;}
        report(!threw && destination.saves==0 && exceptional.getBounds().equals(new Rect(4,4,8,8)) &&
               exceptional.getAlpha()==0 && throwingWrapper.getBounds().equals(new Rect(2,2,8,8)),
               "shared paint exception","preserve both bounds and alpha");
        Glyph material=new Glyph(){
            public int getIntrinsicWidth(){return 24;}
            public int getIntrinsicHeight(){return 24;}
        };
        Canvas dest=new Canvas();
        ShoalIcons.paint(dest,material,50,50,24,1,0xff123456);
        report(dest.saves==0 && dest.side==24 && dest.tint==0xff123456 && dest.x==38 && dest.y==38,
                "material icon","tint, side and position");
        Canvas standard=new Canvas();
        ShoalIcons.paint(standard,stable,50,50,24,1,0xffabcdef);
        report(standard.saves==0 && standard.side==40 && standard.tint==0xffabcdef && standard.x==30 &&
               standard.y==30,"samsung icon","tint, side and position");
        System.out.println("Glyphs: "+checks+" checks, "+failures+" failures");
        if(failures!=0)System.exit(4);
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    out = Path(tmp)
    for name, body in stubs.items():
        (out / (name.split(".")[-1] + ".java")).write_text("package " + name.rsplit(".", 1)[0] + ";\n" + body)
    (out / "Probe.java").write_text(probe)
    (out / "ShoalQs.java").write_text("package " + package + "; class ShoalQs {static String TAG;}")
    sources = [src / name for name in ("ShoalIcons.java", "ShoalLayout.java", "ShoalJunctions.java")]
    subprocess.run(["javac", "-d", out, *out.glob("*.java"), *sources], check=True)
    subprocess.run(["java", "-cp", out, package + ".Probe"], check=True)
