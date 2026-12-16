package p065q0;

import X.i;
import X.k;
import X.n;
import android.content.Context;
import android.graphics.drawable.Animatable;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Set;
import java.util.concurrent.atomic.AtomicLong;
import p029h0.f;
import p029h0.h;
import p089w0.d;

/* JADX INFO: loaded from: classes.dex */
public abstract class b implements d {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final d f10363q = new a();

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final NullPointerException f10364r = new NullPointerException("No image request was specified!");

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private static final AtomicLong f10365s = new AtomicLong();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f10366a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Set f10367b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Set f10368c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Object f10369d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Object f10370e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Object f10371f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Object[] f10372g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f10373h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private n f10374i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    private d f10375j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f10376k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f10377l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f10378m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private boolean f10379n = false;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private String f10380o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private p089w0.a f10381p;

    class a extends p065q0.c {
        a() {
        }

        @Override // p065q0.c, p065q0.d
        public void k(String str, Object obj, Animatable animatable) {
            if (animatable != null) {
                animatable.start();
            }
        }
    }

    /* JADX INFO: renamed from: q0.b$b, reason: collision with other inner class name */
    class C0142b implements n {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ p089w0.a f10382a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f10383b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Object f10384c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ Object f10385d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final /* synthetic */ c f10386e;

        C0142b(p089w0.a aVar, String str, Object obj, Object obj2, c cVar) {
            this.f10382a = aVar;
            this.f10383b = str;
            this.f10384c = obj;
            this.f10385d = obj2;
            this.f10386e = cVar;
        }

        @Override // X.n
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public p029h0.c get() {
            return b.this.j(this.f10382a, this.f10383b, this.f10384c, this.f10385d, this.f10386e);
        }

        public String toString() {
            return i.b(this).b("request", this.f10384c.toString()).toString();
        }
    }

    public enum c {
        FULL_FETCH,
        DISK_CACHE,
        BITMAP_MEMORY_CACHE
    }

    protected b(Context context, Set set, Set set2) {
        this.f10366a = context;
        this.f10367b = set;
        this.f10368c = set2;
        t();
    }

    protected static String f() {
        return String.valueOf(f10365s.getAndIncrement());
    }

    private void t() {
        this.f10369d = null;
        this.f10370e = null;
        this.f10371f = null;
        this.f10372g = null;
        this.f10373h = true;
        this.f10375j = null;
        this.f10376k = false;
        this.f10377l = false;
        this.f10379n = false;
        this.f10381p = null;
        this.f10380o = null;
    }

    public b A() {
        t();
        return s();
    }

    public b B(boolean z3) {
        this.f10377l = z3;
        return s();
    }

    public b C(Object obj) {
        this.f10369d = obj;
        return s();
    }

    public b D(d dVar) {
        this.f10375j = dVar;
        return s();
    }

    public b E(Object obj) {
        this.f10370e = obj;
        return s();
    }

    public b F(Object obj) {
        this.f10371f = obj;
        return s();
    }

    @Override // p089w0.d
    /* JADX INFO: renamed from: G, reason: merged with bridge method [inline-methods] */
    public b b(p089w0.a aVar) {
        this.f10381p = aVar;
        return s();
    }

    protected void H() {
        boolean z3 = true;
        k.j(this.f10372g == null || this.f10370e == null, "Cannot specify both ImageRequest and FirstAvailableImageRequests!");
        if (this.f10374i != null && (this.f10372g != null || this.f10370e != null || this.f10371f != null)) {
            z3 = false;
        }
        k.j(z3, "Cannot specify DataSourceSupplier with other ImageRequests! Use one or the other.");
    }

    @Override // p089w0.d
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public p065q0.a a() {
        Object obj;
        H();
        if (this.f10370e == null && this.f10372g == null && (obj = this.f10371f) != null) {
            this.f10370e = obj;
            this.f10371f = null;
        }
        return e();
    }

    protected p065q0.a e() {
        if (V0.b.d()) {
            V0.b.a("AbstractDraweeControllerBuilder#buildController");
        }
        p065q0.a aVarY = y();
        aVarY.d0(u());
        aVarY.e0(r());
        aVarY.Z(h());
        i();
        aVarY.b0(null);
        x(aVarY);
        v(aVarY);
        if (V0.b.d()) {
            V0.b.b();
        }
        return aVarY;
    }

    public Object g() {
        return this.f10369d;
    }

    public String h() {
        return this.f10380o;
    }

    public e i() {
        return null;
    }

    protected abstract p029h0.c j(p089w0.a aVar, String str, Object obj, Object obj2, c cVar);

    protected n k(p089w0.a aVar, String str, Object obj) {
        return l(aVar, str, obj, c.FULL_FETCH);
    }

    protected n l(p089w0.a aVar, String str, Object obj, c cVar) {
        return new C0142b(aVar, str, obj, g(), cVar);
    }

    protected n m(p089w0.a aVar, String str, Object[] objArr, boolean z3) {
        ArrayList arrayList = new ArrayList(objArr.length * 2);
        if (z3) {
            for (Object obj : objArr) {
                arrayList.add(l(aVar, str, obj, c.BITMAP_MEMORY_CACHE));
            }
        }
        for (Object obj2 : objArr) {
            arrayList.add(k(aVar, str, obj2));
        }
        return f.b(arrayList);
    }

    public Object[] n() {
        return this.f10372g;
    }

    public Object o() {
        return this.f10370e;
    }

    public Object p() {
        return this.f10371f;
    }

    public p089w0.a q() {
        return this.f10381p;
    }

    public boolean r() {
        return this.f10378m;
    }

    protected final b s() {
        return this;
    }

    public boolean u() {
        return this.f10379n;
    }

    protected void v(p065q0.a aVar) {
        Set set = this.f10367b;
        if (set != null) {
            Iterator it = set.iterator();
            while (it.hasNext()) {
                aVar.j((d) it.next());
            }
        }
        Set set2 = this.f10368c;
        if (set2 != null) {
            Iterator it2 = set2.iterator();
            while (it2.hasNext()) {
                aVar.k((p101z0.b) it2.next());
            }
        }
        d dVar = this.f10375j;
        if (dVar != null) {
            aVar.j(dVar);
        }
        if (this.f10377l) {
            aVar.j(f10363q);
        }
    }

    protected void w(p065q0.a aVar) {
        if (aVar.u() == null) {
            aVar.c0(p085v0.a.c(this.f10366a));
        }
    }

    protected void x(p065q0.a aVar) {
        if (this.f10376k) {
            aVar.A().d(this.f10376k);
            w(aVar);
        }
    }

    protected abstract p065q0.a y();

    protected n z(p089w0.a aVar, String str) {
        n nVarM;
        n nVar = this.f10374i;
        if (nVar != null) {
            return nVar;
        }
        Object obj = this.f10370e;
        if (obj != null) {
            nVarM = k(aVar, str, obj);
        } else {
            Object[] objArr = this.f10372g;
            nVarM = objArr != null ? m(aVar, str, objArr, this.f10373h) : null;
        }
        if (nVarM != null && this.f10371f != null) {
            ArrayList arrayList = new ArrayList(2);
            arrayList.add(nVarM);
            arrayList.add(k(aVar, str, this.f10371f));
            nVarM = h.c(arrayList, false);
        }
        return nVarM == null ? p029h0.d.a(f10364r) : nVarM;
    }
}
