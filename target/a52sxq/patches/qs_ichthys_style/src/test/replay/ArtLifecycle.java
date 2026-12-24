package com.android.systemui.samsung.quicksetting.shoal;

import android.animation.*;
import android.content.*;
import android.os.UserHandle;
import java.util.concurrent.Executor;
import android.graphics.Bitmap;
import android.media.MediaMetadata;
import android.media.session.*;
import android.os.Handler;
import android.view.*;
import android.widget.TextView;
import java.awt.image.*;
import java.io.*;
import java.lang.ref.*;
import java.lang.reflect.*;
import java.util.*;
import javax.imageio.ImageIO;
import sun.misc.Unsafe;

public final class ArtLifecycle {
    static final Unsafe allocator;
    static {try{Field f=Unsafe.class.getDeclaredField("theUnsafe");f.setAccessible(true);allocator=(Unsafe)f.get(null);}catch(Exception e){throw new AssertionError(e);}}
    static <T>T alloc(Class<T> c){try{return c.cast(allocator.allocateInstance(c));}catch(Exception e){throw new AssertionError(e);}}
    static Field field(Object t,String name)throws Exception{Field f=t.getClass().getDeclaredField(name);f.setAccessible(true);return f;}
    static void put(Object t,String n,Object v)throws Exception{field(t,n).set(t,v);}
    static Object get(Object t,String n)throws Exception{return field(t,n).get(t);}
    static Object blankField(Object t,String n)throws Exception{Field f=field(t,n);Object v=alloc(f.getType());f.set(t,v);return v;}
    static final Map<Bitmap,BufferedImage> rasters=new WeakHashMap<>();
    static final Map<MediaController,MediaMetadata> metadata=new WeakHashMap<>();
    static final Map<MediaMetadata,Bitmap> artByMetadata=new WeakHashMap<>();
    static final Map<MediaController,MediaSession.Token> tokens=new WeakHashMap<>();
    static final Map<Animator,Animator.AnimatorListener> ends=new IdentityHashMap<>();
    static final Map<View,Integer> visibility=new WeakHashMap<>();
    static List<MediaController> active=List.of();
    static final PlaybackState state=alloc(PlaybackState.class);
    static boolean attached;
    static int playback=PlaybackState.STATE_PLAYING;
    static final ViewGroup.LayoutParams lp=new ViewGroup.LayoutParams(100,50);
    static final List<String> checks=new ArrayList<>();
    static void check(boolean ok,String name){if(!ok)throw new AssertionError(name);checks.add(name);}
    public static List<MediaController> getActiveSessions(MediaSessionManager ignored,ComponentName n){return active;}
    static int foreground, listenerUser = -1;
    static boolean failQuery, failMonitor;
    static List<MediaController> guest = List.of();
    static final Map<UserHandle,Integer> users = new IdentityHashMap<>();
    static final Map<View,CharSequence> descriptions = new WeakHashMap<>();
    static BroadcastReceiver switches;
    static MediaSessionManager.OnActiveSessionsChangedListener listener;
    static final Context context = new ContextWrapper(null) {
        @Override public Intent registerReceiver(BroadcastReceiver r, IntentFilter f, int flags) {
            if (failMonitor) throw new SecurityException("no switch receiver");
            switches = r;
            return null;
        }
        @Override public void unregisterReceiver(BroadcastReceiver r) { if (switches == r) switches = null; }
    };
    public static Context getContext(View v) { return context; }
    public static void setContentDescription(View v, CharSequence text) { descriptions.put(v, text); }
    public static int getCurrentUser() {
        if (foreground == -2) throw new IllegalStateException("user unavailable");
        return foreground;
    }
    public static UserHandle of(int id) {
        UserHandle h = alloc(UserHandle.class);
        users.put(h, id);
        return h;
    }
    public static List<MediaController> getActiveSessionsForUser(ComponentName n, UserHandle user) {
        if (failQuery) throw new SecurityException("sessions unavailable");
        return users.get(user) == 0 ? active : guest;
    }
    public static void addOnActiveSessionsChangedListener(ComponentName n, UserHandle user, Executor executor,
            MediaSessionManager.OnActiveSessionsChangedListener l) {
        listenerUser = users.get(user);
        listener = l;
    }
    static Integer switchDuringMetadata;
    static int playbackReads;
    static Integer switchDuringPlayback;
    static MediaMetadata newSong;
    public static MediaMetadata getMetadata(MediaController c) {
        if (switchDuringMetadata != null) {
            foreground = switchDuringMetadata;
            switchDuringMetadata = null;
        }
        return metadata.get(c);
    }
    public static PlaybackState getPlaybackState(MediaController c) {
        playbackReads++;
        if (switchDuringPlayback != null) {
            foreground = switchDuringPlayback;
            switchDuringPlayback = null;
        }
        return state;
    }
    public static MediaSession.Token getSessionToken(MediaController c){return tokens.get(c);}
    public static int getState(PlaybackState s){return playback;}
    public static Bitmap getBitmap(MediaMetadata m,String key){return "android.media.metadata.ART".equals(key)?artByMetadata.get(m):null;}
    public static CharSequence getText(MediaMetadata m,String key){return key.endsWith("TITLE")?(m==newSong?"Next":"Song"):"Artist";}
    public static boolean isEmpty(CharSequence c){return c==null||c.length()==0;}
    public static ViewGroup.LayoutParams getLayoutParams(View v){return attached?lp:null;}
    public static boolean isAttachedToWindow(View v){return attached;}
    static boolean closedPanel;
    public static boolean isShown(View v){return !closedPanel;}
    public static float getAlpha(View v){return 1f;}
    public static boolean isLaidOut(View v){return attached;}
    public static void setVisibility(View v,int n){visibility.put(v,n);}
    public static int getVisibility(View v){return visibility.getOrDefault(v,View.VISIBLE);}
    public static ValueAnimator ofFloat(float[] values){return alloc(ValueAnimator.class);}
    public static void addListener(Animator a,Animator.AnimatorListener listener){ends.put(a,listener);}
    public static void cancel(ValueAnimator a){finish(a);}
    static void finish(Animator a){Animator.AnimatorListener l=ends.remove(a);if(l!=null)l.onAnimationEnd(a);}

