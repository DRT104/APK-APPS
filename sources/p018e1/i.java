package p018e1;

import D2.h;
import p002a1.a;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Thread f9370a;

    public final void a() {
        Thread threadCurrentThread = Thread.currentThread();
        if (this.f9370a == null) {
            this.f9370a = threadCurrentThread;
        }
        a.a(h.b(this.f9370a, threadCurrentThread));
    }
}
