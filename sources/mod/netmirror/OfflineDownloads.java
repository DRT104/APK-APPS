package mod.netmirror;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.SystemClock;
import android.webkit.WebView;
import android.widget.Toast;
import com.facebook.react.views.progressbar.ReactProgressBarViewManager;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class OfflineDownloads {
    static final String PREFS = "nm-offline-downloads";
    private static long lastOpened;

    static boolean trusted(WebView webView) {
        try {
            String host = Uri.parse(webView.getUrl()).getHost();
            return host != null && host.matches("(?i)(net[0-9]+\\.cc|(?:[a-z0-9-]+\\.)*netmirror\\.(?:app|gg))");
        } catch (Exception e4) {
            return false;
        }
    }

    static boolean supported(String str) {
        return DownloadFile.supported(str);
    }

    public static void consume(Activity activity, WebView webView, JSONObject jSONObject) {
        if (activity == null || activity.isFinishing() || jSONObject == null || !trusted(webView) || Math.abs(System.currentTimeMillis() - jSONObject.optLong("created")) > 10000) {
            return;
        }
        DownloadBatch.page(webView);
        String strOptString = jSONObject.optString("action");
        if (strOptString.startsWith("tamilgun")) {
            TamilGunSearch.consume(activity, webView, jSONObject);
            return;
        }
        if ("retryEnd".equals(strOptString)) {
            DownloadRetry.complete(activity, jSONObject);
            return;
        }
        if (ReactProgressBarViewManager.PROP_PROGRESS.equals(strOptString)) {
            DownloadBatch.progress(activity, jSONObject);
            return;
        }
        if ("library".equals(strOptString)) {
            DownloadTabs.open(activity, webView, jSONObject.optString("provider"));
            return;
        }
        if ("download".equals(strOptString) && DownloadRetry.accepted(activity, jSONObject)) {
            String strOptString2 = jSONObject.optString("url");
            boolean zEquals = "hls".equals(jSONObject.optString("format"));
            if (strOptString2.length() <= 8192) {
                if (zEquals) {
                    if (!HlsManifest.remote(strOptString2)) {
                        return;
                    }
                } else if (!supported(strOptString2)) {
                    return;
                }
                if (SystemClock.elapsedRealtime() - lastOpened < 1000) {
                    return;
                }
                try {
                    JSONObject jSONObject2 = new JSONObject(jSONObject.toString());
                    String strOptString3 = jSONObject2.optString("title", "Offline video");
                    jSONObject2.put("title", strOptString3.substring(0, Math.min(160, strOptString3.length())));
                    jSONObject2.put("agent", webView.getSettings().getUserAgentString());
                    Uri uri = Uri.parse(webView.getUrl());
                    jSONObject2.put("referer", uri.getScheme() + "://" + uri.getAuthority() + "/");
                    String string = jSONObject2.toString();
                    if (string.length() > 150000) {
                        return;
                    }
                    lastOpened = SystemClock.elapsedRealtime();
                    webView.evaluateJavascript("window.nmPlayerTools?.pauseNow();", null);
                    if (DownloadBatch.automatic(activity, jSONObject2)) {
                        return;
                    }
                    activity.startActivity(new Intent(activity, (Class<?>) DownloadOptionsActivity.class).putExtra("download", string));
                } catch (Exception e4) {
                    Toast.makeText(activity, "Download options could not open", 1).show();
                }
            }
        }
    }

    static JSONArray entries(Context context) {
        JSONArray jSONArray;
        try {
            jSONArray = new JSONArray(context.getSharedPreferences(PREFS, 0).getString("items", "[]"));
        } catch (Exception e4) {
            jSONArray = new JSONArray();
        }
        JSONArray jSONArrayEntries = HlsDownloads.entries(context);
        for (int i3 = 0; i3 < jSONArrayEntries.length(); i3++) {
            jSONArray.put(jSONArrayEntries.optJSONObject(i3));
        }
        return jSONArray;
    }

    static void write(Context context, JSONArray jSONArray) {
        JSONArray jSONArray2 = new JSONArray();
        for (int i3 = 0; i3 < jSONArray.length(); i3++) {
            JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i3);
            if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.optLong("id") > 0 && !jSONObjectOptJSONObject.optBoolean("hls")) {
                jSONArray2.put(jSONObjectOptJSONObject);
            }
        }
        context.getSharedPreferences(PREFS, 0).edit().putString("items", jSONArray2.toString()).apply();
    }

    static void enqueue(Activity activity, JSONObject jSONObject, boolean z3) {
        HlsDownloads.enqueue(activity, jSONObject, z3);
    }
}
