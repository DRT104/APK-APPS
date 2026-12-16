package p077t0;

import X.k;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class l extends Drawable implements j {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final float[] f10679b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final float[] f10680c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    float[] f10681d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    final Paint f10682e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f10683f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private float f10684g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private float f10685h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f10686i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    private boolean f10687j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f10688k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    final Path f10689l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    final Path f10690m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private int f10691n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private final RectF f10692o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private int f10693p;

    public l(int i3) {
        this.f10679b = new float[8];
        this.f10680c = new float[8];
        this.f10682e = new Paint(1);
        this.f10683f = false;
        this.f10684g = 0.0f;
        this.f10685h = 0.0f;
        this.f10686i = 0;
        this.f10687j = false;
        this.f10688k = false;
        this.f10689l = new Path();
        this.f10690m = new Path();
        this.f10691n = 0;
        this.f10692o = new RectF();
        this.f10693p = 255;
        d(i3);
    }

    public static l a(ColorDrawable colorDrawable) {
        return new l(colorDrawable.getColor());
    }

    private void e() {
        float[] fArr;
        float[] fArr2;
        this.f10689l.reset();
        this.f10690m.reset();
        this.f10692o.set(getBounds());
        RectF rectF = this.f10692o;
        float f3 = this.f10684g;
        rectF.inset(f3 / 2.0f, f3 / 2.0f);
        int i3 = 0;
        if (this.f10683f) {
            this.f10690m.addCircle(this.f10692o.centerX(), this.f10692o.centerY(), Math.min(this.f10692o.width(), this.f10692o.height()) / 2.0f, Path.Direction.CW);
        } else {
            int i4 = 0;
            while (true) {
                fArr = this.f10680c;
                if (i4 >= fArr.length) {
                    break;
                }
                fArr[i4] = (this.f10679b[i4] + this.f10685h) - (this.f10684g / 2.0f);
                i4++;
            }
            this.f10690m.addRoundRect(this.f10692o, fArr, Path.Direction.CW);
        }
        RectF rectF2 = this.f10692o;
        float f4 = this.f10684g;
        rectF2.inset((-f4) / 2.0f, (-f4) / 2.0f);
        float f5 = this.f10685h + (this.f10687j ? this.f10684g : 0.0f);
        this.f10692o.inset(f5, f5);
        if (this.f10683f) {
            this.f10689l.addCircle(this.f10692o.centerX(), this.f10692o.centerY(), Math.min(this.f10692o.width(), this.f10692o.height()) / 2.0f, Path.Direction.CW);
        } else if (this.f10687j) {
            if (this.f10681d == null) {
                this.f10681d = new float[8];
            }
            while (true) {
                fArr2 = this.f10681d;
                if (i3 >= fArr2.length) {
                    break;
                }
                fArr2[i3] = this.f10679b[i3] - this.f10684g;
                i3++;
            }
            this.f10689l.addRoundRect(this.f10692o, fArr2, Path.Direction.CW);
        } else {
            this.f10689l.addRoundRect(this.f10692o, this.f10679b, Path.Direction.CW);
        }
        float f6 = -f5;
        this.f10692o.inset(f6, f6);
    }

    public boolean b() {
        return this.f10688k;
    }

    @Override // p077t0.j
    public void c(int i3, float f3) {
        if (this.f10686i != i3) {
            this.f10686i = i3;
            invalidateSelf();
        }
        if (this.f10684g != f3) {
            this.f10684g = f3;
            e();
            invalidateSelf();
        }
    }

    public void d(int i3) {
        if (this.f10691n != i3) {
            this.f10691n = i3;
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        this.f10682e.setColor(C0498e.c(this.f10691n, this.f10693p));
        this.f10682e.setStyle(Paint.Style.FILL);
        this.f10682e.setFilterBitmap(b());
        canvas.drawPath(this.f10689l, this.f10682e);
        if (this.f10684g != 0.0f) {
            this.f10682e.setColor(C0498e.c(this.f10686i, this.f10693p));
            this.f10682e.setStyle(Paint.Style.STROKE);
            this.f10682e.setStrokeWidth(this.f10684g);
            canvas.drawPath(this.f10690m, this.f10682e);
        }
    }

    @Override // p077t0.j
    public void f(boolean z3) {
    }

    @Override // android.graphics.drawable.Drawable
    public int getAlpha() {
        return this.f10693p;
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return C0498e.b(C0498e.c(this.f10691n, this.f10693p));
    }

    @Override // p077t0.j
    public void h(boolean z3) {
        this.f10683f = z3;
        e();
        invalidateSelf();
    }

    @Override // p077t0.j
    public void i(float f3) {
        if (this.f10685h != f3) {
            this.f10685h = f3;
            e();
            invalidateSelf();
        }
    }

    @Override // p077t0.j
    public void m(float f3) {
        k.c(f3 >= 0.0f, "radius should be non negative");
        Arrays.fill(this.f10679b, f3);
        e();
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
        super.onBoundsChange(rect);
        e();
    }

    @Override // p077t0.j
    public void p(boolean z3) {
        if (this.f10688k != z3) {
            this.f10688k = z3;
            invalidateSelf();
        }
    }

    @Override // p077t0.j
    public void s(boolean z3) {
        if (this.f10687j != z3) {
            this.f10687j = z3;
            e();
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i3) {
        if (i3 != this.f10693p) {
            this.f10693p = i3;
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
    }

    @Override // p077t0.j
    public void t(float[] fArr) {
        if (fArr == null) {
            Arrays.fill(this.f10679b, 0.0f);
        } else {
            k.c(fArr.length == 8, "radii should have exactly 8 values");
            System.arraycopy(fArr, 0, this.f10679b, 0, 8);
        }
        e();
        invalidateSelf();
    }

    public l(float[] fArr, int i3) {
        this(i3);
        t(fArr);
    }

    public l(float f3, int i3) {
        this(i3);
        m(f3);
    }
}
