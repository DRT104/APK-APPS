package mod.netmirror;

import android.content.Context;
import android.util.Log;
import java.util.Locale;
import java.util.TreeMap;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class DownloadIssue {
    DownloadIssue() {
    }

    static String code(String str) {
        String lowerCase = str == null ? "" : str.toLowerCase(Locale.ROOT);
        if (lowerCase.contains("episode changed")) {
            return "EPISODE_CHANGED";
        }
        if (lowerCase.contains("cannot be replaced") || lowerCase.contains("pause this download")) {
            return "REPLACEMENT_BUSY";
        }
        if (lowerCase.contains("reported incorrect")) {
            return "PREVIOUSLY_REPORTED";
        }
        if (lowerCase.contains("repeated the same video")) {
            return "REPEATED_SEGMENTS";
        }
        if (lowerCase.contains("error page instead")) {
            return "HTML_RESPONSE";
        }
        if (lowerCase.contains("unexpected media response")) {
            return "SEGMENT_FORMAT";
        }
        if (lowerCase.contains("supported video file")) {
            return "FILE_FORMAT";
        }
        if (lowerCase.contains("limiting requests") || lowerCase.contains("source limit") || lowerCase.contains("returned 429")) {
            return "RATE_LIMIT";
        }
        if (lowerCase.contains("returned 401") || lowerCase.contains("returned 403") || lowerCase.contains("expired")) {
            return "EXPIRED_ACCESS";
        }
        if (lowerCase.contains("selected quality") || lowerCase.contains("selected audio") || lowerCase.contains("quality is unavailable")) {
            return "OPTIONS_CHANGED";
        }
        if (lowerCase.contains("not enough") || lowerCase.contains("space") || lowerCase.contains("could not save") || lowerCase.contains("create download folder")) {
            return "STORAGE";
        }
        if (lowerCase.contains("video changed")) {
            return "PARTIAL_CHANGED";
        }
        if (lowerCase.contains("timed out") || lowerCase.contains("timeout")) {
            return "TIMEOUT";
        }
        if (lowerCase.contains("resolve host") || lowerCase.contains("connect") || lowerCase.contains("network")) {
            return "CONNECTION";
        }
        if (lowerCase.contains("incomplete")) {
            return "INCOMPLETE";
        }
        return lowerCase.contains("returned") ? "HTTP_ERROR" : "UNKNOWN";
    }

    static String label(JSONObject jSONObject) {
        String strCode = code(jSONObject.optString("error"));
        return "PREVIOUSLY_REPORTED".equals(strCode) ? "Reported video · Download again" : "Download failed · " + strCode;
    }

    static String details(JSONObject jSONObject) {
        String str;
        String strCode = code(jSONObject.optString("error"));
        if ("EPISODE_CHANGED".equals(strCode)) {
            str = "The episode identity changed before confirmation. Your original file is kept.";
        } else if ("REPLACEMENT_BUSY".equals(strCode)) {
            str = "This item is already active or its saved state changed.";
        } else if ("PREVIOUSLY_REPORTED".equals(strCode)) {
            str = "This saved item was marked incorrect. A replacement has not finished yet.";
        } else if ("RATE_LIMIT".equals(strCode)) {
            str = "The source requires a waiting period before another attempt.";
        } else if ("SEGMENT_FORMAT".equals(strCode)) {
            str = "A downloaded segment did not match the supported video format.";
        } else if ("REPEATED_SEGMENTS".equals(strCode)) {
            str = "Different video segments returned the same data.";
        } else if ("EXPIRED_ACCESS".equals(strCode)) {
            str = "The video server refused or expired this download address.";
        } else {
            str = "STORAGE".equals(strCode) ? "The video could not be saved. Check available storage." : "The download could not complete. Retry once and check the new failure code.";
        }
        return str + "\n\nCode: " + strCode;
    }

    static void failure(Context context, String str, Exception exc) {
        String strCode = code(exc.getMessage());
        context.getSharedPreferences("drt-download-issue", 0).edit().putString("last", str + "_" + strCode).apply();
        Log.i("DRTDownload", str + "_" + strCode);
    }

    static void existing(Context context) {
        TreeMap treeMap = new TreeMap();
        JSONArray jSONArrayEntries = HlsDownloads.entries(context);
        for (int i3 = 0; i3 < jSONArrayEntries.length(); i3++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayEntries.optJSONObject(i3);
            if (jSONObjectOptJSONObject != null && (jSONObjectOptJSONObject.optString("status").equals("failed") || jSONObjectOptJSONObject.optString("status").equals("paused"))) {
                String strCode = code(jSONObjectOptJSONObject.optString("error"));
                treeMap.put(strCode, Integer.valueOf(((Integer) treeMap.getOrDefault(strCode, 0)).intValue() + 1));
            }
        }
        Log.i("DRTDownload", "EXISTING " + treeMap + " LAST " + context.getSharedPreferences("drt-download-issue", 0).getString("last", "NONE"));
    }
}
