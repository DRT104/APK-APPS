package p061p0;

/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f10301a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f10302b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f10303c;

    public d() {
        a();
    }

    public void a() {
        this.f10301a = false;
        this.f10302b = 4;
        c();
    }

    public void b() {
        this.f10303c++;
    }

    public void c() {
        this.f10303c = 0;
    }

    public void d(boolean z3) {
        this.f10301a = z3;
    }

    public boolean e() {
        return this.f10301a && this.f10303c < this.f10302b;
    }
}
