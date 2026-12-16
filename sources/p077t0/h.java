package p077t0;

import X.k;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public class h extends C0500g {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Matrix f10663f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Matrix f10664g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f10665h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f10666i;

    public h(Drawable drawable, Matrix matrix) {
        super((Drawable) k.g(drawable));
        this.f10665h = 0;
        this.f10666i = 0;
        this.f10663f = matrix;
    }

    private void x() {
        Drawable current = getCurrent();
        if (current == null) {
            return;
        }
        Rect bounds = getBounds();
        int intrinsicWidth = current.getIntrinsicWidth();
        this.f10665h = intrinsicWidth;
        int intrinsicHeight = current.getIntrinsicHeight();
        this.f10666i = intrinsicHeight;
        if (intrinsicWidth <= 0 || intrinsicHeight <= 0) {
            current.setBounds(bounds);
            this.f10664g = null;
        } else {
            current.setBounds(0, 0, intrinsicWidth, intrinsicHeight);
            this.f10664g = this.f10663f;
        }
    }

    private void y() {
        Drawable current = getCurrent();
        if (current == null) {
            return;
        }
        if (this.f10665h == current.getIntrinsicWidth() && this.f10666i == current.getIntrinsicHeight()) {
            return;
        }
        x();
    }

    @Override // p077t0.C0500g, android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        y();
        if (this.f10664g == null) {
            super.draw(canvas);
            return;
        }
        int iSave = canvas.save();
        canvas.clipRect(getBounds());
        canvas.concat(this.f10664g);
        super.draw(canvas);
        canvas.restoreToCount(iSave);
    }

    @Override // p077t0.C0500g, p077t0.E
    public void n(Matrix matrix) {
        super.n(matrix);
        Matrix matrix2 = this.f10664g;
        if (matrix2 != null) {
            matrix.preConcat(matrix2);
        }
    }

    @Override // p077t0.C0500g, android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
        super.onBoundsChange(rect);
        x();
    }

    @Override // p077t0.C0500g
    public Drawable v(Drawable drawable) {
        Drawable drawableV = super.v(drawable);
        x();
        return drawableV;
    }
}
