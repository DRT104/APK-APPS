package mod.netmirror;

import android.app.Activity;
import android.app.PictureInPictureParams;
import android.os.Build;
import android.util.Rational;

/* JADX INFO: loaded from: classes.dex */
final class PlayerPip {
    PlayerPip() {
    }

    static void prepare(Activity activity, boolean z3) {
        if (Build.VERSION.SDK_INT < 26 || activity == null) {
            return;
        }
        try {
            PictureInPictureParams.Builder aspectRatio = new PictureInPictureParams.Builder().setAspectRatio(new Rational(16, 9));
            if (Build.VERSION.SDK_INT >= 31) {
                aspectRatio.setAutoEnterEnabled(z3);
            }
            activity.setPictureInPictureParams(aspectRatio.build());
        } catch (RuntimeException e4) {
        }
    }

    static void leave(Activity activity, boolean z3) {
        if (Build.VERSION.SDK_INT < 26 || Build.VERSION.SDK_INT >= 31 || !z3 || activity == null || activity.isFinishing()) {
            return;
        }
        try {
            activity.enterPictureInPictureMode(new PictureInPictureParams.Builder().setAspectRatio(new Rational(16, 9)).build());
        } catch (RuntimeException e4) {
        }
    }

    static boolean active(Activity activity) {
        return Build.VERSION.SDK_INT >= 26 && activity.isInPictureInPictureMode();
    }
}
