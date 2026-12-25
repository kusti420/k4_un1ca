"""Run the unmodified Settings activity on a host JVM with controlled event delivery."""
import limits
from pathlib import Path
import runpy
import tempfile
import xml.etree.ElementTree as ET
import zipfile
import subprocess

ROOT = Path(__file__).resolve().parents[1]
PACKAGE = 'com.samsung.android.settings.extended.ui'
STUBS = {
'android.R': 'public class R {public static class string {public static int cancel;} public static class attr {public static int progressBarStyleHorizontal,state_enabled=16842910;}}',
'android.app.Activity': '''
public class Activity {
 public void onCreate(android.os.Bundle b){} public void onSaveInstanceState(android.os.Bundle b){}
 public void onResume(){} public void onPause(){} public void setTitle(String s){}
 public android.view.View content;
 public void setContentView(Object v){content=(android.view.View)v;} public boolean destroyed; public boolean isDestroyed(){return destroyed;}
 public void onDestroy(){destroyed=true;} public void finish(){finished=true;} public boolean finished, up;
 public boolean onNavigateUp(){return false;} public Activity getActionBar(){return this;}
 public void setDisplayHomeAsUpEnabled(boolean v){up=v;}
 public boolean isFinishing(){return false;} public Object getApplicationContext(){return this;}
 public Activity getResources(){return this;} public Activity getDisplayMetrics(){return this;}
 public static java.util.Locale locale=java.util.Locale.ENGLISH;
 // One UI page: resources by name, the window and the action bar.
 public static int uiMode; public float fontScale=1; public android.graphics.drawable.ColorDrawable windowBackground, barBackground;
 public boolean titleShown=true; public static final java.util.List<String> names=new java.util.ArrayList<>();
 public String getPackageName(){return "com.android.settings";} public Object getTheme(){return null;}
 public Activity getWindow(){return new Activity(){public void setBackgroundDrawable(Object d){Activity.this.windowBackground=(android.graphics.drawable.ColorDrawable)d;}};}
 public void setBackgroundDrawable(Object d){barBackground=(android.graphics.drawable.ColorDrawable)d;}
 public void setDisplayShowTitleEnabled(boolean v){titleShown=v;} public void setElevation(float v){}
 public int getIdentifier(String n,String t,String p){names.add(n);return names.size();}
 public int getColor(int id,Object theme){return names.get(id-1).hashCode();}
 public Activity getConfiguration(){return this;}
 public java.util.List<java.util.Locale> getLocales(){return java.util.Collections.singletonList(locale);}
 public float density=1; public int shares;
 public android.content.ContentResolver getContentResolver(){return new android.content.ContentResolver();}
 public void startActivity(android.content.Intent chooser){
    android.content.Intent i=chooser.target;
    if (i==null || i.flags!=1 || !i.send || !i.zip || i.stream==null ||
        i.clip==null || i.clip.uri!=i.stream) throw new AssertionError("read grant and stream");
    String expected="report-"+(shares+1)+".zip";
    if(!i.stream.value.equals("content://com.android.settings.k4reports/k4reports/"+expected))
        throw new AssertionError("recipient URI "+i.stream.value);
    try(java.util.zip.ZipFile zip=new java.util.zip.ZipFile(getContentResolver().resolve(i.stream));
        java.io.InputStream input=zip.getInputStream(zip.getEntry("summary.txt"))){
        if(!new String(input.readAllBytes(),java.nio.charset.StandardCharsets.UTF_8).equals(expected))
            throw new AssertionError("empty or stale ZIP");
    }catch(java.io.IOException e){throw new AssertionError(e);}
    shares++;
 }
}''',
'android.content.ContentResolver': '''
public class ContentResolver {
 public static java.io.File cache;
 public static boolean empty;
 public java.io.File resolve(android.net.Uri uri){
    String prefix="content://com.android.settings.k4reports/k4reports/";
    if(!uri.value.startsWith(prefix))throw new IllegalArgumentException(uri.value);
    String name=uri.value.substring(prefix.length());
    if(name.contains("/"))throw new IllegalArgumentException(name);
    return new java.io.File(cache,name);
 }
 public android.os.ParcelFileDescriptor openFileDescriptor(android.net.Uri uri,String mode){
    if(!"r".equals(mode))throw new AssertionError("read only");
    return new android.os.ParcelFileDescriptor(empty?0:resolve(uri).length());
 }
}''',
'android.os.ParcelFileDescriptor': '''
public class ParcelFileDescriptor implements AutoCloseable {
 private long size;
 public ParcelFileDescriptor(long size){this.size=size;}
 public long getStatSize(){return size;}
 public void close(){}
}''',
'android.app.AlertDialog': '''
public class AlertDialog {
 public interface Action {void click(Object d,int w);}
 public static Action current;
 public static String title,message,positive;
 public static int cancel,shown;
 public static class Builder {
  public Builder(Object ctx){} public Builder setTitle(String s){title=s;return this;}
  public Builder setMessage(String s){message=s;return this;}
  public Builder setNegativeButton(int i,Object l){if(i==android.R.string.cancel&&l==null)cancel++;return this;}
  public Builder setPositiveButton(String s,Action l){current=l;positive=s;return this;}
  public void show(){shown++;}
 }
}''',
'android.content.ClipData': '''public class ClipData {
 public Object uri;
 public static ClipData newRawUri(String title,Object uri){ClipData d=new ClipData();d.uri=uri;return d;}
}''',
'android.content.Intent': '''
public class Intent {
 public static String ACTION_SEND="send", EXTRA_STREAM="stream";
 public static int FLAG_GRANT_READ_URI_PERMISSION=1;
 public boolean send,zip;
 public int flags;
 public android.net.Uri stream;
 public ClipData clip;
 public Intent target;
 public Intent(String action){send=ACTION_SEND.equals(action);}
 public Intent setType(String s){zip="application/zip".equals(s);return this;}
 public Intent putExtra(String key,android.net.Uri uri){if(EXTRA_STREAM.equals(key))stream=uri;return this;}
 public Intent addFlags(int f){flags|=f;return this;}
 public void setClipData(ClipData d){clip=d;}
 public static Intent createChooser(Intent i,String s){Intent c=new Intent("choose");c.target=i;return c;}
}''',
'android.net.Uri': '''public class Uri {
 public String value;
 public static class Builder {
 private Uri uri=new Uri();
 public Builder scheme(String s){uri.value=s+"://";return this;}
 public Builder authority(String s){uri.value+=s;return this;}
 public Builder appendPath(String s){uri.value+="/"+s;return this;} public Uri build(){return uri;}
}}''',
'android.graphics.Typeface':'public class Typeface {public static Object DEFAULT_BOLD;}',
'android.graphics.Insets':'public class Insets {public int left,top,right,bottom;}',
'android.os.Looper':'public class Looper {public static Looper getMainLooper(){return new Looper();}}',
'android.os.Process':'public class Process {public static int uid=1000; public static int myUid(){return uid;}}',
'android.os.RemoteException':'public class RemoteException extends Exception {}',
'android.os.Bundle':'''
public class Bundle extends java.util.HashMap<String,Object>{
 public int getInt(String k){return (int)getOrDefault(k,0);}
 public long getLong(String k,long d){return (long)getOrDefault(k,d);}
 public long getLong(String k){return getLong(k,0);}
 public boolean getBoolean(String k){return (boolean)getOrDefault(k,false);}
 public void putInt(String k,int v){put(k,v);} public void putBoolean(String k,boolean v){put(k,v);}
}''',
'android.os.Handler':'''
public class Handler {
 public Handler(Looper l){}
 static java.util.concurrent.BlockingQueue<Runnable> queue=new java.util.concurrent.LinkedBlockingQueue<>();
 public static Runnable timer;
 public void post(Runnable r){queue.add(r);} public void postDelayed(Runnable r,long t){timer=r;}
 public void removeCallbacks(Runnable r){if(timer==r)timer=null;queue.remove(r);}
 public static void step() throws Exception {
   Runnable r=queue.poll(2,java.util.concurrent.TimeUnit.SECONDS);
   if(r==null)throw new AssertionError("missing callback");
   r.run();
 }
}''',
'android.view.WindowInsets':'''public class WindowInsets {
 public android.graphics.Insets getInsets(int x){return null;}
 public static class Type {public static int systemBars(){return 1;} public static int displayCutout(){return 2;}}
}''',
'android.view.View':'''
public class View {
 public interface Inset {WindowInsets apply(View v, WindowInsets i);}
 public interface Click {void run(View v);}
 public static int ACCESSIBILITY_LIVE_REGION_NONE, VISIBLE=0, GONE=8;
 public int visibility; public void setVisibility(int v){visibility=v;}
 public boolean enabled=true;
 public void setEnabled(boolean v){enabled=v;} public void setOnApplyWindowInsetsListener(Inset l){}
 public void setPadding(int a,int b,int c,int d){}
 public View(){} public View(Object c){}
 public final java.util.List<View> children=new java.util.ArrayList<>();
 public void addView(View v){children.add(v);} public Object params; public void addView(View v,Object p){children.add(v);v.params=p;}
 public Object background; public void setBackground(Object d){background=d;} public void setStateListAnimator(Object a){}
 public void setMinHeight(int x){} public void setAccessibilityLiveRegion(int x){}
 public Click click; public void setOnClickListener(Click l){click=l;}
}''',
'android.widget.TextView':'''public class TextView extends android.view.View {
 public String text; public TextView(Object ctx){}
 public void setText(String s){text=s;} public void setTextSize(int n){} public void setTypeface(Object t){}
 public void setTextSize(int unit,float n){} public void setTextColor(int c){} public void setTextColor(android.content.res.ColorStateList c){}
 public void setGravity(int g){} public void setAllCaps(boolean v){}
}''',
'android.widget.Button':'''public class Button extends TextView {public Button(Object c){super(c);}
 // Widget.DeviceDefault.Button (framework-res): two lines, then an ellipsis.
 public int maxLines=2; public android.text.TextUtils.TruncateAt ellipsize=android.text.TextUtils.TruncateAt.END;
 public void setMaxLines(int n){maxLines=n;} public void setEllipsize(android.text.TextUtils.TruncateAt at){ellipsize=at;}
}''',
'android.text.TextUtils':'public class TextUtils {public enum TruncateAt {END}}',
'android.widget.ProgressBar':'''public class ProgressBar extends android.view.View {
 public boolean moving; public ProgressBar(Object c,Object a,int style){} public void setIndeterminate(boolean v){moving=v;}
 public void setIndeterminateTintList(android.content.res.ColorStateList c){}
}''',
'android.content.res.ColorStateList':'''public class ColorStateList {
 public int[] colors; public ColorStateList(int[][] s,int[] c){colors=c;}
 public static ColorStateList valueOf(int c){return new ColorStateList(null,new int[]{c});}
}''',
'android.graphics.drawable.ColorDrawable':'public class ColorDrawable {public int color; public ColorDrawable(int c){color=c;}}',
'android.graphics.drawable.GradientDrawable':'''public class GradientDrawable {public int color; public float radius;
 public void setColor(int c){color=c;} public void setColor(android.content.res.ColorStateList c){color=c.colors[c.colors.length-1];}
 public void setCornerRadius(float r){radius=r;}}''',
'android.graphics.drawable.RippleDrawable':'''public class RippleDrawable {public GradientDrawable content;
 public RippleDrawable(android.content.res.ColorStateList c,Object content,Object mask){this.content=(GradientDrawable)content;}}''',
'android.util.TypedValue':'public class TypedValue {public static final int COMPLEX_UNIT_DIP=1;}',
'android.view.Gravity':'public class Gravity {public static final int CENTER=17;}',
'android.widget.ScrollView':'public class ScrollView extends android.view.View {public ScrollView(Object c){}}',
'android.widget.LinearLayout':'''public class LinearLayout extends android.view.View {
 public static int VERTICAL; public LinearLayout(Object c){} public void setOrientation(int n){}
 public static class LayoutParams {public LayoutParams(int w,int h){} public int left,top,right,bottom; public void setMargins(int a,int b,int c,int d){left=a;top=b;right=c;bottom=d;}}
}''',
'android.widget.Switch':'''
public class Switch extends TextView {
 public interface Listener {void change(Switch s,boolean wanted);}
 private boolean checked,broadcasting;
 Listener listener;
 public Switch(Object c){super(c);}
 public boolean isChecked(){return checked;}
 public void setOnCheckedChangeListener(Listener l){listener=l;}
 public void setChecked(boolean value){
    if(checked==value)return;
    checked=value;
    if(broadcasting||listener==null)return;
    broadcasting=true;
    try{listener.change(this,checked);}finally{broadcasting=false;}
 }
 public void tap(){setChecked(!checked);if(click!=null)click.run(this);}
}''',
'android.widget.Toast':'''public class Toast {
 public static int LENGTH_LONG; public static String last;
 public static Toast makeText(Object ctx,String s,int duration){last=s;return new Toast();}
 public void show(){}
}''',
PACKAGE+'.K4Boot':'''
public class K4Boot {
 static boolean active;
 static int clears;
 static boolean failStop;
 static boolean enabled(Object c){return active;}
 static void enable(Object c,boolean value){
    if (!value && failStop) throw new IllegalStateException();
    active=value;
 }
 static void clear(Object c){active=false;clears++;}
}''',
PACKAGE+'.K4Paths':'''
public class K4Paths {
    static int clears;
    static void clear(Object c){clears++;}
    static String page(Object c,String language){return K4PathText.word("s_none",language);}
}''',
PACKAGE+'.K4Wake':'''
public class K4Wake {
    static int clears;
    static void clear(Object c){clears++;}
}''',
PACKAGE+'.K4Report':'''
import android.os.Bundle;
public class K4Report {
    static final String RESTART_NOTICE =
        "After an unexpected restart, please also save a full Android bug report. It may contain private information. Review it before sharing.";

 static boolean restart,active,partial,fail,cacheFailure,samples;
 static int deletes;
 static void clearCache(Object ctx)throws java.io.IOException{
    if(cacheFailure)throw new java.io.IOException();
    deletes++;
 }
 static int starts,stops,exports;
 static java.io.File file;
 static Bundle request(Object ctx,String action)throws android.os.RemoteException{
    if(fail)throw new android.os.RemoteException();
    if(action.equals("start")){starts++;active=true;}
    if(action.equals("stop")){stops++;active=false;}
    if(action.equals("clear"))active=false;
    Bundle b=new Bundle();
    b.put("remaining",active?4000L:0L);
    b.putInt("pid",123);
    if(samples){
       b.putInt("rows",37);b.putInt("flagged",13);b.putBoolean("incidentSaved",true);
       b.put("lost",81L);b.put("gaps",21L);b.put("sampled",19L);
    }
    return b;
 }
 static java.io.File create(Object ctx,StringBuilder notice){
    exports++;
    if(restart)notice.append(RESTART_NOTICE+" ");
    if(partial)notice.append("No usable status bar samples. The ZIP still contains system details. Some diagnostic sections are incomplete. See summary.txt.");
    return new java.io.File(file,"report-"+exports+".zip");
 }
}''',
}
STUBS[PACKAGE+'.Exercise'] = '''
import android.os.Handler;
import android.widget.*;
import android.app.AlertDialog;
public class Exercise {
 static K4DiagnosticsActivity page=new K4DiagnosticsActivity();
 static int checks;
 static Object field(String key)throws Exception{
    java.lang.reflect.Field f=page.getClass().getDeclaredField(key);
    f.setAccessible(true);
    return f.get(page);
 }
 static void expect(boolean ok,String label){
    if(!ok)throw new AssertionError(label);
    checks++;
 }
 public static void main(String[] args) {
    try{
       if(args.length>1&&args[1].equals("look")){look();french();System.exit(0);}
       if(args.length>1){consent(args[0],args[1]);System.exit(0);}
       run(args[0]);System.out.println("Activity checks passed "+checks);System.exit(0);}
    catch(Throwable t){t.printStackTrace();System.exit(1);}
 }
 /** Controls and texts, through the cards; the divider lines are plain views. */
 static void leaves(android.view.View in,java.util.List<android.view.View> out){
    for(android.view.View v:in.children){
        if(!v.children.isEmpty())leaves(v,out);
        else if(v.getClass()!=android.view.View.class)out.add(v);
    }
 }
 static void consent(String file,String tag)throws Exception{
    android.app.Activity.locale=java.util.Locale.forLanguageTag(tag);
    android.os.Process.uid=1000;
    K4Report.file=android.content.ContentResolver.cache=new java.io.File(file);
    page.onCreate(null);page.onResume();Handler.step();
    expect(!K4Boot.active&&!K4Report.active&&K4Report.starts==0,"no implicit recording");
    expect(page.content instanceof ScrollView&&page.content.children.size()==1,"scrollable consent");
    android.view.View list=page.content.children.get(0);
    java.util.List<android.view.View> leaves=new java.util.ArrayList<>();leaves(list,leaves);
    expect(leaves.size()==12,"all controls, disclosures and the progress bar attached");
    for(android.view.View v:leaves)if(v instanceof TextView)System.out.println(((TextView)v).text);
    K4Report.samples=true;
    page.onPause();page.onResume();Handler.step();
    System.out.println(((TextView)field("status")).text);
    Button share=(Button)field("share");
    share.click.run(share);
    expect(AlertDialog.shown==1&&AlertDialog.cancel==1&&K4Report.exports==0&&page.shares==0,"first consent");
    System.out.println(AlertDialog.title);System.out.println(AlertDialog.message);
    System.out.println(AlertDialog.positive);
    K4Report.restart=true;
    K4Report.partial=true;
    AlertDialog.current.click(null,0);Handler.step();
    expect(AlertDialog.shown==2&&AlertDialog.cancel==2&&K4Report.exports==1&&page.shares==0,"second consent");
    System.out.println(AlertDialog.title);System.out.println(AlertDialog.message);
    System.out.println(AlertDialog.positive);
    AlertDialog.current.click(null,0);
    expect(page.shares==1,"explicit consent");
 }
 static android.view.View parent(android.view.View in,android.view.View child){
    if(in.children.contains(child))return in;
    for(android.view.View v:in.children){android.view.View found=parent(v,child);if(found!=null)return found;}
    return null;
 }
 static int named(String n){return n.hashCode();}
 /** One UI look: Settings' own colours, rounded cards, rounded buttons, light and dark. */
 static void look()throws Exception{
    for(int mode:new int[]{0x10,0x20}){
        String suffix=mode==0x20?"_dark":"_light";
        android.app.Activity.uiMode=mode;android.os.Process.uid=1000;
        page=new K4DiagnosticsActivity();page.onCreate(null);
        expect(page.windowBackground!=null&&page.windowBackground.color==named("sec_widget_round_and_bgcolor"),"page background");
        expect(!page.titleShown&&page.barBackground.color==page.windowBackground.color,"One UI title");
        android.view.View card=parent(page.content,(android.view.View)field("capture"));
        expect(card==parent(page.content,(android.view.View)field("status")),"switch and state in one card");
        android.graphics.drawable.GradientDrawable shape=(android.graphics.drawable.GradientDrawable)card.background;
        expect(shape!=null&&shape.radius>=24&&shape.color==named("sesl_background_color"+suffix),"rounded card "+suffix);
        for(String key:new String[]{"share","clear"}){
            Object background=((android.view.View)field(key)).background;
            expect(background!=null&&((android.graphics.drawable.RippleDrawable)background).content.radius>=24,"One UI button "+key);
        }
        android.widget.LinearLayout.LayoutParams bar=(android.widget.LinearLayout.LayoutParams)((android.view.View)field("working")).params,
            first=(android.widget.LinearLayout.LayoutParams)((android.view.View)field("share")).params,
            second=(android.widget.LinearLayout.LayoutParams)((android.view.View)field("clear")).params;
        expect(bar!=null&&first.left>0&&bar.left==first.left&&bar.right==first.right,"progress line inside the buttons' side margin");
        int above=first.bottom+bar.top,below=bar.bottom+second.top;
        expect(above==below&&above>=first.bottom+second.top,"equal space above and below the progress line");
    }
    android.app.Activity.uiMode=0;
 }
 /** French says what is on, and keeps its punctuation on the line. */
 static void french()throws Exception{
    android.app.Activity.locale=java.util.Locale.FRANCE;page=new K4DiagnosticsActivity();
    String[][] want={{"sysOnText","Enregistrement SystemUI activé"},{"sysOffText","Enregistrement SystemUI désactivé"},
        {"createText","diagnostic\u00a0?"},{"retainedText","conservés\u00a0: "},{"flaggedText","animations\u00a0: "},
        {"retentionText","les plus anciens sont supprimés"}};
    for(String[] pair:want){
        java.lang.reflect.Method m=K4DiagnosticsActivity.class.getDeclaredMethod(pair[0]);m.setAccessible(true);
        expect(((String)m.invoke(page)).contains(pair[1]),"French "+pair[0]);
    }
    android.app.Activity.locale=java.util.Locale.ENGLISH;
 }
 static void run(String file)throws Exception{
    K4Report.file=new java.io.File(file);
    android.content.ContentResolver.cache=K4Report.file;
    android.os.Process.uid=101000;
    page.onCreate(null);page.onResume();
    expect(field("capture")==null,"secondary user");
    page.onPause();
    android.os.Process.uid=1000;
    page=new K4DiagnosticsActivity();
    page.onCreate(null);page.onResume();
    for(String key:new String[]{"share","clear"}){
        Button b=(Button)field(key);
        expect(b.maxLines==Integer.MAX_VALUE&&b.ellipsize==null,key+" button shows its whole label");
    }
    Switch sw=(Switch)field("capture");
    Button share=(Button)field("share");
    Handler.step();
    expect(Handler.timer==null,"no polling");
    expect(sw.enabled&&!sw.isChecked(),"off");
    sw.setChecked(true);
    expect(!sw.enabled&&!sw.isChecked(),"drag start awaits confirmation");
    Handler.step();
    expect(sw.enabled&&sw.isChecked()&&K4Boot.active&&K4Report.starts==1,"started once");
    sw.setChecked(false);
    Handler.step();
    expect(!sw.isChecked()&&!K4Boot.active&&K4Report.stops==1,"drag stop");
    sw.tap();Handler.step();
    expect(sw.isChecked()&&K4Report.starts==2,"tap start");
    K4Report.active=false;
    page.onPause();page.onResume();Handler.step();
    expect(sw.isChecked()&&K4Report.stops==1,"history survives layout recorder restart");
    K4Report.fail=true;
    sw.tap();Handler.step();
    TextView status=(TextView)field("status");
    expect(!K4Boot.active&&sw.enabled&&sw.isChecked()&&share.enabled
        &&status.text.contains("retry stopping"),"failed stop must allow retry");
    page.onPause();page.onResume();Handler.step();
    expect(sw.isChecked()&&status.text.contains("retry stopping"),"retry survives refresh");
    K4Report.fail=false;
    sw.tap();Handler.step();
    expect(!sw.isChecked()&&K4Report.stops==2,"successful retry");
    sw.tap();Handler.step();
    K4Report.fail=true;
    Button clear=(Button)field("clear");
    expect(clear.enabled,"clear available offline");
    clear.click.run(clear);Handler.step();
    expect(K4Boot.clears==1&&K4Wake.clears==1&&K4Paths.clears==1&&K4Report.deletes==1&&K4Report.active&&sw.isChecked()
        &&clear.text.contains("Retry"),"offline clear must clear local data and flag retry");
    K4Report.fail=false;
    page.onPause();page.onResume();Handler.step();
    expect(sw.enabled&&clear.text.contains("Retry"),"reconnect");
    clear.click.run(clear);Handler.step();
    expect(!sw.isChecked()&&!clear.text.contains("Retry")&&K4Report.deletes==2,"clear retry");
    share.click.run(share);
    expect(K4Report.exports==0&&page.shares==0,"wait for consent");
    K4Report.partial=true;
    ProgressBar working=(ProgressBar)field("working");
    expect(page.up&&page.onNavigateUp()&&page.finished,"back arrow");
    expect(working.moving&&working.visibility==android.view.View.GONE,"idle: no progress");
    AlertDialog.current.click(null,0);
    expect(working.visibility==android.view.View.VISIBLE&&share.text.contains("Creating"),"progress while the report is built");
    Handler.step();
    expect(working.visibility==android.view.View.GONE&&share.text.contains("Share"),"progress ends");
    expect(K4Report.exports==1&&page.shares==0,"partial awaits consent");
    AlertDialog.current.click(null,0);
    expect(page.shares==1,"chooser");
    Handler.step();
    K4Report.partial=false;
    share.click.run(share);AlertDialog.current.click(null,0);Handler.step();
    expect(page.shares==2&&K4Report.exports==2,"two readable reports");
    Handler.step();
    android.content.ContentResolver.empty=true;
    share.click.run(share);AlertDialog.current.click(null,0);Handler.step();
    expect(page.shares==2&&Toast.last.contains("Could not"),"zero-byte mapping");
    Handler.step();
    android.content.ContentResolver.empty=false;
    Toast.last=null;
    share.click.run(share);AlertDialog.current.click(null,0);Handler.step();
    expect(page.shares==2&&Toast.last.contains("Could not"),"empty source");
    Handler.step();
    Toast.last=null;
    share.click.run(share);AlertDialog.current.click(null,0);Handler.step();
    expect(page.shares==2&&Toast.last.contains("Could not"),"size limit");
    Handler.step();
    Toast.last=null;
    share.click.run(share);AlertDialog.current.click(null,0);Handler.step();
    expect(page.shares==2&&Toast.last.contains("Could not"),"missing source");
    Handler.step();
    share.click.run(share);AlertDialog.current.click(null,0);
    page.onPause();Handler.step();
    expect(page.shares==2&&Handler.timer==null,"no background sharing");
    page.onResume();
    expect(Toast.last.contains("interrupted"),"interruption notice");
    Handler.step();
    Toast.last=null;
    share.click.run(share);AlertDialog.current.click(null,0);
    page.onPause();page.onResume();Handler.step();
    expect(page.shares==2&&Toast.last.contains("interrupted"),"pause and resume before export callback");
    Handler.step();
    K4Report.fail=true;
    sw.tap();Handler.step();
    expect(!K4Boot.active&&!sw.enabled,"failed start cannot enable history");
    K4Report.fail=false;
    page.onPause();page.onResume();Handler.step();
    sw.tap();Handler.step();
    expect(K4Boot.active&&K4Report.active,"both collectors running");
    clear.click.run(clear);Handler.step();
    expect(!K4Boot.active&&!K4Report.active&&!sw.isChecked()&&K4Boot.clears==3,"clear both");
    K4Report.cacheFailure=true;
    clear.click.run(clear);Handler.step();
    expect(!sw.isChecked()&&clear.enabled&&clear.text.contains("Retry")
        &&status.text.contains("cached"),"cache failure explicit");
    K4Report.cacheFailure=false;
    clear.click.run(clear);Handler.step();
    expect(!clear.text.contains("Retry")&&K4Report.deletes==4,"cache retry succeeds");
    sw.tap();Handler.step();
    K4Boot.failStop=true;
    sw.tap();Handler.step();
    expect(K4Boot.active&&!K4Report.active&&sw.isChecked()&&sw.enabled
        &&status.text.contains("retry stopping"),"boot stop failure");
    K4Boot.failStop=false;
    sw.tap();Handler.step();
    expect(!K4Boot.active&&!sw.isChecked()&&!status.text.contains("retry stopping"),"boot stop retry");
    // rotated while the report is built: the new page shows it and says that nothing was shared
    for(boolean front:new boolean[]{true,false}){
       Toast.last=null;
       int before=page.shares;
       K4DiagnosticsActivity old=page;
       ((Button)field("share")).click.run(null);AlertDialog.current.click(null,0);
       old.onPause();
       page=new K4DiagnosticsActivity();page.onCreate(new android.os.Bundle());page.onResume();old.onDestroy();
       expect(((ProgressBar)field("working")).visibility==android.view.View.VISIBLE,"new page shows the running export");
       if(!front)page.onPause();
       Handler.step();
       expect(((ProgressBar)field("working")).visibility==android.view.View.GONE,"new page: export ended");
       if(!front){expect(Toast.last==null,"no message in the background");page.onResume();}
       expect(Toast.last!=null&&Toast.last.contains("interrupted")&&old.shares==before&&page.shares==0,"report lost silently");
       Handler.step();
       expect(((Button)field("share")).enabled,"new page can share");
    }
 }
}'''


