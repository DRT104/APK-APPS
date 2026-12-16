package mod.netmirror;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.widget.Toast;
import java.io.IOException;
import java.net.URI;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Locale;
import java.util.TimeZone;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class SourceCooldown {

    static final class Waiting extends IOException {
        Waiting() {
            super("The source is limiting requests. Wait before trying this download again.");
        }
    }

    SourceCooldown() {
    }

    static String key(String str) {
        try {
            return new URI(str).getHost().toLowerCase(Locale.ROOT);
        } catch (Exception e4) {
            return "";
        }
    }

    static long until(String str, long j3) {
        if (str != null) {
            String strTrim = str.trim();
            try {
                if (strTrim.matches("[0-9]+")) {
                    long j4 = Long.parseLong(strTrim);
                    if (j4 > (Long.MAX_VALUE - j3) / 1000) {
                        return Long.MAX_VALUE;
                    }
                    return j3 + (j4 * 1000);
                }
            } catch (Exception e4) {
            }
            String[] strArr = {"EEE, dd MMM yyyy HH:mm:ss zzz", "EEEE, dd-MMM-yy HH:mm:ss zzz", "EEE MMM d HH:mm:ss yyyy"};
            for (int i3 = 0; i3 < 3; i3++) {
                try {
                    SimpleDateFormat simpleDateFormat = new SimpleDateFormat(strArr[i3], Locale.US);
                    simpleDateFormat.setLenient(false);
                    simpleDateFormat.setTimeZone(TimeZone.getTimeZone("GMT"));
                    long time = simpleDateFormat.parse(strTrim).getTime();
                    if (time > j3) {
                        return time;
                    }
                } catch (Exception e5) {
                }
            }
        }
        return j3 + 30000;
    }

    static void limit(Context context, String str, String str2) {
        String strKey = key(str);
        if (strKey.isEmpty()) {
            return;
        }
        SharedPreferences sharedPreferences = context.getSharedPreferences("drt-source-waits", 0);
        long jUntil = until(str2, System.currentTimeMillis());
        sharedPreferences.edit().putLong(strKey, Math.max(sharedPreferences.getLong(strKey, 0L), jUntil)).putLong("http429|" + strKey, Math.max(sharedPreferences.getLong("http429|" + strKey, 0L), jUntil)).commit();
    }

    static boolean mediaTimer(long j3, long j4, boolean z3, String str) {
        String strCode = DownloadIssue.code(str);
        if (z3 && j4 > 0) {
            long j5 = j3 - j4;
            if (j5 >= 298000 && j5 <= 300000 && Arrays.asList("HTML_RESPONSE", "SEGMENT_FORMAT", "FILE_FORMAT", "REPEATED_SEGMENTS").contains(strCode)) {
                return true;
            }
        }
        return false;
    }

    static long remaining(Context context, String str) {
        long j3;
        String str2;
        long j4;
        String str3;
        String strKey = key(str);
        if (strKey.isEmpty()) {
            return 0L;
        }
        int i3 = 0;
        SharedPreferences sharedPreferences = context.getSharedPreferences("drt-source-waits", 0);
        long jCurrentTimeMillis = System.currentTimeMillis();
        long j5 = sharedPreferences.getLong(strKey, 0L);
        String str4 = "http429|";
        long j6 = sharedPreferences.getLong("http429|" + strKey, 0L);
        if (j5 <= jCurrentTimeMillis || j6 > jCurrentTimeMillis) {
            j3 = j6;
            str2 = "http429|";
        } else {
            JSONArray jSONArrayEntries = HlsDownloads.entries(context);
            boolean z3 = false;
            boolean z4 = false;
            while (i3 < jSONArrayEntries.length()) {
                JSONObject jSONObjectOptJSONObject = jSONArrayEntries.optJSONObject(i3);
                if (jSONObjectOptJSONObject == null) {
                    j4 = j6;
                    str3 = str4;
                } else if (strKey.equals(key(jSONObjectOptJSONObject.optString("url")))) {
                    String strOptString = jSONObjectOptJSONObject.optString("error");
                    boolean z5 = "RATE_LIMIT".equals(DownloadIssue.code(strOptString)) ? true : z3;
                    if ("failed".equals(jSONObjectOptJSONObject.optString("status"))) {
                        j4 = j6;
                        str3 = str4;
                        if (mediaTimer(j5, jSONObjectOptJSONObject.optLong("updated"), jSONObjectOptJSONObject.optBoolean("sourceRejected"), strOptString)) {
                            z3 = z5;
                            z4 = true;
                        }
                    } else {
                        j4 = j6;
                        str3 = str4;
                    }
                    z3 = z5;
                } else {
                    j4 = j6;
                    str3 = str4;
                }
                i3++;
                str4 = str3;
                j6 = j4;
            }
            j3 = j6;
            str2 = str4;
            if (z4 && !z3 && sharedPreferences.getLong(strKey, 0L) == j5) {
                sharedPreferences.edit().remove(strKey).commit();
                j5 = 0;
            }
        }
        return Math.max(0L, Math.max(j5, sharedPreferences.getLong(str2 + strKey, j3)) - jCurrentTimeMillis);
    }

    static void check(Context context, String str) throws Waiting {
        if (remaining(context, str) > 0) {
            throw new Waiting();
        }
    }

    static boolean allow(Context context, String str) {
        long jRemaining = remaining(context, str);
        if (jRemaining <= 0) {
            return true;
        }
        if (!(context instanceof Activity)) {
            return false;
        }
        Toast.makeText(context, "Source limit · Try again in about " + Math.max(1L, (jRemaining + 59999) / 60000) + " min", 1).show();
        return false;
    }
}
