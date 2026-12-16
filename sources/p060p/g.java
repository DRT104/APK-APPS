package p060p;

import android.content.Context;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.CancellationSignal;
import android.os.Handler;
import androidx.core.graphics.d;

/* JADX INFO: loaded from: classes.dex */
public abstract class g {

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final int f10250a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final b[] f10251b;

        @Deprecated
        public a(int i3, b[] bVarArr) {
            this.f10250a = i3;
            this.f10251b = bVarArr;
        }

        static a a(int i3, b[] bVarArr) {
            return new a(i3, bVarArr);
        }

        public b[] b() {
            return this.f10251b;
        }

        public int c() {
            return this.f10250a;
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Uri f10252a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final int f10253b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final int f10254c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final boolean f10255d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final int f10256e;

        @Deprecated
        public b(Uri uri, int i3, int i4, boolean z3, int i5) {
            this.f10252a = (Uri) p064q.g.g(uri);
            this.f10253b = i3;
            this.f10254c = i4;
            this.f10255d = z3;
            this.f10256e = i5;
        }

        static b a(Uri uri, int i3, int i4, boolean z3, int i5) {
            return new b(uri, i3, i4, z3, i5);
        }

        public int b() {
            return this.f10256e;
        }

        public int c() {
            return this.f10253b;
        }

        public Uri d() {
            return this.f10252a;
        }

        public int e() {
            return this.f10254c;
        }

        public boolean f() {
            return this.f10255d;
        }
    }

    public static class c {
        public void a(int i3) {
        }

        public void b(Typeface typeface) {
        }
    }

    public static Typeface a(Context context, CancellationSignal cancellationSignal, b[] bVarArr) {
        return d.b(context, cancellationSignal, bVarArr, 0);
    }

    public static a b(Context context, CancellationSignal cancellationSignal, e eVar) {
        return d.e(context, eVar, cancellationSignal);
    }

    public static Typeface c(Context context, e eVar, int i3, boolean z3, int i4, Handler handler, c cVar) {
        p060p.a aVar = new p060p.a(cVar, handler);
        return z3 ? f.e(context, eVar, aVar, i3, i4) : f.d(context, eVar, i3, null, aVar);
    }
}
