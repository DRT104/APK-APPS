package mod.netmirror;

import android.app.Activity;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.Build;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.FrameLayout;

/* JADX INFO: loaded from: classes.dex */
final class SideLevelBar extends View {
    private final Runnable dismiss;
    private final Paint paint;
    private int percent;

    /* JADX INFO: renamed from: lambda$new$0$mod-netmirror-SideLevelBar, reason: not valid java name */
    /* synthetic */ void m123lambda$new$0$modnetmirrorSideLevelBar() {
        if (getParent() instanceof ViewGroup) {
            ((ViewGroup) getParent()).removeView(this);
        }
    }

    private SideLevelBar(Context context) {
        super(context);
        this.paint = new Paint(1);
        this.dismiss = new Runnable() { // from class: mod.netmirror.SideLevelBar$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m123lambda$new$0$modnetmirrorSideLevelBar();
            }
        };
        setImportantForAccessibility(2);
    }

    static void show(Activity activity, boolean z3, int i3) {
        int systemWindowInsetLeft;
        int systemWindowInsetRight;
        ViewGroup viewGroup = (ViewGroup) activity.getWindow().getDecorView();
        SideLevelBar sideLevelBar = null;
        for (int i4 = 0; i4 < viewGroup.getChildCount(); i4++) {
            if (viewGroup.getChildAt(i4) instanceof SideLevelBar) {
                sideLevelBar = (SideLevelBar) viewGroup.getChildAt(i4);
            }
        }
        if (sideLevelBar == null) {
            sideLevelBar = new SideLevelBar(activity);
            viewGroup.addView(sideLevelBar);
        }
        float f3 = activity.getResources().getDisplayMetrics().density;
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(Math.round(6.0f * f3), Math.round(110.0f * f3), (z3 ? 3 : 5) | 16);
        WindowInsets rootWindowInsets = viewGroup.getRootWindowInsets();
        if (rootWindowInsets != null) {
            systemWindowInsetLeft = rootWindowInsets.getSystemWindowInsetLeft();
            systemWindowInsetRight = rootWindowInsets.getSystemWindowInsetRight();
            if (Build.VERSION.SDK_INT >= 28 && rootWindowInsets.getDisplayCutout() != null) {
                systemWindowInsetLeft = Math.max(systemWindowInsetLeft, rootWindowInsets.getDisplayCutout().getSafeInsetLeft());
                systemWindowInsetRight = Math.max(systemWindowInsetRight, rootWindowInsets.getDisplayCutout().getSafeInsetRight());
            }
        } else {
            systemWindowInsetLeft = 0;
            systemWindowInsetRight = 0;
        }
        float f4 = f3 * 24.0f;
        layoutParams.setMargins(systemWindowInsetLeft + Math.round(f4), 0, systemWindowInsetRight + Math.round(f4), 0);
        sideLevelBar.setLayoutParams(layoutParams);
        sideLevelBar.percent = Math.max(0, Math.min(100, i3));
        sideLevelBar.invalidate();
        sideLevelBar.bringToFront();
        sideLevelBar.removeCallbacks(sideLevelBar.dismiss);
        sideLevelBar.postDelayed(sideLevelBar.dismiss, 700L);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float width = getWidth();
        float height = getHeight();
        this.paint.setColor(1895825407);
        float f3 = width / 2.0f;
        canvas.drawRoundRect(0.0f, 0.0f, width, height, f3, f3, this.paint);
        this.paint.setColor(-1);
        if (this.percent > 0) {
            canvas.drawRoundRect(0.0f, height * (1.0f - (this.percent / 100.0f)), width, height, f3, f3, this.paint);
        }
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        removeCallbacks(this.dismiss);
        super.onDetachedFromWindow();
    }
}
