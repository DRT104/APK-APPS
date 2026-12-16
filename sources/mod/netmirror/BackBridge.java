package mod.netmirror;

import android.app.Activity;
import android.os.Build;
import android.window.OnBackInvokedCallback;
import java.util.IdentityHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
final class BackBridge {
    BackBridge() {
    }

    static void attach(Activity activity) {
        if (activity == null || Build.VERSION.SDK_INT < 33) {
            return;
        }
        Api33.attach(activity);
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Api33 {
        private static final Map<Activity, OnBackInvokedCallback> callbacks = new IdentityHashMap();

        private Api33() {
        }

        static void attach(final Activity activity) {
            if (callbacks.containsKey(activity)) {
                return;
            }
            OnBackInvokedCallback onBackInvokedCallback = new OnBackInvokedCallback() { // from class: mod.netmirror.BackBridge$Api33$$ExternalSyntheticLambda0
                @Override // android.window.OnBackInvokedCallback
                public final void onBackInvoked() {
                    BackBridge.Api33.lambda$attach$0(activity);
                }
            };
            try {
                activity.getOnBackInvokedDispatcher().registerOnBackInvokedCallback(0, onBackInvokedCallback);
                callbacks.put(activity, onBackInvokedCallback);
            } catch (RuntimeException e4) {
            }
        }

        static /* synthetic */ void lambda$attach$0(Activity activity) {
            if (activity.isFinishing()) {
                return;
            }
            activity.onBackPressed();
        }

        static void detach(Activity activity) {
            OnBackInvokedCallback onBackInvokedCallbackRemove = callbacks.remove(activity);
            if (onBackInvokedCallbackRemove != null) {
                try {
                    activity.getOnBackInvokedDispatcher().unregisterOnBackInvokedCallback(onBackInvokedCallbackRemove);
                } catch (RuntimeException e4) {
                }
            }
        }
    }

    static void detach(Activity activity) {
        if (activity == null || Build.VERSION.SDK_INT < 33) {
            return;
        }
        Api33.detach(activity);
    }
}
