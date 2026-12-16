package p077t0;

import X.k;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class m extends C0500g implements j {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    b f10694f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final RectF f10695g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private RectF f10696h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Matrix f10697i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    private final float[] f10698j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    final float[] f10699k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    final Paint f10700l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f10701m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private float f10702n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private int f10703o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private int f10704p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private float f10705q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f10706r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f10707s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private final Path f10708t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    private final Path f10709u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private final RectF f10710v;

    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f10711a;

        static {
            int[] iArr = new int[b.values().length];
            f10711a = iArr;
            try {
                iArr[b.CLIPPING.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f10711a[b.OVERLAY_COLOR.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public enum b {
        OVERLAY_COLOR,
        CLIPPING
    }

    public m(Drawable drawable) {
        super((Drawable) k.g(drawable));
        this.f10694f = b.OVERLAY_COLOR;
        this.f10695g = new RectF();
        this.f10698j = new float[8];
        this.f10699k = new float[8];
        this.f10700l = new Paint(1);
        this.f10701m = false;
        this.f10702n = 0.0f;
        this.f10703o = 0;
        this.f10704p = 0;
        this.f10705q = 0.0f;
        this.f10706r = false;
        this.f10707s = false;
        this.f10708t = new Path();
        this.f10709u = new Path();
        this.f10710v = new RectF();
    }

    private void z() {
        float[] fArr;
        this.f10708t.reset();
        this.f10709u.reset();
        this.f10710v.set(getBounds());
        RectF rectF = this.f10710v;
        float f3 = this.f10705q;
        rectF.inset(f3, f3);
        if (this.f10694f == b.OVERLAY_COLOR) {
            this.f10708t.addRect(this.f10710v, Path.Direction.CW);
        }
        if (this.f10701m) {
            this.f10708t.addCircle(this.f10710v.centerX(), this.f10710v.centerY(), Math.min(this.f10710v.width(), this.f10710v.height()) / 2.0f, Path.Direction.CW);
        } else {
            this.f10708t.addRoundRect(this.f10710v, this.f10698j, Path.Direction.CW);
        }
        RectF rectF2 = this.f10710v;
        float f4 = this.f10705q;
        rectF2.inset(-f4, -f4);
        RectF rectF3 = this.f10710v;
        float f5 = this.f10702n;
        rectF3.inset(f5 / 2.0f, f5 / 2.0f);
        if (this.f10701m) {
            this.f10709u.addCircle(this.f10710v.centerX(), this.f10710v.centerY(), Math.min(this.f10710v.width(), this.f10710v.height()) / 2.0f, Path.Direction.CW);
        } else {
            int i3 = 0;
            while (true) {
                fArr = this.f10699k;
                if (i3 >= fArr.length) {
                    break;
                }
                fArr[i3] = (this.f10698j[i3] + this.f10705q) - (this.f10702n / 2.0f);
                i3++;
            }
            this.f10709u.addRoundRect(this.f10710v, fArr, Path.Direction.CW);
        }
        RectF rectF4 = this.f10710v;
        float f6 = this.f10702n;
        rectF4.inset((-f6) / 2.0f, (-f6) / 2.0f);
    }

    @Override // p077t0.j
    public void c(int i3, float f3) {
        this.f10703o = i3;
        this.f10702n = f3;
        z();
        invalidateSelf();
    }

    @Override // p077t0.C0500g, android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        this.f10695g.set(getBounds());
        int i3 = a.f10711a[this.f10694f.ordinal()];
        if (i3 == 1) {
            int iSave = canvas.save();
            canvas.clipPath(this.f10708t);
            super.draw(canvas);
            canvas.restoreToCount(iSave);
        } else if (i3 == 2) {
            if (this.f10706r) {
                RectF rectF = this.f10696h;
                if (rectF == null) {
                    this.f10696h = new RectF(this.f10695g);
                    this.f10697i = new Matrix();
                } else {
                    rectF.set(this.f10695g);
                }
                RectF rectF2 = this.f10696h;
                float f3 = this.f10702n;
                rectF2.inset(f3, f3);
                Matrix matrix = this.f10697i;
                if (matrix != null) {
                    matrix.setRectToRect(this.f10695g, this.f10696h, Matrix.ScaleToFit.FILL);
                }
                int iSave2 = canvas.save();
                canvas.clipRect(this.f10695g);
                canvas.concat(this.f10697i);
                super.draw(canvas);
                canvas.restoreToCount(iSave2);
            } else {
                super.draw(canvas);
            }
            this.f10700l.setStyle(Paint.Style.FILL);
            this.f10700l.setColor(this.f10704p);
            this.f10700l.setStrokeWidth(0.0f);
            this.f10700l.setFilterBitmap(x());
            this.f10708t.setFillType(Path.FillType.EVEN_ODD);
            canvas.drawPath(this.f10708t, this.f10700l);
            if (this.f10701m) {
                float fWidth = ((this.f10695g.width() - this.f10695g.height()) + this.f10702n) / 2.0f;
                float fHeight = ((this.f10695g.height() - this.f10695g.width()) + this.f10702n) / 2.0f;
                if (fWidth > 0.0f) {
                    RectF rectF3 = this.f10695g;
                    float f4 = rectF3.left;
                    canvas.drawRect(f4, rectF3.top, f4 + fWidth, rectF3.bottom, this.f10700l);
                    RectF rectF4 = this.f10695g;
                    float f5 = rectF4.right;
                    canvas.drawRect(f5 - fWidth, rectF4.top, f5, rectF4.bottom, this.f10700l);
                }
                if (fHeight > 0.0f) {
                    RectF rectF5 = this.f10695g;
                    float f6 = rectF5.left;
                    float f7 = rectF5.top;
                    canvas.drawRect(f6, f7, rectF5.right, f7 + fHeight, this.f10700l);
                    RectF rectF6 = this.f10695g;
                    float f8 = rectF6.left;
                    float f9 = rectF6.bottom;
                    canvas.drawRect(f8, f9 - fHeight, rectF6.right, f9, this.f10700l);
                }
            }
        }
        if (this.f10703o != 0) {
            this.f10700l.setStyle(Paint.Style.STROKE);
            this.f10700l.setColor(this.f10703o);
            this.f10700l.setStrokeWidth(this.f10702n);
            this.f10708t.setFillType(Path.FillType.EVEN_ODD);
            canvas.drawPath(this.f10709u, this.f10700l);
        }
    }

    @Override // p077t0.j
    public void f(boolean z3) {
    }

    @Override // p077t0.j
    public void h(boolean z3) {
        this.f10701m = z3;
        z();
        invalidateSelf();
    }

    @Override // p077t0.j
    public void i(float f3) {
        this.f10705q = f3;
        z();
        invalidateSelf();
    }

    @Override // p077t0.j
    public void m(float f3) {
        Arrays.fill(this.f10698j, f3);
        z();
        invalidateSelf();
    }

    @Override // p077t0.C0500g, android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
        super.onBoundsChange(rect);
        z();
    }

    @Override // p077t0.j
    public void p(boolean z3) {
        if (this.f10707s != z3) {
            this.f10707s = z3;
            invalidateSelf();
        }
    }

    @Override // p077t0.j
    public void s(boolean z3) {
        this.f10706r = z3;
        z();
        invalidateSelf();
    }

    @Override // p077t0.j
    public void t(float[] fArr) {
        if (fArr == null) {
            Arrays.fill(this.f10698j, 0.0f);
        } else {
            k.c(fArr.length == 8, "radii should have exactly 8 values");
            System.arraycopy(fArr, 0, this.f10698j, 0, 8);
        }
        z();
        invalidateSelf();
    }

    public boolean x() {
        return this.f10707s;
    }

    public void y(int i3) {
        this.f10704p = i3;
        invalidateSelf();
    }
}
