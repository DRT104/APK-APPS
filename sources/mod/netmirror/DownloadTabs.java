package mod.netmirror;

import android.R;
import android.app.Activity;
import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.drawable.GradientDrawable;
import android.os.SystemClock;
import android.view.View;
import android.webkit.ValueCallback;
import android.webkit.WebView;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.lang.ref.WeakReference;
import org.chromium.support_lib_boundary.WebSettingsBoundaryInterface;

/* JADX INFO: loaded from: classes.dex */
final class DownloadTabs {
    private static boolean awaiting;
    private static long expires;
    private static String pending;
    private static final String[] KEYS = {"home", "search", "downloads", "list", "settings"};
    private static final String[] LABELS = {"Home", "Search", "Downloads", "My List", "Settings"};
    private static WeakReference<WebView> owner = new WeakReference<>(null);
    private static int accent = -1324925;

    DownloadTabs() {
    }

    static void open(Activity activity, WebView webView, String str) {
        int i3;
        owner = new WeakReference<>(webView);
        pending = null;
        awaiting = false;
        if ("nf".equals(str)) {
            i3 = -47272;
        } else if ("pv".equals(str)) {
            i3 = -12989702;
        } else {
            i3 = "hs".equals(str) ? -40776 : -1324925;
        }
        accent = i3;
        activity.startActivity(new Intent(activity, (Class<?>) OfflineActivity.class).putExtra("drtTabs", true).addFlags(65536));
        activity.overridePendingTransition(0, 0);
    }

    static void deliver(WebView webView) {
        if (pending == null || awaiting || !OfflineDownloads.trusted(webView)) {
            return;
        }
        if (SystemClock.uptimeMillis() > expires) {
            pending = null;
            return;
        }
        final String str = pending;
        awaiting = true;
        webView.evaluateJavascript("window.nmCleanUI?.fromDownloads?.('" + str + "')", new ValueCallback() { // from class: mod.netmirror.DownloadTabs$$ExternalSyntheticLambda1
            @Override // android.webkit.ValueCallback
            public final void onReceiveValue(Object obj) {
                DownloadTabs.lambda$deliver$0(str, (String) obj);
            }
        });
    }

    static /* synthetic */ void lambda$deliver$0(String str, String str2) {
        awaiting = false;
        if (!str.equals(pending) || !"true".equals(str2)) {
            return;
        }
        pending = null;
    }

    static void go(Activity activity, String str) {
        WebView webView = owner.get();
        boolean z3 = activity.getIntent().getBooleanExtra("drtTabs", false) && webView != null && webView.isAttachedToWindow() && !activity.isTaskRoot();
        if (!z3 && !"back".equals(str) && !OfflineStartup.online(activity)) {
            Toast.makeText(activity, "Connect to the internet to open this tab.", 0).show();
            return;
        }
        if (z3 || !"back".equals(str)) {
            pending = str;
            expires = SystemClock.uptimeMillis() + 30000;
            awaiting = false;
            if (!z3) {
                OfflineStartup.browse(activity);
            }
        }
        activity.finish();
        activity.overridePendingTransition(0, 0);
    }

    private static int dp(Activity activity, float f3) {
        return Math.round(f3 * activity.getResources().getDisplayMetrics().density);
    }

