package p064q;

/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f10332a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f10333b;

    public d(Object obj, Object obj2) {
        this.f10332a = obj;
        this.f10333b = obj2;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof d)) {
            return false;
        }
        d dVar = (d) obj;
        return c.a(dVar.f10332a, this.f10332a) && c.a(dVar.f10333b, this.f10333b);
    }

    public int hashCode() {
        Object obj = this.f10332a;
        int iHashCode = obj == null ? 0 : obj.hashCode();
        Object obj2 = this.f10333b;
        return iHashCode ^ (obj2 != null ? obj2.hashCode() : 0);
    }

    public String toString() {
        return "Pair{" + this.f10332a + " " + this.f10333b + "}";
    }
}
