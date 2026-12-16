package p061p0;

import android.os.Handler;
import android.os.Looper;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
class b extends p061p0.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Object f10267b = new Object();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final Runnable f10271f = new a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private ArrayList f10269d = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private ArrayList f10270e = new ArrayList();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Handler f10268c = new Handler(Looper.getMainLooper());

    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (b.this.f10267b) {
                ArrayList arrayList = b.this.f10270e;
                b bVar = b.this;
                bVar.f10270e = bVar.f10269d;
                b.this.f10269d = arrayList;
            }
            int size = b.this.f10270e.size();
            for (int i3 = 0; i3 < size; i3++) {
                ((p061p0.a.InterfaceC0140a) b.this.f10270e.get(i3)).release();
            }
            b.this.f10270e.clear();
        }
    }

    @Override // p061p0.a
    public void a(p061p0.a.InterfaceC0140a interfaceC0140a) {
        synchronized (this.f10267b) {
            this.f10269d.remove(interfaceC0140a);
        }
    }

    @Override // p061p0.a
    public void d(p061p0.a.InterfaceC0140a interfaceC0140a) {
        if (!p061p0.a.c()) {
            interfaceC0140a.release();
            return;
        }
        synchronized (this.f10267b) {
            try {
                if (this.f10269d.contains(interfaceC0140a)) {
                    return;
                }
                this.f10269d.add(interfaceC0140a);
                boolean z3 = true;
                if (this.f10269d.size() != 1) {
                    z3 = false;
                }
                if (z3) {
                    this.f10268c.post(this.f10271f);
                }
            } catch (Throwable th) {
                throw th;
            }
        }
    }
}
