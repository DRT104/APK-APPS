package p077t0;

import X.k;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import java.util.Arrays;
import p101z0.m;

/* JADX INFO: renamed from: t0.f, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public class C0499f extends C0494a {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    private final Drawable[] f10643j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final boolean f10644k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private final int f10645l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private final int f10646m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    int f10647n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    int f10648o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    long f10649p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    int[] f10650q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    int[] f10651r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    int f10652s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    boolean[] f10653t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    int f10654u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private m f10655v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private boolean f10656w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private boolean f10657x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private boolean f10658y;

    public C0499f(Drawable[] drawableArr) {
        this(drawableArr, false, -1);
    }

    private void h(Canvas canvas, Drawable drawable, int i3) {
        if (drawable == null || i3 <= 0) {
            return;
        }
        this.f10654u++;
        if (this.f10658y) {
            drawable.mutate();
        }
        drawable.setAlpha(i3);
        this.f10654u--;
        drawable.draw(canvas);
    }

    private void q() {
        if (this.f10656w) {
            this.f10656w = false;
            m mVar = this.f10655v;
            if (mVar != null) {
                mVar.c();
            }
        }
    }

    private void r() {
        int i3;
        if (!this.f10656w && (i3 = this.f10646m) >= 0) {
            boolean[] zArr = this.f10653t;
            if (i3 < zArr.length && zArr[i3]) {
                this.f10656w = true;
                m mVar = this.f10655v;
                if (mVar != null) {
                    mVar.b();
                }
            }
        }
    }

    private void s() {
        if (this.f10657x && this.f10647n == 2 && this.f10653t[this.f10646m]) {
            m mVar = this.f10655v;
            if (mVar != null) {
                mVar.a();
            }
            this.f10657x = false;
        }
    }

    private void t() {
        this.f10647n = 2;
        Arrays.fill(this.f10650q, this.f10645l);
        this.f10650q[0] = 255;
        Arrays.fill(this.f10651r, this.f10645l);
        this.f10651r[0] = 255;
        Arrays.fill(this.f10653t, this.f10644k);
        this.f10653t[0] = true;
    }

    private boolean v(float f3) {
        boolean z3 = true;
        for (int i3 = 0; i3 < this.f10643j.length; i3++) {
            boolean z4 = this.f10653t[i3];
            int i4 = z4 ? 1 : -1;
            int[] iArr = this.f10651r;
            int i5 = (int) (this.f10650q[i3] + (i4 * 255 * f3));
            iArr[i3] = i5;
            if (i5 < 0) {
                iArr[i3] = 0;
            }
            if (iArr[i3] > 255) {
                iArr[i3] = 255;
            }
            if (z4 && iArr[i3] < 255) {
                z3 = false;
            }
            if (!z4 && iArr[i3] > 0) {
                z3 = false;
            }
        }
        return z3;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0057 A[LOOP:0: B:25:0x0052->B:27:0x0057, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:29:0x0074  */
    /* JADX WARN: Code duplicated, block: B:30:0x007b  */
    /* JADX WARN: Code duplicated, block: B:32:0x0072 A[EDGE_INSN: B:32:0x0072->B:28:0x0072 BREAK  A[LOOP:0: B:25:0x0052->B:27:0x0057], SYNTHETIC] */
    @Override // p077t0.C0494a, android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        boolean zV;
        Drawable[] drawableArr;
        int i3 = this.f10647n;
        int i4 = 0;
        boolean z3 = true;
        if (i3 != 0) {
            if (i3 == 1) {
                k.i(this.f10648o > 0);
                zV = v((p() - this.f10649p) / this.f10648o);
                this.f10647n = zV ? 2 : 1;
            }
            while (true) {
                drawableArr = this.f10643j;
                if (i4 < drawableArr.length) {
                    break;
                }
                h(canvas, drawableArr[i4], (int) Math.ceil(((double) (this.f10651r[i4] * this.f10652s)) / 255.0d));
                i4++;
            }
            if (z3) {
                invalidateSelf();
            } else {
                q();
                s();
            }
        }
        System.arraycopy(this.f10651r, 0, this.f10650q, 0, this.f10643j.length);
        this.f10649p = p();
        zV = v(this.f10648o == 0 ? 1.0f : 0.0f);
        r();
        this.f10647n = zV ? 2 : 1;
        z3 = zV;
        while (true) {
            drawableArr = this.f10643j;
            if (i4 < drawableArr.length) {
                break;
                break;
            } else {
                h(canvas, drawableArr[i4], (int) Math.ceil(((double) (this.f10651r[i4] * this.f10652s)) / 255.0d));
                i4++;
            }
        }
        if (z3) {
            invalidateSelf();
        } else {
            q();
            s();
        }
    }

    public void f() {
        this.f10654u++;
    }

    @Override // android.graphics.drawable.Drawable
    public int getAlpha() {
        return this.f10652s;
    }

    public void i() {
        this.f10654u--;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void invalidateSelf() {
        if (this.f10654u == 0) {
            super.invalidateSelf();
        }
    }

    public void j() {
        this.f10647n = 0;
        Arrays.fill(this.f10653t, true);
        invalidateSelf();
    }

    public void k(int i3) {
        this.f10647n = 0;
        this.f10653t[i3] = true;
        invalidateSelf();
    }

    public void l(int i3) {
        this.f10647n = 0;
        this.f10653t[i3] = false;
        invalidateSelf();
    }

    public void m() {
        this.f10647n = 2;
        for (int i3 = 0; i3 < this.f10643j.length; i3++) {
            this.f10651r[i3] = this.f10653t[i3] ? 255 : 0;
        }
        invalidateSelf();
    }

    protected long p() {
        return SystemClock.uptimeMillis();
    }

    @Override // p077t0.C0494a, android.graphics.drawable.Drawable
    public void setAlpha(int i3) {
        if (this.f10652s != i3) {
            this.f10652s = i3;
            invalidateSelf();
        }
    }

    public void u(int i3) {
        this.f10648o = i3;
        if (this.f10647n == 1) {
            this.f10647n = 0;
        }
    }

    public C0499f(Drawable[] drawableArr, boolean z3, int i3) {
        super(drawableArr);
        this.f10658y = true;
        k.j(drawableArr.length >= 1, "At least one layer required!");
        this.f10643j = drawableArr;
        this.f10650q = new int[drawableArr.length];
        this.f10651r = new int[drawableArr.length];
        this.f10652s = 255;
        this.f10653t = new boolean[drawableArr.length];
        this.f10654u = 0;
        this.f10644k = z3;
        this.f10645l = z3 ? 255 : 0;
        this.f10646m = i3;
        t();
    }
}
