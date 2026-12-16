package mod.netmirror;

import android.net.Uri;
import android.webkit.WebResourceResponse;
import java.io.ByteArrayInputStream;

/* JADX INFO: loaded from: classes.dex */
public final class Filter {
    public static WebResourceResponse response(String str) {
        String host;
        if (str == null || (host = Uri.parse(str).getHost()) == null || !host.matches("(?i)^(?:.*\\.)?(?:doubleclick\\.net|googlesyndication\\.com|googleadservices\\.com|adservice\\.google\\.com|amazon\\-adsystem\\.com|adnxs\\.com|taboola\\.com|outbrain\\.com|mgid\\.com|popads\\.net|popcash\\.net|propellerads\\.com|adsterra\\.com|exoclick\\.com|clickadu\\.com|trafficjunky\\.net|juicyads\\.com|hilltopads\\.net|monetag\\.com|onclicka\\.com|onclickalgo\\.com|histats\\.com|whos\\.amung\\.us|scorecardresearch\\.com)$")) {
            return null;
        }
        return new WebResourceResponse("text/plain", "UTF-8", new ByteArrayInputStream(new byte[0]));
    }
}
