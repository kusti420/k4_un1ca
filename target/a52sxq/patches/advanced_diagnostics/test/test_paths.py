"""The path of an action through the real recorder code: SystemUI's step map and ring, Settings' reader,
state owner, kept result, texts and report. Camera lines are from a real failed and a real good try."""
import gzip
import os
import re
import stat
import subprocess
import tempfile
import zipfile
from pathlib import Path

import limits
import test_report

ROOT = Path(__file__).resolve().parents[1]
SET = ROOT/'src/settings'
PKG = 'com.samsung.android.settings.extended.ui.'
BASE = 1798185600 - 7 * 3600   # any fixed second; the lines keep their distances


def epoch(line):
    h, m, s, ms = re.match(r'\d\d-\d\d (\d\d):(\d\d):(\d\d)\.(\d{3})', line).groups()
    uid = '1047' if re.search(r' (CHI|Unihal) *:', line) else '10150'
    return f'{BASE+int(h)*3600+int(m)*60+int(s)}.{ms} {uid} '+line[18:]


def camera(name):
    text = (ROOT/'test/camera_paths.txt').read_text().split('# '+name+'\n')[1].split('# ')[0]
    return [epoch(line) for line in text.splitlines()]


def proto(field, value):
    def number(n):
        out = b''
        while True:
            n, low = n >> 7, n & 127
            out += bytes([low | (128 if n else 0)])
            if not n:
                return out
    if isinstance(value, int):
        return number(field << 3)+number(value)
    value = value.encode() if isinstance(value, str) else value
    return number(field << 3 | 2)+number(len(value))+value


def tombstone(pid):
    def frame(fn, lib):
        return proto(4, proto(1, 4096)+proto(4, fn)+proto(6, lib))
    lib = '/vendor/lib64/hw/com.qti.chi.override.so'
    threads = {11: frame('SecUsecaseSingleAuto::ReleaseRdiBuffer(unsigned int)', lib),
               12: frame('__futex_wait_ex(void*)', '/apex/com.android.runtime/lib64/bionic/libc.so')
               + frame('CamX::JobRegistry::WaitOutFlush(JobHandle*)', '/vendor/lib64/camx.so'),
               13: frame('PRIVATE', '/data/app/com.PRIVATE.app/lib.so')}
    body = (proto(5, pid)+proto(6, 11)+proto(9, '/vendor/bin/PRIVATE')+proto(10, proto(1, 11)+proto(2, 'SIGSEGV'))+proto(14, 'PRIVATE abort'))
    for tid, frames in threads.items():
        body += proto(16, proto(1, tid)+proto(2, proto(1, tid)+proto(2, 'PRIVATE name')+frames))
    return body


