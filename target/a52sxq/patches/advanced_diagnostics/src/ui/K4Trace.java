package com.android.systemui.k4;

import android.graphics.Rect;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import com.android.systemui.statusbar.StatusIconDisplayable;
import com.android.systemui.statusbar.phone.StatusIconContainer;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.WeakHashMap;

/** Main-thread samples. The provider only exchanges bounded immutable strings with Settings. */
public final class K4Trace {
    private static final History history = new History();
    private static final WeakHashMap<ViewGroup,Boolean> rows = new WeakHashMap<>();
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static volatile boolean enabled;
    private static volatile long session;
    // The provider swaps the session reference only. In-flight main-thread samples
    // finish against their old maps, never repopulating a cleared or new session.
    private static K4Trace current;
    private static synchronized K4Trace cache(long generation) {
        return generation==session ? current : null;
    }
    private K4Trace() {}
    private final WeakHashMap<ViewGroup,String> geometry = new WeakHashMap<>();
    private final WeakHashMap<ViewGroup,String> suspects = new WeakHashMap<>();
    private final WeakHashMap<ViewGroup,Long> since = new WeakHashMap<>();
    // A strong parent here would keep the weak map's child key alive.
    private static final class Measurement extends WeakReference<ViewParent> {
        final long pair;
        final boolean detached;
        Measurement(ViewParent parent, long pair) {
            super(parent);
            this.pair=pair;
            detached=parent==null;
        }
    }
    private final WeakHashMap<View,Measurement> measures = new WeakHashMap<>();
    private final WeakHashMap<View,Boolean> members = new WeakHashMap<>();
    private long bucket;
    private int writes;
    // Setter-only changes may never trigger layout. Coalesce them into one scan.
    // Each suspect gets a separate deadline so churn on another row cannot delay it.
    private boolean pending;
    private final Runnable scan = this::scanRows;
    private final WeakHashMap<ViewGroup,Runnable> confirmations = new WeakHashMap<>();

    private void request() {
        synchronized (K4Trace.class) {
            if (current!=this || pending) return;
            pending=main.post(scan);
            if (!pending) history.gap();
        }
    }

    private void confirmLater(ViewGroup row) {
        synchronized (K4Trace.class) {
            if (current!=this) return;
            Runnable old=confirmations.remove(row);
            if (old!=null) main.removeCallbacks(old);
            WeakReference<ViewGroup> ref=new WeakReference<>(row);
            Runnable check=() -> {
                long generation=session;
                try {
                    ViewGroup target=ref.get();
                    synchronized (K4Trace.class) {
                        if (current!=this || !recording()) return;
                        confirmations.remove(target);
                    }
                    if (target!=null && target.isAttachedToWindow()) inspect(target,true);
                    else missed(generation,false);
                } catch (RuntimeException | LinkageError failure) { missed(generation,false); }
            };
            if (main.postDelayed(check,750)) confirmations.put(row,check);
            else history.gap();
        }
    }

    // Called with K4Trace.class held, including from the provider thread.
    private void cancel() {
        main.removeCallbacks(scan);
        pending=false;
        for (Runnable check : confirmations.values()) main.removeCallbacks(check);
        confirmations.clear();
    }

    private void scanRows() {
        long generation=session;
        try {
            synchronized (K4Trace.class) {
                if (current!=this) return;
                pending=false;
            }
            if (!recording()) return;
            int count=0;
            for (ViewGroup row : new ArrayList<>(rows.keySet())) {
                if (this!=cache(generation)) return;
                if (row!=null && row.isAttachedToWindow()) {
                    inspect(row,false);
                    count++;
                }
            }
            if (count==0) missed(generation,false);
        } catch (RuntimeException | LinkageError failure) { missed(generation,false); }
    }

