package p067q2;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.Shader;

/* JADX INFO: loaded from: classes.dex */
public class p implements a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f10416b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f10417c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public a f10419e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Context f10420f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final RenderNode f10415a = o.a("BlurViewNode");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private float f10418d = 1.0f;

    @Override // p067q2.a
    public Bitmap.Config a() {
        return Bitmap.Config.ARGB_8888;
    }

    @Override // p067q2.a
    public boolean b() {
        return true;
    }

    @Override // p067q2.a
    public float c() {
        return 6.0f;
    }

    @Override // p067q2.a
    public void d(Canvas canvas, Bitmap bitmap) {
        if (canvas.isHardwareAccelerated()) {
            canvas.drawRenderNode(this.f10415a);
            return;
        }
        if (this.f10419e == null) {
            this.f10419e = new q(this.f10420f);
        }
        this.f10419e.e(bitmap, this.f10418d);
        this.f10419e.d(canvas, bitmap);
    }

    @Override // p067q2.a
    public void destroy() {
        this.f10415a.discardDisplayList();
        a aVar = this.f10419e;
        if (aVar != null) {
            aVar.destroy();
        }
    }

    @Override // p067q2.a
    public Bitmap e(Bitmap bitmap, float f3) {
        this.f10418d = f3;
        if (bitmap.getHeight() != this.f10416b || bitmap.getWidth() != this.f10417c) {
            this.f10416b = bitmap.getHeight();
            int width = bitmap.getWidth();
            this.f10417c = width;
            this.f10415a.setPosition(0, 0, width, this.f10416b);
        }
        this.f10415a.beginRecording().drawBitmap(bitmap, 0.0f, 0.0f, (Paint) null);
        this.f10415a.endRecording();
        this.f10415a.setRenderEffect(RenderEffect.createBlurEffect(f3, f3, Shader.TileMode.MIRROR));
        return bitmap;
    }

    void f(Context context) {
        this.f10420f = context;
    }
}
