package com.android.systemui.recents.slim;

import java.util.concurrent.CountDownLatch;
import java.util.concurrent.atomic.AtomicReference;

public final class LabelFixture {
    private static String key(int user, int activity, String pkg, String pack) {
        return SlimLogic.labelKey(user, pkg + "/Activity" + activity, pkg, pack);
    }
    private static void check(boolean yes) {
        if (!yes) throw new AssertionError();
    }
    static void run() throws Exception {
        SlimLabelCache<Object, Object> cache = new SlimLabelCache<>();
        long en = cache.configure("icons.a","en-US",420,16);
        String app = key(0,0,"apps.camera","icons.a");
        String work = key(10,0,"apps.camera","icons.a");
        String similar = key(0,0,"apps.camera.extra","icons.a");
        Object icon = new Object();
        Object pack = new Object();
        cache.put(en,app,icon); cache.put(en,work,icon); cache.put(en,similar,icon); cache.savePack(en,pack);
        check(cache.configure("icons.a","en-US",420,16)==en);
        check(cache.get(en,app)==icon && cache.get(en,work)==icon && cache.pack(en)==pack);
        CountDownLatch resolved = new CountDownLatch(1);
        CountDownLatch release = new CountDownLatch(1);
        AtomicReference<Throwable> error = new AtomicReference<>();
        Thread thread = new Thread(()->{
            try {
                resolved.countDown(); release.await();
                cache.put(en,app,icon); cache.savePack(en,new Object());
            } catch (Throwable t) { error.set(t); }
        });
        thread.start(); resolved.await();
        cache.forget("apps.camera");
        long changed=cache.configure("icons.a","en-US",420,16);
        release.countDown(); thread.join(); check(error.get()==null);
        check(cache.get(changed,app)==null && cache.get(changed,work)==null);
        check(cache.get(changed,similar)==icon && cache.pack(changed)==pack);
        cache.forget("icons.a");
        long packUpdate=cache.configure("icons.a","en-US",420,16);
        check(cache.pack(packUpdate)==null && cache.get(packUpdate,similar)==null);
        cache.put(packUpdate,app,icon); cache.savePack(packUpdate,pack);
        long et = cache.configure("icons.a","et-EE,en-US",420,16);
        check(et!=packUpdate && cache.get(et,app)==null && cache.pack(et)==null);
        cache.put(et,app,icon); cache.savePack(et,pack);
        long dpi=cache.configure("icons.a","et-EE,en-US",480,16);
        check(cache.get(dpi,app)==null && cache.pack(dpi)==null);
        cache.put(dpi,app,icon); cache.savePack(dpi,pack);
        long night=cache.configure("icons.a","et-EE,en-US",480,32);
        check(cache.get(night,app)==null && cache.pack(night)==null);
        cache.savePack(night,pack);
        long stock=cache.configure(null,"et-EE,en-US",480,32);
        check(cache.pack(stock)==null);
        cache.savePack(night,pack); cache.put(night,app,icon);
        check(cache.pack(stock)==null && cache.get(stock,app)==null);
        int resolutions=0;
        for (int pass=0;pass<101;pass++)
            for (int task=0;task<30;task++) {
                String k=key(task%2,task,"app"+task,null);
                if (cache.get(stock,k)==null) { resolutions++; cache.put(stock,k,new Object()); }
            }
        check(resolutions==30);
        cache.forget(null);
        long churn=cache.configure(null,"et-EE,en-US",480,32);
        int count=600;
        for(int i=0;i<count;i++) cache.put(churn,key(0,i,"app"+i,null),new Object());
        int retained=0;
        for(int i=0;i<count;i++) if(cache.get(churn,key(0,i,"app"+i,null))!=null) retained++;
        check(retained==45);
        String oldest=key(0,count-retained,"app"+(count-retained),null);
        String next=key(0,count-retained+1,"app"+(count-retained+1),null);
        check(cache.get(churn,oldest)!=null);
        cache.put(churn,"extra",new Object());
        check(cache.get(churn,oldest)!=null && cache.get(churn,next)==null);
        System.out.printf("30 cold resolutions, %d warm hits across two disjoint 15-card panels; %d/%d retained after churn; touched eldest survived%n",3000,retained,count);
        System.out.println("Package update during worker lookup, prefix-collision and user isolation, pack update/removal, locale, density, night mode, and stale pack publication passed");
    }
    public static void main(String[] args) throws Exception { run(); }
}
