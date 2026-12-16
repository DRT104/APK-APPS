package p077t0;

import V0.b;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.BitmapDrawable;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public class k extends n {

    /* JADX INFO: renamed from: K, reason: collision with root package name */
    private static boolean f10672K;

    /* JADX INFO: renamed from: E, reason: collision with root package name */
    private final Paint f10673E;

    /* JADX INFO: renamed from: F, reason: collision with root package name */
    private final Paint f10674F;

    /* JADX INFO: renamed from: G, reason: collision with root package name */
    private final Bitmap f10675G;

    /* JADX INFO: renamed from: H, reason: collision with root package name */
    private WeakReference f10676H;

    /* JADX INFO: renamed from: I, reason: collision with root package name */
    private boolean f10677I;

    /* JADX INFO: renamed from: J, reason: collision with root package name */
    private RectF f10678J;

    public k(Resources resources, Bitmap bitmap, Paint paint, boolean z3) {
        super(new BitmapDrawable(resources, bitmap));
        Paint paint2 = new Paint();
        this.f10673E = paint2;
        Paint paint3 = new Paint(1);
        this.f10674F = paint3;
        this.f10678J = null;
        this.f10675G = bitmap;
        if (paint != null) {
            paint2.set(paint);
        }
        paint2.setFlags(1);
        paint3.setStyle(Paint.Style.STROKE);
        this.f10677I = z3;
    }

    public static boolean k() {
        return f10672K;
    }

    private void l() {
        Shader shader;
        WeakReference weakReference = this.f10676H;
        if (weakReference == null || weakReference.get() != this.f10675G) {
            this.f10676H = new WeakReference(this.f10675G);
            if (this.f10675G != null) {
                Paint paint = this.f10673E;
                Bitmap bitmap = this.f10675G;
                Shader.TileMode tileMode = Shader.TileMode.CLAMP;
                paint.setShader(new BitmapShader(bitmap, tileMode, tileMode));
                this.f10724g = true;
            }
        }
        if (this.f10724g && (shader = this.f10673E.getShader()) != null) {
            shader.setLocalMatrix(this.f10742y);
            this.f10724g = false;
        }
        this.f10673E.setFilterBitmap(b());
    }

    @Override // p077t0.n, android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        if (b.d()) {
            b.a("RoundedBitmapDrawable#draw");
        }
        if (!e()) {
            super.draw(canvas);
            if (b.d()) {
                b.b();
                return;
            }
            return;
        }
        j();
        g();
        l();
        int iSave = canvas.save();
        canvas.concat(this.f10739v);
        if (this.f10677I || this.f10678J == null) {
            canvas.drawPath(this.f10723f, this.f10673E);
        } else {
            int iSave2 = canvas.save();
            canvas.clipRect(this.f10678J);
            canvas.drawPath(this.f10723f, this.f10673E);
            canvas.restoreToCount(iSave2);
        }
        float f3 = this.f10722e;
        if (f3 > 0.0f) {
            this.f10674F.setStrokeWidth(f3);
            this.f10674F.setColor(C0498e.c(this.f10725h, this.f10673E.getAlpha()));
            canvas.drawPath(this.f10726i, this.f10674F);
        }
        canvas.restoreToCount(iSave);
        if (b.d()) {
            b.b();
        }
    }

    @Override // p077t0.n
    boolean e() {
        return super.e() && this.f10675G != null;
    }

    @Override // p077t0.n, p077t0.j
    public void f(boolean z3) {
        this.f10677I = z3;
    }

    @Override // p077t0.n
    protected void j() {
        super.j();
        if (this.f10677I) {
            return;
        }
        if (this.f10678J == null) {
            this.f10678J = new RectF();
        }
        this.f10742y.mapRect(this.f10678J, this.f10732o);
    }

    @Override // p077t0.n, android.graphics.drawable.Drawable
    public void setAlpha(int i3) {
        super.setAlpha(i3);
        if (i3 != this.f10673E.getAlpha()) {
            this.f10673E.setAlpha(i3);
            super.setAlpha(i3);
            invalidateSelf();
        }
    }

    @Override // p077t0.n, android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        super.setColorFilter(colorFilter);
        this.f10673E.setColorFilter(colorFilter);
    }

    public k(Resources resources, Bitmap bitmap, Paint paint) {
        this(resources, bitmap, paint, f10672K);
    }

    public k(Resources resources, Bitmap bitmap) {
        this(resources, bitmap, null);
    }
}
