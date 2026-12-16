package com.facebook.react.devsupport;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends k0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final C1.a f6687b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final C0341k f6688c;

    public static final class a implements SharedPreferencesOnSharedPreferenceChangeListenerC0340j.b {
        a() {
        }

        @Override // com.facebook.react.devsupport.SharedPreferencesOnSharedPreferenceChangeListenerC0340j.b
        public void a() {
        }
    }

    public b0(Context context) {
        D2.h.f(context, "applicationContext");
        this.f6687b = new SharedPreferencesOnSharedPreferenceChangeListenerC0340j(context, new a());
        this.f6688c = new C0341k(o(), context, o().h());
    }

    @Override // com.facebook.react.devsupport.k0, p042k1.e
    public void m() {
        this.f6688c.i();
    }

    @Override // com.facebook.react.devsupport.k0, p042k1.e
    public C1.a o() {
        return this.f6687b;
    }

    @Override // com.facebook.react.devsupport.k0, p042k1.e
    public void u() {
        this.f6688c.y();
    }
}
