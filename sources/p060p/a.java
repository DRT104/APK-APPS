package p060p;

import android.graphics.Typeface;
import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final g.c f10218a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Handler f10219b;

    /* JADX INFO: renamed from: p.a$a, reason: collision with other inner class name */
    class RunnableC0138a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g.c f10220b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Typeface f10221c;

        RunnableC0138a(g.c cVar, Typeface typeface) {
            this.f10220b = cVar;
            this.f10221c = typeface;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f10220b.b(this.f10221c);
        }
    }

    class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g.c f10223b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ int f10224c;

        b(g.c cVar, int i3) {
            this.f10223b = cVar;
            this.f10224c = i3;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f10223b.a(this.f10224c);
        }
    }

    a(g.c cVar, Handler handler) {
        this.f10218a = cVar;
        this.f10219b = handler;
    }

    private void a(int i3) {
        this.f10219b.post(new b(this.f10218a, i3));
    }

    private void c(Typeface typeface) {
        this.f10219b.post(new RunnableC0138a(this.f10218a, typeface));
    }

    void b(f.e eVar) {
        if (eVar.a()) {
            c(eVar.f10248a);
        } else {
            a(eVar.f10249b);
        }
    }
}