    static synchronized Bundle command(String method) {
        long now = SystemClock.elapsedRealtime();
        Bundle result = new Bundle();
        switch (method) {
            case "start":
                if (!history.active(now)) {
                    history.start(now);
                    current = new K4Trace();
                    session++;
                    enabled = true;
                    if (K4Events.awake()) current.request();
                }
                break;
            case "stop":
            case "clear":
                enabled = false;
                if (current!=null) {
                    current.cancel();
                    current = null;
                }
                if ("clear".equals(method)) history.clear();
                else history.stop();
                break;
            case "status": break;
            case "snapshot":
                result.putString("trace", history.snapshot(now));
                if (history.incident()!=null) result.putString("incident",history.incident());
                break;
            default: throw new IllegalArgumentException("Unknown diagnostics action");
        }
        result.putInt("retained",history.retained());
        result.putInt("rows",history.rows());
        result.putInt("flagged",history.flagged());
        result.putLong("lost",history.dropped());
        result.putLong("sampled",history.throttled());
        result.putLong("gaps",history.incomplete());
        result.putBoolean("incidentSaved",history.incident()!=null);
        result.putLong("remaining",history.remaining(now));
        result.putInt("pid",android.os.Process.myPid());
        return result;
    }

    // Publish events and incidents together. Collect views and stacks outside this lock.
    private static synchronized boolean emit(long generation,long now,String data,boolean suspicious,boolean repeated) {
        if (generation!=session || !history.record(now,data,suspicious)) return false;
        if (repeated) history.preserve(now);
        return true;
    }

    private static synchronized void missed(long generation, boolean throttled) {
        if (generation!=session || !enabled) return;
        if (throttled) history.sampled();
        else history.gap();
    }

    private static boolean recording() {
        return enabled && K4Events.awake();
    }

    // Called on display transitions. Do not count sleep as a sustained failure.
    static synchronized void screen(boolean awake) {
        if (current==null) return;
        if (awake) current.request();
        else {
            current.cancel();
            current.suspects.clear();
            current.since.clear();
        }
    }

    public static void attach(ViewGroup row) {
        long generation=session;
        try {
            if (Looper.myLooper()!=Looper.getMainLooper()) { missed(generation,false); return; }
            rows.put(row, Boolean.TRUE);
            if (recording()) {
                K4Trace sample=cache(generation);
                synchronized (K4Trace.class) {
                    if (sample==null || current!=sample) return;
                    // Reusing the view starts a new observation, even for an identical box.
                    Runnable old=sample.confirmations.remove(row);
                    if (old!=null) main.removeCallbacks(old);
                    sample.suspects.remove(row);
                    sample.since.remove(row);
                    sample.geometry.remove(row);
                    sample.request();
                }
            }
        }
        catch (RuntimeException | LinkageError failure) { missed(generation,false); }
    }

    public static void layout(ViewGroup row) {
        if (enabled) inspect(row, false);
    }

    private static boolean visible(View view) {
        return view.getVisibility() == View.VISIBLE && view.getAlpha() > 0.01f
                && view.getScaleX() != 0 && view.getScaleY() != 0;
    }

    // SystemUI public.xml: status_bar, clock, battery. QuickStar moves the clock
    // between slots. Resolve it again on layout, never assuming a side or parent.
    private static int clockPair(ViewGroup row, View composeBattery) {
        View bar=row.getRootView().findViewById(0x7e0a0d55);
        if (bar==null || !shownInBar(row,bar)) return 0;
        View clock=bar.findViewById(0x7e0a02ef);
        // The XML BatteryMeterView is normally gone in favor of a Compose sibling.
        View meter=composeBattery!=null ? composeBattery : row.findViewById(0x7e0a019c);
        if (clock==null || meter==null || !clock.isAttachedToWindow() || !meter.isAttachedToWindow()) return 0;
        if (!shownInBar(clock,bar) || !shownInBar(meter,bar)) return 5;
        Rect c=new Rect(), b=new Rect();
        if (!clock.getGlobalVisibleRect(c) || c.isEmpty()) return 3;
        if (!meter.getGlobalVisibleRect(b) || b.isEmpty()) return 4;
        return Geometry.overlaps(c.left,c.top,c.width(),c.height(),
                b.left,b.top,b.width(),b.height()) ? 2 : 1;
    }

