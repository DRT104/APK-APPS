package p101z0;

import D2.h;
import p075s2.AbstractC0492n;

/* JADX INFO: loaded from: classes.dex */
public final class j extends h {

    /* JADX INFO: renamed from: A, reason: collision with root package name */
    private long f11124A;

    /* JADX INFO: renamed from: B, reason: collision with root package name */
    private long f11125B;

    /* JADX INFO: renamed from: C, reason: collision with root package name */
    private long f11126C;

    /* JADX INFO: renamed from: D, reason: collision with root package name */
    private boolean f11127D;

    /* JADX INFO: renamed from: E, reason: collision with root package name */
    private int f11128E;

    /* JADX INFO: renamed from: F, reason: collision with root package name */
    private int f11129F;

    /* JADX INFO: renamed from: G, reason: collision with root package name */
    private Throwable f11130G;

    /* JADX INFO: renamed from: H, reason: collision with root package name */
    private e f11131H;

    /* JADX INFO: renamed from: I, reason: collision with root package name */
    private n f11132I;

    /* JADX INFO: renamed from: J, reason: collision with root package name */
    private long f11133J;

    /* JADX INFO: renamed from: K, reason: collision with root package name */
    private long f11134K;

    /* JADX INFO: renamed from: L, reason: collision with root package name */
    private c f11135L;

    /* JADX INFO: renamed from: M, reason: collision with root package name */
    private b.a f11136M;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private String f11137s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private String f11138t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    private Object f11139u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private Object f11140v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private Object f11141w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private long f11142x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private long f11143y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private long f11144z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(k kVar) {
        super(kVar);
        h.f(kVar, "infra");
        this.f11142x = -1L;
        this.f11143y = -1L;
        this.f11144z = -1L;
        this.f11124A = -1L;
        this.f11125B = -1L;
        this.f11126C = -1L;
        this.f11128E = -1;
        this.f11129F = -1;
        this.f11131H = e.UNKNOWN;
        this.f11132I = n.UNKNOWN;
        this.f11133J = -1L;
        this.f11134K = -1L;
    }

    public final void A(long j3) {
        this.f11144z = j3;
    }

    public final void B(String str) {
        this.f11137s = str;
    }

    public final void C(long j3) {
        this.f11143y = j3;
    }

    public final void D(long j3) {
        this.f11142x = j3;
    }

    public final void E(Throwable th) {
        this.f11130G = th;
    }

    public final void F(b.a aVar) {
        this.f11136M = aVar;
    }

    public final void G(Object obj) {
        this.f11141w = obj;
    }

    public final void H(e eVar) {
        h.f(eVar, "<set-?>");
        this.f11131H = eVar;
    }

    public final void I(Object obj) {
        this.f11139u = obj;
    }

    public final void J(long j3) {
        this.f11126C = j3;
    }

    public final void K(long j3) {
        this.f11125B = j3;
    }

    public final void L(long j3) {
        this.f11134K = j3;
    }

    public final void M(int i3) {
        this.f11129F = i3;
    }

    public final void N(int i3) {
        this.f11128E = i3;
    }

    public final void O(boolean z3) {
        this.f11127D = z3;
    }

    public final void P(String str) {
        this.f11138t = str;
    }

    public final void Q(long j3) {
        this.f11133J = j3;
    }

    public final void R(boolean z3) {
        this.f11132I = z3 ? n.VISIBLE : n.INVISIBLE;
    }

    public final f S() {
        return new f(j(), this.f11137s, this.f11138t, this.f11139u, this.f11140v, this.f11141w, this.f11142x, this.f11143y, this.f11144z, this.f11124A, this.f11125B, this.f11126C, f(), n(), this.f11127D, this.f11128E, this.f11129F, this.f11130G, this.f11132I, this.f11133J, this.f11134K, this.f11135L, this.f11136M, a(), o(), c(), d(), b(), r(), q(), l(), p(), AbstractC0492n.e0(k()), m(), h(), i(), g(), e());
    }

    public final void w() {
        this.f11138t = null;
        this.f11139u = null;
        this.f11140v = null;
        this.f11141w = null;
        this.f11127D = false;
        this.f11128E = -1;
        this.f11129F = -1;
        this.f11130G = null;
        this.f11131H = e.UNKNOWN;
        this.f11132I = n.UNKNOWN;
        this.f11135L = null;
        this.f11136M = null;
        x();
        s();
    }

    public final void x() {
        this.f11125B = -1L;
        this.f11126C = -1L;
        this.f11142x = -1L;
        this.f11144z = -1L;
        this.f11124A = -1L;
        this.f11133J = -1L;
        this.f11134K = -1L;
        k().clear();
        u(false);
        t(null);
        v(null);
    }

    public final void y(Object obj) {
        this.f11140v = obj;
    }

    public final void z(long j3) {
        this.f11124A = j3;
    }
}
