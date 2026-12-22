package com.android.systemui.samsung.quicksetting.shoal;
import java.nio.file.*;
import java.util.*;
import java.text.*;
import java.time.*;
import static java.nio.charset.StandardCharsets.UTF_8;

public class LocaleTest {
    static String decode(String s) { return new String(Base64.getDecoder().decode(s), UTF_8); }
    static SimpleDateFormat fmt(String p, Locale l, String zone) {
        SimpleDateFormat f=new SimpleDateFormat(p,l);
        f.setTimeZone(TimeZone.getTimeZone(zone));return f;
    }
    static String part(SimpleDateFormat format,Date instant,boolean prefix) {
        FieldPosition f=new FieldPosition(DateFormat.MINUTE_FIELD);
        StringBuffer b=format.format(instant,new StringBuffer(),f);
        return prefix? b.substring(0,f.getEndIndex()):b.substring(f.getEndIndex());
    }
    public static void main(String[] args) throws Exception {
        int localeCount=0, matchedIcu=0, sampleCount=0, changes=0, checked=0;
        List<String> providerDifferences=new ArrayList<>();
        for(String line:Files.readAllLines(Path.of(args[0]))) {
            String[] row=line.split("\t");String tag=row[0];
            Locale locale=Locale.forLanguageTag(tag);boolean sample=row[1].equals("1");localeCount++;
            String pattern=decode(row[6]);
            boolean icuAgrees=true;
            for(boolean hour24:new boolean[]{true,false}){
                String hp=ShoalClockFormat.stripAmPm(decode(row[hour24?2:3]));
                String fp=ShoalClockFormat.stripAmPm(decode(row[hour24?4:5]));
                SimpleDateFormat h=fmt(hp,locale,"UTC"),f=fmt(fp,locale,"UTC");
                boolean useFull=part(h,new Date(0),true).equals(part(f,new Date(0),true));
                String[] parts=ShoalHeaderTime.secondLabels(h,fp,pattern,locale);
                int offset=useFull?(hour24?67:127):7;
                for(int sec=0;sec<60;sec++) if(!parts[sec].equals(decode(row[offset+sec])))icuAgrees=false;
            }
            if(icuAgrees) matchedIcu++; else providerDifferences.add(tag);
            if(!sample)continue;
            sampleCount++;
            for(String zone:new String[]{"Europe/Tallinn","America/New_York","Asia/Kathmandu","Pacific/Chatham","UTC"})
             for(boolean use24: new boolean[]{true,false}) {
                String hm=ShoalClockFormat.stripAmPm(decode(row[use24?2:3]));
                String full=ShoalClockFormat.stripAmPm(decode(row[use24?4:5]));
                SimpleDateFormat hmRef=fmt(hm,locale,zone),dateRef=fmt("EEE, d MMMM",locale,zone);
                SimpleDateFormat fullRef=fmt(full,locale,zone);
                SimpleDateFormat msRef=fmt(pattern,locale,zone);
                boolean useFull=part(fmt(hm,locale,"UTC"),new Date(0),true).equals(part(fmt(full,locale,"UTC"),new Date(0),true));
                String[] labels=ShoalHeaderTime.secondLabels(hmRef,full,pattern,locale);
                ShoalHeaderTime time=new ShoalHeaderTime(use24,fmt(hm,locale,zone),fmt("EEE, d MMMM",locale,zone),labels);
                for(String timestamp:new String[]{"2026-03-29T00:59:58Z","2026-10-25T00:59:58Z","2028-02-29T23:59:58Z","2026-12-31T23:59:58Z","1969-12-31T23:59:58Z"}) {
                    long start=Instant.parse(timestamp).toEpochMilli();
                    for(int i=0;i<62;i++) {
                        long millis=start+(i==61?-3000:i*1000);
                        Date instant=new Date(millis);time.update(millis);
                        String h=hmRef.format(instant),d=dateRef.format(instant);
                        FieldPosition minute=new FieldPosition(DateFormat.MINUTE_FIELD);
                        String ms=part(useFull?fullRef:msRef,instant,false);
                        String display=part(hmRef,instant,true);
                        if(!time.time.equals(display)||!time.seconds.equals(ms)||!time.date.equals(d)||!time.description.equals(h+", "+d))
                            throw new AssertionError(tag+" "+zone+" "+ms+" "+time.seconds);
                        String prev=time.seconds;time.update(millis+5);
                        if(prev!=time.seconds)throw new AssertionError("cache");
                        checked++;
                        if(!time.seconds.matches(":[0-9]{2}"))changes++;
                    }
                }
                if(zone.equals("UTC")&&List.of("en-GB","fi-FI","da-DK","ar-EG","fa-IR","fr-CA","ko-KR","bg-BG").contains(tag)) {
                    Date instant=Date.from(Instant.parse("2026-12-10T15:04:07Z"));
                    time.update(instant.getTime()); System.out.printf("%s %s header=%s%s full-pattern=%s%n",tag,use24?"24h":"12h",time.time,time.seconds,fullRef.format(instant));
                }
             }
        }
        System.out.printf("%d locales prepared, %d locale sets (both hours × 60 labels) matched native ICU; provider differences %s%n",localeCount,matchedIcu,providerDifferences);
        System.out.printf("%d selected locales, both hours, 5 zones, %d reference comparisons; %d non-ASCII/colon suffix samples%n",sampleCount,checked,changes);
    }
}
