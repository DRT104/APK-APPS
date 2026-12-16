package p077t0;

import X.k;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;

/* JADX INFO: renamed from: t0.a, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public class C0494a extends Drawable implements Drawable.Callback, E, D {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private E f10622b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Drawable[] f10624d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final InterfaceC0496c[] f10625e;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final C0497d f10623c = new C0497d();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final Rect f10626f = new Rect();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f10627g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f10628h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f10629i = false;

    /* JADX INFO: renamed from: t0.a$a, reason: collision with other inner class name */
    class C0146a implements InterfaceC0496c {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int f10630b;

        C0146a(int i3) {
            this.f10630b = i3;
        }

        @Override // p077t0.InterfaceC0496c
        public Drawable d(Drawable drawable) {
            return C0494a.this.e(this.f10630b, drawable);
        }

        @Override // p077t0.InterfaceC0496c
        public Drawable q() {
            return C0494a.this.b(this.f10630b);
        }
    }

    public C0494a(Drawable[] drawableArr) {
        int i3 = 0;
        k.g(drawableArr);
        this.f10624d = drawableArr;
        while (true) {
            Drawable[] drawableArr2 = this.f10624d;
            if (i3 >= drawableArr2.length) {
                this.f10625e = new InterfaceC0496c[drawableArr2.length];
                return;
            } else {
                C0498e.d(drawableArr2[i3], this, this);
                i3++;
            }
        }
    }

    private InterfaceC0496c a(int i3) {
        return new C0146a(i3);
    }

    public Drawable b(int i3) {
        k.b(Boolean.valueOf(i3 >= 0));
        k.b(Boolean.valueOf(i3 < this.f10624d.length));
        return this.f10624d[i3];
    }

    public InterfaceC0496c c(int i3) {
        k.b(Boolean.valueOf(i3 >= 0));
        k.b(Boolean.valueOf(i3 < this.f10625e.length));
        InterfaceC0496c[] interfaceC0496cArr = this.f10625e;
        if (interfaceC0496cArr[i3] == null) {
            interfaceC0496cArr[i3] = a(i3);
        }
        return this.f10625e[i3];
    }

    public int d() {
        return this.f10624d.length;
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        int i3 = 0;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i3 >= drawableArr.length) {
                return;
            }
            Drawable drawable = drawableArr[i3];
            if (drawable != null) {
                drawable.draw(canvas);
            }
            i3++;
        }
    }

    public Drawable e(int i3, Drawable drawable) {
        k.b(Boolean.valueOf(i3 >= 0));
        k.b(Boolean.valueOf(i3 < this.f10624d.length));
        Drawable drawable2 = this.f10624d[i3];
        if (drawable != drawable2) {
            if (drawable != null && this.f10629i) {
                drawable.mutate();
            }
            C0498e.d(this.f10624d[i3], null, null);
            C0498e.d(drawable, null, null);
            C0498e.e(drawable, this.f10623c);
            C0498e.a(drawable, this);
            C0498e.d(drawable, this, this);
            this.f10628h = false;
            this.f10624d[i3] = drawable;
            invalidateSelf();
        }
        return drawable2;
    }

    @Override // p077t0.E
    public void g(RectF rectF) {
        E e4 = this.f10622b;
        if (e4 != null) {
            e4.g(rectF);
        } else {
            rectF.set(getBounds());
        }
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        int i3 = 0;
        int iMax = -1;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i3 >= drawableArr.length) {
                break;
            }
            Drawable drawable = drawableArr[i3];
            if (drawable != null) {
                iMax = Math.max(iMax, drawable.getIntrinsicHeight());
            }
            i3++;
        }
        if (iMax > 0) {
            return iMax;
        }
        return -1;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        int i3 = 0;
        int iMax = -1;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i3 >= drawableArr.length) {
                break;
            }
            Drawable drawable = drawableArr[i3];
            if (drawable != null) {
                iMax = Math.max(iMax, drawable.getIntrinsicWidth());
            }
            i3++;
        }
        if (iMax > 0) {
            return iMax;
        }
        return -1;
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        if (this.f10624d.length == 0) {
            return -2;
        }
        int i3 = 1;
        int iResolveOpacity = -1;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i3 >= drawableArr.length) {
                return iResolveOpacity;
            }
            Drawable drawable = drawableArr[i3];
            if (drawable != null) {
                iResolveOpacity = Drawable.resolveOpacity(iResolveOpacity, drawable.getOpacity());
            }
            i3++;
        }
    }

    @Override // android.graphics.drawable.Drawable
    public boolean getPadding(Rect rect) {
        int i3 = 0;
        rect.left = 0;
        rect.top = 0;
        rect.right = 0;
        rect.bottom = 0;
        Rect rect2 = this.f10626f;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i3 >= drawableArr.length) {
                return true;
            }
            Drawable drawable = drawableArr[i3];
            if (drawable != null) {
                drawable.getPadding(rect2);
                rect.left = Math.max(rect.left, rect2.left);
                rect.top = Math.max(rect.top, rect2.top);
                rect.right = Math.max(rect.right, rect2.right);
                rect.bottom = Math.max(rect.bottom, rect2.bottom);
            }
            i3++;
        }
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void invalidateDrawable(Drawable drawable) {
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        if (!this.f10628h) {
            this.f10627g = false;
            int i3 = 0;
            while (true) {
                Drawable[] drawableArr = this.f10624d;
                boolean z3 = true;
                if (i3 >= drawableArr.length) {
                    break;
                }
                Drawable drawable = drawableArr[i3];
                boolean z4 = this.f10627g;
                if (drawable == null || !drawable.isStateful()) {
                    z3 = false;
                }
                this.f10627g = z4 | z3;
                i3++;
            }
            this.f10628h = true;
        }
        return this.f10627g;
    }

    @Override // android.graphics.drawable.Drawable
    public Drawable mutate() {
        int i3 = 0;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i3 >= drawableArr.length) {
                this.f10629i = true;
                return this;
            }
            Drawable drawable = drawableArr[i3];
            if (drawable != null) {
                drawable.mutate();
            }
            i3++;
        }
    }

    @Override // p077t0.E
    public void n(Matrix matrix) {
        E e4 = this.f10622b;
        if (e4 != null) {
            e4.n(matrix);
        } else {
            matrix.reset();
        }
    }

    @Override // p077t0.D
    public void o(E e4) {
        this.f10622b = e4;
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
        int i3 = 0;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i3 >= drawableArr.length) {
                return;
            }
            Drawable drawable = drawableArr[i3];
            if (drawable != null) {
                drawable.setBounds(rect);
            }
            i3++;
        }
    }

    @Override // android.graphics.drawable.Drawable
    protected boolean onLevelChange(int i3) {
        int i4 = 0;
        boolean z3 = false;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i4 >= drawableArr.length) {
                return z3;
            }
            Drawable drawable = drawableArr[i4];
            if (drawable != null && drawable.setLevel(i3)) {
                z3 = true;
            }
            i4++;
        }
    }

    @Override // android.graphics.drawable.Drawable
    protected boolean onStateChange(int[] iArr) {
        int i3 = 0;
        boolean z3 = false;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i3 >= drawableArr.length) {
                return z3;
            }
            Drawable drawable = drawableArr[i3];
            if (drawable != null && drawable.setState(iArr)) {
                z3 = true;
            }
            i3++;
        }
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void scheduleDrawable(Drawable drawable, Runnable runnable, long j3) {
        scheduleSelf(runnable, j3);
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i3) {
        this.f10623c.b(i3);
        int i4 = 0;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i4 >= drawableArr.length) {
                return;
            }
            Drawable drawable = drawableArr[i4];
            if (drawable != null) {
                drawable.setAlpha(i3);
            }
            i4++;
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.f10623c.c(colorFilter);
        int i3 = 0;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i3 >= drawableArr.length) {
                return;
            }
            Drawable drawable = drawableArr[i3];
            if (drawable != null) {
                drawable.setColorFilter(colorFilter);
            }
            i3++;
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setDither(boolean z3) {
        this.f10623c.d(z3);
        int i3 = 0;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i3 >= drawableArr.length) {
                return;
            }
            Drawable drawable = drawableArr[i3];
            if (drawable != null) {
                drawable.setDither(z3);
            }
            i3++;
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setFilterBitmap(boolean z3) {
        this.f10623c.e(z3);
        int i3 = 0;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i3 >= drawableArr.length) {
                return;
            }
            Drawable drawable = drawableArr[i3];
            if (drawable != null) {
                drawable.setFilterBitmap(z3);
            }
            i3++;
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setHotspot(float f3, float f4) {
        int i3 = 0;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i3 >= drawableArr.length) {
                return;
            }
            Drawable drawable = drawableArr[i3];
            if (drawable != null) {
                drawable.setHotspot(f3, f4);
            }
            i3++;
        }
    }

    @Override // android.graphics.drawable.Drawable
    public boolean setVisible(boolean z3, boolean z4) {
        boolean visible = super.setVisible(z3, z4);
        int i3 = 0;
        while (true) {
            Drawable[] drawableArr = this.f10624d;
            if (i3 >= drawableArr.length) {
                return visible;
            }
            Drawable drawable = drawableArr[i3];
            if (drawable != null) {
                drawable.setVisible(z3, z4);
            }
            i3++;
        }
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void unscheduleDrawable(Drawable drawable, Runnable runnable) {
        unscheduleSelf(runnable);
    }
}