    static void progress(Activity activity, int i3) {
        View viewFindViewById = activity.findViewById(R.id.progress);
        if (viewFindViewById == null || Integer.valueOf(i3).equals(viewFindViewById.getTag())) {
            return;
        }
        viewFindViewById.setTag(Integer.valueOf(i3));
        viewFindViewById.invalidate();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v0 */
    /* JADX WARN: Type inference failed for: r4v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r4v7 */
    static View wrap(final Activity activity, LinearLayout linearLayout, ScrollView scrollView) {
        Configuration configuration = activity.getResources().getConfiguration();
        ?? r4 = 1;
        boolean z3 = false;
        int i3 = (configuration.screenWidthDp < 900 || configuration.screenHeightDp < 600) ? 0 : 1;
        final FrameLayout frameLayout = new FrameLayout(activity);
        frameLayout.setBackgroundColor(CinemaPalette.bg(activity));
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        if (i3 != 0) {
            layoutParams.leftMargin = dp(activity, 108.0f);
        } else {
            scrollView.setPadding(scrollView.getPaddingLeft(), 0, scrollView.getPaddingRight(), dp(activity, 88.0f));
        }
        frameLayout.addView(linearLayout, layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(i3);
        linearLayout2.setPadding(dp(activity, 4.0f), dp(activity, 4.0f), dp(activity, 4.0f), dp(activity, 4.0f));
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{-215274445, -216590050, -216195547});
        gradientDrawable.setCornerRadius(dp(activity, 31.0f));
        gradientDrawable.setStroke(dp(activity, 1.0f), 956301311);
        linearLayout2.setBackground(gradientDrawable);
        linearLayout2.setElevation(dp(activity, 9.0f));
        final int i4 = 0;
        while (i4 < KEYS.length) {
            final int i5 = i4 == 2 ? -1 : -4605503;
            LinearLayout linearLayout3 = new LinearLayout(activity);
            linearLayout3.setOrientation(r4);
            linearLayout3.setGravity(17);
            linearLayout3.setContentDescription(LABELS[i4]);
            linearLayout3.setFocusable((boolean) r4);
            linearLayout3.setSelected(i4 == 2 ? r4 : z3);
            if (i4 == 2) {
                GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{738197503, 234881023});
                gradientDrawable2.setCornerRadius(dp(activity, 26.0f));
                gradientDrawable2.setStroke(dp(activity, 1.0f), 822083583);
                linearLayout3.setBackground(gradientDrawable2);
            }
            View view = new View(activity) { // from class: mod.netmirror.DownloadTabs.1
                final Paint paint = new Paint(1);
                final Path path = new Path();

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    int i6;
                    canvas.scale(getWidth() / 24.0f, getHeight() / 24.0f);
                    this.paint.setStyle(Paint.Style.STROKE);
                    this.paint.setStrokeWidth(1.8f);
                    this.paint.setStrokeCap(Paint.Cap.ROUND);
                    this.paint.setStrokeJoin(Paint.Join.ROUND);
                    Paint paint = this.paint;
                    if (i4 == 2) {
                        i6 = DownloadTabs.accent;
                    } else {
                        i6 = i5;
                    }
                    paint.setColor(i6);
                    this.path.reset();
                    if (i4 == 2 && (getTag() instanceof Integer) && ((Integer) getTag()).intValue() >= 0) {
                        canvas.save();
                        canvas.scale(0.6f, 0.6f, 12.0f, 12.0f);
                    }
                    switch (i4) {
                        case WebSettingsBoundaryInterface.ForceDarkBehavior.FORCE_DARK_ONLY /* 0 */:
                            this.path.moveTo(3.0f, 10.0f);
                            this.path.lineTo(12.0f, 3.0f);
                            this.path.lineTo(21.0f, 10.0f);
                            this.path.lineTo(21.0f, 21.0f);
                            this.path.lineTo(15.0f, 21.0f);
                            this.path.lineTo(15.0f, 14.0f);
                            this.path.lineTo(9.0f, 14.0f);
                            this.path.lineTo(9.0f, 21.0f);
                            this.path.lineTo(3.0f, 21.0f);
                            this.path.close();
                            break;
                        case 1:
                            canvas.drawCircle(10.0f, 10.0f, 8.0f, this.paint);
                            canvas.drawLine(16.0f, 16.0f, 21.0f, 21.0f, this.paint);
                            break;
                        case 2:
                            canvas.drawLine(12.0f, 3.0f, 12.0f, 15.0f, this.paint);
                            this.path.moveTo(7.0f, 10.0f);
                            this.path.lineTo(12.0f, 15.0f);
                            this.path.lineTo(17.0f, 10.0f);
                            this.path.moveTo(4.0f, 16.0f);
                            this.path.lineTo(4.0f, 21.0f);
                            this.path.lineTo(20.0f, 21.0f);
                            this.path.lineTo(20.0f, 16.0f);
                            break;
                        case 3:
                            this.path.moveTo(6.0f, 3.0f);
                            this.path.lineTo(18.0f, 3.0f);
                            this.path.lineTo(18.0f, 21.0f);
                            this.path.lineTo(12.0f, 17.0f);
                            this.path.lineTo(6.0f, 21.0f);
                            this.path.close();
                            break;
                        case 4:
                            canvas.drawLines(new float[]{4.0f, 7.0f, 20.0f, 7.0f, 4.0f, 17.0f, 20.0f, 17.0f, 8.0f, 4.0f, 8.0f, 10.0f, 16.0f, 14.0f, 16.0f, 20.0f}, this.paint);
                            break;
                    }
                    canvas.drawPath(this.path, this.paint);
                    if (i4 == 2 && (getTag() instanceof Integer)) {
                        int iIntValue = ((Integer) getTag()).intValue();
                        if (iIntValue >= 0) {
                            canvas.restore();
                        }
                        if (iIntValue >= 0) {
                            this.paint.setStrokeWidth(1.8f);
                            this.paint.setColor(1442840575);
                            canvas.drawCircle(12.0f, 12.0f, 10.8f, this.paint);
                            this.paint.setColor(DownloadTabs.accent);
                            canvas.drawArc(1.2f, 1.2f, 22.8f, 22.8f, -90.0f, iIntValue * 3.6f, false, this.paint);
                        }
                    }
                }
            };
            if (i4 == 2) {
                view.setId(R.id.progress);
            }
            linearLayout3.addView(view, new LinearLayout.LayoutParams(dp(activity, 20.0f), dp(activity, 20.0f)));
            TextView textView = new TextView(activity);
            textView.setText(LABELS[i4]);
            textView.setTextSize(10.0f);
            textView.setTextColor(i5);
            textView.setSingleLine();
            textView.setGravity(17);
            linearLayout3.addView(textView, new LinearLayout.LayoutParams(-1, -2));
            linearLayout3.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.DownloadTabs$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    DownloadTabs.lambda$wrap$1(i4, frameLayout, activity, view2);
                }
            });
            CinemaMotion.press(linearLayout3);
            linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(i3 != 0 ? -1 : 0, i3 != 0 ? 0 : -1, 1.0f));
            i4++;
            r4 = 1;
            z3 = false;
        }
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(dp(activity, i3 != 0 ? 86.0f : Math.min(540.0f, configuration.screenWidthDp * 0.96f)), dp(activity, i3 != 0 ? 390.0f : 60.0f), i3 != 0 ? 19 : 81);
        if (i3 != 0) {
            layoutParams2.leftMargin = dp(activity, 12.0f);
        } else {
            layoutParams2.bottomMargin = dp(activity, 8.0f);
        }
        frameLayout.addView(linearLayout2, layoutParams2);
        return frameLayout;
    }

    static /* synthetic */ void lambda$wrap$1(int i3, FrameLayout frameLayout, Activity activity, View view) {
        if (i3 != 2) {
            go(activity, KEYS[i3]);
            return;
        }
        View viewFindViewWithTag = frameLayout.findViewWithTag("drt-scroll");
        if (viewFindViewWithTag instanceof ScrollView) {
            ((ScrollView) viewFindViewWithTag).smoothScrollTo(0, 0);
        }
    }
}
