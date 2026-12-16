package p070r1;

import D2.h;
import com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsCxxInterop;
import com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider;

/* JADX INFO: loaded from: classes.dex */
public final class d implements c {

    /* JADX INFO: renamed from: A, reason: collision with root package name */
    private Boolean f10518A;

    /* JADX INFO: renamed from: B, reason: collision with root package name */
    private Boolean f10519B;

    /* JADX INFO: renamed from: C, reason: collision with root package name */
    private Boolean f10520C;

    /* JADX INFO: renamed from: D, reason: collision with root package name */
    private Boolean f10521D;

    /* JADX INFO: renamed from: E, reason: collision with root package name */
    private Boolean f10522E;

    /* JADX INFO: renamed from: F, reason: collision with root package name */
    private Boolean f10523F;

    /* JADX INFO: renamed from: G, reason: collision with root package name */
    private Boolean f10524G;

    /* JADX INFO: renamed from: H, reason: collision with root package name */
    private Boolean f10525H;

    /* JADX INFO: renamed from: I, reason: collision with root package name */
    private Boolean f10526I;

    /* JADX INFO: renamed from: J, reason: collision with root package name */
    private Boolean f10527J;

    /* JADX INFO: renamed from: K, reason: collision with root package name */
    private Boolean f10528K;

    /* JADX INFO: renamed from: L, reason: collision with root package name */
    private Boolean f10529L;

    /* JADX INFO: renamed from: M, reason: collision with root package name */
    private Boolean f10530M;

    /* JADX INFO: renamed from: N, reason: collision with root package name */
    private Boolean f10531N;

    /* JADX INFO: renamed from: O, reason: collision with root package name */
    private Boolean f10532O;

    /* JADX INFO: renamed from: P, reason: collision with root package name */
    private Boolean f10533P;

    /* JADX INFO: renamed from: Q, reason: collision with root package name */
    private Boolean f10534Q;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Boolean f10535a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Boolean f10536b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Boolean f10537c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Boolean f10538d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Boolean f10539e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Boolean f10540f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Boolean f10541g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Boolean f10542h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Boolean f10543i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    private Boolean f10544j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private Boolean f10545k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private Boolean f10546l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private Boolean f10547m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private Boolean f10548n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private Boolean f10549o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private Boolean f10550p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private Boolean f10551q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private Boolean f10552r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private Boolean f10553s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private Boolean f10554t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    private Boolean f10555u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private Boolean f10556v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private Boolean f10557w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private Boolean f10558x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private Boolean f10559y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private Boolean f10560z;

