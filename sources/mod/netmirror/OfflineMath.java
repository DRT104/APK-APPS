package mod.netmirror;

import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class OfflineMath {
    public static boolean online(boolean z3, boolean z4, boolean z5) {
        return z3 && z4 && z5;
    }

    public static String time(int i3) {
        int iMax = Math.max(0, i3 / 1000);
        return iMax >= 3600 ? String.format(Locale.ROOT, "%d:%02d:%02d", Integer.valueOf(iMax / 3600), Integer.valueOf((iMax / 60) % 60), Integer.valueOf(iMax % 60)) : String.format(Locale.ROOT, "%d:%02d", Integer.valueOf(iMax / 60), Integer.valueOf(iMax % 60));
    }

    public static int progress(long j3, long j4) {
        if (j4 <= 0 || j3 <= 0) {
            return 0;
        }
        if (j3 >= j4) {
            return 1000;
        }
        return (int) Math.max(0.0d, Math.min(1000.0d, (j3 / j4) * 1000.0d));
    }

    public static int seek(int i3, int i4, int i5) {
        return (int) Math.max(0L, Math.min(Math.max(0, i5 - 250), ((long) i3) + ((long) i4)));
    }
}
