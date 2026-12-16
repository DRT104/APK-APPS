package mod.netmirror;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Environment;
import android.widget.Toast;
import java.io.File;
import java.io.IOException;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class HlsDownloads {
    static final String PREFS = "nm-hls-downloads";

    static synchronized JSONArray entries(Context context) {
        try {
        } catch (Exception e4) {
            return new JSONArray();
        }
        return new JSONArray(context.getSharedPreferences(PREFS, 0).getString("items", "[]"));
    }

    static synchronized void write(Context context, JSONArray jSONArray) {
        context.getSharedPreferences(PREFS, 0).edit().putString("items", jSONArray.toString()).commit();
    }

    static synchronized JSONObject get(Context context, long j3) {
        JSONArray jSONArrayEntries = entries(context);
        int i3 = 0;
        while (true) {
            if (i3 >= jSONArrayEntries.length()) {
                return null;
            }
            JSONObject jSONObjectOptJSONObject = jSONArrayEntries.optJSONObject(i3);
            if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.optLong("id") == j3) {
                return jSONObjectOptJSONObject;
            }
            i3++;
        }
    }

    static synchronized void patch(Context context, long j3, JSONObject jSONObject) {
        JSONArray jSONArrayEntries = entries(context);
        for (int i3 = 0; i3 < jSONArrayEntries.length(); i3++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayEntries.optJSONObject(i3);
            if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.optLong("id") == j3) {
                try {
                    Iterator<String> itKeys = jSONObject.keys();
                    while (itKeys.hasNext()) {
                        String next = itKeys.next();
                        jSONObjectOptJSONObject.put(next, jSONObject.get(next));
                    }
                    jSONObjectOptJSONObject.put("updated", System.currentTimeMillis());
                } catch (Exception e4) {
                }
            }
        }
        write(context, jSONArrayEntries);
    }

    static synchronized void update(Context context, long j3, String str, String str2, int i3, int i4, long j4) {
        if (!HlsDownloadService.interruptedJob(j3) || "paused".equals(str)) {
            try {
                patch(context, j3, new JSONObject().put("status", str).put("error", str2).put("done", i3).put("total", i4).put("bytes", j4));
            } catch (Exception e4) {
            }
        }
    }

    static File directory(Context context, long j3) throws IOException {
        if (j3 >= -1) {
            throw new IOException("Invalid download");
        }
        File externalFilesDir = context.getExternalFilesDir(Environment.DIRECTORY_MOVIES);
        if (externalFilesDir == null) {
            throw new IOException("Storage is unavailable");
        }
        File canonicalFile = new File(externalFilesDir, "offline-hls-" + (-j3)).getCanonicalFile();
        if (canonicalFile.getParentFile().equals(externalFilesDir.getCanonicalFile())) {
            return canonicalFile;
        }
        throw new IOException("Invalid download folder");
    }

    static File mediaFile(Context context, long j3) throws IOException {
        JSONObject jSONObject = get(context, j3);
        return new File(directory(context, j3), (jSONObject == null || !jSONObject.optString("url").split("\\?")[0].toLowerCase(Locale.ROOT).endsWith(".webm")) ? "video.mp4" : "video.webm");
    }

    static void start(Context context, long j3) {
        JSONObject jSONObject = get(context, j3);
        if (jSONObject == null) {
            return;
        }
        if (!SourceCooldown.allow(context, jSONObject.optString("url"))) {
            if (DownloadRecovery.needsChoice(jSONObject)) {
                return;
            }
            update(context, j3, "paused", "Source limit · Wait before retrying.", jSONObject.optInt("done"), jSONObject.optInt("total"), jSONObject.optLong("bytes"));
        } else {
            if (DownloadRecovery.needsChoice(jSONObject)) {
                if (context instanceof Activity) {
                    DownloadRecovery.open((Activity) context, j3);
                    return;
                }
                return;
            }
            try {
                patch(context, j3, new JSONObject().put("status", "queued").put("error", ""));
                Intent intentPutExtra = new Intent(context, (Class<?>) HlsDownloadService.class).putExtra("id", j3);
                if (Build.VERSION.SDK_INT >= 26) {
                    context.startForegroundService(intentPutExtra);
                } else {
                    context.startService(intentPutExtra);
                }
            } catch (Exception e4) {
                update(context, j3, "paused", "Open Downloads and tap Resume to continue.", jSONObject.optInt("done"), jSONObject.optInt("total"), jSONObject.optLong("bytes"));
            }
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:37:0x00c1, code lost:
    
        if (mod.netmirror.DownloadFile.supported(r10.optString("url")) != false) goto L38;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    static synchronized long add(android.content.Context r9, org.json.JSONObject r10, boolean r11) throws java.lang.Exception {
        /*
            Method dump skipped, instruction units count: 397
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: mod.netmirror.HlsDownloads.add(android.content.Context, org.json.JSONObject, boolean):long");
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x004e, code lost:
    
        if (mod.netmirror.DownloadFile.supported(r14.optString("url")) != false) goto L17;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    static synchronized long replace(android.content.Context r11, long r12, org.json.JSONObject r14, boolean r15) throws java.lang.Exception {
        /*
            Method dump skipped, instruction units count: 222
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: mod.netmirror.HlsDownloads.replace(android.content.Context, long, org.json.JSONObject, boolean):long");
    }

    static void enqueue(Activity activity, JSONObject jSONObject, boolean z3) {
        try {
            add(activity, jSONObject, z3);
            Toast.makeText(activity, "Added to Downloads", 0).show();
        } catch (Exception e4) {
            Toast.makeText(activity, e4.getMessage(), 1).show();
        }
    }

    static synchronized void recoverRunning(Context context) {
        JSONArray jSONArrayEntries = entries(context);
        boolean z3 = false;
        for (int i3 = 0; i3 < jSONArrayEntries.length(); i3++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayEntries.optJSONObject(i3);
            if (jSONObjectOptJSONObject != null && !HlsDownloadService.active(jSONObjectOptJSONObject.optLong("id")) && Arrays.asList("downloading", "wifi").contains(jSONObjectOptJSONObject.optString("status"))) {
                try {
                    jSONObjectOptJSONObject.put("status", "queued").put("error", "").put("updated", System.currentTimeMillis());
                    z3 = true;
                } catch (Exception e4) {
                }
            }
        }
        if (z3) {
            write(context, jSONArrayEntries);
        }
    }

    static synchronized JSONObject next(Context context) {
        JSONObject jSONObject;
        JSONArray jSONArrayEntries = entries(context);
        jSONObject = null;
        for (int i3 = 0; i3 < jSONArrayEntries.length(); i3++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayEntries.optJSONObject(i3);
            if (jSONObjectOptJSONObject != null && "queued".equals(jSONObjectOptJSONObject.optString("status")) && (jSONObject == null || jSONObjectOptJSONObject.optLong("queueOrder", jSONObjectOptJSONObject.optLong("created")) < jSONObject.optLong("queueOrder", jSONObject.optLong("created")))) {
                jSONObject = jSONObjectOptJSONObject;
            }
        }
        return jSONObject;
    }

    static synchronized JSONObject claim(Context context) {
        JSONObject next = next(context);
        if (next == null) {
            return null;
        }
        long jOptLong = next.optLong("id");
        HlsDownloadService.claim(jOptLong);
        update(context, jOptLong, "downloading", "", next.optInt("done"), next.optInt("total"), next.optLong("bytes"));
        return get(context, jOptLong);
    }

    static synchronized void first(Context context, long j3) {
        JSONArray jSONArrayEntries = entries(context);
        long jCurrentTimeMillis = System.currentTimeMillis();
        for (int i3 = 0; i3 < jSONArrayEntries.length(); i3++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayEntries.optJSONObject(i3);
            if (jSONObjectOptJSONObject != null) {
                jCurrentTimeMillis = Math.min(jCurrentTimeMillis, jSONObjectOptJSONObject.optLong("queueOrder", jSONObjectOptJSONObject.optLong("created")));
            }
        }
        try {
            patch(context, j3, new JSONObject().put("queueOrder", jCurrentTimeMillis - 1));
        } catch (Exception e4) {
        }
    }

    static synchronized void pause(Context context, long j3) {
        JSONObject jSONObject = get(context, j3);
        if (jSONObject != null && !"ready".equals(jSONObject.optString("status"))) {
            HlsDownloadService.cancel(j3);
            update(context, j3, "paused", "Paused · Resume when ready", jSONObject.optInt("done"), jSONObject.optInt("total"), jSONObject.optLong("bytes"));
        }
    }

    static synchronized void progress(Context context, long j3, int i3, int i4, boolean z3) {
        JSONObject jSONObject = get(context, j3);
        if (jSONObject != null) {
            try {
                JSONObject jSONObject2 = new JSONObject();
                if (z3) {
                    i3 = 0;
                }
                patch(context, j3, jSONObject2.put("position", i3).put("duration", i4).put("watched", z3 || jSONObject.optBoolean("watched")).put("watchCleared", z3 ? false : jSONObject.optBoolean("watchCleared")));
                if (z3) {
                    JSONArray jSONArrayEntries = entries(context);
                    for (int i5 = 0; i5 < jSONArrayEntries.length(); i5++) {
                        JSONObject jSONObjectOptJSONObject = jSONArrayEntries.optJSONObject(i5);
                        if (jSONObjectOptJSONObject != null && "planned".equals(jSONObjectOptJSONObject.optString("status")) && jSONObject.optString("episodeKey").equals(jSONObjectOptJSONObject.optString("afterEpisode")) && !jSONObject.optString("episodeKey").isEmpty()) {
                            start(context, jSONObjectOptJSONObject.optLong("id"));
                            break;
                        }
                    }
                }
            } catch (Exception e4) {
            }
        }
    }

    static synchronized void remove(Context context, long j3) {
        TransferActions.clear(context, j3);
        HlsDownloadService.cancel(j3);
        JSONArray jSONArrayEntries = entries(context);
        JSONArray jSONArray = new JSONArray();
        for (int i3 = 0; i3 < jSONArrayEntries.length(); i3++) {
            JSONObject jSONObjectOptJSONObject = jSONArrayEntries.optJSONObject(i3);
            if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.optLong("id") != j3) {
                jSONArray.put(jSONObjectOptJSONObject);
            }
        }
        write(context, jSONArray);
        try {
            File fileDirectory = directory(context, j3);
            delete(fileDirectory, fileDirectory);
        } catch (Exception e4) {
        }
    }

    private static void delete(File file, File file2) throws IOException {
        String canonicalPath = file.getCanonicalPath();
        String canonicalPath2 = file2.getCanonicalPath();
        if (!canonicalPath.equals(canonicalPath2) && !canonicalPath.startsWith(canonicalPath2 + File.separator)) {
            throw new IOException("Invalid path");
        }
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles != null) {
            for (File file3 : fileArrListFiles) {
                delete(file3, file2);
            }
        }
        if (file.exists() && !file.delete()) {
            throw new IOException("Could not remove file");
        }
    }

    static String label(JSONObject jSONObject) {
        String strOptString = jSONObject.optString("status");
        if ("ready".equals(strOptString)) {
            return (jSONObject.optBoolean("watched") ? "Watched" : "Ready offline") + (jSONObject.optString("qualityLabel").isEmpty() ? "" : " · " + jSONObject.optString("qualityLabel")) + (jSONObject.optString("audio").isEmpty() ? "" : " · " + jSONObject.optString("audio"));
        }
        if ("planned".equals(strOptString)) {
            return "Smart download · waits until previous episode is watched";
        }
        if ("queued".equals(strOptString)) {
            return "Queued";
        }
        if ("paused".equals(strOptString) || "failed".equals(strOptString)) {
            return jSONObject.optString("error", "Download paused");
        }
        if ("wifi".equals(strOptString)) {
            return "Waiting for Wi-Fi";
        }
        int iOptInt = jSONObject.optInt("total");
        return iOptInt > 0 ? "Downloading " + ((jSONObject.optInt("done") * 100) / iOptInt) + "% · " + DownloadEstimate.size(jSONObject.optLong("bytes")) : "Preparing video…";
    }

    static boolean ready(Context context, long j3) {
        JSONObject jSONObject = get(context, j3);
        if (jSONObject != null) {
            try {
                if ("ready".equals(jSONObject.optString("status"))) {
                    File fileDirectory = directory(context, j3);
                    return (jSONObject.optBoolean("hls", true) ? new File(fileDirectory, "master.m3u8") : mediaFile(context, j3)).isFile() && DownloadIntegrity.check(fileDirectory, false);
                }
            } catch (Exception e4) {
            }
        }
        return false;
    }
}
