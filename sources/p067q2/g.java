package p067q2;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;

/* JADX INFO: loaded from: classes.dex */
public final class g implements b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final p067q2.a f10400b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private d f10401c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Bitmap f10402d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    final View f10403e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f10404f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final ViewGroup f10405g;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f10410l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private Drawable f10411m;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private float f10399a = 16.0f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final int[] f10406h = new int[2];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final int[] f10407i = new int[2];

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    private final ViewTreeObserver.OnPreDrawListener f10408j = new a();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f10409k = true;

    class a implements ViewTreeObserver.OnPreDrawListener {
        a() {
        }

        @Override // android.view.ViewTreeObserver.OnPreDrawListener
        public boolean onPreDraw() {
            g.this.k();
            return true;
        }
    }

    public g(View view, ViewGroup viewGroup, int i3, p067q2.a aVar) {
        this.f10405g = viewGroup;
        this.f10403e = view;
        this.f10404f = i3;
        this.f10400b = aVar;
        if (aVar instanceof p) {
            ((p) aVar).f(view.getContext());
        }
        i(view.getMeasuredWidth(), view.getMeasuredHeight());
    }

    private void h() {
        this.f10402d = this.f10400b.e(this.f10402d, this.f10399a);
        if (this.f10400b.b()) {
            return;
        }
        this.f10401c.setBitmap(this.f10402d);
    }

    private void j() {
        this.f10405g.getLocationOnScreen(this.f10406h);
        this.f10403e.getLocationOnScreen(this.f10407i);
        int[] iArr = this.f10407i;
        int i3 = iArr[0];
        int[] iArr2 = this.f10406h;
        int i4 = i3 - iArr2[0];
        int i5 = iArr[1] - iArr2[1];
        float height = this.f10403e.getHeight() / this.f10402d.getHeight();
        float width = this.f10403e.getWidth() / this.f10402d.getWidth();
        this.f10401c.translate((-i4) / width, (-i5) / height);
        this.f10401c.scale(1.0f / width, 1.0f / height);
    }

    @Override // p067q2.e
    public e a(Drawable drawable) {
        this.f10411m = drawable;
        return this;
    }

    @Override // p067q2.b
    public void b() {
        i(this.f10403e.getMeasuredWidth(), this.f10403e.getMeasuredHeight());
    }

    @Override // p067q2.b
    public boolean c(Canvas canvas) {
        if (this.f10409k && this.f10410l) {
            if (canvas instanceof d) {
                return false;
            }
            float height = this.f10403e.getHeight() / this.f10402d.getHeight();
            float width = this.f10403e.getWidth() / this.f10402d.getWidth();
            canvas.save();
            canvas.scale(width, height);
            this.f10400b.d(canvas, this.f10402d);
            canvas.restore();
            int i3 = this.f10404f;
            if (i3 != 0) {
                canvas.drawColor(i3);
            }
        }
        return true;
    }

    @Override // p067q2.e
    public e d(boolean z3) {
        this.f10409k = z3;
        f(z3);
        this.f10403e.invalidate();
        return this;
    }

    @Override // p067q2.b
    public void destroy() {
        f(false);
        this.f10400b.destroy();
        this.f10410l = false;
    }

    @Override // p067q2.e
    public e e(float f3) {
        this.f10399a = f3;
        return this;
    }

    @Override // p067q2.e
    public e f(boolean z3) {
        this.f10405g.getViewTreeObserver().removeOnPreDrawListener(this.f10408j);
        if (z3) {
            this.f10405g.getViewTreeObserver().addOnPreDrawListener(this.f10408j);
        }
        return this;
    }

    @Override // p067q2.e
    public e g(int i3) {
        if (this.f10404f != i3) {
            this.f10404f = i3;
            this.f10403e.invalidate();
        }
        return this;
    }

    void i(int i3, int i4) {
        f(true);
        r rVar = new r(this.f10400b.c());
        if (rVar.b(i3, i4)) {
            this.f10403e.setWillNotDraw(true);
            return;
        }
        this.f10403e.setWillNotDraw(false);
        r.a aVarD = rVar.d(i3, i4);
        this.f10402d = Bitmap.createBitmap(aVarD.f10428a, aVarD.f10429b, this.f10400b.a());
        this.f10401c = new d(this.f10402d);
        this.f10410l = true;
        k();
    }

    void k() {
        if (this.f10409k && this.f10410l) {
            Drawable drawable = this.f10411m;
            if (drawable == null) {
                this.f10402d.eraseColor(0);
            } else {
                drawable.draw(this.f10401c);
            }
            this.f10401c.save();
            j();
            this.f10405g.draw(this.f10401c);
            this.f10401c.restore();
            h();
        }
    }
}
