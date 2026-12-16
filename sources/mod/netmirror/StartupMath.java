package mod.netmirror;

/* JADX INFO: loaded from: classes.dex */
public final class StartupMath {
    public static float[] cover(int i3, int i4, int i5, int i6) {
        if (i3 <= 0 || i4 <= 0 || i5 <= 0 || i6 <= 0) {
            return new float[]{1.0f, 1.0f};
        }
        float f3 = i3;
        float f4 = i5;
        float f5 = i4;
        float f6 = i6;
        float fMax = Math.max(f3 / f4, f5 / f6);
        return new float[]{(f4 * fMax) / f3, (f6 * fMax) / f5};
    }

    public static boolean reveal(boolean z3, boolean z4, boolean z5, boolean z6) {
        return z3 && z4 && z5 && !z6;
    }
}
