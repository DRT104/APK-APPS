package p070r1;

/* JADX INFO: loaded from: classes.dex */
public final class h extends i {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final boolean f10561b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final boolean f10562c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final boolean f10563d;

    public h(boolean z3, boolean z4, boolean z5) {
        super(z4);
        this.f10561b = z3;
        this.f10562c = z4;
        this.f10563d = z5;
    }

    @Override // p070r1.i, p070r1.e, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean enableFabricRenderer() {
        return this.f10562c || this.f10561b;
    }

    @Override // p070r1.i, p070r1.e, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean useFabricInterop() {
        return this.f10562c || this.f10561b;
    }

    @Override // p070r1.i, p070r1.e, com.facebook.react.internal.featureflags.ReactNativeFeatureFlagsProvider
    public boolean useTurboModules() {
        return this.f10562c || this.f10563d;
    }
}