    // A real decoded raster models the native pixel allocation reachable from android.graphics.Bitmap.
    static MediaController track(int size,int rgb)throws Exception{
        BufferedImage src=new BufferedImage(size,size,BufferedImage.TYPE_INT_ARGB);
        src.setRGB(0,0,rgb);
        ByteArrayOutputStream out=new ByteArrayOutputStream();
        ImageIO.write(src,"png",out);
        BufferedImage img=ImageIO.read(new ByteArrayInputStream(out.toByteArray()));
        Bitmap b=alloc(Bitmap.class);
        rasters.put(b,img);
        MediaMetadata m=alloc(MediaMetadata.class);artByMetadata.put(m,b);
        MediaController c=alloc(MediaController.class);metadata.put(c,m);tokens.put(c,alloc(MediaSession.Token.class));return c;
    }
    static int bytes(BufferedImage image){return image.getRaster().getDataBuffer().getSize()*DataBuffer.getDataTypeSize(image.getRaster().getDataBuffer().getDataType())/8;}
    static void settle()throws Exception{
        for(int i=0;i<8;i++){System.gc();Thread.sleep(8);metadata.size();artByMetadata.size();rasters.size();tokens.size();}
    }
    static Bitmap cover(ShoalMediaDock d)throws Exception{return (Bitmap)get(get(d,"art"),"bitmap");}
    static void refresh(ShoalMediaDock d)throws Exception{
        Method m=d.getClass().getDeclaredMethod("refresh");m.setAccessible(true);m.invoke(d);
    }
    static ShoalMediaDock dock()throws Exception{
        ShoalMediaDock d=alloc(ShoalMediaDock.class);put(d,"msm",alloc(MediaSessionManager.class));
        put(d,"main",alloc(Handler.class));put(d,"watched",new ArrayList<>());put(d,"dismissed",new java.util.HashMap<>());
        ShoalPanelView panel=alloc(ShoalPanelView.class);blankField(panel,"theme");put(d,"panel",panel);
        put(panel,"listening",true);blankField(panel,"scroll");
        blankField(d,"ground");blankField(d,"art");
        put(d,"title",alloc(TextView.class));put(d,"artist",alloc(TextView.class));
        for(String name:List.of("prev","next","playPause","extra")){Object b=blankField(d,name);put(b,"panel",panel);blankField(b,"bg");}
        return d;
    }
    static void open(ShoalMediaDock d,int size,int rgb)throws Exception{
        active=List.of(track(size,rgb));d.setListening(true);
        Bitmap art=cover(d);
        check(art!=null&&rasters.get(art).getRGB(0,0)==rgb,"correct cover on open");
        check(d.shownController()==active.get(0),"correct active controller on open");
    }
    static void test(boolean candidate,int size)throws Exception{
        attached=false;ShoalMediaDock d=dock();
        open(d,size,0xff557799);
        WeakReference<BufferedImage> image=new WeakReference<>(rasters.get(cover(d)));
        int payload=bytes(image.get());check(payload==size*size*4,"actual decoded byte count");
        d.setListening(false);
        check((cover(d)==null)==candidate,"closed cover ownership");
        check((d.shownController()==null)==candidate,"closed controller ownership");
        settle();check(image.get()!=null,"independent active session still owns raster");
        active=List.of();settle();check((image.get()==null)==candidate,"after external session ended");
        System.out.println("closed dock, external session ended, "+size+"x"+size+": "+(image.get()==null?0:payload)+" reachable pixel bytes");
        open(d,size,0xff998855);Bitmap second=cover(d);
        attached=true;active=List.of();refresh(d);
        check(cover(d)==second,"holds outgoing art during 300 ms fade");
        Animator fade=(Animator)get(d,"appear");check(fade!=null,"fade scheduled");
        finish(fade);check((cover(d)==null)==candidate,"clear at actual animation completion");
        check(getVisibility(d)==View.GONE,"normal hidden visibility");
        active=List.of(track(size,0xff336611));refresh(d);finish((Animator)get(d,"appear"));
        active=List.of();refresh(d);Animator interrupted=(Animator)get(d,"appear");
        active=List.of(track(size,0xff445522));refresh(d);
        finish(interrupted);finish((Animator)get(d,"appear"));
        check(rasters.get(cover(d)).getRGB(0,0)==0xff445522,"interrupted fade retains new cover");
        active=List.of();put(d,"reserve",true);refresh(d);
        check((cover(d)==null)==candidate,"reserve slot releases art");
        check(getVisibility(d)==View.INVISIBLE,"reserved space remains invisible");
        put(d,"reserve",false);
        playback=PlaybackState.STATE_PAUSED;active=List.of(track(size,0xff884499));refresh(d);finish((Animator)get(d,"appear"));
        Method dismiss=d.getClass().getDeclaredMethod("settle",boolean.class);dismiss.setAccessible(true);
        dismiss.invoke(d,true);finish((Animator)get(d,"slide"));
        check(d.shownController()==null,"paused session dismissed");
        check((cover(d)==null)==candidate,"completed swipe releases outgoing artwork");
        check(getVisibility(d)==(candidate?View.GONE:View.VISIBLE),"ordinary swipe visibility");
        refresh(d);check(d.shownController()==null,"paused session remains dismissed");
        playback=PlaybackState.STATE_PLAYING;refresh(d);finish((Animator)get(d,"appear"));
        check(d.shownController()==active.get(0) && rasters.get(cover(d)).getRGB(0,0)==0xff884499,"replaying session and artwork restored");
        playback=PlaybackState.STATE_PAUSED;refresh(d);
        int action=android.view.accessibility.AccessibilityNodeInfo.ACTION_DISMISS;
        check(d.performAccessibilityAction(action,null),"accessibility dismiss accepted");
        Animator first=(Animator)get(d,"slide");
        check(d.performAccessibilityAction(action,null),"repeat accessibility dismiss accepted");
        check(!ends.containsKey(first) && d.shownController()==active.get(0),"old slide stopped without early dismissal");
        MediaController old=active.get(0);
        MediaController rebound=alloc(MediaController.class);
        tokens.put(rebound,tokens.get(old));
        metadata.put(rebound,metadata.get(old));
        active=List.of(rebound);refresh(d);
        check(d.shownController()==rebound,"same session rebound during dismissal");
        finish((Animator)get(d,"slide"));
        check(d.shownController()==null && cover(d)==null,"accessibility dismiss releases artwork");
        // not on screen yet: the dock goes at once, and lets go of the cover all the same
        playback=PlaybackState.STATE_PLAYING;active=List.of(track(size,0xff225588));refresh(d);finish((Animator)get(d,"appear"));
        closedPanel=true;active=List.of();refresh(d);closedPanel=false;
        check(get(d,"appear")==null&&cover(d)==null&&getVisibility(d)==View.GONE,"immediate hide releases artwork");
        d.setListening(false);d.setListening(false);check(!((boolean)get(d,"listening")),"ending twice is harmless");
        Reference.reachabilityFence(d);
    }
    static void switchReplay() throws Exception {
        attached=false;
        playback=PlaybackState.STATE_PAUSED;
        active=List.of(track(8,0xff557799));
        guest=List.of(track(8,0xff884499));
        List<MediaController> oldGuest=guest;
        foreground=10;
        ShoalMediaDock d=dock();
        d.setListening(true);
        check(d.shownController()==guest.get(0),"guest sees only guest paused session on open");
        check(listenerUser==10,"guest listener");
        check(d.sessions().equals(guest),"full player scoped to guest");
        MediaSessionManager.OnActiveSessionsChangedListener old=listener;
        ShoalPanelView panel=(ShoalPanelView)get(d,"panel");
        panel.player=alloc(ShoalMediaPlayer.class);
        put(panel.player,"closing",true);
        Object extra=get(d,"extra");
        put(extra,"custom","guest action");
        setContentDescription((View)extra,"guest action");
        foreground=0;
        check(d.shownController()==null && d.sessions().isEmpty(),"old session unavailable before switch delivery");
        switches.onReceive(context,null);
        check(listenerUser==0 && d.shownController()==active.get(0),"owner session restored");
        check(getVisibility(panel.player)==View.GONE,"already-closing guest player hidden synchronously");
        panel.player=null;
        check(get(extra,"custom")==null && descriptions.get(extra)==null,"no stale custom actions");
        old.onActiveSessionsChanged(guest);
        check(d.sessions().equals(active),"late guest callback cannot replace owner");
        foreground=10;
        guest=List.of();
        listener.onActiveSessionsChanged(active);
        check(d.sessions().isEmpty() && cover(d)==null && descriptions.get(d)==null
                && getVisibility(d)!=View.VISIBLE,"switch before broadcast clears owner metadata immediately");
        foreground=0;
        switches.onReceive(context,null);
        check(d.shownController()==active.get(0),"same user paused media available");
        // A locked profile is absent from the foreground session list, even when a queued
        // change notification still carries its metadata. Owner music stays available.
        listener.onActiveSessionsChanged(oldGuest);
        check(d.sessions().equals(active),"ignore stale list while owner music is allowed");
        failQuery=true;
        refresh(d);
        check(cover(d)==null && descriptions.get(d)==null && d.sessions().isEmpty(),"query denial clears metadata");
        failQuery=false;
        refresh(d);
        check(d.shownController()==active.get(0),"recovers after query failure");
        foreground=-2;
        refresh(d);
        check(d.shownController()==null && cover(d)==null && d.sessions().isEmpty()
                && descriptions.get(d)==null,"unknown user fails closed");
        foreground=0;
        switches.onReceive(context,null);
        check(d.shownController()==active.get(0),"recovers after known foreground");
        d.setListening(false);
        old.onActiveSessionsChanged(guest);
        check(d.sessions().isEmpty() && cover(d)==null,"closed ignores stale callback");
        switches.onReceive(context,null);    // kept for the next open, ignored while closed
        check(d.sessions().isEmpty() && cover(d)==null,"closed ignores a user switch");
        d.release();
        check(switches==null,"release drops the switch receiver");
        failMonitor=true;
        d.setListening(true);
        check(d.sessions().isEmpty() && cover(d)==null,"no switch monitor fails closed");
        d.setListening(false);
        failMonitor=false;
    }
    static void publicationReplay() throws Exception {
        List<String> failures = new ArrayList<>();
        Method tick = ShoalMediaDock.class.getDeclaredMethod("tick");
        tick.setAccessible(true);
        // dock() skips field initializers. Install the real anonymous callback.
        Constructor<?> ctor = Class.forName(ShoalMediaDock.class.getName() + "$1")
                .getDeclaredConstructor(ShoalMediaDock.class);
        ctor.setAccessible(true);
        for (String event : List.of("metadata switch", "metadata unavailable", "tick before switch", "tick during switch")) {
            attached=false;
            foreground=0;
            playback=PlaybackState.STATE_PLAYING;
            MediaController owner=track(8,0xff557799);
            active=List.of(owner);
            guest=List.of();
            ShoalMediaDock d=dock();
            MediaController.Callback callback=(MediaController.Callback)ctor.newInstance(d);
            put(d,"controllerCallback",callback);
            d.setListening(true);
            attached=true;
            put(d,"reserve",true);
            check(cover(d)!=null && descriptions.get(d)!=null && getVisibility(d)==View.VISIBLE,
                    event+" starts with visible owner media");
            if (event.startsWith("metadata")) {
                newSong=metadata.get(track(8,0xff884499));
                metadata.put(owner,newSong);
                switchDuringMetadata=event.endsWith("unavailable") ? -2 : 10;
                callback.onMetadataChanged(newSong);
            } else {
                int before=playbackReads;
                if (event.equals("tick before switch")) foreground=10;
                else switchDuringPlayback=10;          // the one session read a tick makes
                tick.invoke(d);
                if (event.equals("tick before switch") && playbackReads!=before)
                    failures.add(event+" read outgoing controller");
            }
            check(switchDuringMetadata==null&&switchDuringPlayback==null,event+" reached simulated switch");
            if (cover(d)!=null) failures.add(event+" retained artwork");
            if (descriptions.get(d)!=null) failures.add(event+" retained "+descriptions.get(d));
            if (getVisibility(d)==View.VISIBLE) failures.add(event+" left dock visible");
            foreground=0;
            switches.onReceive(context,null);
            check(d.shownController()==owner && cover(d)==artByMetadata.get(metadata.get(owner))
                    && descriptions.get(d)!=null,event+" owner recovered");
            d.setListening(false);
            newSong=null;
        }
        check(failures.isEmpty(),"outgoing media: "+failures);
    }
    static void retryReplay() throws Exception {
        ShoalMediaDock d = dock();
        foreground = 0;
        open(d,5,0xff884499);
        MediaController first = active.get(0);
        check(users.get(d.ownerFor(first))==0,"current controller resolves owner");
        foreground = -2;
        refresh(d);
        Runnable retry = (Runnable)get(d,"pendingRetry");
        check(retry!=null && d.ownerFor(first)==null,"unknown user blocks old page");
        foreground = 10;
        guest = List.of(track(5,0xff332288));
        retry.run();
        check(d.shownController()==guest.get(0) && d.ownerFor(first)==null
                && users.get(d.ownerFor(guest.get(0)))==10,"fresh query restores only new owner");
        foreground = -2;
        refresh(d);
        ((Runnable)get(d,"pendingRetry")).run();
        check(get(d,"pendingRetry")==null && d.shownController()==null,"retry bounded");
        refresh(d);
        retry = (Runnable)get(d,"pendingRetry");
        d.setListening(false);
        foreground = 0;
        retry.run();
        check(get(d,"pendingRetry")==null && d.shownController()==null,"detach cancels retry");
    }

    public static void main(String[] args)throws Exception{
        boolean candidate=args[0].equals("after");
        for(int size:new int[]{256,506})test(candidate,size);
        int lifecycle = checks.size();
        if(candidate) {
            switchReplay();
            publicationReplay();
            retryReplay();
            System.err.println("Media user replay passed " + (checks.size() - lifecycle) + " assertions");
        }
        System.out.println(args[0]+" passed "+lifecycle+" lifecycle assertions");
    }
}
