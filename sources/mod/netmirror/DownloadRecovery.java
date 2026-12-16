package mod.netmirror;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import java.util.Arrays;
import java.util.Locale;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class DownloadRecovery {

    static final class OptionsNeeded extends Exception {
        OptionsNeeded(String str) {
            super(str);
        }
    }

    DownloadRecovery() {
    }

    static boolean needsChoice(JSONObject jSONObject) {
        if (jSONObject == null || !"failed".equals(jSONObject.optString("status"))) {
            return false;
        }
        String lowerCase = jSONObject.optString("error").toLowerCase(Locale.ROOT);
        return jSONObject.optBoolean("optionsRequired") || jSONObject.optBoolean("sourceRejected") || (lowerCase.contains("selected quality") && lowerCase.contains("available")) || (lowerCase.contains("selected audio") && lowerCase.contains("available"));
    }

    static /* synthetic */ void lambda$offer$0(Context context, JSONObject jSONObject) {
        boolean z3 = context instanceof Activity;
        if (z3) {
            Activity activity = (Activity) context;
            if (activity.isFinishing() || activity.isDestroyed()) {
                return;
            }
        }
        Intent intentPutExtra = new Intent(context, (Class<?>) DownloadOptionsActivity.class).putExtra("download", jSONObject.toString());
        if (!z3) {
            intentPutExtra.addFlags(268435456);
        }
        context.startActivity(intentPutExtra);
    }

    static void offer(final Context context, JSONObject jSONObject, String str) {
        try {
            final JSONObject jSONObjectPut = new JSONObject(jSONObject.toString()).put("reselect", true).put("batchAuto", false).put("qualityReason", str);
            new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: mod.netmirror.DownloadRecovery$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    DownloadRecovery.lambda$offer$0(context, jSONObjectPut);
                }
            });
        } catch (Exception e4) {
        }
    }

    static void open(Activity activity, long j3) {
        String str = "hls";
        JSONObject jSONObject = HlsDownloads.get(activity, j3);
        if (jSONObject == null || SourceCooldown.allow(activity, jSONObject.optString("url"))) {
            if (jSONObject != null && jSONObject.optBoolean("sourceRejected")) {
                if (HlsDownloadService.active(j3)) {
                    return;
                }
                DownloadRetry.begin(activity, jSONObject);
                return;
            }
            if (jSONObject == null || HlsDownloadService.active(j3) || !Arrays.asList("failed", "paused").contains(jSONObject.optString("status"))) {
                Toast.makeText(activity, "Pause this download before changing quality", 0).show();
                return;
            }
            try {
                JSONObject jSONObject2 = new JSONObject(jSONObject.toString());
                JSONObject jSONObjectPut = jSONObject2.put("recoveryId", j3);
                if (!jSONObject.optBoolean("hls", true)) {
                    str = "file";
                }
                jSONObjectPut.put("format", str).put("planned", false);
                String[] strArr = {"batchId", "batchAuto", "batchCount", "batchStage", "afterEpisode", "optionsRequired"};
                for (int i3 = 0; i3 < 6; i3++) {
                    jSONObject2.remove(strArr[i3]);
                }
                offer(activity, jSONObject2, "Choose an available quality and audio language. Confirming restarts only this episode; Cancel keeps the current download.");
            } catch (Exception e4) {
            }
        }
    }

    static /* synthetic */ void lambda$report$1(Activity activity, long j3, DialogInterface dialogInterface, int i3) {
        if (HlsDownloads.get(activity, j3) == null) {
            return;
        }
        try {
            HlsDownloads.patch(activity, j3, new JSONObject().put("status", "failed").put("sourceRejected", true).put("error", "Reported incorrect video. Wait for the source to recover, then download again."));
            OfflineThumbnails.remove(activity, j3);
        } catch (Exception e4) {
        }
        Toast.makeText(activity, "Marked incorrect · Choose Download again after the source recovers", 1).show();
    }

    static AlertDialog report(final Activity activity, final long j3) {
        return new AlertDialog.Builder(activity).setTitle("Incorrect saved video?").setMessage("Use this if the saved video contains a server error or the wrong content. The file stays on your phone until you confirm a replacement download.").setNegativeButton("Keep", (DialogInterface.OnClickListener) null).setPositiveButton("Mark incorrect", new DialogInterface.OnClickListener() { // from class: mod.netmirror.DownloadRecovery$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                DownloadRecovery.lambda$report$1(activity, j3, dialogInterface, i3);
            }
        }).show();
    }

    static long selected(Context context, JSONObject jSONObject, boolean z3) throws Exception {
        long jOptLong = jSONObject.optLong("recoveryId", 0L);
        if (jOptLong >= -1) {
            return HlsDownloads.add(context, jSONObject, z3);
        }
        long jReplace = HlsDownloads.replace(context, jOptLong, jSONObject, z3);
        SharedPreferences sharedPreferences = context.getSharedPreferences(OfflineActivity.class.getName(), 0);
        int i3 = sharedPreferences.getInt("position-" + jOptLong, 0);
        if (i3 > 0) {
            sharedPreferences.edit().putInt("position-" + jReplace, i3).remove("position-" + jOptLong).apply();
        }
        return jReplace;
    }
}
