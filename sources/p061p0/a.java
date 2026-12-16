package p061p0;

import android.os.Looper;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static a f10266a;

    /* JADX INFO: renamed from: p0.a$a, reason: collision with other inner class name */
    public interface InterfaceC0140a {
        void release();
    }

    public static synchronized a b() {
        try {
            if (f10266a == null) {
                f10266a = new b();
            }
        } catch (Throwable th) {
            throw th;
        }
        return f10266a;
    }

    static boolean c() {
        return Looper.getMainLooper().getThread() == Thread.currentThread();
    }

    public abstract void a(InterfaceC0140a interfaceC0140a);

    public abstract void d(InterfaceC0140a interfaceC0140a);
}
