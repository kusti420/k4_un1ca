"""Compile the production recorder with host-only Android fakes. No SDK or phone required.

python3 -B test/test_trace.py [--root path/to/advanced_diagnostics]
The fakes simulate view geometry and handler dispatch, not Android rendering or Binder IPC.
"""
import limits
import argparse
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
FAKES = {
    'com.android.systemui.k4.K4Catalog': 'final class K4Catalog {static boolean LAB;}',
    'com.android.systemui.k4.K4Events': """
final class K4Events {
    static boolean interactive=true;
    static int alerts, healthy;
    static java.util.function.Consumer<Boolean> indicator;
    static void init(android.content.Context c){}
    static boolean awake(){return interactive;}
    static void geometry(boolean suspicious){if(suspicious) alerts++; else healthy++;}
    static android.os.Bundle command(String name){return K4Trace.command(name);}
}""",
    # test_freeze drives the real one.
    'com.android.systemui.k4.K4Freeze': 'final class K4Freeze {static void show(android.content.Context c, boolean on){}}',
    'android.content.Context': 'public class Context {}',
    'android.content.ContentValues': 'public class ContentValues {}',
    'android.database.Cursor': 'public interface Cursor {}',
    'android.net.Uri': 'public class Uri {}',
    'android.content.ContentProvider': """
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
public abstract class ContentProvider {
    public static String caller="com.android.settings";
    public Context getContext(){return new Context();}
    public String getCallingPackage(){return caller;}
    public abstract boolean onCreate();
    public abstract Bundle call(String method, String arg, Bundle extras);
    public abstract Cursor query(Uri uri, String[] p, String s, String[] a, String o);
    public abstract String getType(Uri uri);
    public abstract Uri insert(Uri uri, ContentValues v);
    public abstract int update(Uri uri, ContentValues v, String s, String[] a);
    public abstract int delete(Uri uri, String s, String[] a);
}""",
    'android.os.Binder': 'public class Binder {public static int uid=1000; public static int getCallingUid(){return uid;} public static long clearCallingIdentity(){return 0L;} public static void restoreCallingIdentity(long token){}}',
    'android.os.Process': 'public class Process {public static int myPid(){return 421;}}',
    'android.os.SystemClock': """
public class SystemClock {
    public static long now=10000;
    public static long elapsedRealtime(){return now;}
}""",
    'android.os.Bundle': """
public class Bundle {
    private final java.util.Map<String,Object> fields=new java.util.HashMap<>();
    public void putString(String k,String v){fields.put(k,v);}
    public void putLong(String k,long v){fields.put(k,v);}
    public void putBoolean(String k,boolean v){fields.put(k,v);}
    public void putInt(String k,int v){fields.put(k,v);}
    public long getLong(String k){return (long)fields.get(k);}
    public int getInt(String k){return (int)fields.get(k);}
    public String getString(String k){return (String)fields.get(k);}
}""",
    'android.os.Looper': """
public class Looper {
    static final Looper MAIN=new Looper();
    public static boolean onMain=true;
    public static Looper getMainLooper(){return MAIN;}
    public static Looper myLooper(){return onMain ? MAIN : null;}
}""",
    'android.os.Handler': """
public class Handler {
    public static final java.util.ArrayDeque<Runnable> tasks=new java.util.ArrayDeque<>();
    public Handler(Looper main){}
    public boolean post(Runnable r){return tasks.add(r);}
    public boolean postDelayed(Runnable r,long delay){return tasks.add(r);}
    public void removeCallbacks(Runnable r){tasks.removeIf(t -> t == r);}
    public static void dispatch(){tasks.removeFirst().run();}
}""",
    'android.graphics.Rect': """
public class Rect {
    public int left,top,right,bottom;
    public int width(){return right-left;}
    public int height(){return bottom-top;}
    public boolean isEmpty(){return width()<=0 || height()<=0;}
}""",
    'android.view.ViewParent': 'public interface ViewParent {}',
    'android.view.View': """
public class View {
    public static final int VISIBLE=0, INVISIBLE=4, GONE=8;
    public int width=37, measured=37, height=28, visibleWidth=37, left=0, vis=VISIBLE;
    public float alpha=1f, scale=1f, sy=1f, tx=0, ty=0;
    public int measuredH=28, visibleH=28;
    public boolean attached=true;
    ViewParent parent;
    public ViewParent getParent(){return parent;}
    public boolean isAttachedToWindow(){return attached;}
    public int getVisibility(){return vis;}
    public int getWindowVisibility(){return VISIBLE;}
    public float getAlpha(){return alpha;}
    public float getScaleX(){return scale;}
    public float getScaleY(){return sy;}
    public int getMeasuredHeight(){return measuredH;}
    public int getMeasuredWidth(){return measured;}
    public static Runnable onWidth;
    public int getWidth(){if(onWidth!=null){Runnable r=onWidth;onWidth=null;r.run();}return width;}
    public int getHeight(){return height;}
    public int getLeft(){return left;}
    public int getRight(){return left+width;}
    public float getX(){return left+tx;}
    public float getY(){return ty;}
    public int getLayoutDirection(){return 0;}
    public int resource=123;
    public int getId(){return resource;}
    public View getRootView(){return parent instanceof View ? ((View)parent).getRootView() : this;}
    public View findViewById(int id){return resource==id ? this : null;}
    public boolean getGlobalVisibleRect(android.graphics.Rect r){
        r.left=Math.round(getX());
        r.right=r.left+Math.min(width,visibleWidth);
        r.top=Math.round(getY());
        r.bottom=r.top+Math.min(height,visibleH);
        return !r.isEmpty();
    }
    public String toString(){return "PRIVATE_VIEW"; }
    public static class MeasureSpec {
        public static int getSize(int spec){return spec & 0x3fffffff;}
        public static int getMode(int spec){return spec & 0xc0000000;}
    }
}""",
    'android.view.ViewGroup': """
public class ViewGroup extends View implements ViewParent {
    private final java.util.ArrayList<View> children=new java.util.ArrayList<>();
    public int getChildCount(){return children.size();}
    public View getChildAt(int i){return children.get(i);}
    public View findViewById(int id){
        if(getId()==id) return this;
        for(View child:children){
            View found=child.findViewById(id);
            if(found!=null) return found;
        }
        return null;
    }
    public void addView(View child){children.add(child); child.parent=this;}
    public void removeView(View child){if(children.remove(child)) child.parent=null;}
}""",
    'android.widget.LinearLayout': """
public class LinearLayout extends android.view.ViewGroup {
    public LinearLayout(android.content.Context c){}
}""",
    'androidx.compose.ui.platform.AbstractComposeView': """
public abstract class AbstractComposeView extends android.view.ViewGroup {}""",
}

