package p071r2;

import C2.a;
import D2.h;
import java.io.Serializable;
import kotlin.Lazy;

/* JADX INFO: loaded from: classes.dex */
public final class s implements Lazy, Serializable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private a f10586b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Object f10587c;

    public s(a aVar) {
        h.f(aVar, "initializer");
        this.f10586b = aVar;
        this.f10587c = o.f10583a;
    }

    public boolean a() {
        return this.f10587c != o.f10583a;
    }

    @Override // kotlin.Lazy
    public Object getValue() {
        if (this.f10587c == o.f10583a) {
            a aVar = this.f10586b;
            h.c(aVar);
            this.f10587c = aVar.a();
            this.f10586b = null;
        }
        return this.f10587c;
    }

    public String toString() {
        return a() ? String.valueOf(getValue()) : "Lazy value not initialized yet.";
    }
}
