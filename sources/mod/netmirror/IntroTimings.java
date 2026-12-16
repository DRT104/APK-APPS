package mod.netmirror;

import android.app.Activity;
import android.content.Context;
import android.os.SystemClock;
import android.webkit.WebView;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class IntroTimings {
    private static long synced;

    IntroTimings() {
    }

    static JSONObject read(Context context) {
        try {
            JSONObject jSONObject = new JSONObject(context.getSharedPreferences("drt-intros", 0).getString("ranges", "{}"));
            ArrayList arrayList = new ArrayList();
            Iterator<String> itKeys = jSONObject.keys();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                if (next.startsWith("auto|")) {
                    arrayList.add(next);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                jSONObject.remove((String) it.next());
            }
            return jSONObject;
        } catch (Exception e4) {
            return new JSONObject();
        }
    }

    static JSONObject valid(JSONObject jSONObject, double d4) {
        if (jSONObject == null || jSONObject.optBoolean("deleted")) {
            return null;
        }
        double dOptDouble = jSONObject.optDouble("start", Double.NaN);
        double dOptDouble2 = jSONObject.optDouble("end", Double.NaN);
        if (Double.isNaN(dOptDouble) || Double.isInfinite(dOptDouble) || Double.isNaN(dOptDouble2) || Double.isInfinite(dOptDouble2) || dOptDouble < 0.0d || dOptDouble2 <= dOptDouble || dOptDouble2 - dOptDouble > 600.0d || dOptDouble2 >= d4) {
            return null;
        }
        return jSONObject;
    }

    static synchronized void put(Context context, String str, JSONObject jSONObject) {
        if (str != null) {
            if (str.length() != 0 && !str.startsWith("auto|") && str.length() <= 300 && jSONObject != null && (jSONObject.optBoolean("deleted") || valid(jSONObject, Double.POSITIVE_INFINITY) != null)) {
                try {
                    final JSONObject jSONObject2 = read(context);
                    if (jSONObject2.optJSONObject(str) == null || jSONObject2.getJSONObject(str).optLong("updated") <= jSONObject.optLong("updated")) {
                        jSONObject2.put(str, jSONObject);
                        ArrayList<String> arrayList = new ArrayList();
                        Iterator<String> itKeys = jSONObject2.keys();
                        while (itKeys.hasNext()) {
                            arrayList.add(itKeys.next());
                        }
                        Collections.sort(arrayList, new Comparator() { // from class: mod.netmirror.IntroTimings$$ExternalSyntheticLambda0
                            @Override // java.util.Comparator
                            public final int compare(Object obj, Object obj2) {
                                JSONObject jSONObject3 = jSONObject2;
                                return Long.compare(jSONObject3.optJSONObject((String) obj2).optLong("updated"), jSONObject3.optJSONObject((String) obj).optLong("updated"));
                            }
                        });
                        int i3 = 0;
                        for (String str2 : arrayList) {
                            i3++;
                            if (i3 > 200) {
                                jSONObject2.remove(str2);
                            }
                        }
                        context.getSharedPreferences("drt-intros", 0).edit().putString("ranges", jSONObject2.toString()).commit();
                    }
                } catch (Exception e4) {
                }
            }
        }
    }

    static void save(Context context, String str, double d4, double d5, boolean z3) {
        try {
            JSONObject jSONObjectPut = new JSONObject().put("updated", System.currentTimeMillis());
            if (z3) {
                jSONObjectPut.put("deleted", true);
            } else {
                jSONObjectPut.put("start", d4).put("end", d5);
            }
            put(context, str, jSONObjectPut);
        } catch (Exception e4) {
        }
    }

    static void consume(Activity activity, WebView webView, JSONObject jSONObject) {
        JSONObject jSONObjectOptJSONObject;
        if (jSONObject == null || !OfflineDownloads.trusted(webView) || Math.abs(System.currentTimeMillis() - jSONObject.optLong("created")) > 10000 || (jSONObjectOptJSONObject = jSONObject.optJSONObject("value")) == null || Math.abs(System.currentTimeMillis() - jSONObjectOptJSONObject.optLong("updated")) >= 10000) {
            return;
        }
        put(activity, jSONObject.optString("key"), jSONObjectOptJSONObject);
    }

    static void sync(Activity activity, WebView webView) {
        if (!OfflineDownloads.trusted(webView) || SystemClock.elapsedRealtime() - synced < 1800) {
            return;
        }
        synced = SystemClock.elapsedRealtime();
        webView.evaluateJavascript("window.nmSkipIntro?.applyNative(" + read(activity) + ")", null);
    }

    static String title(JSONObject jSONObject, long j3) {
        String strOptString = jSONObject.optString("provider", "nf");
        String strOptString2 = jSONObject.optString("episodeKey");
        return strOptString2.startsWith(new StringBuilder().append(strOptString).append("|").toString()) ? strOptString2 : strOptString + "|download|" + j3;
    }

    static String season(JSONObject jSONObject) {
        String strOptString = jSONObject.optString("provider", "nf");
        String strOptString2 = jSONObject.optString("season");
        String strOptString3 = jSONObject.optString("seriesId");
        return (strOptString3.isEmpty() || !strOptString2.matches("[0-9]+")) ? "" : strOptString + "|season|" + strOptString3 + "|" + strOptString2;
    }

    static JSONObject range(Context context, String str, String str2, JSONObject jSONObject, double d4) {
        JSONObject jSONObject2 = read(context);
        JSONObject jSONObjectValid = valid(jSONObject2.optJSONObject(str), d4);
        if (jSONObjectValid == null) {
            jSONObjectValid = valid(jSONObject, d4);
        }
        return (jSONObjectValid != null || str2.isEmpty()) ? jSONObjectValid : valid(jSONObject2.optJSONObject(str2), d4);
    }

    static boolean inside(JSONObject jSONObject, double d4) {
        return jSONObject != null && d4 >= jSONObject.optDouble("start") && d4 < jSONObject.optDouble("end");
    }
}