def provider_contract(root):
    # UID 1000 needs Samsung's per-provider exemption as well as a read grant.
    patch = runpy.run_path(str(root / 'apply.py'))
    ns = 'http://schemas.android.com/apk/res/android'
    key = '{' + ns + '}'
    app = ET.fromstring(f'<application xmlns:android="{ns}">{patch["PAGE"]}</application>')
    providers = [p for p in app.findall('provider')
                 if p.get(key+'authorities') == 'com.android.settings.k4reports']
    if len(providers) != 1:
        raise AssertionError('missing or duplicate diagnostics provider')
    provider = providers[0]
    meta = {e.get(key+'name'): e for e in provider.findall('meta-data')}
    if (provider.get(key+'exported') != 'false'
            or provider.get(key+'grantUriPermissions') != 'true'
            or meta['com.samsung.android.exempt.GRANT_URI_PERMISSION'].get(key+'value') != 'true'
            or meta['android.support.FILE_PROVIDER_PATHS'].get(key+'resource') != '@xml/k4_report_paths'):
        raise AssertionError('diagnostics provider cannot issue a private Samsung read grant')
    paths = ET.fromstring(patch['PATH_XML'])
    if (len(paths) != 1 or paths[0].tag != 'cache-path'
            or paths[0].attrib != {'name': 'k4reports', 'path': 'k4reports/'}):
        raise AssertionError('sharing must be limited to the reports directory')


