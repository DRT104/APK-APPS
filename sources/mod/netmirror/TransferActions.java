package mod.netmirror;

import android.R;
import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class TransferActions extends BroadcastReceiver {
    private static final int PAUSED = 4911;
    private static final ExecutorService worker = Executors.newSingleThreadExecutor();

    private static PendingIntent intent(Context context, long j3, String str) {
        return PendingIntent.getBroadcast(context, 0, new Intent(context, (Class<?>) TransferActions.class).setAction(str).setData(Uri.parse("drt-download://job/" + j3)).putExtra("job", j3), 201326592);
    }

    static void buttons(Context context, Notification.Builder builder, long j3, boolean z3) {
        if (j3 >= -1) {
            return;
        }
        builder.addAction(z3 ? R.drawable.ic_media_play : R.drawable.ic_media_pause, z3 ? "Resume" : "Pause", intent(context, j3, z3 ? "resume" : "pause"));
        builder.addAction(R.drawable.ic_menu_close_clear_cancel, "Cancel", intent(context, j3, "cancel"));
    }

    static void clear(Context context, long j3) {
        ((NotificationManager) context.getSystemService("notification")).cancel("transfer-" + j3, PAUSED);
    }

    private static void paused(Context context, long j3, JSONObject jSONObject) {
        Notification.Builder builder = Build.VERSION.SDK_INT >= 26 ? new Notification.Builder(context, "nm-offline") : new Notification.Builder(context);
        builder.setSmallIcon(R.drawable.stat_sys_download).setOnlyAlertOnce(true).setContentTitle("Download paused").setContentText(jSONObject.optString("title", "DRT")).setContentIntent(PendingIntent.getActivity(context, PAUSED, new Intent(context, (Class<?>) OfflineActivity.class), 201326592));
        buttons(context, builder, j3, true);
        ((NotificationManager) context.getSystemService("notification")).notify("transfer-" + j3, PAUSED, builder.build());
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        final long longExtra = intent.getLongExtra("job", 0L);
        if (longExtra >= -1) {
            return;
        }
        final Context applicationContext = context.getApplicationContext();
        final String action = intent.getAction();
        final BroadcastReceiver.PendingResult pendingResultGoAsync = goAsync();
        worker.execute(new Runnable() { // from class: mod.netmirror.TransferActions$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                TransferActions.lambda$onReceive$0(applicationContext, longExtra, action, pendingResultGoAsync);
            }
        });
    }

    static /* synthetic */ void lambda$onReceive$0(Context context, long j3, String str, BroadcastReceiver.PendingResult pendingResult) {
        try {
            synchronized (HlsDownloads.class) {
                JSONObject jSONObject = HlsDownloads.get(context, j3);
                if (jSONObject != null && !HlsDownloads.ready(context, j3)) {
                    String strOptString = jSONObject.optString("status");
                    boolean zEquals = "paused".equals(strOptString);
                    boolean z3 = "downloading".equals(strOptString) || "wifi".equals(strOptString);
                    if ("pause".equals(str) && z3) {
                        HlsDownloads.pause(context, j3);
                        paused(context, j3, jSONObject);
                    } else if ("resume".equals(str) && zEquals) {
                        HlsDownloads.start(context, j3);
                        JSONObject jSONObject2 = HlsDownloads.get(context, j3);
                        if (jSONObject2 != null && !"paused".equals(jSONObject2.optString("status"))) {
                            clear(context, j3);
                        }
                    } else if ("cancel".equals(str) && (zEquals || z3)) {
                        HlsDownloads.remove(context, j3);
                        clear(context, j3);
                    }
                    pendingResult.finish();
                    return;
                }
                clear(context, j3);
                pendingResult.finish();
            }
        } catch (Throwable th) {
            pendingResult.finish();
            throw th;
        }
    }
}
