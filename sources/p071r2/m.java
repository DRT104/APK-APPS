package p071r2;

import C2.a;
import D2.h;
import java.io.Serializable;
import kotlin.Lazy;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* JADX INFO: loaded from: classes.dex */
final class m implements Lazy, Serializable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private a f10580b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private volatile Object f10581c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Object f10582d;

    public m(a aVar, Object obj) {
        h.f(aVar, "initializer");
        this.f10580b = aVar;
        this.f10581c = o.f10583a;
        this.f10582d = obj == null ? this : obj;
    }

    public boolean a() {
        return this.f10581c != o.f10583a;
    }

    @Override // kotlin.Lazy
    public Object getValue() {
        Object objA;
        Object obj = this.f10581c;
        o oVar = o.f10583a;
        if (obj != oVar) {
            return obj;
        }
        synchronized (this.f10582d) {
            objA = this.f10581c;
            if (objA == oVar) {
                a aVar = this.f10580b;
                h.c(aVar);
                objA = aVar.a();
                this.f10581c = objA;
                this.f10580b = null;
            }
        }
        return objA;
    }

    public String toString() {
        return a() ? String.valueOf(getValue()) : "Lazy value not initialized yet.";
    }

    public /* synthetic */ m(a aVar, Object obj, int i3, DefaultConstructorMarker defaultConstructorMarker) {
        this(aVar, (i3 & 2) != 0 ? null : obj);
    }
}
