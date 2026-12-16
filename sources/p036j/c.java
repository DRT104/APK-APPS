package p036j;

import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public class c extends e {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static volatile c f9534c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final Executor f9535d = new Executor() { // from class: j.a
        @Override // java.util.concurrent.Executor
        public final void execute(Runnable runnable) {
            c.g(runnable);
        }
    };

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final Executor f9536e = new Executor() { // from class: j.b
        @Override // java.util.concurrent.Executor
        public final void execute(Runnable runnable) {
            c.h(runnable);
        }
    };

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private e f9537a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final e f9538b;

    private c() {
        d dVar = new d();
        this.f9538b = dVar;
        this.f9537a = dVar;
    }

    public static c f() {
        if (f9534c != null) {
            return f9534c;
        }
        synchronized (c.class) {
            try {
                if (f9534c == null) {
                    f9534c = new c();
                }
            } catch (Throwable th) {
                throw th;
            }
        }
        return f9534c;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void g(Runnable runnable) {
        f().c(runnable);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void h(Runnable runnable) {
        f().a(runnable);
    }

    @Override // p036j.e
    public void a(Runnable runnable) {
        this.f9537a.a(runnable);
    }

    @Override // p036j.e
    public boolean b() {
        return this.f9537a.b();
    }

    @Override // p036j.e
    public void c(Runnable runnable) {
        this.f9537a.c(runnable);
    }
}
