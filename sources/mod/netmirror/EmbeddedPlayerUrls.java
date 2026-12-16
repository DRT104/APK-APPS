package mod.netmirror;

import java.net.URI;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
final class EmbeddedPlayerUrls {
    EmbeddedPlayerUrls() {
    }

    static boolean allowed(String str) {
        try {
            URI uri = new URI(str);
            String host = uri.getHost();
            String path = uri.getPath();
            if (str.length() < 4096 && "https".equals(uri.getScheme()) && uri.getRawUserInfo() == null && uri.getPort() == -1 && uri.getRawFragment() == null) {
                return ("player4.spirituallifewell.com".equalsIgnoreCase(host) && path.startsWith("/videos/")) || ("play.playallu.xyz".equalsIgnoreCase(host) && path.startsWith("/play/"));
            }
            return false;
        } catch (Exception e4) {
            return false;
        }
    }

    static List<String> parse(String str) {
        ArrayList arrayList = new ArrayList();
        Matcher matcher = Pattern.compile("<iframe\\b[^>]*>", 2).matcher(str);
        while (matcher.find()) {
            Matcher matcher2 = Pattern.compile("(?:^|\\s)(?:src|data-src)\\s*=\\s*([\"'])(.*?)\\1", 2).matcher(matcher.group());
            while (matcher2.find()) {
                String strTrim = matcher2.group(2).replace("&amp;", "&").trim();
                if (allowed(strTrim) && !arrayList.contains(strTrim)) {
                    arrayList.add(strTrim);
                }
            }
        }
        return arrayList.subList(0, Math.min(2, arrayList.size()));
    }

    static String document(String str) {
        if (!allowed(str)) {
            throw new IllegalArgumentException("Unsupported player");
        }
        return "<!doctype html><html><head><meta name='viewport' content='width=device-width,initial-scale=1'><style>html,body{margin:0;width:100%;height:100%;background:#000;overflow:hidden}iframe{border:0;width:100%;height:100%;display:block}</style></head><body><iframe title='Movie player' src=\"" + str.replace("&", "&amp;").replace("\"", "&quot;").replace("<", "&lt;") + "\" allow='autoplay; fullscreen; encrypted-media; picture-in-picture' allowfullscreen></iframe></body></html>";
    }
}
