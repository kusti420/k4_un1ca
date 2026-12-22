package com.android.systemui.k4;
public class HistoryTest {
    static int checks;
    static void expect(boolean ok) {
        checks++;
        if (!ok) throw new AssertionError("case "+checks);
    }
    public static void main(String[] args) {
        History h = new History();
        expect(!h.active(0));
        h.record(0, "inactive");
        expect(!h.snapshot(0).contains("inactive"));
        h.start(100);
        expect(h.active(101));
        expect(h.remaining(101) > 0);
        h.record(102,"writer=one");
        h.record(103,"writer=two");
        expect(h.snapshot(103).indexOf("writer=one") < h.snapshot(103).indexOf("writer=two"));
        expect(h.active(900100));
        h.record(900101,"late");
        expect(h.snapshot(900101).contains("late"));
        h.start(1000000);
        expect(!h.snapshot(1000001).contains("writer="));
        h.record(1000000,"kind=row check=none_visible");
        h.preserve(1000000);
        expect(h.rows()==1);
        for (int i=0;i<2000;i++) h.record(1000000+i,"row="+i+" x="+"a".repeat(400));
        String text = h.snapshot(1002001);
        expect(text.length() <= 120*1024);
        expect(!text.contains(" lost=0 "));
        expect(text.contains("row=1999 "));
        expect(text.endsWith("END count="+(text.split("\n").length-2)+"\n"));
        expect(h.rows()==0);
        expect(h.incident().contains("check=none_visible"));
        expect(!h.incident().contains("row=1999"));
        h.stop();
        expect(!h.active(1002002));
        expect(h.snapshot(1002003).contains("row=1999 "));
        h.clear();
        expect(h.incident()==null);
        expect(!h.snapshot(1002004).contains("row=1999 "));
        expect(History.check(100,50,5,0,true,0).equals("none_visible"));
        expect(History.check(100,50,5,4,true,4).equals("overflow_or_dot"));
        expect(History.check(100,50,5,5,true,0).equals("hidden_or_clipped"));
        expect(History.check(100,50,5,5,false,0).equals("ancestor_hidden"));
        expect(History.check(100,0,1,0,true,0).equals("zero_budget"));
        expect(History.check(100,50,0,0,true,0).equals("no_eligible"));
        expect(History.check(100,50,4,5,true,4).equals("bad_counts"));
        expect(History.check(100,50,4,4,true,4).equals("ok"));
        System.out.println("K4 history "+checks+" checks passed");
    }
}
