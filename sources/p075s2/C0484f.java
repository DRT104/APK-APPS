package p075s2;

import D2.b;
import D2.f;
import D2.h;
import E2.a;
import java.util.Collection;
import java.util.Iterator;

/* JADX INFO: renamed from: s2.f, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
final class C0484f implements Collection, a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Object[] f10609b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final boolean f10610c;

    public C0484f(Object[] objArr, boolean z3) {
        h.f(objArr, "values");
        this.f10609b = objArr;
        this.f10610c = z3;
    }

    public int a() {
        return this.f10609b.length;
    }

    @Override // java.util.Collection
    public boolean add(Object obj) {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // java.util.Collection
    public boolean addAll(Collection collection) {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // java.util.Collection
    public void clear() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // java.util.Collection
    public boolean contains(Object obj) {
        return C0490l.l(this.f10609b, obj);
    }

    @Override // java.util.Collection
    public boolean containsAll(Collection collection) {
        h.f(collection, "elements");
        if (collection.isEmpty()) {
            return true;
        }
        Iterator it = collection.iterator();
        while (it.hasNext()) {
            if (!contains(it.next())) {
                return false;
            }
        }
        return true;
    }

    @Override // java.util.Collection
    public boolean isEmpty() {
        return this.f10609b.length == 0;
    }

    @Override // java.util.Collection, java.lang.Iterable
    public Iterator iterator() {
        return b.a(this.f10609b);
    }

    @Override // java.util.Collection
    public boolean remove(Object obj) {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // java.util.Collection
    public boolean removeAll(Collection collection) {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // java.util.Collection
    public boolean retainAll(Collection collection) {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // java.util.Collection
    public final /* bridge */ int size() {
        return a();
    }

    @Override // java.util.Collection
    public Object[] toArray(Object[] objArr) {
        h.f(objArr, "array");
        return f.b(this, objArr);
    }

    @Override // java.util.Collection
    public final Object[] toArray() {
        return C0493o.a(this.f10609b, this.f10610c);
    }
}
