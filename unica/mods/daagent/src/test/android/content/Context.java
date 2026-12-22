package android.content;
public class Context {
    public final android.app.job.JobScheduler scheduler = new android.app.job.JobScheduler();
    public Context getApplicationContext() { return this; }
    public <T> T getSystemService(Class<T> cls) { return cls.cast(scheduler); }
}
