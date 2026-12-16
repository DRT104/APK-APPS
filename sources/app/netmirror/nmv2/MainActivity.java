package app.netmirror.nmv2;

import android.content.res.Configuration;
import android.os.Build;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.Window;
import android.view.WindowManager;
import androidx.core.view.AbstractC0255m0;
import androidx.core.view.C0257n0;
import androidx.core.view.M0;
import com.facebook.react.defaults.b;
import mod.netmirror.PlayerControls;
import mod.netmirror.StartupTransition;
import p014d1.AbstractActivityC0467s;
import p014d1.C0471w;

/* JADX INFO: loaded from: classes.dex */
public final class MainActivity extends AbstractActivityC0467s {
    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (PlayerControls.dispatch(this, motionEvent)) {
            return true;
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // p014d1.AbstractActivityC0467s, androidx.activity.ComponentActivity, android.app.Activity
    public void onBackPressed() {
        if (PlayerControls.back()) {
            return;
        }
        super.onBackPressed();
    }

    @Override // p014d1.AbstractActivityC0467s, androidx.fragment.app.ActivityC0281j, androidx.activity.ComponentActivity, androidx.core.app.f, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (Build.VERSION.SDK_INT >= 28) {
            Window window = getWindow();
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.layoutInDisplayCutoutMode = 1;
            window.setAttributes(attributes);
        }
        setRequestedOrientation(13);
        AbstractC0255m0.b(getWindow(), false);
        getWindow().setFlags(512, 512);
        M0 m3 = new M0(getWindow(), getWindow().getDecorView());
        m3.a(C0257n0.m.e());
        m3.e(2);
        getWindow().setNavigationBarColor(0);
        getWindow().setStatusBarColor(0);
    }

    @Override // p014d1.AbstractActivityC0467s, androidx.appcompat.app.c, androidx.fragment.app.ActivityC0281j, android.app.Activity
    protected void onDestroy() {
        StartupTransition.destroy(this);
        super.onDestroy();
    }

    @Override // p014d1.AbstractActivityC0467s, androidx.fragment.app.ActivityC0281j, android.app.Activity
    protected void onPause() {
        PlayerControls.pause();
        super.onPause();
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onPictureInPictureModeChanged(boolean z3, Configuration configuration) {
        super.onPictureInPictureModeChanged(z3, configuration);
        PlayerControls.pipChanged(z3);
    }

    @Override // p014d1.AbstractActivityC0467s, androidx.fragment.app.ActivityC0281j, android.app.Activity
    protected void onResume() {
        super.onResume();
        PlayerControls.resume(this);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // p014d1.AbstractActivityC0467s, android.app.Activity
    public void onUserLeaveHint() {
        PlayerControls.pipLeave(this);
        super.onUserLeaveHint();
    }

    @Override // p014d1.AbstractActivityC0467s, android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z3) {
        super.onWindowFocusChanged(z3);
        if (z3) {
            AbstractC0255m0.a(getWindow(), getWindow().getDecorView()).a(C0257n0.m.e());
        }
    }

    @Override // p014d1.AbstractActivityC0467s
    protected C0471w p0() {
        return new b(this, q0(), false, 4, null);
    }

    protected String q0() {
        return "netmirror_beta";
    }

    @Override // android.app.Activity
    public void setRequestedOrientation(int i3) {
        super.setRequestedOrientation(PlayerControls.orientation(i3));
    }
}
