package mod.netmirror;

import android.content.Context;
import com.facebook.react.modules.appstate.AppStateModule;
import java.util.Arrays;
import java.util.HashSet;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class FriendlyPreferences {
    static final String STORE = "drt-friendly-prefs";

    FriendlyPreferences() {
    }

    static synchronized JSONObject read(Context context) {
        try {
        } catch (Exception e4) {
            return new JSONObject();
        }
        return new JSONObject(context.getSharedPreferences(STORE, 0).getString("value", "{}"));
    }

    static boolean service(String str) {
        return Arrays.asList("nf", "pv", "hs", "dp").contains(str);
    }

    static boolean fast(Context context) {
        return read(context).optBoolean("fast");
    }

    static synchronized void patch(Context context, JSONObject jSONObject) {
        try {
            JSONObject jSONObject2 = read(context);
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("playerPins");
            if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() == 4) {
                HashSet hashSet = new HashSet();
                boolean z3 = true;
                for (int i3 = 0; i3 < 4; i3++) {
                    String strOptString = jSONArrayOptJSONArray.optString(i3);
                    if (!PlayerSheet.allowed(strOptString) || !hashSet.add(strOptString)) {
                        z3 = false;
                    }
                }
                if (z3) {
                    jSONObject2.put("playerPins", jSONArrayOptJSONArray);
                }
            }
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("captions");
            if (jSONObjectOptJSONObject != null) {
                int iOptInt = jSONObjectOptJSONObject.optInt("size", 22);
                int iOptInt2 = jSONObjectOptJSONObject.optInt(AppStateModule.APP_STATE_BACKGROUND, 75);
                String strOptString2 = jSONObjectOptJSONObject.optString("color", "#ffffff");
                if (Arrays.asList(16, 22, 30).contains(Integer.valueOf(iOptInt)) && Arrays.asList(0, 75, 100).contains(Integer.valueOf(iOptInt2)) && Arrays.asList("#ffffff", "#ffff00").contains(strOptString2)) {
                    jSONObject2.put("captions", new JSONObject().put("size", iOptInt).put("color", strOptString2).put(AppStateModule.APP_STATE_BACKGROUND, iOptInt2));
                }
            }
            if (jSONObject.has("theme") && Arrays.asList("gold", "black", "blue").contains(jSONObject.optString("theme"))) {
                jSONObject2.put("theme", jSONObject.optString("theme"));
            }
            if (jSONObject.has("reduced")) {
                jSONObject2.put("reduced", jSONObject.optBoolean("reduced"));
            }
            if (jSONObject.has("fast")) {
                jSONObject2.put("fast", jSONObject.optBoolean("fast"));
            }
            if (service(jSONObject.optString("provider"))) {
                jSONObject2.put("provider", jSONObject.optString("provider"));
            }
            String[] strArr = {"seasons", "playback"};
            for (int i4 = 0; i4 < 2; i4++) {
                String str = strArr[i4];
                JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject(str);
                if (jSONObjectOptJSONObject2 != null && jSONObjectOptJSONObject2.toString().length() < 12000 && jSONObjectOptJSONObject2.length() <= 50) {
                    jSONObject2.put(str, jSONObjectOptJSONObject2);
                }
            }
            if (jSONObject.optBoolean("reset")) {
                jSONObject2.remove("seasons");
                jSONObject2.remove("playback");
                jSONObject2.remove("downloads");
            }
            jSONObject2.put("updated", System.currentTimeMillis());
            context.getSharedPreferences(STORE, 0).edit().putString("value", jSONObject2.toString()).commit();
        } catch (Exception e4) {
        }
    }

    static synchronized JSONObject download(Context context, String str) {
        JSONObject jSONObjectOptJSONObject;
        jSONObjectOptJSONObject = read(context).optJSONObject("downloads");
        return jSONObjectOptJSONObject == null ? null : jSONObjectOptJSONObject.optJSONObject(str);
    }

    static synchronized void rememberDownload(Context context, JSONObject jSONObject, boolean z3) {
        String strOptString = jSONObject.optString("provider");
        if (service(strOptString)) {
            try {
                JSONObject jSONObject2 = read(context);
                JSONObject jSONObjectOptJSONObject = jSONObject2.optJSONObject("downloads");
                if (jSONObjectOptJSONObject == null) {
                    jSONObjectOptJSONObject = new JSONObject();
                }
                JSONObject jSONObject3 = new JSONObject();
                String[] strArr = {"quality", "audio", "audioLanguage", "audioDefault", "qualityLabel"};
                for (int i3 = 0; i3 < 5; i3++) {
                    String str = strArr[i3];
                    jSONObject3.put(str, jSONObject.opt(str));
                }
                jSONObject3.put("wifi", z3);
                jSONObjectOptJSONObject.put(strOptString, jSONObject3);
                jSONObject2.put("downloads", jSONObjectOptJSONObject).put("updated", System.currentTimeMillis());
                context.getSharedPreferences(STORE, 0).edit().putString("value", jSONObject2.toString()).commit();
            } catch (Exception e4) {
            }
        }
    }
}
