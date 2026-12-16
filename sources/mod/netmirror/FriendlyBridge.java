package mod.netmirror;

import android.app.Activity;
import android.net.Uri;
import android.os.SystemClock;
import android.webkit.ValueCallback;
import android.webkit.WebView;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class FriendlyBridge {
    private static long lastSync;
    private static long launchId = System.currentTimeMillis();
    private static boolean restore = true;

    FriendlyBridge() {
    }

    static void begin() {
        launchId = System.currentTimeMillis();
        restore = true;
    }

    static void consume(Activity activity, WebView webView, JSONObject jSONObject) {
        JSONObject jSONObjectOptJSONObject;
        if (activity == null || jSONObject == null || !OfflineDownloads.trusted(webView) || Math.abs(System.currentTimeMillis() - jSONObject.optLong("created")) > 10000) {
            return;
        }
        String strOptString = jSONObject.optString("action");
        if ("mirror".equals(strOptString)) {
            CastMenu.mirror(activity);
            return;
        }
        if ("preferences".equals(strOptString)) {
            JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("value");
            if (jSONObjectOptJSONObject2 != null) {
                FriendlyPreferences.patch(activity, jSONObjectOptJSONObject2);
                return;
            }
            return;
        }
        if (!"home".equals(strOptString) || (jSONObjectOptJSONObject = jSONObject.optJSONObject("value")) == null) {
            return;
        }
        try {
            Uri uri = Uri.parse(webView.getUrl());
            jSONObjectOptJSONObject.put("_agent", webView.getSettings().getUserAgentString()).put("_referer", uri.getScheme() + "://" + uri.getAuthority() + "/");
            HomeCache.save(activity, jSONObjectOptJSONObject);
        } catch (Exception e4) {
        }
    }

    static /* synthetic */ void lambda$sync$0(String str) {
        if ("true".equals(str)) {
            restore = false;
        }
    }

    static void sync(Activity activity, WebView webView, boolean z3, boolean z4) {
        if (activity == null || !OfflineDownloads.trusted(webView)) {
            return;
        }
        HomeCache.ready(activity, webView, z3, z4);
        if (SystemClock.elapsedRealtime() - lastSync < 1800) {
            return;
        }
        lastSync = SystemClock.elapsedRealtime();
        try {
            JSONObject jSONObject = FriendlyPreferences.read(activity);
            jSONObject.put("launchId", launchId).put("restoreProvider", (!restore || HomeCache.pending() || DownloadRetry.pending(activity)) ? false : true);
            webView.evaluateJavascript("window.nmFriendly?window.nmFriendly.applyNative(" + jSONObject + "):false", new ValueCallback() { // from class: mod.netmirror.FriendlyBridge$$ExternalSyntheticLambda0
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    FriendlyBridge.lambda$sync$0((String) obj);
                }
            });
        } catch (Exception e4) {
        }
    }
}
