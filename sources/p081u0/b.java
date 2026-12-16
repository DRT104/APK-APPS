package p081u0;

import X.k;
import android.R;
import android.content.res.Resources;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.PointF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import p077t0.r;

/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final r f10811t = r.f10758h;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final r f10812u = r.f10759i;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Resources f10813a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f10814b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private float f10815c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Drawable f10816d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private r f10817e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Drawable f10818f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private r f10819g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Drawable f10820h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private r f10821i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    private Drawable f10822j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private r f10823k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private r f10824l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private Matrix f10825m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private PointF f10826n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private ColorFilter f10827o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private Drawable f10828p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private List f10829q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private Drawable f10830r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private e f10831s;

    public b(Resources resources) {
        this.f10813a = resources;
        t();
    }

    private void K() {
        List list = this.f10829q;
        if (list != null) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                k.g((Drawable) it.next());
            }
        }
    }

    private void t() {
        this.f10814b = 300;
        this.f10815c = 0.0f;
        this.f10816d = null;
        r rVar = f10811t;
        this.f10817e = rVar;
        this.f10818f = null;
        this.f10819g = rVar;
        this.f10820h = null;
        this.f10821i = rVar;
        this.f10822j = null;
        this.f10823k = rVar;
        this.f10824l = f10812u;
        this.f10825m = null;
        this.f10826n = null;
        this.f10827o = null;
        this.f10828p = null;
        this.f10829q = null;
        this.f10830r = null;
        this.f10831s = null;
    }

    public static b u(Resources resources) {
        return new b(resources);
    }

    public b A(r rVar) {
        this.f10821i = rVar;
        return this;
    }

    public b B(Drawable drawable) {
        if (drawable == null) {
            this.f10829q = null;
        } else {
            this.f10829q = Arrays.asList(drawable);
        }
        return this;
    }

    public b C(Drawable drawable) {
        this.f10816d = drawable;
        return this;
    }

    public b D(r rVar) {
        this.f10817e = rVar;
        return this;
    }

    public b E(Drawable drawable) {
        if (drawable == null) {
            this.f10830r = null;
        } else {
            StateListDrawable stateListDrawable = new StateListDrawable();
            stateListDrawable.addState(new int[]{R.attr.state_pressed}, drawable);
            this.f10830r = stateListDrawable;
        }
        return this;
    }

    public b F(Drawable drawable) {
        this.f10822j = drawable;
        return this;
    }

    public b G(r rVar) {
        this.f10823k = rVar;
        return this;
    }

    public b H(Drawable drawable) {
        this.f10818f = drawable;
        return this;
    }

    public b I(r rVar) {
        this.f10819g = rVar;
        return this;
    }

    public b J(e eVar) {
        this.f10831s = eVar;
        return this;
    }

    public a a() {
        K();
        return new a(this);
    }

    public ColorFilter b() {
        return this.f10827o;
    }

    public PointF c() {
        return this.f10826n;
    }

    public r d() {
        return this.f10824l;
    }

    public Drawable e() {
        return this.f10828p;
    }

    public float f() {
        return this.f10815c;
    }

    public int g() {
        return this.f10814b;
    }

    public Drawable h() {
        return this.f10820h;
    }

    public r i() {
        return this.f10821i;
    }

    public List j() {
        return this.f10829q;
    }

    public Drawable k() {
        return this.f10816d;
    }

    public r l() {
        return this.f10817e;
    }

    public Drawable m() {
        return this.f10830r;
    }

    public Drawable n() {
        return this.f10822j;
    }

    public r o() {
        return this.f10823k;
    }

    public Resources p() {
        return this.f10813a;
    }

    public Drawable q() {
        return this.f10818f;
    }

    public r r() {
        return this.f10819g;
    }

    public e s() {
        return this.f10831s;
    }

    public b v(r rVar) {
        this.f10824l = rVar;
        this.f10825m = null;
        return this;
    }

    public b w(Drawable drawable) {
        this.f10828p = drawable;
        return this;
    }

    public b x(float f3) {
        this.f10815c = f3;
        return this;
    }

    public b y(int i3) {
        this.f10814b = i3;
        return this;
    }

    public b z(Drawable drawable) {
        this.f10820h = drawable;
        return this;
    }
}
