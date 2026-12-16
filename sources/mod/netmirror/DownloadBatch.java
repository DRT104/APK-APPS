package mod.netmirror;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.webkit.WebView;
import java.lang.ref.WeakReference;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class DownloadBatch {
    private static long synced;
    private static final Map<String, JSONObject> preferences = new LinkedHashMap();
    private static final ExecutorService worker = Executors.newSingleThreadExecutor();
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static WeakReference<WebView> page = new WeakReference<>(null);

    DownloadBatch() {
    }

    static void page(WebView webView) {
        page = new WeakReference<>(webView);
    }

    static void selected(Context context, JSONObject jSONObject, boolean z3) throws Exception {
        DownloadRecovery.selected(context, jSONObject, z3);
        final WebView webView = page.get();
        if (webView != null) {
            main.post(new Runnable() { // from class: mod.netmirror.DownloadBatch$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    DownloadBatch.lambda$selected$0(webView);
                }
            });
        }
        String strOptString = jSONObject.optString("batchId");
        if (!strOptString.isEmpty()) {
            JSONObject jSONObjectPut = new JSONObject().put("quality", jSONObject.optInt("quality")).put("qualityLabel", jSONObject.optString("qualityLabel")).put("audio", jSONObject.optString("audio")).put("audioLanguage", jSONObject.optString("audioLanguage")).put("audioDefault", jSONObject.optString("audioDefault")).put("wifi", z3).put("created", System.currentTimeMillis());
            synchronized (preferences) {
                if (preferences.size() > 8) {
                    preferences.clear();
                }
                preferences.put(strOptString, jSONObjectPut);
            }
        }
        ack(jSONObject, true, "");
    }

    static /* synthetic */ void lambda$selected$0(WebView webView) {
        if (OfflineDownloads.trusted(webView)) {
            webView.evaluateJavascript("window.drtMotion?.fly();window.nmCleanUI?.toast('Added to Downloads')", null);
        }
    }

    static void cancelled(JSONObject jSONObject) {
        synchronized (preferences) {
            preferences.remove(jSONObject.optString("batchId"));
        }
        ack(jSONObject, false, "", true);
    }

    private static void ack(JSONObject jSONObject, boolean z3, String str) {
        ack(jSONObject, z3, str, false);
    }

    private static void ack(JSONObject jSONObject, boolean z3, String str, boolean z4) {
        final WebView webView;
        String strOptString = jSONObject.optString("batchId");
        if (strOptString.isEmpty() || (webView = page.get()) == null) {
            return;
        }
        try {
            final String string = new JSONObject().put("batchId", strOptString).put("ok", z3).put("cancelled", z4).put("error", str).toString();
            main.post(new Runnable() { // from class: mod.netmirror.DownloadBatch$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    DownloadBatch.lambda$ack$1(webView, string);
                }
            });
        } catch (Exception e4) {
        }
    }

    static /* synthetic */ void lambda$ack$1(WebView webView, String str) {
        if (OfflineDownloads.trusted(webView)) {
            webView.evaluateJavascript("window.nmOffline?.nativeResult(" + str + ")", null);
        }
    }

    static boolean automatic(final Context context, final JSONObject jSONObject) {
        final JSONObject jSONObject2;
        if (!jSONObject.optBoolean("batchAuto")) {
            return false;
        }
        final Context applicationContext = context.getApplicationContext();
        DownloadManifests.context(applicationContext);
        synchronized (preferences) {
            jSONObject2 = preferences.get(jSONObject.optString("batchId"));
        }
        if (jSONObject2 == null || System.currentTimeMillis() - jSONObject2.optLong("created") > 1800000) {
            DownloadRecovery.offer(context, jSONObject, "Choose download options again for this episode.");
            return true;
        }
        worker.execute(new Runnable() { // from class: mod.netmirror.DownloadBatch$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() throws DownloadRecovery.OptionsNeeded {
                DownloadBatch.lambda$automatic$2(jSONObject, jSONObject2, applicationContext, context);
            }
        });
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:102:0x0136 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:106:0x0138 A[SYNTHETIC] */
    static /* synthetic */ void lambda$automatic$2(JSONObject jSONObject, JSONObject jSONObject2, Context context, Context context2) throws DownloadRecovery.OptionsNeeded {
        JSONObject jSONObject3;
        HlsManifest.Choice next;
        HlsManifest.Audio audio;
        try {
            if ("hls".equals(jSONObject.optString("format"))) {
                DownloadManifests.Result resultLoad = DownloadManifests.load(jSONObject.optString("url"), jSONObject);
                Iterator<HlsManifest.Choice> it = HlsManifest.options(resultLoad.address, resultLoad.text).iterator();
                while (true) {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    Iterator<HlsManifest.Choice> it2 = it;
                    if (next.height == jSONObject2.optInt("quality")) {
                        break;
                    } else {
                        it = it2;
                    }
                }
                if (next == null) {
                    throw new DownloadRecovery.OptionsNeeded("Your chosen quality is unavailable for this episode. Choose one of the available qualities to continue the series download.");
                }
                jSONObject.put("url", resultLoad.address).put("explicitChoice", true).put("variantKey", next.key).put("audioKey", "");
                if (!next.audios.isEmpty()) {
                    Iterator<HlsManifest.Audio> it3 = next.audios.iterator();
                    while (true) {
                        if (!it3.hasNext()) {
                            audio = null;
                            break;
                        }
                        HlsManifest.Audio next2 = it3.next();
                        if (!jSONObject2.optString("audioLanguage").isEmpty()) {
                            if (next2.language.equalsIgnoreCase(jSONObject2.optString("audioLanguage"))) {
                                audio = next2;
                                break;
                            }
                        } else {
                            if (next2.name.equalsIgnoreCase(jSONObject2.optString("audio"))) {
                                audio = next2;
                                break;
                            }
                        }
                    }
                    if (audio == null) {
                        throw new DownloadRecovery.OptionsNeeded("Your chosen audio language is unavailable for this episode. Choose an available language to continue.");
                    }
                    jSONObject.put("audioKey", audio.key);
                } else if ((!jSONObject2.optString("audioLanguage").isEmpty() || !jSONObject2.optString("audioDefault").isEmpty()) && !includes(jSONObject.optJSONArray("audioTracks"), jSONObject2)) {
                    throw new DownloadRecovery.OptionsNeeded("Choose an available audio language for this episode to continue.");
                }
            } else {
                JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("files");
                if (jSONArrayOptJSONArray == null) {
                    jSONObject3 = null;
                    break;
                }
                int i3 = 0;
                while (true) {
                    if (i3 >= jSONArrayOptJSONArray.length()) {
                        jSONObject3 = null;
                        break;
                    }
                    JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i3);
                    if (jSONObjectOptJSONObject != null) {
                        if (jSONObject2.optInt("quality") > 0) {
                            if (jSONObjectOptJSONObject.optInt("height") == jSONObject2.optInt("quality")) {
                                if (DownloadFile.supported(jSONObjectOptJSONObject.optString("url"))) {
                                    jSONObject3 = jSONObjectOptJSONObject;
                                    break;
                                }
                            } else {
                                continue;
                            }
                        } else if (jSONArrayOptJSONArray.length() == 1 || jSONObjectOptJSONObject.optString("label").equals(jSONObject2.optString("qualityLabel"))) {
                            if (DownloadFile.supported(jSONObjectOptJSONObject.optString("url"))) {
                                jSONObject3 = jSONObjectOptJSONObject;
                                break;
                            }
                        }
                    }
                    i3++;
                }
                if (jSONObject3 == null) {
                    throw new DownloadRecovery.OptionsNeeded("Your chosen quality is unavailable for this episode. Choose an available file to continue.");
                }
                jSONObject.put("url", jSONObject3.optString("url"));
                if ((!jSONObject2.optString("audioLanguage").isEmpty() || !jSONObject2.optString("audioDefault").isEmpty()) && !includes(jSONObject.optJSONArray("audioTracks"), jSONObject2)) {
                    throw new DownloadRecovery.OptionsNeeded("Choose an available audio language for this episode to continue.");
                }
            }
            String[] strArr = {"quality", "qualityLabel", "audio", "audioLanguage", "audioDefault"};
            for (int i4 = 0; i4 < 5; i4++) {
                String str = strArr[i4];
                jSONObject.put(str, jSONObject2.opt(str));
            }
            HlsDownloads.add(context, jSONObject, jSONObject2.optBoolean("wifi", true));
            ack(jSONObject, true, "");
        } catch (Exception e4) {
            if (e4 instanceof DownloadRecovery.OptionsNeeded) {
                DownloadRecovery.offer(context2, jSONObject, e4.getMessage());
            } else {
                ack(jSONObject, false, e4.getMessage() == null ? "Could not prepare this episode" : e4.getMessage());
            }
        }
    }

    private static boolean includes(JSONArray jSONArray, JSONObject jSONObject) {
        if (jSONArray != null) {
            for (int i3 = 0; i3 < jSONArray.length(); i3++) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i3);
                if (jSONObjectOptJSONObject != null) {
                    if (!jSONObject.optString("audioLanguage").isEmpty() && jSONObjectOptJSONObject.optString("language").equalsIgnoreCase(jSONObject.optString("audioLanguage"))) {
                        return true;
                    }
                    if (!jSONObject.optString("audio").isEmpty() && jSONObjectOptJSONObject.optString("name").equalsIgnoreCase(jSONObject.optString("audio"))) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    static void sync(Context context, WebView webView) {
        if (!OfflineDownloads.trusted(webView) || SystemClock.elapsedRealtime() - synced < 4000) {
            return;
        }
        synced = SystemClock.elapsedRealtime();
        JSONArray jSONArrayEntries = HlsDownloads.entries(context);
        JSONArray jSONArray = new JSONArray();
        for (int i3 = 0; i3 < jSONArrayEntries.length(); i3++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayEntries.optJSONObject(i3);
            if (jSONObjectOptJSONObject != null && !jSONObjectOptJSONObject.optString("episodeKey").isEmpty()) {
                try {
                    jSONArray.put(new JSONObject().put("key", jSONObjectOptJSONObject.optString("episodeKey")).put("status", jSONObjectOptJSONObject.optString("status")).put("done", jSONObjectOptJSONObject.optInt("done")).put("total", jSONObjectOptJSONObject.optInt("total")).put("watched", jSONObjectOptJSONObject.optBoolean("watched")).put("watchCleared", jSONObjectOptJSONObject.optBoolean("watchCleared")).put("position", jSONObjectOptJSONObject.optInt("position")).put("duration", jSONObjectOptJSONObject.optInt("duration")));
                } catch (Exception e4) {
                }
            }
        }
        int i4 = 0;
        int iProgress = 0;
        int i5 = 0;
        for (int i6 = 0; i6 < jSONArrayEntries.length(); i6++) {
            JSONObject jSONObjectOptJSONObject2 = jSONArrayEntries.optJSONObject(i6);
            if (jSONObjectOptJSONObject2 != null) {
                String strOptString = jSONObjectOptJSONObject2.optString("status");
                if ("ready".equals(strOptString)) {
                    i5++;
                }
                if ("queued".equals(strOptString) || "wifi".equals(strOptString) || "downloading".equals(strOptString)) {
                    i4++;
                    if ("downloading".equals(strOptString)) {
                        iProgress = OfflineMath.progress(jSONObjectOptJSONObject2.optLong("done"), jSONObjectOptJSONObject2.optLong("total")) / 10;
                    }
                }
            }
        }
        webView.evaluateJavascript("window.nmEpisodeDownloads?.sync(" + jSONArray + ");window.drtPolish?.transfers(" + i4 + "," + iProgress + "," + i5 + "," + (iProgress > 0) + ")", null);
    }

    static void progress(Context context, JSONObject jSONObject) {
        String strOptString = jSONObject.optString("episodeKey");
        if (strOptString.length() > 250 || strOptString.isEmpty()) {
            return;
        }
        JSONArray jSONArrayEntries = HlsDownloads.entries(context);
        for (int i3 = 0; i3 < jSONArrayEntries.length(); i3++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayEntries.optJSONObject(i3);
            if (jSONObjectOptJSONObject != null && strOptString.equals(jSONObjectOptJSONObject.optString("episodeKey"))) {
                HlsDownloads.progress(context, jSONObjectOptJSONObject.optLong("id"), Math.max(0, jSONObject.optInt("position")), Math.max(0, jSONObject.optInt("duration")), jSONObject.optBoolean("completed"));
            }
        }
    }
}