    @Override // p070r1.c
    public void a(ReactNativeFeatureFlagsProvider reactNativeFeatureFlagsProvider) {
        h.f(reactNativeFeatureFlagsProvider, "provider");
        ReactNativeFeatureFlagsCxxInterop.override(reactNativeFeatureFlagsProvider);
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean commonTestFlag() {
        Boolean boolValueOf = this.f10535a;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.commonTestFlag());
            this.f10535a = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean disableMountItemReorderingAndroid() {
        Boolean boolValueOf = this.f10536b;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.disableMountItemReorderingAndroid());
            this.f10536b = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableAccumulatedUpdatesInRawPropsAndroid() {
        Boolean boolValueOf = this.f10537c;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableAccumulatedUpdatesInRawPropsAndroid());
            this.f10537c = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableBridgelessArchitecture() {
        Boolean boolValueOf = this.f10538d;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableBridgelessArchitecture());
            this.f10538d = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableCppPropsIteratorSetter() {
        Boolean boolValueOf = this.f10539e;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableCppPropsIteratorSetter());
            this.f10539e = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableEagerRootViewAttachment() {
        Boolean boolValueOf = this.f10540f;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableEagerRootViewAttachment());
            this.f10540f = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableFabricLogs() {
        Boolean boolValueOf = this.f10541g;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableFabricLogs());
            this.f10541g = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableFabricRenderer() {
        Boolean boolValueOf = this.f10542h;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableFabricRenderer());
            this.f10542h = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableIOSViewClipToPaddingBox() {
        Boolean boolValueOf = this.f10543i;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableIOSViewClipToPaddingBox());
            this.f10543i = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableImagePrefetchingAndroid() {
        Boolean boolValueOf = this.f10544j;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableImagePrefetchingAndroid());
            this.f10544j = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableJSRuntimeGCOnMemoryPressureOnIOS() {
        Boolean boolValueOf = this.f10545k;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableJSRuntimeGCOnMemoryPressureOnIOS());
            this.f10545k = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableLayoutAnimationsOnAndroid() {
        Boolean boolValueOf = this.f10546l;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableLayoutAnimationsOnAndroid());
            this.f10546l = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableLayoutAnimationsOnIOS() {
        Boolean boolValueOf = this.f10547m;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableLayoutAnimationsOnIOS());
            this.f10547m = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableLongTaskAPI() {
        Boolean boolValueOf = this.f10548n;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableLongTaskAPI());
            this.f10548n = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableNativeCSSParsing() {
        Boolean boolValueOf = this.f10549o;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableNativeCSSParsing());
            this.f10549o = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableNewBackgroundAndBorderDrawables() {
        Boolean boolValueOf = this.f10550p;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableNewBackgroundAndBorderDrawables());
            this.f10550p = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enablePreciseSchedulingForPremountItemsOnAndroid() {
        Boolean boolValueOf = this.f10551q;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enablePreciseSchedulingForPremountItemsOnAndroid());
            this.f10551q = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enablePropsUpdateReconciliationAndroid() {
        Boolean boolValueOf = this.f10552r;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enablePropsUpdateReconciliationAndroid());
            this.f10552r = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableReportEventPaintTime() {
        Boolean boolValueOf = this.f10553s;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableReportEventPaintTime());
            this.f10553s = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableSynchronousStateUpdates() {
        Boolean boolValueOf = this.f10554t;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableSynchronousStateUpdates());
            this.f10554t = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableUIConsistency() {
        Boolean boolValueOf = this.f10555u;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableUIConsistency());
            this.f10555u = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableViewCulling() {
        Boolean boolValueOf = this.f10556v;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableViewCulling());
            this.f10556v = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableViewRecycling() {
        Boolean boolValueOf = this.f10557w;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableViewRecycling());
            this.f10557w = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableViewRecyclingForText() {
        Boolean boolValueOf = this.f10558x;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableViewRecyclingForText());
            this.f10558x = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableViewRecyclingForView() {
        Boolean boolValueOf = this.f10559y;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.enableViewRecyclingForView());
            this.f10559y = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean excludeYogaFromRawProps() {
        Boolean boolValueOf = this.f10560z;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.excludeYogaFromRawProps());
            this.f10560z = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean fixDifferentiatorEmittingUpdatesWithWrongParentTag() {
        Boolean boolValueOf = this.f10518A;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.fixDifferentiatorEmittingUpdatesWithWrongParentTag());
            this.f10518A = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean fixMappingOfEventPrioritiesBetweenFabricAndReact() {
        Boolean boolValueOf = this.f10519B;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.fixMappingOfEventPrioritiesBetweenFabricAndReact());
            this.f10519B = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean fixMountingCoordinatorReportedPendingTransactionsOnAndroid() {
        Boolean boolValueOf = this.f10520C;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.fixMountingCoordinatorReportedPendingTransactionsOnAndroid());
            this.f10520C = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean fuseboxEnabledRelease() {
        Boolean boolValueOf = this.f10521D;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.fuseboxEnabledRelease());
            this.f10521D = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean fuseboxNetworkInspectionEnabled() {
        Boolean boolValueOf = this.f10522E;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.fuseboxNetworkInspectionEnabled());
            this.f10522E = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean lazyAnimationCallbacks() {
        Boolean boolValueOf = this.f10523F;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.lazyAnimationCallbacks());
            this.f10523F = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean removeTurboModuleManagerDelegateMutex() {
        Boolean boolValueOf = this.f10524G;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.removeTurboModuleManagerDelegateMutex());
            this.f10524G = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean throwExceptionInsteadOfDeadlockOnTurboModuleSetupDuringSyncRenderIOS() {
        Boolean boolValueOf = this.f10525H;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.throwExceptionInsteadOfDeadlockOnTurboModuleSetupDuringSyncRenderIOS());
            this.f10525H = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean traceTurboModulePromiseRejectionsOnAndroid() {
        Boolean boolValueOf = this.f10526I;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.traceTurboModulePromiseRejectionsOnAndroid());
            this.f10526I = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean useAlwaysAvailableJSErrorHandling() {
        Boolean boolValueOf = this.f10527J;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.useAlwaysAvailableJSErrorHandling());
            this.f10527J = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean useEditTextStockAndroidFocusBehavior() {
        Boolean boolValueOf = this.f10528K;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.useEditTextStockAndroidFocusBehavior());
            this.f10528K = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean useFabricInterop() {
        Boolean boolValueOf = this.f10529L;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.useFabricInterop());
            this.f10529L = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean useNativeViewConfigsInBridgelessMode() {
        Boolean boolValueOf = this.f10530M;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.useNativeViewConfigsInBridgelessMode());
            this.f10530M = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean useOptimizedEventBatchingOnAndroid() {
        Boolean boolValueOf = this.f10531N;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.useOptimizedEventBatchingOnAndroid());
            this.f10531N = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean useRawPropsJsiValue() {
        Boolean boolValueOf = this.f10532O;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.useRawPropsJsiValue());
            this.f10532O = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean useTurboModuleInterop() {
        Boolean boolValueOf = this.f10533P;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.useTurboModuleInterop());
            this.f10533P = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }

    @Override // p070r1.c, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean useTurboModules() {
        Boolean boolValueOf = this.f10534Q;
        if (boolValueOf == null) {
            boolValueOf = Boolean.valueOf(ReactNativeFeatureFlagsCxxInterop.useTurboModules());
            this.f10534Q = boolValueOf;
        }
        return boolValueOf.booleanValue();
    }
}
