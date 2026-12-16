package mod.netmirror;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.drawable.GradientDrawable;
import android.webkit.WebView;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class CatalogueCover {
    CatalogueCover() {
    }

    private static int dp(Context context, int i3) {
        return Math.round(i3 * context.getResources().getDisplayMetrics().density);
    }

    static void show(WebView webView, FrameLayout frameLayout, String str) {
        Configuration configuration;
        byte b4;
        int i3;
        final Context context = frameLayout.getContext();
        CinemaMotion.crossfade(webView, frameLayout);
        final LinearLayout linearLayout = new LinearLayout(context);
        int i4 = 1;
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(-16053491);
        int i5 = 12;
        int i6 = 0;
        linearLayout.setPadding(dp(context, 16), dp(context, 14), dp(context, 12), 0);
        Configuration configuration2 = context.getResources().getConfiguration();
        boolean z3 = configuration2.screenWidthDp >= 900 && configuration2.screenHeightDp >= 600;
        byte b5 = -1;
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.topMargin = dp(context, configuration2.screenHeightDp < 500 ? 74 : 82);
        layoutParams.leftMargin = z3 ? dp(context, 108) : 0;
        layoutParams.bottomMargin = z3 ? 0 : dp(context, 76);
        frameLayout.addView(linearLayout, layoutParams);
        if (CinemaMotion.enabled(context)) {
            linearLayout.setAlpha(0.0f);
            linearLayout.animate().alpha(1.0f).setDuration(150L);
        }
        JSONArray jSONArrayOptJSONArray = HomeCache.snapshot(context, str).optJSONArray("rows");
        int i7 = 0;
        int i8 = 0;
        while (jSONArrayOptJSONArray != null && i7 < jSONArrayOptJSONArray.length() && i8 < 3) {
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i7);
            if (jSONObjectOptJSONObject == null) {
                configuration = configuration2;
                b4 = b5;
                i3 = i6;
            } else {
                JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject.optJSONArray("cards");
                if (jSONArrayOptJSONArray2 == null || jSONArrayOptJSONArray2.length() == 0 || jSONArrayOptJSONArray2.optJSONObject(i6) == null) {
                    configuration = configuration2;
                    b4 = b5;
                    i3 = i6;
                } else if (jSONArrayOptJSONArray2.optJSONObject(i6).optBoolean("resume")) {
                    configuration = configuration2;
                    b4 = b5;
                    i3 = i6;
                } else {
                    LinearLayout linearLayout2 = new LinearLayout(context);
                    int i9 = i6;
                    while (i9 < Math.min(jSONArrayOptJSONArray2.length(), (configuration2.screenWidthDp / 116) + i4)) {
                        JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray2.optJSONObject(i9);
                        if (jSONObjectOptJSONObject2 != null && !jSONObjectOptJSONObject2.optString("poster").isEmpty()) {
                            ImageView imageView = new ImageView(context);
                            imageView.setContentDescription(jSONObjectOptJSONObject2.optString("title"));
                            imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
                            GradientDrawable gradientDrawable = new GradientDrawable();
                            gradientDrawable.setColor(-15132128);
                            gradientDrawable.setCornerRadius(dp(context, i5));
                            imageView.setBackground(gradientDrawable);
                            imageView.setClipToOutline(true);
                            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(dp(context, 106), dp(context, 154));
                            layoutParams2.rightMargin = dp(context, 10);
                            linearLayout2.addView(imageView, layoutParams2);
                            HomeCache.bindImage(context, jSONObjectOptJSONObject2.optString("poster"), imageView);
                        }
                        i9++;
                        configuration2 = configuration2;
                        i4 = 1;
                        i5 = 12;
                    }
                    configuration = configuration2;
                    if (linearLayout2.getChildCount() == 0) {
                        b4 = -1;
                        i3 = 0;
                    } else {
                        TextView textView = new TextView(context);
                        textView.setText(jSONObjectOptJSONObject.optString("title"));
                        b4 = -1;
                        textView.setTextColor(-1);
                        textView.setTextSize(16.0f);
                        textView.setSingleLine();
                        i3 = 0;
                        textView.setPadding(0, dp(context, 10), 0, dp(context, 10));
                        linearLayout.addView(textView);
                        linearLayout.addView(linearLayout2);
                        i8++;
                    }
                }
            }
            i7++;
            i6 = i3;
            i4 = 1;
            i5 = 12;
            b5 = b4;
            configuration2 = configuration;
        }
        if (i8 == 0) {
            linearLayout.setGravity(17);
            TextView textView2 = new TextView(context);
            textView2.setText(HomeCache.name(str));
            textView2.setTextSize(18.0f);
            textView2.setTextColor(-2105377);
            linearLayout.addView(textView2);
            linearLayout.postDelayed(new Runnable() { // from class: mod.netmirror.CatalogueCover$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    CatalogueCover.lambda$show$0(linearLayout, context);
                }
            }, 650L);
        }
    }

    static /* synthetic */ void lambda$show$0(LinearLayout linearLayout, Context context) {
        if (linearLayout.isAttachedToWindow()) {
            linearLayout.addView(new ProgressBar(context), new LinearLayout.LayoutParams(dp(context, 26), dp(context, 26)));
        }
    }
}
