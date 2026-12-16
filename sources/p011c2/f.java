package p011c2;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public class f implements i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f5693a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final a f5694b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f5695c;

    public f(Context context, int i3) {
        this.f5693a = context;
        this.f5695c = i3;
        a aVar = new a(5);
        this.f5694b = aVar;
        aVar.a(context.getApplicationInfo().sourceDir);
    }

    @Override // p011c2.i
    public h get() {
        return new e(new g(this.f5693a, this.f5694b), new b(this.f5693a, this.f5694b), new l(), new c(this.f5693a), new j(this.f5695c), new d(), new k(), new l());
    }
}
