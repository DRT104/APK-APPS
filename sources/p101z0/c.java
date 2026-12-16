package p101z0;

import D2.h;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final int f11044a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f11045b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f11046c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f11047d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final int f11048e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final int f11049f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final String f11050g;

    public c(int i3, int i4, int i5, int i6, int i7, int i8, String str) {
        h.f(str, "scaleType");
        this.f11044a = i3;
        this.f11045b = i4;
        this.f11046c = i5;
        this.f11047d = i6;
        this.f11048e = i7;
        this.f11049f = i8;
        this.f11050g = str;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!h.b(c.class, obj != null ? obj.getClass() : null)) {
            return false;
        }
        h.d(obj, "null cannot be cast to non-null type com.facebook.fresco.ui.common.DimensionsInfo");
        c cVar = (c) obj;
        return this.f11044a == cVar.f11044a && this.f11045b == cVar.f11045b && this.f11046c == cVar.f11046c && this.f11047d == cVar.f11047d && this.f11048e == cVar.f11048e && this.f11049f == cVar.f11049f && h.b(this.f11050g, cVar.f11050g);
    }

    public int hashCode() {
        return (((((((((((this.f11044a * 31) + this.f11045b) * 31) + this.f11046c) * 31) + this.f11047d) * 31) + this.f11048e) * 31) + this.f11049f) * 31) + this.f11050g.hashCode();
    }

    public String toString() {
        return "DimensionsInfo(viewportWidth=" + this.f11044a + ", viewportHeight=" + this.f11045b + ", encodedImageWidth=" + this.f11046c + ", encodedImageHeight=" + this.f11047d + ", decodedImageWidth=" + this.f11048e + ", decodedImageHeight=" + this.f11049f + ", scaleType=" + this.f11050g + ")";
    }
}
