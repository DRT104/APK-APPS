package p067q2;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.renderscript.Allocation;
import android.renderscript.Element;
import android.renderscript.RenderScript;
import android.renderscript.ScriptIntrinsicBlur;

/* JADX INFO: loaded from: classes.dex */
public class q implements a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final RenderScript f10422b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final ScriptIntrinsicBlur f10423c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Allocation f10424d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Paint f10421a = new Paint(2);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f10425e = -1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f10426f = -1;

    public q(Context context) {
        RenderScript renderScriptCreate = RenderScript.create(context);
        this.f10422b = renderScriptCreate;
        this.f10423c = ScriptIntrinsicBlur.create(renderScriptCreate, Element.U8_4(renderScriptCreate));
    }

    private boolean f(Bitmap bitmap) {
        return bitmap.getHeight() == this.f10426f && bitmap.getWidth() == this.f10425e;
    }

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
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, this.f10421a);
    }

    @Override // p067q2.a
    public final void destroy() {
        this.f10423c.destroy();
        this.f10422b.destroy();
        Allocation allocation = this.f10424d;
        if (allocation != null) {
            allocation.destroy();
        }
    }

    @Override // p067q2.a
    public Bitmap e(Bitmap bitmap, float f3) {
        Allocation allocationCreateFromBitmap = Allocation.createFromBitmap(this.f10422b, bitmap);
        if (!f(bitmap)) {
            Allocation allocation = this.f10424d;
            if (allocation != null) {
                allocation.destroy();
            }
            this.f10424d = Allocation.createTyped(this.f10422b, allocationCreateFromBitmap.getType());
            this.f10425e = bitmap.getWidth();
            this.f10426f = bitmap.getHeight();
        }
        this.f10423c.setRadius(f3);
        this.f10423c.setInput(allocationCreateFromBitmap);
        this.f10423c.forEach(this.f10424d);
        this.f10424d.copyTo(bitmap);
        allocationCreateFromBitmap.destroy();
        return bitmap;
    }
}
