package p077t0;

import V0.b;
import X.k;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public abstract class n extends Drawable implements j, D {

    /* JADX INFO: renamed from: D, reason: collision with root package name */
    private E f10718D;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Drawable f10719b;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    float[] f10729l;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    RectF f10734q;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    Matrix f10740w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    Matrix f10741x;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected boolean f10720c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected boolean f10721d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected float f10722e = 0.0f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected final Path f10723f = new Path();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected boolean f10724g = true;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected int f10725h = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected final Path f10726i = new Path();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    private final float[] f10727j = new float[8];

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    final float[] f10728k = new float[8];

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    final RectF f10730m = new RectF();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    final RectF f10731n = new RectF();

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    final RectF f10732o = new RectF();

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    final RectF f10733p = new RectF();

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    final Matrix f10735r = new Matrix();

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    final Matrix f10736s = new Matrix();

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    final Matrix f10737t = new Matrix();

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    final Matrix f10738u = new Matrix();

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    final Matrix f10739v = new Matrix();

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    final Matrix f10742y = new Matrix();

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private float f10743z = 0.0f;

    /* JADX INFO: renamed from: A, reason: collision with root package name */
    private boolean f10715A = false;

    /* JADX INFO: renamed from: B, reason: collision with root package name */
    private boolean f10716B = false;

    /* JADX INFO: renamed from: C, reason: collision with root package name */
    private boolean f10717C = true;

    n(Drawable drawable) {
        this.f10719b = drawable;
    }

    private static Matrix a(Matrix matrix) {
        if (matrix == null) {
            return null;
        }
        return new Matrix(matrix);
    }

    private static boolean d(Matrix matrix, Matrix matrix2) {
        if (matrix == null && matrix2 == null) {
            return true;
        }
        if (matrix == null || matrix2 == null) {
            return false;
        }
        return matrix.equals(matrix2);
    }

    public boolean b() {
        return this.f10716B;
    }

    @Override // p077t0.j
    public void c(int i3, float f3) {
        if (this.f10725h == i3 && this.f10722e == f3) {
            return;
        }
        this.f10725h = i3;
        this.f10722e = f3;
        this.f10717C = true;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void clearColorFilter() {
        this.f10719b.clearColorFilter();
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        if (b.d()) {
            b.a("RoundedDrawable#draw");
        }
        this.f10719b.draw(canvas);
        if (b.d()) {
            b.b();
        }
    }

    boolean e() {
        return this.f10720c || this.f10721d || this.f10722e > 0.0f;
    }

    public void f(boolean z3) {
    }

    protected void g() {
        float[] fArr;
        if (this.f10717C) {
            this.f10726i.reset();
            RectF rectF = this.f10730m;
            float f3 = this.f10722e;
            rectF.inset(f3 / 2.0f, f3 / 2.0f);
            if (this.f10720c) {
                this.f10726i.addCircle(this.f10730m.centerX(), this.f10730m.centerY(), Math.min(this.f10730m.width(), this.f10730m.height()) / 2.0f, Path.Direction.CW);
            } else {
                int i3 = 0;
                while (true) {
                    fArr = this.f10728k;
                    if (i3 >= fArr.length) {
                        break;
                    }
                    fArr[i3] = (this.f10727j[i3] + this.f10743z) - (this.f10722e / 2.0f);
                    i3++;
                }
                this.f10726i.addRoundRect(this.f10730m, fArr, Path.Direction.CW);
            }
            RectF rectF2 = this.f10730m;
            float f4 = this.f10722e;
            rectF2.inset((-f4) / 2.0f, (-f4) / 2.0f);
            this.f10723f.reset();
            float f5 = this.f10743z + (this.f10715A ? this.f10722e : 0.0f);
            this.f10730m.inset(f5, f5);
            if (this.f10720c) {
                this.f10723f.addCircle(this.f10730m.centerX(), this.f10730m.centerY(), Math.min(this.f10730m.width(), this.f10730m.height()) / 2.0f, Path.Direction.CW);
            } else if (this.f10715A) {
                if (this.f10729l == null) {
                    this.f10729l = new float[8];
                }
                for (int i4 = 0; i4 < this.f10728k.length; i4++) {
                    this.f10729l[i4] = this.f10727j[i4] - this.f10722e;
                }
                this.f10723f.addRoundRect(this.f10730m, this.f10729l, Path.Direction.CW);
            } else {
                this.f10723f.addRoundRect(this.f10730m, this.f10727j, Path.Direction.CW);
            }
            float f6 = -f5;
            this.f10730m.inset(f6, f6);
            this.f10723f.setFillType(Path.FillType.WINDING);
            this.f10717C = false;
        }
    }

    @Override // android.graphics.drawable.Drawable
    public int getAlpha() {
        return this.f10719b.getAlpha();
    }

    @Override // android.graphics.drawable.Drawable
    public ColorFilter getColorFilter() {
        return this.f10719b.getColorFilter();
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return this.f10719b.getIntrinsicHeight();
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return this.f10719b.getIntrinsicWidth();
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return this.f10719b.getOpacity();
    }

    @Override // p077t0.j
    public void h(boolean z3) {
        this.f10720c = z3;
        this.f10717C = true;
        invalidateSelf();
    }

    @Override // p077t0.j
    public void i(float f3) {
        if (this.f10743z != f3) {
            this.f10743z = f3;
            this.f10717C = true;
            invalidateSelf();
        }
    }

    protected void j() {
        Matrix matrix;
        Matrix matrix2;
        E e4 = this.f10718D;
        if (e4 != null) {
            e4.n(this.f10737t);
            this.f10718D.g(this.f10730m);
        } else {
            this.f10737t.reset();
            this.f10730m.set(getBounds());
        }
        this.f10732o.set(0.0f, 0.0f, getIntrinsicWidth(), getIntrinsicHeight());
        this.f10733p.set(this.f10719b.getBounds());
        Matrix matrix3 = this.f10735r;
        RectF rectF = this.f10732o;
        RectF rectF2 = this.f10733p;
        Matrix.ScaleToFit scaleToFit = Matrix.ScaleToFit.FILL;
        matrix3.setRectToRect(rectF, rectF2, scaleToFit);
        if (this.f10715A) {
            RectF rectF3 = this.f10734q;
            if (rectF3 == null) {
                this.f10734q = new RectF(this.f10730m);
            } else {
                rectF3.set(this.f10730m);
            }
            RectF rectF4 = this.f10734q;
            float f3 = this.f10722e;
            rectF4.inset(f3, f3);
            if (this.f10740w == null) {
                this.f10740w = new Matrix();
            }
            this.f10740w.setRectToRect(this.f10730m, this.f10734q, scaleToFit);
        } else {
            Matrix matrix4 = this.f10740w;
            if (matrix4 != null) {
                matrix4.reset();
            }
        }
        if (!this.f10737t.equals(this.f10738u) || !this.f10735r.equals(this.f10736s) || ((matrix2 = this.f10740w) != null && !d(matrix2, this.f10741x))) {
            this.f10724g = true;
            this.f10737t.invert(this.f10739v);
            this.f10742y.set(this.f10737t);
            if (this.f10715A && (matrix = this.f10740w) != null) {
                this.f10742y.postConcat(matrix);
            }
            this.f10742y.preConcat(this.f10735r);
            this.f10738u.set(this.f10737t);
            this.f10736s.set(this.f10735r);
            if (this.f10715A) {
                Matrix matrix5 = this.f10741x;
                if (matrix5 == null) {
                    this.f10741x = a(this.f10740w);
                } else {
                    matrix5.set(this.f10740w);
                }
            } else {
                Matrix matrix6 = this.f10741x;
                if (matrix6 != null) {
                    matrix6.reset();
                }
            }
        }
        if (this.f10730m.equals(this.f10731n)) {
            return;
        }
        this.f10717C = true;
        this.f10731n.set(this.f10730m);
    }

    @Override // p077t0.j
    public void m(float f3) {
        k.i(f3 >= 0.0f);
        Arrays.fill(this.f10727j, f3);
        this.f10721d = f3 != 0.0f;
        this.f10717C = true;
        invalidateSelf();
    }

    @Override // p077t0.D
    public void o(E e4) {
        this.f10718D = e4;
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
        this.f10719b.setBounds(rect);
    }

    @Override // p077t0.j
    public void p(boolean z3) {
        if (this.f10716B != z3) {
            this.f10716B = z3;
            invalidateSelf();
        }
    }

    @Override // p077t0.j
    public void s(boolean z3) {
        if (this.f10715A != z3) {
            this.f10715A = z3;
            this.f10717C = true;
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i3) {
        this.f10719b.setAlpha(i3);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(int i3, PorterDuff.Mode mode) {
        this.f10719b.setColorFilter(i3, mode);
    }

    @Override // p077t0.j
    public void t(float[] fArr) {
        if (fArr == null) {
            Arrays.fill(this.f10727j, 0.0f);
            this.f10721d = false;
        } else {
            k.c(fArr.length == 8, "radii should have exactly 8 values");
            System.arraycopy(fArr, 0, this.f10727j, 0, 8);
            this.f10721d = false;
            for (int i3 = 0; i3 < 8; i3++) {
                this.f10721d |= fArr[i3] > 0.0f;
            }
        }
        this.f10717C = true;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.f10719b.setColorFilter(colorFilter);
    }
}
