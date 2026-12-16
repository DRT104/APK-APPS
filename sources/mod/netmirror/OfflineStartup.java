package mod.netmirror;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.GradientDrawable;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;

/* JADX INFO: loaded from: classes.dex */
public final class OfflineStartup extends Activity {
    private static Button fallback;
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static Activity owner;
    private static Runnable pending;

    public static boolean online(Context context) {
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            Network activeNetwork = connectivityManager.getActiveNetwork();
            NetworkCapabilities networkCapabilities = activeNetwork == null ? null : connectivityManager.getNetworkCapabilities(activeNetwork);
            boolean z3 = true;
            boolean z4 = networkCapabilities != null;
            boolean z5 = networkCapabilities != null && networkCapabilities.hasCapability(12);
            if (networkCapabilities == null || !networkCapabilities.hasCapability(16)) {
                z3 = false;
            }
            return usable(z4, z5, z3);
        } catch (Exception e4) {
            return false;
        }
    }

    public static boolean usable(boolean z3, boolean z4, boolean z5) {
        return OfflineMath.online(z3, z4, z5);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        IntroCleanup.run(this);
        FriendlyBridge.begin();
        startActivity(online(this) ? new Intent().setClassName(getPackageName(), "app.netmirror.nmv2.MainActivity").putExtra("nm_try_online", true).putExtra("drt_intro_start", true).addFlags(67108864) : new Intent(this, (Class<?>) OfflineActivity.class).putExtra("drt_intro_start", true));
        finish();
        overridePendingTransition(0, 0);
    }

    static void browse(Activity activity) {
        activity.startActivity(new Intent().setClassName(activity.getPackageName(), "app.netmirror.nmv2.MainActivity").putExtra("nm_try_online", true).addFlags(67108864));
    }

    static /* synthetic */ void lambda$resume$0(Activity activity, View view) {
        clear();
        activity.startActivity(new Intent(activity, (Class<?>) OfflineActivity.class));
    }

    static /* synthetic */ void lambda$resume$1(final Activity activity) {
        if (owner != activity || activity.isFinishing() || activity.isDestroyed()) {
            return;
        }
        fallback = new Button(activity);
        fallback.setText("Open offline downloads");
        fallback.setAllCaps(false);
        fallback.setTextColor(-1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-266198488);
        gradientDrawable.setCornerRadius(activity.getResources().getDisplayMetrics().density * 24.0f);
        fallback.setBackground(gradientDrawable);
        int i3 = (int) (activity.getResources().getDisplayMetrics().density * 16.0f);
        int i4 = i3 / 2;
        fallback.setPadding(i3, i4, i3, i4);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 81);
        layoutParams.bottomMargin = i3 * 3;
        fallback.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.OfflineStartup$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                OfflineStartup.lambda$resume$0(activity, view);
            }
        });
        activity.addContentView(fallback, layoutParams);
    }

    static boolean resume(final Activity activity) {
        clear();
        boolean booleanExtra = activity.getIntent().getBooleanExtra("drt_intro_start", false);
        if (!online(activity) && !activity.getIntent().getBooleanExtra("nm_try_online", false)) {
            activity.startActivity(new Intent(activity, (Class<?>) OfflineActivity.class).putExtra("drt_intro_start", booleanExtra));
            activity.finish();
            return false;
        }
        activity.getIntent().removeExtra("nm_try_online");
        if (booleanExtra) {
            activity.getIntent().removeExtra("drt_intro_start");
            StartupTransition.show(activity, false);
        }
        StartupTransition.resume(activity);
        owner = activity;
        if (StartupTransition.showing(activity)) {
            return true;
        }
        pending = new Runnable() { // from class: mod.netmirror.OfflineStartup$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                OfflineStartup.lambda$resume$1(activity);
            }
        };
        main.postDelayed(pending, 8000L);
        return true;
    }

    static void loaded(Activity activity) {
        StartupTransition.ready(activity);
        if (owner == activity) {
            clear();
        }
    }

    static void clear() {
        if (pending != null) {
            main.removeCallbacks(pending);
        }
        pending = null;
        if (fallback != null && (fallback.getParent() instanceof ViewGroup)) {
            ((ViewGroup) fallback.getParent()).removeView(fallback);
        }
        fallback = null;
        owner = null;
    }
}