HARNESS = r"""
package com.android.systemui.k4;

import android.content.ContentProvider;
import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import com.android.systemui.statusbar.StatusIconDisplayable;
import com.android.systemui.statusbar.phone.StatusIconContainer;

public class Driver {
    static class Icon extends View implements StatusIconDisplayable {
        int state;
        boolean blocked=false, visible=true;
        String slot="PRIVATE_SLOT";
        public boolean isIconVisible(){return visible;}
        public boolean isIconBlocked(){return blocked;}
        public String getSlot(){return slot;}
        public int getVisibleState(){return state;}
    }
    static final K4Diagnostics provider=new K4Diagnostics();
    static final ViewGroup row=new ViewGroup();
    static final StatusIconContainer container=new StatusIconContainer(null);
    static final View battery=new androidx.compose.ui.platform.AbstractComposeView(){};
    static final Icon icon=new Icon();

    static void expect(boolean ok, String label){
        if(!ok) throw new AssertionError(label);
    }
    static Bundle call(String method){
        Bundle extras=new Bundle();
        extras.putString("trace","PRIVATE_EXTRAS");
        return provider.call(method,"PRIVATE_ARG",extras);
    }
    static String trace(){
        String s=call("snapshot").getString("trace");
        expect(!s.contains("PRIVATE"),"sensitive string leaked");
        expect(s.startsWith("K4TRACE v1\n") && s.length()<=120*1024,"snapshot size or header");
        String[] lines=s.split("\n");
        expect(s.endsWith("END count="+(lines.length-2)+"\n"),"snapshot footer");
        for(int i=1;i<lines.length-1;i++){
            for(String token:lines[i].split(" ",-1)){
                expect(token.matches("[a-zA-Z][a-zA-Z0-9_]*=[!-~]+"),"malformed trace field");
            }
        }
        return s;
    }
    static String lastRow(){
        String latest=null;
        for(String line:trace().split("\n")) if(line.contains("kind=row ")) latest=line;
        if(latest==null) throw new AssertionError("no row");
        return latest;
    }
    static void setup(){
        expect(provider.onCreate(),"provider unavailable");
        container.mIgnoredSlots=new java.util.HashSet<>();
        container.mMaxAvailableWidth=157;
        row.width=row.measured=253;
        container.width=container.measured=157;
        battery.visibleWidth=battery.width=battery.measured=96;
        battery.left=157;
        row.addView(container);
        row.addView(battery);
        container.addView(icon);
        K4Trace.attach(row);
    }
    static void access(){
        for(String command:new String[]{"start","stop","clear","status","snapshot"}){
            for(int uid:new int[]{1000,101000,2000,11000}){
                for(String name:new String[]{"com.android.settings","com.android.other",null}){
                    if(uid==1000 && "com.android.settings".equals(name)) continue;
                    Binder.uid=uid;
                    ContentProvider.caller=name;
                    try {call(command); throw new AssertionError("caller allowed "+uid+" "+name);}
                    catch(SecurityException expected){}
                }
            }
        }
        Binder.uid=1000;
        ContentProvider.caller="com.android.settings";
        try {call("unknown"); throw new AssertionError("unknown command");}
        catch(IllegalArgumentException expected){}
        expect(call("status").getInt("pid")==421,"PID");
    }
    static void session(){
        K4Trace.layout(row);
        K4Trace.state(icon,1);
        expect(trace().contains("events=0 ") && Handler.tasks.isEmpty(),"default off");
        expect(call("start").getLong("remaining")>0,"session started");
        Handler.dispatch();
        expect(lastRow().contains("check=ok "),"initial visibility");
        SystemClock.now+=1000;
        expect(call("start").getLong("remaining")>0 && Handler.tasks.isEmpty(),"duplicate start");
        K4Trace.write(icon,3,7);
        K4Trace.write(icon,3,8);
        expect(Handler.tasks.size()==1,"setter callbacks not coalesced");
        android.view.View.onWidth=()->{call("stop");call("start");};
        SystemClock.now+=1000;
        Handler.dispatch();
        expect(Handler.tasks.size()==1,"old scan survived restart");
        expect(!trace().contains("kind="),"old layout leaked into new session");
        Handler.dispatch();
        expect(call("stop").getLong("remaining")==0 && Handler.tasks.isEmpty(),"stop");
        String frozen=trace();
        K4Trace.state(icon,1);
        K4Trace.layout(row);
        expect(trace().equals(frozen) && frozen.contains("kind=row"),"stop retains history");
        call("clear");
        expect(trace().contains("events=0 ") && !trace().contains("kind="),"clear");
        call("start");
        SystemClock.now+=86400000;
        Handler.dispatch();
        K4Trace.state(icon,1);
        expect(call("status").getLong("remaining")>0,"expired before stop");
        expect(trace().contains("kind=write"),"long session missing");
        Handler.dispatch();
        expect(Handler.tasks.isEmpty(),"scan requeued itself");
        K4Events.interactive=false;
        K4Trace.screen(false);
        String asleep=trace();
        K4Trace.write(icon,3,9);
        K4Trace.measure(icon,120);
        K4Trace.layout(row);
        expect(trace().equals(asleep) && Handler.tasks.isEmpty(),"screen off");
        K4Events.interactive=true;
        icon.visibleWidth=1;
        K4Trace.screen(true);
        Handler.dispatch();
        expect(K4Events.alerts==0 && Handler.tasks.size()==1,"transient alarm");
        icon.visibleWidth=37;
        SystemClock.now+=750;
        Handler.dispatch();
        expect(K4Events.alerts==0 && Handler.tasks.isEmpty(),"recovered alarm");
        icon.visibleWidth=1;
        K4Trace.layout(row);
        K4Events.interactive=false;
        K4Trace.screen(false);
        expect(Handler.tasks.isEmpty(),"sleep retained work");
        SystemClock.now+=5000;
        K4Events.interactive=true;
        K4Trace.screen(true);
        Handler.dispatch();
        expect(K4Events.alerts==0 && Handler.tasks.size()==1,"sleep counted toward grace");
        SystemClock.now+=750;
        Handler.dispatch();
        expect(K4Events.alerts==1 && K4Events.healthy>0 && Handler.tasks.isEmpty(),"persistent alarm");
    }
    static void reparent(){
        call("start");
        K4Trace.layout(row);
        ViewGroup plugin=new ViewGroup();
        Icon unrelated=new Icon();
        plugin.addView(unrelated);
        K4Trace.state(unrelated,1);
        expect(call("status").getLong("gaps")==0,"unrelated notification");
        container.removeView(icon);
        plugin.addView(icon);
        K4Trace.state(icon,1);
        K4Trace.write(icon,3,7);
        expect(call("status").getLong("gaps")==2,"reparented writer gaps");
        expect(!trace().contains("kind=write"),"outside writer captured");
        Icon measured=new Icon();
        container.addView(measured);
        K4Trace.measure(measured,42);
        container.removeView(measured);
        plugin.addView(measured);
        K4Trace.state(measured,2);
        expect(call("status").getLong("gaps")==3,"measured icon");
        Icon written=new Icon();
        container.addView(written);
        K4Trace.state(written,1);
        container.removeView(written);
        plugin.addView(written);
        K4Trace.state(written,2);
        expect(call("status").getLong("gaps")==4,"previous writer");
        call("stop");
        K4Trace.write(icon,2,1);
        expect(call("status").getLong("gaps")==4,"disabled reparent");
        call("start");
        K4Trace.state(icon,1);
        expect(call("status").getLong("gaps")==0,"old membership leaked");
    }
    static void clearCache(){
        call("start");
        icon.visibleWidth=1;
        Handler.dispatch();
        K4Trace.measure(icon,120);
        expect(lastRow().contains("partial=1 "),"initial geometry");
        View.onWidth=()->{
            Looper.onMain=false;
            call("clear");
            Looper.onMain=true;
        };
        K4Trace.layout(row);
        expect(!trace().contains("kind=") && Handler.tasks.isEmpty(),"late layout after clear");
        try {
            for(java.lang.reflect.Field field:K4Trace.class.getDeclaredFields()){
                if(!java.lang.reflect.Modifier.isStatic(field.getModifiers())) continue;
                field.setAccessible(true);
                Object value=field.get(null);
                expect(!(value instanceof K4Trace),"session cache retained");
                if(value instanceof java.util.Map)
                    for(Object v:((java.util.Map<?,?>)value).values())
                        expect(v instanceof Boolean,"cached view data retained");
            }
        } catch(ReflectiveOperationException e){throw new AssertionError(e);}
        call("start");
        SystemClock.now+=750;
        Handler.dispatch();
        expect(lastRow().contains("partial=1 "),"attachment lost on clear");
        expect(call("snapshot").getString("incident")==null,"old suspicion survived clear");
    }
    static void writes(){
        call("start");
        K4Trace.state(new Icon(),2);
        expect(!trace().contains("kind=write"),"notification icon outside status row");
        Looper.onMain=false;
        K4Trace.write(icon,2,0.5f);
        K4Trace.attach(row);
        K4Trace.layout(row);
        K4Trace.measure(icon,120);
        Looper.onMain=true;
        expect(trace().contains("gaps=4 ") && !trace().contains("kind=write"),"worker thread");
        K4Trace.state(icon,2);
        K4Trace.write(icon,1,8);
        K4Trace.write(icon,2,0.5f);
        K4Trace.write(icon,3,7);
        String s=trace();
        for(String v:new String[]{"field=4 value=2.0","field=1 value=8.0","field=2 value=0.5","field=3 value=7.0"})
            expect(s.contains(v),"missing typed setter "+v);
        expect(s.contains("callers=com.android.systemui.k4.Driver.writes@"),"writer location");
        for(int i=0;i<16;i++) K4Trace.write(icon,2,0.2f);
        s=trace();
        expect(s.split("kind=write",-1).length-1==16 && s.contains("sampledOut=4"),"writer cap");
        SystemClock.now+=1000;
        K4Trace.write(icon,2,0.3f);
        expect(trace().split("kind=write",-1).length-1==17,"writer budget reset");
    }
    static void geometry(){
        call("start");
        Icon blocked=new Icon(),ignored=new Icon(),absent=new Icon();
        ignored.slot="PRIVATE_IGNORED";
        container.mIgnoredSlots.add(ignored.slot);
        blocked.blocked=true;
        absent.visible=false;
        container.addView(blocked);
        container.addView(ignored);
        container.addView(absent);
        K4Trace.layout(row);
        String first=lastRow();
        for(String key:new String[]{"wanted=1 ","shown=1 ","ignored=1 ","blocked=1 ","check=ok "})
            expect(first.contains(key),"row count "+key);
        row.alpha=0;
        K4Trace.layout(row);
        expect(lastRow().contains("check=ancestor_hidden "),"hidden parent");
        row.alpha=1;
        container.width=0;
        K4Trace.layout(row);
        expect(lastRow().contains("check=zero_budget "),"no width");
        container.width=157;
        icon.visibleWidth=0;
        K4Trace.layout(row);
        expect(lastRow().contains("check=hidden_or_clipped "),"fully clipped");
        icon.visibleWidth=37;
        icon.state=1;
        K4Trace.layout(row);
        expect(lastRow().contains("dots=1 ") && lastRow().contains("shown=0 "),"dot");
        row.attached=false;
        Handler.dispatch();
        expect(trace().contains("gaps=1 "),"detached scan");
    }
    static void boxes(){
        call("start");
        Handler.dispatch();
        Icon neighbor=new Icon();
        neighbor.left=37;
        container.addView(neighbor);
        K4Trace.layout(row);
        int id=System.identityHashCode(icon), second=System.identityHashCode(neighbor);
        expect(lastRow().contains("height=28 boxes="+id+",28,28,0,0,28,1000,1000,0,0;"
            +second+",28,28,37,0,28,1000,1000,0,0"),"adjacent non-square views");
        expect(call("status").getInt("flagged")==0,"ordinary spacing");
        neighbor.tx=-4;
        K4Trace.layout(row);
        expect(lastRow().contains(second+",28,28,33,0,28,1000,1000,0,"+id),"translated overlap");
        expect(call("status").getInt("flagged")==1,"immediate detection");
        expect(call("snapshot").getString("incident")==null,"one frame is transient");
        SystemClock.now+=750;
        Handler.dispatch();
        expect(call("snapshot").getString("incident")!=null,"persistent overlap");
        neighbor.sy=0.8f;
        neighbor.visibleH=22;
        K4Trace.layout(row);
        expect(lastRow().contains(second+",28,28,33,0,22,1000,800,48,0"),"distortion and vertical clipping");
        neighbor.sy=1;
        neighbor.visibleH=28;
        neighbor.tx=100;
        neighbor.ty=8;
        K4Trace.layout(row);
        expect(lastRow().contains(second+",28,28,137,8,28,1000,1000,140,0"),"offcenter out of bounds");
        // Both children fit inside the icon container. Only the translated battery crosses it.
        neighbor.tx=83;
        neighbor.ty=0;
        battery.tx=-2;
        battery.ty=1;
        int before=call("status").getInt("flagged");
        K4Trace.layout(row);
        expect(call("status").getInt("flagged")==before+1,"two-pixel battery overlap flagged immediately");
        String shown=";"+id+",0,0,37,28;"+second+",120,0,37,28";
        expect(lastRow().endsWith(" screen=0,155,1,96,28"+shown),"global battery and translated icon");
        battery.tx=-1;
        K4Trace.layout(row);
        expect(lastRow().endsWith(" screen=0,156,1,96,28"+shown),"one-pixel battery edge");
        expect(call("status").getInt("flagged")==before+1,"one-pixel tolerance");
        battery.tx=-2;
        battery.visibleWidth=0;
        K4Trace.layout(row);
        expect(lastRow().endsWith(" screen=0,0,0,0,0"+shown),"empty battery rect cleared");
        expect(call("status").getInt("flagged")==before+1,"hidden battery excluded");
        battery.visibleWidth=96;
        battery.tx=battery.ty=0;
        neighbor.state=1;
        K4Trace.layout(row);
        expect(!lastRow().contains(second+",28,28"),"dot is excluded from box checks");
        if (Boolean.getBoolean("export")) System.out.print(trace()+"\0"+call("snapshot").getString("incident"));
        call("clear");
        expect(call("status").getInt("flagged")==0,"cleared observations");
    }
    static void clockPair(){
        ViewGroup bar=new ViewGroup(), slot=new ViewGroup();
        bar.resource=0x7e0a0d55;
        bar.addView(row);
        bar.addView(slot);
        View clock=new View();
        clock.resource=0x7e0a02ef;
        slot.addView(clock);
        clock.left=122;
        call("start");
        Handler.dispatch();
        expect(!lastRow().contains("clockPair=") && Handler.tasks.isEmpty(),"user build");
        K4Catalog.LAB=true;
        clock.left=121;
        K4Trace.layout(row);
        expect(lastRow().contains("clockPair=1 ") && Handler.tasks.isEmpty(),"one pixel tolerated");
        clock.tx=1;
        K4Trace.layout(row);
        expect(lastRow().contains("clockPair=2 ") && K4Events.alerts==0,"translated overlap");
        slot.alpha=0;
        SystemClock.now+=750;
        Handler.dispatch();
        expect(lastRow().contains("clockPair=5 ") && K4Events.alerts==0,"plugin hid clock");
        slot.alpha=1;
        clock.visibleWidth=0;
        K4Trace.layout(row);
        expect(lastRow().contains("clockPair=3 "),"clock fully clipped");
        clock.visibleWidth=37;
        battery.visibleWidth=0;
        K4Trace.layout(row);
        expect(lastRow().contains("clockPair=4 "),"battery fully clipped");
        battery.vis=View.GONE;
        K4Trace.layout(row);
        expect(lastRow().contains("clockPair=5 "),"hidden battery");
        battery.vis=View.VISIBLE;
        battery.visibleWidth=96;
        bar.removeView(slot);
        K4Trace.layout(row);
        expect(lastRow().contains("clockPair=0 "),"missing clock unknown");
        bar.addView(slot);
        K4Trace.layout(row);
        SystemClock.now+=750;
        Handler.dispatch();
        expect(K4Events.alerts==1 && call("snapshot").getString("incident").contains("clockPair=2 "),
               "sustained overlap");
        row.removeView(battery);
        View legacy=new View();
        legacy.resource=0x7e0a019c;
        legacy.left=157;
        row.addView(legacy);
        K4Trace.layout(row);
        expect(lastRow().contains("clockPair=2 "),"XML meter fallback");
        legacy.ty=28;
        K4Trace.layout(row);
        expect(lastRow().contains("clockPair=1 "),"separate vertical bands");
        bar.resource=123;
        K4Trace.layout(row);
        expect(lastRow().contains("clockPair=0 "),"non-status window");
    }

    static void detached(boolean priorCallback) {
        call("start");
        Handler.dispatch();
        icon.visibleWidth=1;
        K4Trace.layout(row);
        expect(Handler.tasks.size()==1,"missing first deadline");
        row.attached=false;
        if(priorCallback) {
            SystemClock.now+=750;
            Handler.dispatch();
            expect(K4Events.alerts==0,"alert while detached");
            SystemClock.now+=250;
        } else SystemClock.now+=650;
        row.attached=true;
        K4Trace.attach(row);
        K4Trace.layout(row);
        if(!priorCallback) SystemClock.now+=100;
        Handler.dispatch();
        expect(K4Events.alerts==0 && call("snapshot").getString("incident")==null,
               "old dwell counted across reattachment");

        expect(Handler.tasks.size()==1,"missing fresh deadline");
        SystemClock.now+=750;
        Handler.dispatch();
        expect(K4Events.alerts==1,"lost sustained alert");
    }
    static void move() {
        call("start");
        K4Trace.measure(icon,120);
        K4Trace.measure(icon,120);
        expect(trace().split("kind=measure",-1).length-1==1,"dedup");
        container.removeView(icon);
        StatusIconContainer next=new StatusIconContainer(null);
        next.addView(icon);
        K4Trace.measure(icon,120);
        expect(trace().contains("kind=measure id="+System.identityHashCode(icon)+" parent="+System.identityHashCode(next)+" "),
               "same-size reparent lost");
    }
    static void measures(){
        K4Trace.measure(icon,382);
        expect(!trace().contains("kind=measure"),"disabled measurement");
        call("start");
        icon.measured=0;
        K4Trace.measure(icon,382);
        K4Trace.measure(icon,382);
        K4Trace.layout(row);
        expect(lastRow().contains("zero=1 "),"stale width");
        expect(lastRow().contains("children="+System.identityHashCode(icon)+",0,0,37,37,0,37 "),"child geometry");
        icon.measured=37;
        K4Trace.measure(icon,382);
        K4Trace.measure(icon,98);
        String s=trace();
        expect(s.split("kind=measure",-1).length-1==3,"measurement dedup");
        for(String value:new String[]{"spec=382 measured=0","spec=382 measured=37","spec=98 measured=37"})
            expect(s.contains(value),"width evidence "+value);
        call("clear");
        call("start");
        K4Trace.measure(icon,98);
        expect(trace().contains("spec=98 measured=37"),"measurement reset");
        icon.visible=false;
        K4Trace.layout(row);
        expect(lastRow().contains("check=no_eligible "),"no eligible icons");
        expect(lastRow().contains("children=none "),"empty children");
    }
    static void incident(){
        call("start");
        Handler.dispatch();
        expect(Handler.tasks.isEmpty(),"idle polling");
        expect(call("status").getInt("rows")==1,"redundant heartbeat");
        K4Trace.measure(icon,157);
        K4Trace.write(icon,3,36f);
        Handler.dispatch();
        icon.visibleWidth=1;
        battery.width=43;
        battery.visibleWidth=35;
        K4Trace.layout(row);
        expect(lastRow().contains("partial=1 "),"one-pixel sliver");
        expect(lastRow().contains("batteryWidth=43 batteryMeasured=96 batteryVisible=35 "),"battery geometry");
        expect(call("snapshot").getString("incident")==null,"single transient");
        SystemClock.now+=750;
        Handler.dispatch();
        String saved=call("snapshot").getString("incident");
        expect(saved!=null && saved.equals(trace()),"persistent clipping missing");
        for(int i=0;i<600;i++){
            icon.measured=i;
            K4Trace.measure(icon,382);
        }
        Bundle status=call("status");
        expect(status.getLong("lost")>0 && status.getInt("retained")<=512,"bounded history");
        expect(status.getInt("rows")==0 && !trace().contains("kind=row"),"row eviction");
        expect(saved.equals(call("snapshot").getString("incident")),"incident lost to churn");
        call("stop");
        expect(saved.equals(call("snapshot").getString("incident")),"incident lost after stop");
        if (Boolean.getBoolean("export")) System.out.print(trace()+"\0"+saved);
        call("clear");
        expect(call("snapshot").getString("incident")==null,"incident survived clear");
        call("start");
        row.alpha=0;
        Handler.dispatch();
        expect(Handler.tasks.isEmpty(),"hidden row polling");
        expect(call("snapshot").getString("incident")==null,"hidden ancestor false positive");
    }
    public static void main(String[] args){
        setup();
        switch(args[0]){
            case "clockPair": clockPair(); break;
            case "access": access(); break;
            case "session": session(); break;
            case "reparent": reparent(); break;
            case "clearCache": clearCache(); break;
            case "writes": writes(); break;
            case "geometry": geometry(); break;
            case "boxes": boxes(); break;
            case "reattachPending": detached(false); break;
            case "reattachExpired": detached(true); break;
            case "move": move(); break;
            case "measures": measures(); break;
            case "incident": incident(); break;
            default: throw new AssertionError(args[0]);
        }
    }
}
"""


