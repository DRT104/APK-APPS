package mod.netmirror;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.drawable.GradientDrawable;
import android.os.SystemClock;
import android.provider.Settings;
import android.view.MotionEvent;
import android.view.View;
import android.webkit.WebView;
import android.widget.FrameLayout;
import android.widget.ImageView;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class CinemaMotion {
    CinemaMotion() {
    }

    static boolean enabled(Context context) {
        JSONObject jSONObject = FriendlyPreferences.read(context);
        if (jSONObject.optBoolean("fast") || jSONObject.optBoolean("reduced")) {
            return false;
        }
        try {
            return Settings.Global.getFloat(context.getContentResolver(), "animator_duration_scale", 1.0f) > 0.0f;
        } catch (Exception e4) {
            return true;
        }
    }

    static void press(View view) {
        view.setOnTouchListener(new View.OnTouchListener() { // from class: mod.netmirror.CinemaMotion$$ExternalSyntheticLambda3
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view2, MotionEvent motionEvent) {
                return CinemaMotion.lambda$press$0(view2, motionEvent);
            }
        });
    }

    static /* synthetic */ boolean lambda$press$0(View view, MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0 && enabled(view.getContext())) {
            view.animate().scaleX(0.94f).scaleY(0.94f).setDuration(80L);
        }
        if (actionMasked == 1 || actionMasked == 3) {
            view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(125L);
            return false;
        }
        return false;
    }

    static void sheet(View view) {
        if (enabled(view.getContext())) {
            view.setAlpha(0.12f);
            view.setScaleX(0.91f);
            view.setScaleY(0.91f);
            view.setTranslationY(view.getResources().getDisplayMetrics().density * 28.0f);
            view.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).translationY(0.0f).setDuration(200L);
        }
    }

    static void pulse(final FrameLayout frameLayout, float f3, float f4) {
        if (enabled(frameLayout.getContext())) {
            int i3 = (int) (frameLayout.getResources().getDisplayMetrics().density * 100.0f);
            final View view = new View(frameLayout.getContext());
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setShape(1);
            gradientDrawable.setColor(956301311);
            gradientDrawable.setStroke(2, -1426063361);
            view.setBackground(gradientDrawable);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(i3, i3);
            int i4 = i3 / 2;
            layoutParams.leftMargin = ((int) f3) - i4;
            layoutParams.topMargin = ((int) f4) - i4;
            frameLayout.addView(view, layoutParams);
            view.setScaleX(0.35f);
            view.setScaleY(0.35f);
            view.animate().scaleX(1.4f).scaleY(1.4f).alpha(0.0f).setDuration(315L).withEndAction(new Runnable() { // from class: mod.netmirror.CinemaMotion$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    frameLayout.removeView(view);
                }
            });
        }
    }

    static void complete(final FrameLayout frameLayout) {
        if (enabled(frameLayout.getContext())) {
            int i3 = (int) (frameLayout.getResources().getDisplayMetrics().density * 48.0f);
            final View view = new View(frameLayout.getContext()) { // from class: mod.netmirror.CinemaMotion.1
                final Paint brush = new Paint(1);
                final long start = SystemClock.uptimeMillis();

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    float width = getWidth() / 2.0f;
                    float progress = getProgress();
                    canvas.translate(width, width);
                    canvas.scale(width, width);
                    this.brush.setStyle(Paint.Style.FILL);
                    this.brush.setColor(-485222114);
                    canvas.drawCircle(0.0f, 0.0f, 0.96f, this.brush);
                    this.brush.setStrokeWidth(0.12f);
                    this.brush.setStrokeCap(Paint.Cap.ROUND);
                    this.brush.setStyle(Paint.Style.STROKE);
                    this.brush.setColor(-11478887);
                    canvas.drawArc(-0.79f, -0.79f, 0.79f, 0.79f, -90.0f, (1.0f - progress) * 360.0f, false, this.brush);
                    Path path = new Path();
                    path.moveTo(-0.43f, 0.0f);
                    path.lineTo(-0.12f, 0.32f);
                    path.lineTo(0.46f, -0.34f);
                    PathMeasure pathMeasure = new PathMeasure(path, false);
                    Path path2 = new Path();
                    pathMeasure.getSegment(0.0f, pathMeasure.getLength() * progress, path2, true);
                    canvas.drawPath(path2, this.brush);
                }

                float getProgress() {
                    return Math.min(1.0f, (SystemClock.uptimeMillis() - this.start) / 350.0f);
                }
            };
            frameLayout.addView(view, new FrameLayout.LayoutParams(i3, i3, 17));
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            valueAnimatorOfFloat.setDuration(360L);
            valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: mod.netmirror.CinemaMotion$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    view.invalidate();
                }
            });
            valueAnimatorOfFloat.start();
            view.animate().alpha(0.0f).setStartDelay(780L).setDuration(180L).withEndAction(new Runnable() { // from class: mod.netmirror.CinemaMotion$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    frameLayout.removeView(view);
                }
            });
        }
    }

    static void crossfade(WebView webView, FrameLayout frameLayout) {
        if (webView.getWidth() < 1 || webView.getHeight() < 1) {
            return;
        }
        try {
            float fMin = Math.min(0.5f, 720.0f / Math.max(webView.getWidth(), webView.getHeight()));
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(Math.max(1, (int) (webView.getWidth() * fMin)), Math.max(1, (int) (webView.getHeight() * fMin)), Bitmap.Config.RGB_565);
            Canvas canvas = new Canvas(bitmapCreateBitmap);
            canvas.scale(fMin, fMin);
            webView.draw(canvas);
            ImageView imageView = new ImageView(webView.getContext());
            imageView.setScaleType(ImageView.ScaleType.FIT_XY);
            imageView.setImageBitmap(bitmapCreateBitmap);
            frameLayout.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
        } catch (RuntimeException e4) {
        }
    }
}
