package mod.netmirror;

import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
final class DownloadEstimate {
    DownloadEstimate() {
    }

    static double seconds(String str) {
        Matcher matcher = Pattern.compile("(?m)^#EXTINF:([0-9.]+)").matcher(str);
        double d4 = 0.0d;
        while (matcher.find()) {
            try {
                d4 += Double.parseDouble(matcher.group(1));
            } catch (Exception e4) {
            }
        }
        return d4;
    }

    static long bytes(double d4, long j3) {
        if (d4 <= 0.0d || j3 <= 0) {
            return 0L;
        }
        return (long) (((d4 * j3) / 8.0d) * 1.05d);
    }

    static String size(long j3) {
        return j3 >= 1073741824 ? String.format(Locale.ROOT, "%.1f GB", Double.valueOf(j3 / 1.073741824E9d)) : String.format(Locale.ROOT, "%.1f MB", Double.valueOf(Math.max(0L, j3) / 1048576.0d));
    }
}