class Recorder(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        tmp = tempfile.TemporaryDirectory()
        cls.addClassCleanup(tmp.cleanup)
        cls.work = Path(tmp.name)
        for name, body in FAKES.items():
            package, _ = name.rsplit('.', 1)
            path = cls.work.joinpath(*name.split('.')).with_suffix('.java')
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(f'package {package};\n{body}')
        (cls.work / 'Driver.java').write_text(HARNESS)
        src = ROOT / 'src'
        limits.run(['javac', '--release', '11', '-nowarn', '-d', cls.work, *cls.work.rglob('*.java'),
                        *sorted((src / 'stubs').glob('StatusIcon*.java')), *(src / 'ui' / f'{name}.java' for name in ('Geometry','History','K4Trace','K4Diagnostics'))],
                       check=True, timeout=30)

    def exercise(self, name):
        limits.run(['java', '-cp', self.work, 'com.android.systemui.k4.Driver', name],
                       check=True, timeout=20)

    def test_clock_pair(self):
        self.exercise("clockPair")

    def test_access(self):
        self.exercise('access')

    def test_session(self):
        self.exercise('session')
        self.exercise('clearCache')

    def test_writes(self):
        self.exercise('writes')
        self.exercise('reparent')

    def test_attachment_lifetime(self):
        for case in ('reattachPending','reattachExpired','move'):
            with self.subTest(case=case):
                self.exercise(case)

    def test_measurements(self):
        self.exercise('measures')

    def test_boxes(self):
        self.exercise("boxes")

    def test_incident(self):
        self.exercise('incident')

    def test_geometry(self):
        self.exercise('geometry')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(add_help=False)
    parser.add_argument('--root', type=Path, default=ROOT)
    options, rest = parser.parse_known_args()
    ROOT = options.root.resolve()
    # Keep unittest output off the child JVM diagnostic file descriptor.
    sys.stderr = sys.stdout
    unittest.main(argv=[__file__, *rest])
