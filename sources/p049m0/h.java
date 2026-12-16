package p049m0;

import H0.x;
import X.f;
import X.n;
import android.content.res.Resources;
import java.util.concurrent.Executor;
import p061p0.a;

/* JADX INFO: loaded from: classes.dex */
public class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Resources f9831a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private a f9832b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private N0.a f9833c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private N0.a f9834d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Executor f9835e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private x f9836f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private f f9837g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private n f9838h;

    public void a(Resources resources, a aVar, N0.a aVar2, N0.a aVar3, Executor executor, x xVar, f fVar, n nVar) {
        this.f9831a = resources;
        this.f9832b = aVar;
        this.f9833c = aVar2;
        this.f9834d = aVar3;
        this.f9835e = executor;
        this.f9836f = xVar;
        this.f9837g = fVar;
        this.f9838h = nVar;
    }

    protected e b(Resources resources, a aVar, N0.a aVar2, N0.a aVar3, Executor executor, x xVar, f fVar) {
        return new e(resources, aVar, aVar2, aVar3, executor, xVar, fVar);
    }

    public e c() {
        e eVarB = b(this.f9831a, this.f9832b, this.f9833c, this.f9834d, this.f9835e, this.f9836f, this.f9837g);
        n nVar = this.f9838h;
        if (nVar != null) {
            eVarB.A0(((Boolean) nVar.get()).booleanValue());
        }
        return eVarB;
    }
}