    private static boolean shownInBar(View view,View bar) {
        while (visible(view)) {
            if (view==bar) return true;
            ViewParent parent=view.getParent();
            if (!(parent instanceof View)) return false;
            view=(View)parent;
        }
        return false;
    }

    private static void inspect(ViewGroup row, boolean confirmation) {
        long generation=session;
        try {
            if (!recording()) return;
            if (Looper.myLooper()!=Looper.getMainLooper()) { missed(generation,false); return; }
            K4Trace sample=cache(generation);
            if (sample==null) return;
            StatusIconContainer icons = null;
            View battery=null;
            for (int i=0; i<row.getChildCount(); i++)
                if (row.getChildAt(i) instanceof StatusIconContainer)
                    icons = (StatusIconContainer)row.getChildAt(i);
                else if (row.getChildAt(i) instanceof androidx.compose.ui.platform.AbstractComposeView)
                    battery=row.getChildAt(i);
            if (icons == null) { missed(generation,false); return; }
            int wanted=0, shown=0, drawn=0, blocked=0, ignored=0, dots=0;
            int firstHidden=0, firstClipped=0, partial=0, zero=0;
            StringBuilder children=new StringBuilder();
            boolean parents = row.getWindowVisibility() == View.VISIBLE;
            for (View v=icons; v!=null; ) {
                if (!visible(v)) {
                    if (firstHidden==0) firstHidden=System.identityHashCode(v);
                    parents=false;
                }
                ViewParent p=v.getParent();
                v=p instanceof View ? (View)p : null;
            }
            Rect bounds = new Rect();
            // Siblings use different local origins. Compare visible screen rectangles only.
            int bw=battery==null ? -1 : battery.getWidth();
            int bm=battery==null ? -1 : battery.getMeasuredWidth();
            boolean pill=battery!=null && visible(battery) && battery.getGlobalVisibleRect(bounds);
            int bx=pill ? bounds.left : 0, by=pill ? bounds.top : 0;
            int bv=battery==null ? -1 : pill ? bounds.width() : 0;
            int bh=pill ? bounds.height() : 0;
            StringBuilder screen=new StringBuilder("0,").append(bx).append(',').append(by)
                .append(',').append(Math.max(0,bv)).append(',').append(bh);
            int pillPeer=0;
            int iw=icons.getWidth(), ih=icons.getHeight();
            int count=icons.getChildCount();
            if (count>128) { missed(generation,false); return; }
            int[] occupied=new int[5*count];
            int cursor=0, mask=0, firstIssue=0, firstPeer=0;
            StringBuilder boxes=new StringBuilder();
            for (int i=0; i<icons.getChildCount(); i++) {
                View v=icons.getChildAt(i);
                if (!(v instanceof StatusIconDisplayable)) continue;
                sample.members.put(v,Boolean.TRUE);
                StatusIconDisplayable icon=(StatusIconDisplayable)v;
                if (!icon.isIconVisible()) continue;
                if (icon.isIconBlocked()) { blocked++; continue; }
                if (icons.mIgnoredSlots.contains(icon.getSlot())) { ignored++; continue; }
                wanted++;
                int state=icon.getVisibleState();
                if (state==1) dots++;
                boolean exposed=visible(v) && v.getGlobalVisibleRect(bounds);
                int seen=exposed ? bounds.width() : 0;
                int seenH=exposed ? bounds.height() : 0;
                if (children.length()>0) children.append(';');
                children.append(System.identityHashCode(v)).append(',').append(state)
                    .append(',').append(v.getMeasuredWidth()).append(',').append(v.getWidth())
                    .append(',').append(seen).append(',').append(v.getLeft()).append(',').append(v.getRight());
                if (state!=0) continue;
                shown++;
                int id=System.identityHashCode(v);
                screen.append(';').append(id).append(',').append(exposed ? bounds.left : 0)
                    .append(',').append(exposed ? bounds.top : 0).append(',').append(seen).append(',').append(seenH);
                if (pill && exposed && pillPeer==0 &&
                        Geometry.overlaps(bx,by,bv,bh,bounds.left,bounds.top,seen,seenH)) pillPeer=id;
                int x=Math.round(v.getX()), y=Math.round(v.getY());
                int sx=Math.round(v.getScaleX()*1000), sy=Math.round(v.getScaleY()*1000);
                int width=v.getWidth(), height=v.getHeight();
                int flags=Geometry.flags(iw,ih,v.getMeasuredWidth(),v.getMeasuredHeight(),
                        width,height,x,y,seen,seenH,sx,sy);
                int peer=0;
                if (flags!=Geometry.ZERO_EXTENT && seen>0 && seenH>0 && sx==1000 && sy==1000) {
                    for (int j=0;j<cursor;j+=5) {
                        if (Geometry.overlaps(x,y,width,height,occupied[j+1],occupied[j+2],
                                occupied[j+3],occupied[j+4])) { peer=occupied[j]; break; }
                    }
                    occupied[cursor++]=id;
                    occupied[cursor++]=x;
                    occupied[cursor++]=y;
                    occupied[cursor++]=width;
                    occupied[cursor++]=height;
                }
                mask|=flags;
                if ((flags!=0 || peer!=0) && firstIssue==0) firstIssue=id;
                if (peer!=0 && firstPeer==0) firstPeer=peer;
                if (boxes.length()>0) boxes.append(';');
                boxes.append(id).append(',').append(v.getMeasuredHeight()).append(',').append(height)
                    .append(',').append(x).append(',').append(y).append(',').append(seenH)
                    .append(',').append(sx).append(',').append(sy).append(',').append(flags).append(',').append(peer);
                if (v.getWidth()<=0 || v.getMeasuredWidth()<=0) zero++;
                if (seen>0 && seen<v.getWidth()) partial++;
                if (seen>0) drawn++;
                else if (firstClipped==0) firstClipped=System.identityHashCode(v);
            }
            int w=row.getWidth();
            String reason=History.check(w,iw,wanted,shown,parents,drawn);
            int pair=K4Catalog.LAB && parents ? clockPair(row,battery) : 0;
            String data="kind=row id="+System.identityHashCode(row)+" res="+row.getId()
                +" container="+System.identityHashCode(icons)+" check="+reason
                +" width="+w+" measured="+row.getMeasuredWidth()+" icons="+iw
                +" budget="+icons.mMaxAvailableWidth+" wanted="+wanted+" shown="+shown
                +" inBounds="+drawn+" blocked="+blocked+" ignored="+ignored+" dots="+dots
                +" hiddenParent="+firstHidden+" clipped="+firstClipped
                +" partial="+partial+" zero="+zero+" batteryWidth="+bw+" batteryMeasured="+bm+" batteryVisible="+bv
                +(K4Catalog.LAB ? " clockPair="+pair : "")
                +" children="+(children.length()==0 ? "none" : children.toString())
                +" rtl="+row.getLayoutDirection()+" alpha="+icons.getAlpha()
                +" height="+ih+" boxes="+(boxes.length()==0 ? "none" : boxes.toString())+" screen="+screen;
            long now=SystemClock.elapsedRealtime();
            boolean pairIssue=pair>=2 && pair<=4;
            boolean suspicious=parents && (pairIssue || pillPeer!=0 || firstIssue!=0 || zero>0 || partial>0 || shown>drawn ||
                (wanted>0 && shown==0 && dots==0) || (bw>0 && (bm>bw || (bv>0 && bv<bw))));
            boolean repeated=false, newCause=false;
            if (suspicious) {
                String cause=reason+"-"+(pairIssue ? pair : 0)+"-"+pillPeer+"-"+firstIssue+"-"+firstPeer+"-"+mask+"-"+partial+"-"+zero+"-"+(bm>bw)+"-"+(bv<bw);
                if (!cause.equals(sample.suspects.get(row))) {
                    newCause=true;
                    sample.suspects.put(row,cause);
                    sample.since.put(row,now);
                } else repeated=now-sample.since.get(row)>=700;
            } else sample.suspects.remove(row);
            boolean changed=!data.equals(sample.geometry.get(row));
            if (changed || (confirmation && repeated)) {
                if (!emit(generation,now,data,suspicious,repeated)) return;
                sample.geometry.put(row,data);
            }
            if (sample!=cache(generation) || !recording()) return;
            if (suspicious && !repeated) {
                if (!confirmation && newCause) sample.confirmLater(row);
                else if (confirmation) missed(generation,false);
            } else if (parents && (changed || confirmation)) {
                K4Events.geometry(repeated);
            }
        } catch (RuntimeException | LinkageError failure) { missed(generation,false); }
    }

