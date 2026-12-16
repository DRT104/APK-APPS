package p049m0;

import X.f;
import X.n;
import X.o;
import java.util.List;
import p101z0.g;

/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final f f9799a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final h f9800b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final n f9801c;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private List f9802a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private n f9803b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private h f9804c;

        static /* bridge */ /* synthetic */ g c(a aVar) {
            aVar.getClass();
            return null;
        }

        public b e() {
            return new b(this);
        }
    }

    public static a e() {
        return new a();
    }

    public f a() {
        return this.f9799a;
    }

    public n b() {
        return this.f9801c;
    }

    public g c() {
        return null;
    }

    public h d() {
        return this.f9800b;
    }

    private b(a aVar) {
        this.f9799a = aVar.f9802a != null ? f.b(aVar.f9802a) : null;
        this.f9801c = aVar.f9803b != null ? aVar.f9803b : o.a(Boolean.FALSE);
        this.f9800b = aVar.f9804c;
        a.c(aVar);
    }
}
