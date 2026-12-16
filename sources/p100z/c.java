package p100z;

import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected int f11022a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected ByteBuffer f11023b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f11024c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f11025d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    d f11026e = d.a();

    protected int a(int i3) {
        return i3 + this.f11023b.getInt(i3);
    }

    protected int b(int i3) {
        if (i3 < this.f11025d) {
            return this.f11023b.getShort(this.f11024c + i3);
        }
        return 0;
    }

    protected void c(int i3, ByteBuffer byteBuffer) {
        this.f11023b = byteBuffer;
        if (byteBuffer == null) {
            this.f11022a = 0;
            this.f11024c = 0;
            this.f11025d = 0;
        } else {
            this.f11022a = i3;
            int i4 = i3 - byteBuffer.getInt(i3);
            this.f11024c = i4;
            this.f11025d = this.f11023b.getShort(i4);
        }
    }

    protected int d(int i3) {
        int i4 = i3 + this.f11022a;
        return i4 + this.f11023b.getInt(i4) + 4;
    }

    protected int e(int i3) {
        int i4 = i3 + this.f11022a;
        return this.f11023b.getInt(i4 + this.f11023b.getInt(i4));
    }
}