def run(root=ROOT):
    provider_contract(root)
    with tempfile.TemporaryDirectory() as folder:
        out = Path(folder)
        for name, body in STUBS.items():
            package, cls = name.rsplit('.', 1)
            (out / (cls + '.java')).write_text(f'package {package};\n{body}')
        src = root / 'src/settings/K4DiagnosticsActivity.java'
        page = root / 'src/settings/K4Page.java'
        limits.run(['javac', '--release', '11', '-sourcepath', root / 'src/shared', '-implicit:none', '-d', out, *out.glob('*.java'), src, *(root / 'src/settings').glob('K4Path[A-Z]*.java'), *([page] if page.exists() else [])],
                       timeout=30, check=True)
        cache = out / 'k4reports'
        cache.mkdir()
        for idx in (1, 2, 3, 7, 8):
            name = f'report-{idx}.zip'
            with zipfile.ZipFile(cache / name, 'w') as archive:
                archive.writestr('summary.txt', name)
        (cache / 'report-4.zip').touch()
        with (cache / 'report-5.zip').open('wb') as large:
            large.truncate(20_000_000)
        cmd = ['java', '-cp', out, PACKAGE+'.Exercise', cache]
        limits.run([*cmd, 'look'], timeout=15, check=True)
        def consent(tag):
            return limits.check_output([*cmd, tag], timeout=15, text=True).splitlines()
        english = consent('en-US')
        if english != consent('it-IT') or not {'Record diagnostics','Share anyway','Choose app'} <= set(english):
            raise AssertionError("English fallback or consent actions missing")
        if "Diagnostic report" not in english or "full Android bug report" not in " ".join(english):
            raise AssertionError("missing restart prompt")
        languages = {
            'ar-EG': ('تسجيل بيانات التشخيص', 'اختيار تطبيق', 'المشاركة على أي حال'),
            'de-DE': ('Diagnosedaten aufzeichnen', 'App auswählen', 'Trotzdem teilen'),
            'es-MX': ('Registrar datos de diagnóstico', 'Elegir aplicación', 'Compartir de todos modos'),
            'ja-JP': ('診断データを記録', 'アプリを選択', 'このまま共有'),
            'ru-RU': ('Записывать данные диагностики', 'Выбрать приложение', 'Всё равно поделиться'),
            'tr-TR': ('Tanılama verilerini kaydet', 'Uygulama seç', 'Yine de paylaş'),
            'fr-CA': ('Enregistrer les données de diagnostic', 'Choisir une application', 'Partager quand même'),
        }
        for tag, labels in languages.items():
            shown = consent(tag)
            if len(shown) != len(english) or not set(labels) <= set(shown):
                raise AssertionError((tag, "missing or wrong language", shown))
            if "full Android bug report" in " ".join(shown) or "Android" not in " ".join(shown):
                raise AssertionError((tag,"untranslated restart prompt"))
            for count in ('37','13','81','21','19'):
                if count not in ' '.join(shown):
                    raise AssertionError((tag, count))
            for old, new in zip(english, shown):
                if not new.strip() or new == old or new == 'null':
                    raise AssertionError((tag, old))
                for literal in ('SystemUI','Good Lock','ROM','ZIP','20','summary.txt'):
                    if literal in old and literal not in new:
                        raise AssertionError((tag, old, new))
        limits.run(['java', '-cp', out, PACKAGE+'.Exercise', cache], timeout=15, check=True)


if __name__ == '__main__':
    run()
