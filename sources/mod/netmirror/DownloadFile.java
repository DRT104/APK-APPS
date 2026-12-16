package mod.netmirror;

import java.net.URI;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class DownloadFile {
    public static boolean supported(String str) {
        if (str != null) {
            try {
                if (str.length() <= 8192) {
                    URI uri = new URI(str);
                    String host = uri.getHost();
                    String path = uri.getPath();
                    return "https".equals(uri.getScheme()) && host != null && host.contains(".") && !host.matches("[0-9.]+") && !host.endsWith(".local") && uri.getRawUserInfo() == null && path != null && path.toLowerCase(Locale.ROOT).matches(".*\\.(mp4|webm)$");
                }
            } catch (Exception e4) {
            }
        }
        return false;
    }
}
