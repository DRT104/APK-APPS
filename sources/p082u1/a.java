package p082u1;

import D2.h;
import com.facebook.react.bridge.WritableMap;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f10848a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final WritableMap f10849b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final long f10850c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final boolean f10851d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final g f10852e;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public a(String str, WritableMap writableMap) {
        this(str, writableMap, 0L, false, null, 28, null);
        h.f(str, "taskKey");
        h.f(writableMap, "data");
    }

    public final WritableMap a() {
        return this.f10849b;
    }

    public final g b() {
        return this.f10852e;
    }

    public final String c() {
        return this.f10848a;
    }

    public final long d() {
        return this.f10850c;
    }

    public final boolean e() {
        return this.f10851d;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public a(String str, WritableMap writableMap, long j3) {
        this(str, writableMap, j3, false, null, 24, null);
        h.f(str, "taskKey");
        h.f(writableMap, "data");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public a(String str, WritableMap writableMap, long j3, boolean z3) {
        this(str, writableMap, j3, z3, null, 16, null);
        h.f(str, "taskKey");
        h.f(writableMap, "data");
    }

    public a(String str, WritableMap writableMap, long j3, boolean z3, g gVar) {
        h.f(str, "taskKey");
        h.f(writableMap, "data");
        this.f10848a = str;
        this.f10849b = writableMap;
        this.f10850c = j3;
        this.f10851d = z3;
        this.f10852e = gVar;
    }

    public /* synthetic */ a(String str, WritableMap writableMap, long j3, boolean z3, g gVar, int i3, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, writableMap, (i3 & 4) != 0 ? 0L : j3, (i3 & 8) != 0 ? false : z3, (i3 & 16) != 0 ? h.f10869b : gVar);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public a(a aVar) {
        h.f(aVar, "source");
        String str = aVar.f10848a;
        WritableMap writableMapCopy = aVar.f10849b.copy();
        long j3 = aVar.f10850c;
        boolean z3 = aVar.f10851d;
        g gVar = aVar.f10852e;
        this(str, writableMapCopy, j3, z3, gVar != null ? gVar.copy() : null);
    }
}
