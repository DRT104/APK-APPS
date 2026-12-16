package mod.netmirror;

import android.app.Activity;
import android.view.Window;
import android.view.WindowManager;

/* JADX INFO: loaded from: classes.dex */
public final class LandscapePlayback {
    private Activity owner;
    private int previous = 13;
    private int priorRotation;
    private boolean watching;

    private void transition(Activity activity, boolean z3) {
        int i3;
        try {
            Window window = activity.getWindow();
            WindowManager.LayoutParams attributes = window.getAttributes();
            if (z3) {
                this.priorRotation = attributes.rotationAnimation;
            }
            if (z3) {
                i3 = CinemaMotion.enabled(activity) ? 1 : 2;
            } else {
                i3 = this.priorRotation;
            }
            attributes.rotationAnimation = i3;
            window.setAttributes(attributes);
        } catch (RuntimeException e4) {
        }
    }

    public boolean isWatching() {
        return this.watching;
    }

    public int resolve(int i3) {
        if (this.watching) {
            return 6;
        }
        return i3;
    }

    public void sync(Activity activity, boolean z3) {
        if (!z3 || activity == null || activity.isFinishing()) {
            Activity activity2 = this.owner;
            int i3 = this.previous;
            this.owner = null;
            this.watching = false;
            if (activity2 == null || activity2.isDestroyed()) {
                return;
            }
            try {
                activity2.setRequestedOrientation(i3);
                transition(activity2, false);
                return;
            } catch (RuntimeException e4) {
                return;
            }
        }
        if (this.owner != null && this.owner != activity) {
            sync(null, false);
        }
        if (!this.watching) {
            this.owner = activity;
            this.previous = activity.getRequestedOrientation();
            this.watching = true;
            transition(activity, true);
        }
        try {
            if (activity.getRequestedOrientation() != 6) {
                activity.setRequestedOrientation(6);
            }
        } catch (RuntimeException e5) {
        }
    }
}