    // Width spec before child margins, and resulting width. Never call measure() ourselves.
    public static void measure(View child, int spec) {
        if (!enabled) return;
        long generation=session;
        try {
            if (!recording()) return;
            if (Looper.myLooper()!=Looper.getMainLooper()) { missed(generation,false); return; }
            K4Trace sample=cache(generation);
            if (sample==null) return;
            if (child instanceof StatusIconDisplayable && child.getParent() instanceof StatusIconContainer)
                sample.members.put(child,Boolean.TRUE);
            long pair=((long)spec<<32) | (child.getMeasuredWidth() & 0xffffffffL);
            ViewParent parent=child.getParent();
            Measurement old=sample.measures.get(child);
            if (old!=null && old.pair==pair && old.get()==parent && old.detached==(parent==null)) return;
            sample.measures.put(child,new Measurement(parent,pair));
            emit(generation,SystemClock.elapsedRealtime(),"kind=measure id="+System.identityHashCode(child)
                +" parent="+System.identityHashCode(parent)+" spec="+spec
                +" measured="+child.getMeasuredWidth(),false,false);
        } catch (RuntimeException | LinkageError failure) { missed(generation,false); }
    }

    // Only typed setter arguments. Never read a slot name into the report, text or notification data.
    public static void state(View view, int value) { if (enabled) write(view, 4, value); }
    public static void write(View view, int field, float value) {
        if (!enabled) return;
        long generation=session;
        try {
            if (!recording()) return;
            if (Looper.myLooper()!=Looper.getMainLooper()) { missed(generation,false); return; }
            K4Trace sample=cache(generation);
            if (sample==null) return;
            if (view instanceof StatusIconDisplayable) {
                if (!(view.getParent() instanceof StatusIconContainer)) {
                    // Ignore unrelated notification icons and constructor writes.
                    if (sample.members.containsKey(view)) missed(generation,false);
                    return;
                }
                sample.members.put(view,Boolean.TRUE);
            }
            long now=SystemClock.elapsedRealtime();
            if (sample.bucket!=now/1000) { sample.bucket=now/1000; sample.writes=0; }
            sample.request();
            if (++sample.writes>16) { missed(generation,true); return; }
            StringBuilder callers=new StringBuilder();
            int frames=0;
            for (StackTraceElement frame : new Throwable().getStackTrace()) {
                String name=frame.getClassName();
                if (name.equals(K4Trace.class.getName())) continue;
                if (!(name.startsWith("com.android.systemui.") || name.startsWith("android."))) continue;
                if (frames++>0) callers.append(',');
                callers.append(name).append('.').append(frame.getMethodName()).append('@').append(frame.getLineNumber());
                if (frames>=4) break;
            }
            String stack=callers.length()==0 ? "unknown" : callers.toString().replaceAll("[^A-Za-z0-9_.$,@<>-]","_");
            emit(generation,now,"kind=write id="+System.identityHashCode(view)
                +" parent="+System.identityHashCode(view.getParent())+" field="+field+" value="+value
                +" vis="+view.getVisibility()+" alpha="+view.getAlpha()+" width="+view.getWidth()
                +" x="+view.getX()+" callers="+stack,false,false);
        } catch (RuntimeException | LinkageError failure) { missed(generation,false); }
    }
}
