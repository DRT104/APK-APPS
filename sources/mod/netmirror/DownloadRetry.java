package mod.netmirror;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.webkit.WebView;
import android.widget.Toast;
import java.util.UUID;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class DownloadRetry {
    private static long synced;

    DownloadRetry() {
    }

    static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("drt-download-retry", 0);
    }

    static JSONObject read(Context context) {
        try {
            JSONObject jSONObject = new JSONObject(prefs(context).getString("pending", "{}"));
            if (jSONObject.optString("token").isEmpty() || System.currentTimeMillis() - jSONObject.optLong("created") >= 90000) {
                return null;
            }
            return jSONObject;
        } catch (Exception e4) {
            return null;
        }
    }

    static boolean pending(Context context) {
        return read(context) != null;
    }

    static boolean begin(Activity activity, JSONObject jSONObject) {
        Activity activity2 = activity;
        if (!OfflineStartup.online(activity)) {
            Toast.makeText(activity2, "Connect to the internet to refresh this download", 1).show();
            return false;
        }
        String strOptString = jSONObject.optString("provider");
        String strOptString2 = jSONObject.optString("episodeKey");
        String strOptString3 = jSONObject.optString("episodeId");
        String strOptString4 = jSONObject.optString("seriesId");
        if (strOptString3.isEmpty() && strOptString2.startsWith(strOptString + "|")) {
            strOptString3 = strOptString2.substring(strOptString.length() + 1);
        }
        String str = strOptString4.isEmpty() ? strOptString3 : strOptString4;
        if (!FriendlyPreferences.service(strOptString) || strOptString3.isEmpty() || str.isEmpty()) {
            Toast.makeText(activity2, "Open this title online and choose Download again to refresh its source", 1).show();
            return 0;
        }
        try {
            try {
                prefs(activity).edit().putString("pending", new JSONObject().put("token", UUID.randomUUID().toString()).put("created", System.currentTimeMillis()).put("provider", strOptString).put("detailId", str).put("episodeId", strOptString3).put("episodeKey", strOptString2).put("seriesId", strOptString4).put("season", jSONObject.optString("season", "1")).put("recoveryId", jSONObject.optLong("id")).toString()).commit();
                activity2 = activity;
                activity2.startActivity(new Intent().setClassName(activity.getPackageName(), "app.netmirror.nmv2.MainActivity").putExtra("nm_try_online", true).addFlags(67108864));
                activity.finish();
                return true;
            } catch (Exception e4) {
                activity2 = activity;
                prefs(activity).edit().remove("pending").apply();
                Toast.makeText(activity2, "Could not open the title. Try again from its episode list", 1).show();
                return false;
            }
        } catch (Exception e5) {
        }
    }

    static void complete(Context context, JSONObject jSONObject) {
        JSONObject jSONObject2 = read(context);
        if (jSONObject2 == null || !jSONObject2.optString("token").equals(jSONObject.optString("retryToken"))) {
            return;
        }
        prefs(context).edit().remove("pending").commit();
    }

    static boolean accepted(Context context, JSONObject jSONObject) {
        if (!jSONObject.has("retryToken")) {
            return true;
        }
        JSONObject jSONObject2 = read(context);
        if (jSONObject2 == null || !jSONObject2.optString("token").equals(jSONObject.optString("retryToken")) || jSONObject2.optLong("recoveryId") != jSONObject.optLong("recoveryId") || !jSONObject2.optString("episodeKey").equals(jSONObject.optString("episodeKey"))) {
            return false;
        }
        complete(context, jSONObject);
        return true;
    }

    static void sync(Activity activity, WebView webView) {
        if (!OfflineDownloads.trusted(webView) || SystemClock.elapsedRealtime() - synced < 1000) {
            return;
        }
        synced = SystemClock.elapsedRealtime();
        JSONObject jSONObject = read(activity);
        if (jSONObject != null) {
            webView.evaluateJavascript("window.nmDownloadRetry?.accept(" + jSONObject + ")", null);
        }
    }
}
