package p081u0;

import X.k;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private a f10834a = a.BITMAP_ONLY;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private boolean f10835b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private float[] f10836c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f10837d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private float f10838e = 0.0f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f10839f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private float f10840g = 0.0f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f10841h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f10842i = false;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    private boolean f10843j = false;

    public enum a {
        OVERLAY_COLOR,
        BITMAP_ONLY
    }

    public static e a(float f3) {
        return new e().p(f3);
    }

    private float[] e() {
        if (this.f10836c == null) {
            this.f10836c = new float[8];
        }
        return this.f10836c;
    }

    public int b() {
        return this.f10839f;
    }

    public float c() {
        return this.f10838e;
    }

    public float[] d() {
        return this.f10836c;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        e eVar = (e) obj;
        if (this.f10835b == eVar.f10835b && this.f10837d == eVar.f10837d && Float.compare(eVar.f10838e, this.f10838e) == 0 && this.f10839f == eVar.f10839f && Float.compare(eVar.f10840g, this.f10840g) == 0 && this.f10834a == eVar.f10834a && this.f10841h == eVar.f10841h && this.f10842i == eVar.f10842i) {
            return Arrays.equals(this.f10836c, eVar.f10836c);
        }
        return false;
    }

    public int f() {
        return this.f10837d;
    }

    public float g() {
        return this.f10840g;
    }

    public boolean h() {
        return this.f10842i;
    }

    public int hashCode() {
        a aVar = this.f10834a;
        int iHashCode = (((aVar != null ? aVar.hashCode() : 0) * 31) + (this.f10835b ? 1 : 0)) * 31;
        float[] fArr = this.f10836c;
        int iHashCode2 = (((iHashCode + (fArr != null ? Arrays.hashCode(fArr) : 0)) * 31) + this.f10837d) * 31;
        float f3 = this.f10838e;
        int iFloatToIntBits = (((iHashCode2 + (f3 != 0.0f ? Float.floatToIntBits(f3) : 0)) * 31) + this.f10839f) * 31;
        float f4 = this.f10840g;
        return ((((iFloatToIntBits + (f4 != 0.0f ? Float.floatToIntBits(f4) : 0)) * 31) + (this.f10841h ? 1 : 0)) * 31) + (this.f10842i ? 1 : 0);
    }

    public boolean i() {
        return this.f10843j;
    }

    public boolean j() {
        return this.f10835b;
    }

    public a k() {
        return this.f10834a;
    }

    public boolean l() {
        return this.f10841h;
    }

    public e m(int i3) {
        this.f10839f = i3;
        return this;
    }

    public e n(float f3) {
        k.c(f3 >= 0.0f, "the border width cannot be < 0");
        this.f10838e = f3;
        return this;
    }

    public e o(float f3, float f4, float f5, float f6) {
        float[] fArrE = e();
        fArrE[1] = f3;
        fArrE[0] = f3;
        fArrE[3] = f4;
        fArrE[2] = f4;
        fArrE[5] = f5;
        fArrE[4] = f5;
        fArrE[7] = f6;
        fArrE[6] = f6;
        return this;
    }

    public e p(float f3) {
        Arrays.fill(e(), f3);
        return this;
    }

    public e q(int i3) {
        this.f10837d = i3;
        this.f10834a = a.OVERLAY_COLOR;
        return this;
    }

    public e r(float f3) {
        k.c(f3 >= 0.0f, "the padding cannot be < 0");
        this.f10840g = f3;
        return this;
    }

    public e s(boolean z3) {
        this.f10842i = z3;
        return this;
    }

    public e t(boolean z3) {
        this.f10835b = z3;
        return this;
    }

    public e u(a aVar) {
        this.f10834a = aVar;
        return this;
    }
}
