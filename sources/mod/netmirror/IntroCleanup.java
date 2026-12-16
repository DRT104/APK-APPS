package mod.netmirror;

import android.app.job.JobScheduler;
import android.content.Context;
import android.content.SharedPreferences;

/* JADX INFO: loaded from: classes.dex */
final class IntroCleanup {
    IntroCleanup() {
    }

    static void run(Context context) {
        try {
            JobScheduler jobScheduler = (JobScheduler) context.getSystemService("jobscheduler");
            if (jobScheduler != null) {
                jobScheduler.cancel(4808);
                jobScheduler.cancel(4809);
            }
        } catch (RuntimeException e4) {
        }
        SharedPreferences sharedPreferences = context.getSharedPreferences("drt-auto-intro", 0);
        if (sharedPreferences.getBoolean("removed-v53", false)) {
            return;
        }
        context.getSharedPreferences("drt-intros", 0).edit().putString("ranges", IntroTimings.read(context).toString()).apply();
        sharedPreferences.edit().clear().putBoolean("removed-v53", true).apply();
    }
}