HARNESS = r'''
package com.samsung.android.settings.extended.ui;
import com.android.systemui.k4.PathBridge;
import java.io.*; import java.nio.file.*; import java.util.*;
class PathCheck {
  static final long BOOT=1798100000000L, NOW=BOOT+50_000_000L;
  static void is(Object a,Object b){ if(!Objects.equals(String.valueOf(a),String.valueOf(b))) throw new AssertionError("\n got "+a+"\nwant "+b); }
  static void yes(boolean ok,String why){ if(!ok) throw new AssertionError(why); }
  static List<K4PathRun> cam(List<String> lines,long now) throws IOException { return cam(lines,new K4PathLog.Clock("",9,BOOT),0,now-BOOT).runs; }
  static K4PathLog.Shots cam(List<String> lines,K4PathLog.Clock clock,long from,long now) throws IOException { return K4PathLog.camera(new BufferedReader(new StringReader(String.join("\n",lines)+"\n")),clock,from,now,10150); }
  static List<K4PathRun> journal(String text,long boot,long now){ return journal(text,boot,now,0); }
  static List<K4PathRun> journal(String text,long boot,long now,long slept){ return K4PathLog.journal(text,new K4PathLog.Clock(text,1,boot),now<0?-1:now-boot,slept); }
  static K4PathRun one(List<K4PathRun> runs,String action){ K4PathRun f=null; for(K4PathRun r:runs) if(r.action.name.equals(action)){ yes(f==null,"two "+action); f=r; } yes(f!=null,"no "+action); return f; }
  static K4PathBook book(List<K4PathRun>... parts){ K4PathBook b=new K4PathBook(); for(List<K4PathRun> p:parts) b.add(p,"9.3.246"); return b; }
  static String five(K4PathBook b){ return String.join("\n",Arrays.asList(K4PathText.report(b,"facts\n","","").split("\n")).subList(0,5)); }
  static void has(String text,String... parts){ for(String p:parts) yes(text.contains(p),"missing <"+p+"> in\n"+text); }

  static void camera(List<String> bad,List<String> good) throws Exception {
    long late=BASE_NOW;
    K4PathRun g=one(cam(good,late),"text_scan"), b=one(cam(bad,late),"text_scan");
    is(g.state,"finished"); is(g.gaps(),0); is(g.refused,0); is(g.end-g.begin(),530);
    K4PathRun h=one(cam(good,late),"camera_hal"); is(h.state,"finished"); is(h.gaps(),0); yes(h.pid!=g.pid,"service process");
    is(b.state,"failed"); is(b.got,"camera_error"); is(b.missing().name,"captured"); is(b.missing().who,"camera_hal"); is(b.gaps(),0);
    K4PathRun s=one(cam(bad,late),"camera_hal"); is(s.state+s.got,"unknowntimeout"); is(s.missing().name,"jpeg");
    // Newest failure leads, the good try beside it.
    K4PathBook both=book(cam(bad,late),cam(good,late));
    has(five(both),"Text scan failed at the step \"picture taken\"","waiting for: the camera service","the Camera app reported an error",
        "for 4.9 s","It last worked at "+K4PathBook.time(g.end),
        "K4CAUSE action=text_scan step=camera_hal/captured expected=captured got=camera_error waiting_on=camera_hal since=4968 last_good="+K4PathBook.time(g.end)+" src=advanced_diagnostics");
    // Every lost line must show.
    for(int i=0;i<good.size();i++){
      List<String> cut=new ArrayList<>(good); String gone=cut.remove(i);
      if(gone.contains("SequenceCompleted")||gone.contains("close E")||gone.matches(".*completeTakePictureSequence\\s*")) continue;   // not used as a step
      boolean clean=true; int n=0;
      for(K4PathRun r:cam(cut,late)){ n++; if(!r.state.equals("finished")||r.gaps()>0) clean=false; if(!r.action.name.equals("text_scan")&&!r.action.name.equals("camera_hal")) clean=false; }
      yes(!clean||n<2,"a lost line left a good path: "+gone);
    }
    for(int i=0;i<bad.size();i++){
      List<String> cut=new ArrayList<>(bad); String gone=cut.remove(i);
      if(gone.contains("SequenceCompleted")||gone.contains("close E")||gone.contains("onDisconnected")||gone.contains("handleTakePictureStopped")) continue;
      String was=lines(cam(bad,late)), is=lines(cam(cut,late));
      yes(!was.equals(is),"a lost line changed nothing: "+gone);
    }
    // Two tries at once from two processes, line by line in turn: each keeps its own steps.
    List<String> mixed=new ArrayList<>();
    mixed.addAll(good); for(String l:bad) mixed.add(moved(l,507200)); Collections.sort(mixed);
    int ok=0,no=0; for(K4PathRun r:cam(mixed,late)) if(r.action.name.equals("text_scan")){ if(r.state.equals("finished")&&r.gaps()==0) ok++; if(r.state.equals("failed")&&r.missing().name.equals("captured")) no++; }
    is(ok+"/"+no,"1/1");
    // Two requests, one number: nobody guesses whose it is.
    List<String> twice=new ArrayList<>(good.subList(0,2)); twice.add(good.get(1)); twice.addAll(good.subList(2,good.size()));
    for(K4PathRun r:cam(twice,late)) if(!r.action.name.equals("camera_hal")) is(r.state+r.got,"unknownid_missing");
  }
  static String lines(List<K4PathRun> l){ StringBuilder s=new StringBuilder(); for(K4PathRun r:l) s.append(r.line()).append('\n'); return s.toString(); }

  static String moved(String line,long ms){ long t=Long.parseLong(line.substring(0,10))*1000+Long.parseLong(line.substring(11,14))+ms; return String.format("%d.%03d",t/1000,t%1000)+line.substring(14); }
  static String states(List<K4PathRun> runs){ StringBuilder s=new StringBuilder(); for(K4PathRun r:runs) s.append(r.action.name+":"+(r.overdue()?"overdue":r.state)+":"+r.got+" "); return s.toString().trim(); }
  static List<String> with(List<String> lines,String... more){ List<String> l=new ArrayList<>(lines); l.addAll(Arrays.asList(more)); Collections.sort(l); return l; }

  /** An ordinary day: whatever a person, another device or another app does is never a failure and never leads. */
  static void everyday(List<String> bad,List<String> good) throws Exception {
    PathBridge p=new PathBridge(); p.mark("begin_9",1); Object car=new Object();
    p.bt("bt_audio",car,1,100); p.bt("bt_audio",car,0,5200);                                              // the car is off
    p.bt("bt_call",car,1,6000); p.bt("bt_call",car,3,6500); p.bt("bt_call",car,0,6600);                  // the person stops it
    p.bt("bt_audio",car,1,7000); p.btSwitch(13,7100); p.bt("bt_audio",car,0,7200); p.btSwitch(10,7300);  // Bluetooth or flight mode
    p.wifi("CONNECTING",8000); p.wifi("DISCONNECTED",9000);                                               // out of reach
    p.wifi("CONNECTING",9100); p.wifi("OBTAINING_IPADDR",9200); p.wifiSwitch(0,9300); p.wifi("DISCONNECTED",9400);
    p.nfc(2,10000); p.nfc(1,10100); p.nfc(2,11000); p.nfc(4,11100); p.nfc(1,11200);                      // NFC off while it turns on
    p.install(7,12000); p.installed(7,false,13000);
    p.call("s",3,0,0,20000); p.call("s",7,0,0,21000); p.call("s",0,0,0,21100);                           // busy, or flight mode while dialling
    p.call("s",0,5,0,22000); p.audio(1,22000); p.call("s",0,7,0,23000); p.call("s",0,0,0,23100); p.audio(0,23200);   // rejected
    p.call("s",3,0,0,24000); p.call("s",8,0,0,25000); p.gone("s",25100);                                  // the SIM is switched off
    is(states(journal(p.text(),BOOT,NOW)),"bt_audio:unknown:no_connection bt_call:cancelled:disconnected bt_audio:cancelled:switched_off "
      +"wifi:unknown:no_connection wifi:cancelled:switched_off nfc_on:unknown:turned_off nfc_on:cancelled:replaced nfc_off:finished:none "
      +"install:cancelled:not_installed call_start:cancelled:hung_up call_answer:cancelled:hung_up call_start:cancelled:hung_up call_end:unknown:sim_gone");
    K4PathBook b=book(journal(p.text(),BOOT,NOW)); is(b.headline(),null); yes(five(b).startsWith("No failed action has been recorded.\n"),five(b));
    yes(!K4PathText.report(b,"","","").contains("K4CAUSE")&&!K4PathText.lead(b,"en").matches("(?s).*failed at.*"),"an unknown end has no cause");
    // Asleep past a limit: only awake time counts. The same wait awake is one.
    PathBridge z=new PathBridge(); z.mark("begin_9",1); z.wifi("CONNECTING",1000); z.mark("sleep_"+Long.toString(3_000_000,36),3_002_000); z.nfc(2,3_002_000);
    is(states(journal(z.text(),BOOT,BOOT+3_010_000,3_000_000)),"wifi:reached:none nfc_on:reached:none");
    is(states(journal(z.text(),BOOT,BOOT+3_120_000,3_000_000)),"wifi:overdue:none nfc_on:overdue:none");
    is(states(journal(z.text(),BOOT,BOOT+9_000_000,8_990_000)),"wifi:reached:none nfc_on:reached:none");
    // The camera. Closed in the middle of a shot: thrown away by the app, or nothing more is heard.
    long late=BASE_NOW; List<String> open=new ArrayList<>(); for(String l:bad) if(!l.contains("onCaptureFailed")&&!l.contains("handleTakePictureStopped")&&!l.contains("onDisconnected")&&!l.contains("close E")) open.add(l);
    String flushed="",lost="",stopped="",close="",taken=""; for(String l:bad){ if(l.contains("onCaptureFailed")) lost=l; if(l.contains("handleTakePictureStopped -")) stopped=l; if(l.contains("close E")) close=l; if(l.contains("onDisconnected")) taken=l; }
    flushed=lost.replace("reason 0","reason 1");
    is(one(cam(with(open,flushed,stopped),late),"text_scan").got,"camera_closed"); is(one(cam(with(open,flushed,stopped),late),"text_scan").state,"cancelled");
    for(List<String> l:List.of(with(open,moved(close,-22000)),with(open,moved(close,-22000),lost),with(open,lost,moved(taken,-3000)),with(open,moved(taken,-5000)))) { K4PathRun r=one(cam(l,late),"text_scan"); is(r.state+r.got,"unknowncamera_closed"); }
    is(one(cam(with(open,stopped),late),"text_scan").state,"unknown");
    is(one(cam(open,late),"text_scan").state+one(cam(open,late),"text_scan").got,"failedtimeout");          // nobody closed it and nothing came
    long at=Long.parseLong(open.get(0).substring(0,10))*1000;
    is(one(cam(open,at+40000),"text_scan").state,"reached");                                                // a long exposure
    // A picture that comes after the app was closed is a good one.
    is(one(cam(with(good,moved(good.get(4),0)),late),"text_scan").state,"finished");
    is(book(cam(with(open,moved(close,-22000)),late)).headline(),null);
  }

  /** Several calls: the sound path goes back after the last one only. */
  static void manyCalls() {
    PathBridge p=new PathBridge(); p.mark("begin_9",1);
    p.audio(2,100); p.call("a",1,0,0,100);
    p.call("a",1,6,0,1000); p.call("a",1,0,2,2000);                        // call waiting, taken; the first is held
    p.call("a",2,0,1,2500); p.call("a",1,0,2,3000);                        // swap
    p.call("a",8,0,2,4000); p.call("a",7,0,2,4100); p.call("a",0,0,2,4200); p.call("a",1,0,0,5000);     // one ends, the held one goes on for long
    p.call("b",0,6,0,60000); p.call("b",0,7,0,61000); p.call("b",0,0,0,61100);                           // second SIM rings and is rejected
    p.call("b",3,0,0,70000); p.call("a",0,0,2,70001); p.call("b",1,0,0,72000); p.call("a",7,0,0,73000); p.call("a",0,0,0,73100);
    is(states(journal(p.text(),BOOT,BOOT+200000)),"call_answer:finished:none call_end:finished:none call_answer:cancelled:hung_up call_start:finished:none");
    p.call("b",8,0,0,200000); p.call("b",7,0,0,200100); p.call("b",0,0,0,200200);                        // the last one
    List<K4PathRun> l=journal(p.text(),BOOT,BOOT+300000); is(states(l).split("audio_release:").length-1,1); yes(states(l).contains("audio_release:overdue"),states(l));
    p.audio(0,200300); yes(states(journal(p.text(),BOOT,BOOT+300000)).contains("audio_release:finished"),"given back");
    PathBridge c=new PathBridge(); c.mark("begin_9",1); c.audio(2,100);     // conference: both in one, one leaves, all end
    c.call("a",1,0,2,100); c.call("a",1,0,0,1000); c.call("a",8,0,0,50000); c.call("a",7,0,0,50100); c.call("a",0,0,0,50200); c.audio(0,50300);
    is(states(journal(c.text(),BOOT,NOW)),"call_end:finished:none audio_release:finished:none");
    PathBridge n=new PathBridge(); n.mark("begin_9",1); n.audio(2,10); n.call("a",1,0,0,10); n.call("a",7,0,0,1000); n.call("a",0,5,0,1100);  // the next call rings before the sound is back
    is(states(journal(n.text(),BOOT,BOOT+90000)),"audio_release:cancelled:new_call call_answer:reached:none");
    PathBridge g=new PathBridge(); g.mark("begin_9",1); g.audio(2,10); g.call("a",1,0,0,10); g.gone("a",1000); g.call("b",1,0,0,2000); g.call("b",7,0,0,3000); g.audio(0,3100);  // a SIM that is gone holds nothing
    is(states(journal(g.text(),BOOT,NOW)),"audio_release:finished:none");
    PathBridge v=new PathBridge(); v.mark("begin_9",1); v.audio(3,10); v.call("a",0,5,0,100); v.call("a",0,7,0,200); v.call("a",0,0,0,210);      // during an internet call
    v.audio(2,1000); v.call("a",1,0,0,1000); v.call("a",7,0,0,2000); v.audio(3,2100); v.audio(0,90000);                                          // and one takes over after
    is(states(journal(v.text(),BOOT,NOW)),"call_answer:cancelled:hung_up audio_release:finished:none");
  }

  /** The phone's clock goes wrong and is put right: no run is lost, doubled or late. */
  static void clocks(List<String> bad,List<String> good) throws Exception {
    long shift=400L*86400000, a=BOOT, e=Long.parseLong(good.get(0).substring(0,10))*1000-BOOT;    // the good try, in ms since the start
    String marks="1\tmark\tbegin_9\tunknown\n1\tmark\tclock_"+Long.toString(a,36)+"\tunknown\n"+(e-60000)+"\tmark\tclock_"+Long.toString(a+shift,36)+"\tunknown\n";
    String back=marks+(e+60000)+"\tmark\tclock_"+Long.toString(a,36)+"\tunknown\n";
    List<String> log=new ArrayList<>(); for(String l:good) log.add(moved(l,shift));
    K4PathBook b=new K4PathBook(); K4PathLog.Clock one=new K4PathLog.Clock(marks,1,0), two=new K4PathLog.Clock(back,1,0);
    K4PathLog.Shots s=cam(log,one,1,e+30000); b.add(s.runs,"9.3.246"); is(b.entries.get("text_scan").good,1);
    for(int i=0;i<40;i++) for(String l:good) log.add(moved(l,120000+i*60000L));                       // forty more after it was put right
    s=cam(log,two,s.next,e+3_000_000); b=K4PathBook.parse(b.text()); b.add(s.runs,"9.3.246");
    is(b.entries.get("text_scan").good,41); is(b.entries.get("text_scan").lastGood.at[0]/60000,(BOOT+e+120000+39*60000L)/60000);
    b=K4PathBook.parse(b.text()); s=cam(log,two,1,e+3_000_000); b.add(s.runs,"9.3.246"); is(b.entries.get("text_scan").good,41);     // all read again
    // Back by an hour: the later try stays the later one, and shows the clock of its own time.
    String hour="1\tmark\tclock_"+Long.toString(a,36)+"\tunknown\n"+(e+60000)+"\tmark\tclock_"+Long.toString(a-3_600_000,36)+"\tunknown\n";
    log=new ArrayList<>(good); for(String l:good) log.add(moved(l,70000-3_600_000));
    b=new K4PathBook(); b.add(cam(log,new K4PathLog.Clock(hour,1,0),1,e+200000).runs,"9.3.246"); is(b.entries.get("text_scan").good,2); is((b.entries.get("text_scan").lastGood.order-100_000_000_000L-e)/1000,70);
    is(journal(hour+(e+70000)+"\tunlock\t"+Long.toString(e+70000,36)+"_unlocked\tunknown\n",BOOT,BOOT+e+80000).get(0).at[0],BOOT-3_600_000+e+70000);
    // Forty tries late in one start, then one early in the next.
    b=new K4PathBook(); for(int boot=3;boot<5;boot++) for(int i=0;i<40;i++){ long t=boot==3?9_000_000+i*1000:1000+i*1000; b.add(journal("1\tmark\tbegin_"+boot+"\tunknown\n"+t+"\tunlock\t"+Long.toString(t,36)+"_unlocked\tunknown\n",BOOT,BOOT+t+1),"9.3.246"); }
    is(b.entries.get("unlock").good,80);
    // The clock changes in the middle of a wait, both ways.
    for(long d:new long[]{shift,-shift}){ String j="1\tmark\tbegin_9\tunknown\n1\tmark\tclock_"+Long.toString(a,36)+"\tunknown\n1000\tnfc_on\t"+Long.toString(1000,36)+"_turning_on\tunknown\n1500\tmark\tclock_"+Long.toString(a+d,36)+"\tunknown\n";
      is(states(journal(j,BOOT,BOOT+3000)),"nfc_on:reached:none"); K4PathRun r=journal(j+"2000\tnfc_on\t"+Long.toString(1000,36)+"_on\tunknown\n",BOOT,BOOT+3000).get(0); is(r.state+(r.end-r.begin())+r.refused,"finished10000"); }
    // The next read starts behind what was seen, but not behind an unfinished try.
    long n=cam(good,new K4PathLog.Clock("",9,BOOT),0,e+600000).next; is(n,e+598000);
    List<String> half=good.subList(0,5); n=cam(half,new K4PathLog.Clock("",9,BOOT),0,e+20000).next; yes(n>e&&n<e+1000,"next "+(n-e));
  }

  static void calls() throws Exception {
    PathBridge p=new PathBridge();
    p.mark("begin_7",1000);
    p.call("sim0",3,0,0,2000); p.call("sim0",4,0,0,4000); p.audio(2,4100); p.call("sim0",1,0,0,9000);
    p.call("sim0",8,0,0,20000); p.call("sim0",7,0,0,20300); p.audio(0,20350); p.call("sim0",0,0,0,20400);
    K4PathBook b=book(journal(p.text(),BOOT,BOOT+30000));
    for(String a:new String[]{"call_start","call_end","audio_release"}) is(a+b.entries.get(a).good+(b.entries.get(a).lastGood!=null),a+"1true");
    yes(b.headline()==null,"a good call is no news");
    // Every lost step of the good call shows.
    String[] all=p.text().split("(?<=\n)");
    for(int i=1;i<all.length;i++){ StringBuilder cut=new StringBuilder(); for(int j=0;j<all.length;j++) if(j!=i) cut.append(all[j]);
      if(all[i].contains("alerting")) continue;                       // optional: some networks never tell
      int whole=0; for(K4PathRun r:journal(cut.toString(),BOOT,BOOT+60000)) if(r.state.equals("finished")&&r.gaps()==0) whole++;
      yes(whole<3,"lost "+all[i]); }
    // The next end never finishes.
    p.call("sim0",1,0,0,40000); p.call("sim0",8,0,0,50000);
    long now=BOOT+70000;
    b.add(journal(p.text(),BOOT,now),"9.3.246");
    has(five(b),"Ending a call failed at the step \"call disconnected\"","waiting for: the modem. What came: no answer came","for 20.0 s","It last worked at "+K4PathBook.time(BOOT+20400),
        "K4CAUSE action=call_end step=radio/ended expected=ended got=timeout waiting_on=radio since=20000");
    is(book(journal(p.text(),BOOT,BOOT+54000)).headline(),null);      // inside its time
    // It came late: the open run ends good, nothing stays failed.
    p.call("sim0",7,0,0,71000); p.call("sim0",0,0,0,71100);
    b.add(journal(p.text(),BOOT,BOOT+72000),"9.3.246"); is(b.headline(),null); is(b.entries.get("call_end").good,2);
    // The same steps read again count once, also after storing.
    for(int i=0;i<3;i++){ b=K4PathBook.parse(b.text()); b.add(journal(p.text(),BOOT,BOOT+73000),"9.3.246"); }
    is(b.entries.get("call_end").good+","+b.entries.get("call_start").good,"2,1");
    // An unanswered call: no failure and nothing owed to the sound path.
    PathBridge q=new PathBridge(); q.mark("begin_7",1); q.call(1,0,5,0,100); q.audio(1,110); q.audio(0,5000); q.call(1,0,7,0,5001); q.call(1,0,0,0,5002);
    K4PathBook quiet=book(journal(q.text(),BOOT,NOW)); is(quiet.headline(),null); is(quiet.entries.get("call_answer").cancelled,1);
  }

  static void together() {
    PathBridge p=new PathBridge(); p.mark("begin_3",1);
    Object a=new Object(), b=new Object();
    p.call("sim0",8,0,0,1000); p.call("sim1",8,0,0,1000); p.bt("bt_audio",a,1,1001); p.bt("bt_audio",b,1,1001);
    p.call("sim1",7,0,0,1100); p.bt("bt_audio",b,2,1200); p.call("sim1",0,0,0,1300); p.bt("bt_audio",a,0,1400);
    List<K4PathRun> runs=journal(p.text(),BOOT,BOOT+19000);
    StringBuilder s=new StringBuilder(); for(K4PathRun r:runs) s.append(r.action.name+":"+r.state+":"+(r.overdue()?"overdue":"-")+" ");
    is(s.toString().trim(),"call_end:reached:overdue call_end:finished:- bt_audio:unknown:- bt_audio:finished:-");
  }

  static void breaks() {
    PathBridge p=new PathBridge(); p.mark("begin_5",10); p.call(1,8,0,0,1000);
    // SystemUI dies in the middle; the ring survives, the callbacks between do not.
    p.mark("begin_5",3000);
    K4PathBook b=book(journal(p.text(),BOOT,BOOT+90000));
    has(five(b),"No failed action has been recorded.","Ending a call: how it ended is not known. The step \"call disconnected\" was not seen","SystemUI, which records this, restarted in the middle",
        "waiting for: the modem","Last seen step at"); is(b.headline(),null);
    is(b.entries.get("call_end").failed,0);
    // Lost restart mark: it would be called a failure, so the mark matters.
    is(book(journal(p.text().replace("3000\tmark\tbegin_5\tunknown\n",""),BOOT,BOOT+90000)).headline().got+"/"+K4PathBook.got(book(journal(p.text().replace("3000\tmark\tbegin_5\tunknown\n",""),BOOT,BOOT+90000)).headline()),"none/timeout");
    // The phone restarts in the middle; the ring of that boot is read in the next one.
    PathBridge q=new PathBridge(); q.mark("begin_5",10); q.call(1,8,0,0,1000);
    K4PathRun r=one(journal(q.text(),BOOT,-1),"call_end"); is(r.state+r.got,"unknownreboot");
    q.unlock(19000); r=one(journal(q.text(),BOOT,-1),"call_end"); is(r.state+r.got,"failedtimeout");  // it hung well before the restart
    // The user is changed in the middle.
    PathBridge u=new PathBridge(); u.mark("begin_5",10); u.nfc(2,1000); u.mark("user",1500);
    r=one(journal(u.text(),BOOT,BOOT+120000),"nfc_on"); is(r.state+r.got,"unknownuser_switch");
    u.nfc(3,2000); r=one(journal(u.text(),BOOT,BOOT+120000),"nfc_on"); is(r.state,"finished");        // it still came
    PathBridge v=new PathBridge(); v.mark("begin_5",10); v.nfc(2,1000);
    is(one(journal(v.text(),BOOT,BOOT+120000),"nfc_on").overdue(),true);
    // Wi-Fi, install, recording switched off.
    PathBridge w=new PathBridge(); w.mark("begin_5",10); w.wifi("CONNECTING",100); w.wifi("OBTAINING_IPADDR",200); w.wifi("CONNECTED",300); w.wifi("CONNECTING",400); w.wifi("DISCONNECTED",500);
    w.install(4,600); w.installed(4,true,700); w.install(5,800); w.installed(5,false,900); w.unlock(950); w.nfc(4,1000); w.mark("stop",1100);
    b=book(journal(w.text(),BOOT,NOW));
    is(b.entries.get("wifi").good+"/"+b.entries.get("wifi").unknown+"/"+b.entries.get("install").good+"/"+b.entries.get("install").cancelled+"/"+b.entries.get("unlock").good+"/"+b.entries.get("nfc_off").unknown,"1/1/1/1/1/1");
    is(K4PathLog.recordingSince(w.text()),-1); is(K4PathLog.recordingSince(p.text()),10); is(K4PathLog.recordingSince(""),-1);
  }

  static void owner() {
    K4PathRun r=new K4PathRun("call_end","b1r1",1);
    yes(r.step("ending",100),"begin"); yes(!r.step("ending",101)&&!r.step("nonsense",102)&&!r.step("ended",99),"again, unknown, back in time");
    yes(!r.close("finished","none",103)&&!r.close("reached","none",103),"only the last step finishes");
    yes(r.step("ended",110)&&r.step("idle",120),"forward"); is(r.state,"finished");
    yes(!r.step("ended",130)&&!r.close("failed","timeout",130),"the end is the end"); is(r.refused,7); is(r.state,"finished");
    is(K4PathRun.parse(r.line()).line(),r.line());
    for(String bad:new String[]{r.line()+" x=1",r.line().replace("ending","PRIVATE"),r.line().replace("call_end","shell"),""}) is(K4PathRun.parse(bad),null);
    is(K4PathBook.parse("K4PATHS v1\nbroken").text(),new K4PathBook().text()); is(K4PathBook.parse(null).text(),new K4PathBook().text());
    // Bounded: a thousand failures keep the counts, four runs and a small text.
    K4PathBook b=new K4PathBook(); for(int i=0;i<1000;i++){ K4PathRun f=new K4PathRun("wifi","b1r"+i,i); f.step("connecting",NOW+i); f.close("failed","timeout",NOW+i+1); b.add(List.of(f),"9.3.246"); }
    K4PathBook.Entry e=b.entries.get("wifi"); is(e.failed+"/"+e.bad.size()+"/"+e.firstFailed,"1000/4/"+NOW); yes(b.text().length()<6000,"size "+b.text().length());
  }

  static void words() {
    String[] langs={"en","ar","de","es","ja","ru","tr","fr"};
    for(String row:K4PathText.TABLE.split("\n")){ String[] f=row.split("\\|",-1); is(f.length+f[0],9+f[0]);
      for(int i=1;i<9;i++){ yes(!f[i].isBlank(),row); for(String mark:new String[]{"%1$s","%2$s"}) is(f[i].contains(mark)+f[0]+i,f[1].contains(mark)+f[0]+i); } }
    for(K4PathRun.Action a:K4PathRun.ACTIONS.values()){ yes(!K4PathText.word(a.name,"en").equals(a.name),a.name);
      for(K4PathRun.Step s:a.steps){ yes(K4PathText.TABLE.contains("\n"+s.name+"|"),s.name); if(!s.who.equals("system")) yes(K4PathText.TABLE.contains("\n"+s.who+(s.who.equals("camera_hal")||s.who.equals("wifi")?"_who|":"|")),s.who); } }
    for(String g:K4PathRun.GOTS.split("\\|")) if(!g.matches("none|hung_up|not_installed|replaced|disconnected|switched_off|new_call")) yes(K4PathText.TABLE.contains("\ngot_"+g+"|"),g);
    PathBridge p=new PathBridge(); p.mark("begin_5",10); p.call(1,8,0,0,1000);
    K4PathBook b=book(journal(p.text(),BOOT,BOOT+90000)); Set<String> seen=new HashSet<>();
    for(String l:langs){ String t=K4PathText.lead(b,l); is(t.split("\n").length,4); yes(!t.contains("%")&&!t.contains("null"),t); seen.add(t); }
    PathBridge w=new PathBridge(); w.mark("begin_5",10); w.wifi("CONNECTING",100); w.wifi("DISCONNECTED",200); K4PathBook u=book(journal(w.text(),BOOT,NOW));
    for(String l:langs){ String t=K4PathText.lead(u,l); is(t.split("\n").length,5); yes(!t.contains("%")&&!t.contains("null")&&!t.contains("got_"),t); }
    java.time.ZoneId zone=java.time.ZoneId.of("Europe/Berlin"); yes(!K4PathText.lead(b,"de",zone).matches("(?s).*[0-9]T[0-9].*Z.*"),"page time"); is(K4PathText.when(-1,"de",zone),"unknown");
    // A number keeps its unit on the same line, in the letters and with the decimal mark of the language.
    for(String l:langs){ String t=K4PathText.lead(b,l)+"\n"+K4PathText.steps(b,l); yes(!t.matches("(?s).*[0-9][.,][0-9] (s|sn|\u0441|\u062b)\\b.*"),"unit can break off: "+t);
      yes(t.matches("(?s).*[0-9]"+(l.matches("en|ar|ja")?"[.]":",")+"[0-9]\\u00a0?[^0-9 ].*"),"decimal mark: "+t); }
    yes(!K4PathText.steps(b,"ar").matches("(?s).*[a-z].*"),"latin unit turns the Arabic line around: "+K4PathText.steps(b,"ar"));
    has(K4PathText.report(b,"","","")," s\n"); yes(!K4PathText.report(b,"","","").contains("?"),"plain report");
    is(seen.size(),8); is(K4PathText.lead(b,"it"),K4PathText.lead(b,"en"));
    has(five(new K4PathBook()),"No failed or unfinished action has been recorded. Missing fact:");
  }

  static void starts() throws Exception {
    String log="1798100009.000 1 1 I boot_progress_start: 8307\n1798100009.000 1 1 I boot_progress_preload_start: 8970\n1798100009.000 1 1 I boot_progress_preload_end: 10809\n1798100009.000 2 2 I boot_progress_system_run: 11687\n"
      +"1798100009.000 2 2 I boot_progress_pms_ready: 20000\n1798100009.000 2 2 I boot_progress_ams_ready: 25000\n1798100009.000 2 2 I boot_progress_enable_screen: 27000\n";
    K4PathRun r=one(K4PathLog.boot(new BufferedReader(new StringReader(log)),BOOT,9),"boot"); is(r.state+r.gaps()+"/"+(r.end-r.begin()),"finished0/18693");
    is(one(K4PathLog.boot(new BufferedReader(new StringReader(log.replaceAll("(?m)^.*ams_ready.*\n",""))),BOOT,9),"boot").gaps(),1);
  }

  static void crash(Path file) throws Exception {
    K4Tomb t=K4Tomb.entry(Files.newInputStream(file)); yes(t!=null,"record"); String s=t.text();
    if(System.getProperty("real")!=null){ System.out.println(t.pid+"\n"+s); return; }
    is(t.pid,2173); has(s,"signal=SIGSEGV threads=3","com.qti.chi.override.so SecUsecaseSingleAuto::ReleaseRdiBuffer","1x camx.so CamX::JobRegistry::WaitOutFlush"); yes(!s.contains("PRIVATE"),s);
    byte[] raw=Files.readAllBytes(file); for(int i=0;i<raw.length;i+=7) K4Tomb.entry(new ByteArrayInputStream(raw,0,i));
  }
  static void causes() throws Exception {
    String ok="K4CAUSE action=service_restart step=rild/exit expected=running got=signal:11 waiting_on=none since=10012 last_good=9.3.246 src=cause_line";
    StringBuilder log=new StringBuilder("1798100009.000 1000 1 1 I X: hello\n1798100009.000 1000 1 1 W K4CAUSE : "+ok+" extra=1\n");
    for(String v:new String[]{ok,ok.replace("signal:11","+491701234567"),ok.replace("rild/exit","someone@example.com"),ok.replace("rild/exit","aa:bb:cc:dd:ee:ff"),ok.replace("rild/exit","/data/PRIVATE.jpg")}) log.append("1798100009.000  root   1   1 W K4CAUSE : "+v+"\n");
    // Any app may use the tag; so may adb. Another SystemUI of a second user is ours too.
    for(String uid:new String[]{"10321","1010321","u0_a1","shell","2000","99012"}) log.append("1798100009.000 "+uid+" 1 1 W K4CAUSE : "+ok.replace("rild","APPTEXT")+"\n");
    log.append("1798100009.000 10099 1 1 W K4CAUSE : "+ok.replace("rild","systemui")+"\n1798100009.000 1001000 1 1 W K4CAUSE : "+ok.replace("rild","second")+"\n1798100009.000 1000 1 1 W Other : "+ok.replace("rild","tag")+"\n");
    is(K4PathLog.causes(new BufferedReader(new StringReader(log.toString())),10099),ok+"\n"+ok.replace("rild","systemui")+"\n"+ok.replace("rild","second")+"\nleft out because they may hold private data: 4\n");
    yes(!K4PathLog.causes(new BufferedReader(new StringReader(log.toString())),-1).contains("systemui"),"unknown is nobody");
  }
  static final long BASE_NOW=Long.getLong("late");
  public static void main(String[] a) throws Exception {
    if(System.getProperty("real")!=null){ crash(Path.of(a[0])); return; }
    List<String> bad=Files.readAllLines(Path.of(a[0])), good=Files.readAllLines(Path.of(a[1]));
    camera(bad,good); everyday(bad,good); manyCalls(); clocks(bad,good);
    List<String> foreign=new ArrayList<>(); for(String l:good) foreign.add(l.replace(" 10150 "," 10321 ").replace(" 1047 "," 10321 ")); is(cam(foreign,BASE_NOW).size(),0);
    calls(); together(); breaks(); owner(); words(); starts(); causes();
    for(int i=2;i<a.length;i++) crash(Path.of(a[i]));
    System.out.println("K4 paths: camera good and failed, calls, two at once, process death, restart, user switch, crash record, 8 languages passed");
  }
}'''
BRIDGE = r'''
package com.android.systemui.k4;
import java.io.File;
/** The real step map writing through the real ring, read back from disk. */
public class PathBridge {
  static int made; final K4Persist ring; final K4StepMap map;
  public PathBridge(){ ring=new K4Persist(new File(System.getProperty("k4dir"),"r"+made++),64*1024); ring.open("aaaa",1798100000L); map=new K4StepMap(this::put); }
  void put(long at,String action,String value){ ring.append(at+"\t"+action+"\t"+value+"\tunknown\n"); }
  public void mark(String v,long at){ put(at,"mark",v); }
  public void call(Object l,int f,int r,int b,long at){ map.call(l,f,r,b,at); }
  public void audio(int m,long at){ map.audio(m,at); }
  public void bt(String a,Object d,int s,long at){ map.bluetooth(a,d,s,at); }
  public void wifi(String s,long at){ map.wifi(s,at); }
  public void btSwitch(int s,long at){ map.bluetoothSwitch(s,at); }
  public void wifiSwitch(int s,long at){ map.wifiSwitch(s,at); }
  public void gone(Object l,long at){ map.gone(l,at); }
  public void nfc(int s,long at){ map.nfc(s,at); }
  public void install(int i,long at){ map.installing(i,at); }
  public void installed(int i,boolean ok,long at){ map.installed(i,ok,at); }
  public void unlock(long at){ map.unlocked(at); }
  public String text(){ ring.flush(0,true); return ring.current(); }
}'''


