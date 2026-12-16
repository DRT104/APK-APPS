package p029h0;

import X.i;
import X.k;
import X.n;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class f implements n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final List f9468a;

    private class a extends p029h0.a {

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private int f9469h = 0;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private c f9470i = null;

        /* JADX INFO: renamed from: j, reason: collision with root package name */
        private c f9471j = null;

        /* JADX INFO: renamed from: h0.f$a$a, reason: collision with other inner class name */
        private class C0130a implements e {
            @Override // p029h0.e
            public void a(c cVar) {
                if (cVar.d()) {
                    a.this.G(cVar);
                } else if (cVar.e()) {
                    a.this.F(cVar);
                }
            }

            @Override // p029h0.e
            public void b(c cVar) {
                a.this.t(Math.max(a.this.g(), cVar.g()));
            }

            @Override // p029h0.e
            public void c(c cVar) {
                a.this.F(cVar);
            }

            @Override // p029h0.e
            public void d(c cVar) {
            }

            private C0130a() {
            }
        }

        public a() {
            if (I()) {
                return;
            }
            q(new RuntimeException("No data source supplier or supplier returned null."));
        }

        private synchronized boolean A(c cVar) {
            if (!l() && cVar == this.f9470i) {
                this.f9470i = null;
                return true;
            }
            return false;
        }

        private void B(c cVar) {
            if (cVar != null) {
                cVar.close();
            }
        }

        private synchronized c C() {
            return this.f9471j;
        }

        private synchronized n D() {
            if (l() || this.f9469h >= f.this.f9468a.size()) {
                return null;
            }
            List list = f.this.f9468a;
            int i3 = this.f9469h;
            this.f9469h = i3 + 1;
            return (n) list.get(i3);
        }

        private void E(c cVar, boolean z3) {
            c cVar2;
            synchronized (this) {
                if (cVar == this.f9470i && cVar != (cVar2 = this.f9471j)) {
                    if (cVar2 == null || z3) {
                        this.f9471j = cVar;
                    } else {
                        cVar2 = null;
                    }
                    B(cVar2);
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void F(c cVar) {
            if (A(cVar)) {
                if (cVar != C()) {
                    B(cVar);
                }
                if (I()) {
                    return;
                }
                r(cVar.f(), cVar.a());
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void G(c cVar) {
            E(cVar, cVar.e());
            if (cVar == C()) {
                v(null, cVar.e(), cVar.a());
            }
        }

        private synchronized boolean H(c cVar) {
            if (l()) {
                return false;
            }
            this.f9470i = cVar;
            return true;
        }

        private boolean I() {
            n nVarD = D();
            c cVar = nVarD != null ? (c) nVarD.get() : null;
            if (!H(cVar) || cVar == null) {
                B(cVar);
                return false;
            }
            cVar.h(new C0130a(), V.a.b());
            return true;
        }

        @Override // p029h0.a, p029h0.c
        public synchronized Object b() {
            c cVarC;
            cVarC = C();
            return cVarC != null ? cVarC.b() : null;
        }

        @Override // p029h0.a, p029h0.c
        public boolean close() {
            synchronized (this) {
                try {
                    if (!super.close()) {
                        return false;
                    }
                    c cVar = this.f9470i;
                    this.f9470i = null;
                    c cVar2 = this.f9471j;
                    this.f9471j = null;
                    B(cVar2);
                    B(cVar);
                    return true;
                } catch (Throwable th) {
                    throw th;
                }
            }
        }

        @Override // p029h0.a, p029h0.c
        public synchronized boolean d() {
            c cVarC;
            cVarC = C();
            return cVarC != null && cVarC.d();
        }
    }

    private f(List list) {
        k.c(!list.isEmpty(), "List of suppliers is empty!");
        this.f9468a = list;
    }

    public static f b(List list) {
        return new f(list);
    }

    @Override // X.n
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public c get() {
        return new a();
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof f) {
            return i.a(this.f9468a, ((f) obj).f9468a);
        }
        return false;
    }

    public int hashCode() {
        return this.f9468a.hashCode();
    }

    public String toString() {
        return i.b(this).b("list", this.f9468a).toString();
    }
}
