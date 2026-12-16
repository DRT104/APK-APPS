package p070r1;

import C2.a;
import D2.h;
import com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b f10515a = new b();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static a f10516b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static c f10517c;

    static {
        a aVar = new a() { // from class: r1.a
            @Override // C2.a
            public final Object a() {
                return b.b();
            }
        };
        f10516b = aVar;
        f10517c = (c) aVar.a();
    }

    private b() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final d b() {
        return new d();
    }

    public static final boolean c() {
        return f10517c.enableBridgelessArchitecture();
    }

    public static final boolean d() {
        return f10517c.enableEagerRootViewAttachment();
    }

    public static final boolean e() {
        return f10517c.enableFabricLogs();
    }

    public static final boolean f() {
        return f10517c.enableFabricRenderer();
    }

    public static final boolean g() {
        return f10517c.enableImagePrefetchingAndroid();
    }

    public static final boolean h() {
        return f10517c.enableNewBackgroundAndBorderDrawables();
    }

    public static final boolean i() {
        return f10517c.enablePreciseSchedulingForPremountItemsOnAndroid();
    }

    public static final boolean j() {
        return f10517c.enableViewRecycling();
    }

    public static final boolean k() {
        return f10517c.enableViewRecyclingForText();
    }

    public static final boolean l() {
        return f10517c.enableViewRecyclingForView();
    }

    public static final boolean m() {
        return f10517c.lazyAnimationCallbacks();
    }

    public static final void n(ReactNativeFeatureFlagsProvider reactNativeFeatureFlagsProvider) {
        h.f(reactNativeFeatureFlagsProvider, "provider");
        f10517c.a(reactNativeFeatureFlagsProvider);
    }

    public static final boolean o() {
        return f10517c.useEditTextStockAndroidFocusBehavior();
    }

    public static final boolean p() {
        return f10517c.useFabricInterop();
    }

    public static final boolean q() {
        return f10517c.useNativeViewConfigsInBridgelessMode();
    }

    public static final boolean r() {
        return f10517c.useOptimizedEventBatchingOnAndroid();
    }

    public static final boolean s() {
        return f10517c.useTurboModuleInterop();
    }

    public static final boolean t() {
        return f10517c.useTurboModules();
    }
}