def core(work):
    out = work/'core'
    (out/'src').mkdir(parents=True)
    (out/'src/PathCheck.java').write_text(HARNESS)
    (out/'src/PathBridge.java').write_text(BRIDGE)
    limits.run(['javac', '--release', '11', '-nowarn', '-Xlint:-unchecked', '-sourcepath', ROOT/'src/shared', '-implicit:none', '-d', out, *(out/'src').glob('*.java'),
                ROOT/'src/ui/K4StepMap.java', ROOT/'src/ui/K4Persist.java', *(SET/f'{n}.java' for n in
                ('K4PathRun', 'K4PathLog', 'K4PathBook', 'K4PathText', 'K4Tomb'))], check=True)
    files = []
    for name in ('bad', 'good'):
        files.append(out/name)
        files[-1].write_text('\n'.join(camera(name))+'\n')
    record = tombstone(2173)
    for name, data in (('plain', record), ('wrapped', proto(1, record)+proto(2, 3)), ('packed', gzip.compress(proto(1, record)))):
        files.append(out/name)
        files[-1].write_bytes(data)
    late = (BASE+24*3600)*1000
    limits.run(['java', '-cp', out, f'-Dk4dir={out}', f'-Dlate={late}', PKG+'PathCheck', *files], check=True)


def report(work):
    """The real export with a fake logcat full of planted private data."""
    out = work/'report'
    out.mkdir()
    stubs = dict(test_report.STUBS)
    del stubs[PKG+'K4Paths']
    stubs['android.content.SharedPreferences'] = '''
public class SharedPreferences {
    public static final java.util.Map<String,Object> data=new java.util.HashMap<>();
    public class Editor { public Editor putString(String k,String v){data.put(k,v);return this;} public Editor putLong(String k,long v){data.put(k,v);return this;}
        public Editor putInt(String k,int v){data.put(k,v);return this;} public Editor clear(){data.clear();return this;} public void apply(){} public boolean commit(){return true;} }
    public Editor edit(){return new Editor();}
    public String getString(String k,String d){return (String)data.getOrDefault(k,d);} public long getLong(String k,long d){return (Long)data.getOrDefault(k,d);}
    public int getInt(String k,int d){return (Integer)data.getOrDefault(k,d);} }'''
    stubs['android.content.pm.PackageInfo'] = 'public class PackageInfo { public long firstInstallTime=1798000000000L,lastUpdateTime=1798000500000L; public String versionName="PRIVATE"; }'
    stubs['android.content.pm.PackageManager'] = '''
public class PackageManager { public static class NameNotFoundException extends Exception {}
    public int getPackageUid(String n,int f) throws NameNotFoundException { return n.endsWith("camera") ? 10150 : 10099; }
    public PackageInfo getPackageInfo(String n,int f) throws NameNotFoundException { if(!n.equals("com.samsung.android.qstuner")) throw new NameNotFoundException(); return new PackageInfo(); }
    public boolean isDeviceUpgrading(){return false;} }'''
    stubs['android.os.DropBoxManager'] = '''
public class DropBoxManager { public static class Entry implements AutoCloseable { public long getTimeMillis(){return Long.getLong("crash");}
        public java.io.InputStream getInputStream() throws java.io.IOException {return new java.io.FileInputStream(System.getProperty("tomb"));} public void close(){} }
    public Entry getNextEntry(String tag,long after){ if(!tag.equals("SYSTEM_TOMBSTONE_PROTO_WITH_HEADERS")) throw new AssertionError(tag); return Long.getLong("crash")>after ? new Entry() : null; } }'''
    stubs['android.os.SystemClock'] = 'public class SystemClock { public static long elapsedRealtime(){return 90000000L;} public static long uptimeMillis(){return 80000000L;} }'
    bundle = stubs['android.os.Bundle']
    stubs['android.os.Bundle'] = bundle.replace('public int getInt(', '''public long getLong(String k,long d){return d;}
    public int getInt(''', 1).replace('? 41 : 17) : 0;', '? 41 : 17) : "paths_lost".equals(key) ? Integer.getInteger("lost",0) : "events_unsaved".equals(key) ? Integer.getInteger("unsaved",0) : 0;').replace('public String getString(String key) {', '''public String getString(String key) {
        if ("paths".equals(key)) return System.getProperty("steps","").replace('|','\\t').replace(';','\\n');
        if ("paths_previous".equals(key)) return System.getProperty("older");
        if (key.startsWith("paths")) return null;''', 1)
    stubs['android.content.ContentProviderClient'] = stubs['android.content.ContentProviderClient'].replace(
        'if (!"snapshot".equals(method)', 'if ("paths".equals(method)) { if (Boolean.getBoolean("deaf")) throw new IllegalStateException("PRIVATE"); return new android.os.Bundle(); }\n        if (!"snapshot".equals(method)')
    context = stubs['android.content.Context']
    context = re.sub(r'(getSharedPreferences\(String name, int mode\))\{.*?\}', r'\1{return new android.content.SharedPreferences();} public Context createDeviceProtectedStorageContext(){return this;}', context)
    context = re.sub(r'(getPackageManager\(\))\{.*?\}', r'\1{return new android.content.pm.PackageManager();}', context)
    stubs['android.content.Context'] = context.replace('if (cls==android.os.UserManager.class)', 'if (cls==android.os.DropBoxManager.class) return cls.cast(new android.os.DropBoxManager());\n        if (cls==android.os.UserManager.class)')
    stubs[PKG+'K4Boot'] = stubs[PKG+'K4Boot'].replace('class K4Boot {', 'class K4Boot { static android.content.SharedPreferences history(android.content.Context c){return c.getSharedPreferences("",0);}', 1)
    stubs[PKG+'K4State'] = stubs[PKG+'K4State'].replace('class K4State {', 'class K4State { static final String[][] GOOD_LOCK={{"quickstar","android.qstuner"},{"navstar","systemui.navillera"}};', 1)
    for name, source in stubs.items():
        path = out.joinpath(*name.split('.')).with_suffix('.java')
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(f'package {name.rsplit(".", 1)[0]};\n{source}')
    (out/'Go.java').write_text('package '+PKG[:-1]+''';
public class Go { public static void main(String[] a) throws Exception { K4Paths.logcat=a[2];
    android.content.SharedPreferences.data.put("versions","1798000900:9.3.246,1798000100:9.3.245"); android.content.SharedPreferences.data.put("device_0","device.module_count=3\\n"); android.content.SharedPreferences.data.put("device_1","device.module_count=2\\n");
    if (Boolean.getBoolean("page")) { System.out.write(K4Paths.page(new android.content.Context(),"en").getBytes("UTF-8")); System.out.flush(); return; }
    Export.main(new String[]{a[0],a[1]}); } }''')
    (out/'Export.java').write_text(test_report.HARNESS)
    limits.run(['javac', '--release', '11', '-nowarn', '-sourcepath', ROOT/'src/shared', '-implicit:none', '-d', out, *out.rglob('*.java'),
                *sorted(SET.glob('K4*Facts.java')), *(SET/f'{n}.java' for n in ('K4DeviceSchema', 'K4Report', 'K4Exits', 'K4RuleIds', 'K4BootEvidence',
                'K4PathRun', 'K4PathLog', 'K4PathBook', 'K4PathText', 'K4Tomb', 'K4Paths'))], check=True)
    planted = ['+491701234567', 'someone@example.com', 'MyHomeWifi', 'IMG_20261225_100633.jpg', 'Hello from Anna', '59.4370', 'aa:bb:cc:dd:ee:ff']
    lines = camera('good')+camera('bad')
    noise = [f'{BASE+36000}.000 10150 9769 9769 I IntelligentPresenter: {p}' for p in planted]
    noise += [lines[1]+' '+p for p in planted]
    noise += [f'{BASE+36000}.000 1000 9769 9769 W K4CAUSE : K4CAUSE action=x step={p.replace(" ", "_")} expected=a got=b waiting_on=none since=1 last_good=unknown src=x' for p in planted[:2]]
    noise.append(f'{BASE+36000}.000 10321 9769 9769 W K4CAUSE : K4CAUSE action=APPTEXT step=a expected=a got=b waiting_on=none since=1 last_good=unknown src=x')
    (out/'log').write_text('\n'.join(noise[:7]+sorted(lines+noise[7:14])+noise[14:])+'\n')
    fake = out/'logcat'
    fake.write_text(f'#!/bin/sh\ncase "$*" in *events*) exit 0;; esac\ncat {out/"log"}\n')
    fake.chmod(fake.stat().st_mode | stat.S_IXUSR)
    (out/'tomb').write_bytes(proto(1, tombstone(2173)))
    crash = int(float(camera('bad')[-1].split()[0])*1000)+2000
    def b36(n):
        return (b36(n//36) if n > 35 else '')+'0123456789abcdefghijklmnopqrstuvwxyz'[n % 36]
    steps = f'10|mark|begin_3|unknown;10|mark|clock_{b36(BASE*1000)}|unknown;'+''.join(f'20|{p.lower()}|{p}|unknown;' for p in planted)

    def java(cache, steps, logcat, *options, tomb='tomb'):
        cache.mkdir()
        return limits.run(['java', '-cp', out, f'-Dcrash={crash}', f'-Dtomb={out/tomb}', f'-Dsteps={steps}', *options, PKG+'Go', cache, 'ok', logcat],
                          input=test_report.TRACE, capture_output=True, text=True, check=True)

    def export(name, steps, logcat=fake, *options, **more):
        cache = out/name
        made = java(cache, steps, logcat, *options, **more)
        path = cache/'k4reports'/made.stdout
        with zipfile.ZipFile(path) as z:
            return path, {n: z.read(n).decode('ascii') for n in z.namelist()}

    path, files = export('on', steps)
    for name, text in files.items():
        for p in planted+['PRIVATE', 'Anna', 'APPTEXT']:
            assert p not in text and p.replace(' ', '_') not in text, (name, p)
    text = files['what_happened.txt']
    assert next(iter(files)) == 'what_happened.txt'
    for want in ('step=camera_hal/captured', 'rom=9.3.223-degoogled', 'rom 9.3.245 -> 9.3.246', 'module_count 2 -> 3', 'goodlock_quickstar updated',
                 'process=camera_service signal=SIGSEGV', 'ReleaseRdiBuffer', 'left out because they may hold private data: 2', 'needs rights this app does not have'):
        assert want in text, (want, text)
    assert files['paths.txt'].startswith('K4PATHS v1\n') and files['paths.txt'].endswith('END\n')
    # Recording off: nothing of the camera is read.
    _, off = export('off', steps+'30|mark|stop|unknown;')
    assert 'No failed or unfinished action' in off['what_happened.txt'], off['what_happened.txt']
    assert 'ould not be read' not in text+off['what_happened.txt'], text
    # What could not be read is named, and never turns into "nothing happened" or into a failure.
    broken, cut = out/'logcat_broken', out/'logcat_cut'
    broken.write_text('#!/bin/sh\necho "logcat: PRIVATE failure"\nexit 1\n')
    part = next(i for i, l in enumerate((out/'log').read_text().splitlines()) if 'startTakePictureSequence' in l)+1
    cut.write_text(f'#!/bin/sh\nhead -n {part} {out/"log"}\nkill -9 $$\n')
    (out/'half').write_bytes((out/'tomb').read_bytes()[:-9])
    none = 'No failed or unfinished action'
    for name, args, options, tomb, want in (
            ('broken', broken, (), 'tomb', 'the camera log; the log of this start; the system\'s cause lines.'),
            ('cut', cut, (), 'tomb', 'the camera log; the log of this start; the system\'s cause lines.'),
            ('deaf', fake, ('-Ddeaf=true',), 'tomb', 'the steps SystemUI recorded and the logs that belong to them.'),
            ('older', fake, ('-Dolder=20 x',), 'tomb', 'the steps from before the last start.'),
            ('lost', fake, ('-Dlost=2', '-Dunsaved=3'), 'tomb', 'steps that SystemUI could not store or read back.'),
            ('torn', fake, (), 'half', 'damaged or empty records of that time: 1\n')):
        args.chmod(0o755)
        files = export(name, steps, args, *options, tomb=tomb)[1]
        said = files['what_happened.txt']
        assert ('Timeline: disk work failed, not all of it is kept' in said) == (name == 'lost'), (name, said)
        assert want in said and 'PRIVATE' not in said, (name, said)
        if name in ('broken', 'cut', 'deaf'):
            assert none not in said and 'failed at the step' not in said and said.startswith('Not everything recorded could be read'), (name, said)
            page = java(out/(name+'_page'), steps, args, '-Dpage=true', *options).stdout
            assert page.startswith('Not everything recorded could be read') and none not in page, (name, page)
    page = java(out/'page', steps, fake, '-Dpage=true').stdout
    assert 'failed at the step' in page and 'could be read' not in page, page
    # The PC reader of today takes the ZIP and only names the two new members.
    hub = Path(os.environ.get('K4_HUB', Path.home()/'agents/hub'))
    if (hub/'k4_diagnostics.py').is_file():
        run = subprocess.run(['python3', '-B', hub/'k4_diagnostics.py', path], capture_output=True, text=True, timeout=60)
        assert 'Traceback' not in run.stderr and run.stdout, run
    if os.environ.get('K4_SHOW'):
        print(text, files['paths.txt'], run.returncode, run.stdout[:1500], run.stderr[:500])


if __name__ == '__main__':
    with tempfile.TemporaryDirectory() as temp:
        core(Path(temp))
        report(Path(temp))
    print('K4 paths: report leads with the cause, planted private data absent, off reads nothing')
