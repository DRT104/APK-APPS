package mod.netmirror;

import android.R;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.facebook.react.modules.appstate.AppStateModule;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class PlayerSheet {
    static final String[] DEFAULT = {"language", "quality", "night", "lock"};
    private static WeakReference<Dialog> current = new WeakReference<>(null);
    private static Activity owner;

    interface Pick {
        boolean choose(int i3);
    }

    PlayerSheet() {
    }

    static boolean allowed(String str) {
        return Arrays.asList("language", "quality", "night", "lock", "speed", "size", "timer", "download", "cast").contains(str);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:29:0x0058  */
    static String label(String str) {
        switch (str) {
            case "language":
                return "Audio";
            case "quality":
                return "Quality";
            case "night":
                return "Night Dim";
            case "lock":
                return "Lock";
            case "speed":
                return "Speed";
            case "size":
                return "Fit / Fill";
            case "timer":
                return "Timer";
            case "download":
                return "Download";
            default:
                return "Cast";
        }
    }

    static String[] pins(Context context, boolean z3) {
        JSONArray jSONArrayOptJSONArray = FriendlyPreferences.read(context).optJSONArray("playerPins");
        ArrayList arrayList = new ArrayList();
        if (jSONArrayOptJSONArray != null) {
            for (int i3 = 0; i3 < jSONArrayOptJSONArray.length(); i3++) {
                String strOptString = jSONArrayOptJSONArray.optString(i3);
                if (allowed(strOptString) && ((!z3 || (!strOptString.equals("download") && !strOptString.equals("cast"))) && !arrayList.contains(strOptString))) {
                    arrayList.add(strOptString);
                }
            }
        }
        for (String str : DEFAULT) {
            if (arrayList.size() < 4 && !arrayList.contains(str)) {
                arrayList.add(str);
            }
        }
        return (String[]) arrayList.subList(0, Math.min(4, arrayList.size())).toArray(new String[0]);
    }

    static boolean showing(Activity activity) {
        Dialog dialog = current.get();
        return owner == activity && dialog != null && dialog.isShowing();
    }

    static void dismiss(Activity activity) {
        Dialog dialog = current.get();
        if (dialog == null || owner != activity) {
            return;
        }
        dialog.dismiss();
    }

    static final class Panel {
        final LinearLayout body;
        final Dialog dialog;

        Panel(Dialog dialog, LinearLayout linearLayout) {
            this.dialog = dialog;
            this.body = linearLayout;
        }
    }

    static int dp(Context context, int i3) {
        return Math.round(context.getResources().getDisplayMetrics().density * i3);
    }

    static /* synthetic */ void lambda$open$0(Dialog dialog, Runnable runnable, DialogInterface dialogInterface) {
        if (current.get() == dialog) {
            current.clear();
            owner = null;
        }
        if (runnable != null) {
            runnable.run();
        }
    }

    static Panel open(Activity activity, String str, final Runnable runnable) {
        dismiss(activity);
        final Dialog dialog = new Dialog(activity, R.style.Theme.Material.NoActionBar);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-15395299);
        gradientDrawable.setCornerRadius(dp(activity, 16));
        gradientDrawable.setStroke(dp(activity, 1), -12173257);
        linearLayout.setBackground(gradientDrawable);
        TextView textView = new TextView(activity);
        textView.setText(str);
        textView.setTextColor(-1);
        textView.setTextSize(21.0f);
        textView.setTypeface(null, 1);
        textView.setPadding(dp(activity, 22), dp(activity, 20), dp(activity, 22), dp(activity, 10));
        linearLayout.addView(textView);
        final int iMax = Math.max(dp(activity, 100), ((int) (((double) activity.getResources().getDisplayMetrics().heightPixels) * 0.85d)) - dp(activity, 75));
        ScrollView scrollView = new ScrollView(activity) { // from class: mod.netmirror.PlayerSheet.1
            @Override // android.widget.ScrollView, android.widget.FrameLayout, android.view.View
            protected void onMeasure(int i3, int i4) {
                super.onMeasure(i3, View.MeasureSpec.makeMeasureSpec(iMax, Integer.MIN_VALUE));
            }
        };
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(activity, 22), 0, dp(activity, 22), dp(activity, 20));
        scrollView.addView(linearLayout2);
        linearLayout.addView(scrollView);
        dialog.setContentView(linearLayout);
        dialog.setCancelable(true);
        dialog.setCanceledOnTouchOutside(true);
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: mod.netmirror.PlayerSheet$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                PlayerSheet.lambda$open$0(dialog, runnable, dialogInterface);
            }
        });
        Window window = dialog.getWindow();
        window.setBackgroundDrawableResource(R.color.transparent);
        window.addFlags(2);
        window.setDimAmount(0.55f);
        window.getDecorView().setSystemUiVisibility(activity.getWindow().getDecorView().getSystemUiVisibility());
        window.setNavigationBarColor(-16777216);
        if (Build.VERSION.SDK_INT >= 28) {
            window.setNavigationBarDividerColor(0);
        }
        if (Build.VERSION.SDK_INT >= 29) {
            window.setNavigationBarContrastEnforced(false);
        }
        window.setGravity(81);
        dialog.show();
        CinemaMotion.sheet(linearLayout);
        window.setLayout(Math.min(dp(activity, 560), activity.getResources().getDisplayMetrics().widthPixels - dp(activity, 28)), -2);
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.y = dp(activity, 14);
        window.setAttributes(attributes);
        owner = activity;
        current = new WeakReference<>(dialog);
        return new Panel(dialog, linearLayout2);
    }

    static void heading(LinearLayout linearLayout, String str) {
        TextView textView = new TextView(linearLayout.getContext());
        textView.setText(str);
        textView.setTextColor(-2636905);
        textView.setTextSize(13.0f);
        textView.setTypeface(null, 1);
        textView.setPadding(0, dp(linearLayout.getContext(), 18), 0, dp(linearLayout.getContext(), 8));
        linearLayout.addView(textView);
    }

    static TextView note(LinearLayout linearLayout, String str) {
        TextView textView = new TextView(linearLayout.getContext());
        textView.setText(str);
        textView.setTextColor(-4868673);
        textView.setTextSize(13.0f);
        textView.setPadding(0, dp(linearLayout.getContext(), 7), 0, dp(linearLayout.getContext(), 8));
        linearLayout.addView(textView);
        return textView;
    }

    static void paint(Button button, boolean z3) {
        Context context = button.getContext();
        button.setTextColor(z3 ? -15133426 : -1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(z3 ? -2573181 : -14671575);
        gradientDrawable.setCornerRadius(dp(context, 9));
        gradientDrawable.setStroke(dp(context, 1), z3 ? -2573181 : -13158335);
        button.setBackground(gradientDrawable);
        button.setSelected(z3);
    }

    static void choices(LinearLayout linearLayout, String str, String[] strArr, int i3, final Pick pick) {
        heading(linearLayout, str);
        int i4 = strArr.length <= 4 ? 1 : 0;
        for (String str2 : strArr) {
            if (str2.length() > 18) {
                i4 = 0;
            }
        }
        LinearLayout linearLayout2 = new LinearLayout(linearLayout.getContext());
        linearLayout2.setOrientation(i4 ^ 1);
        linearLayout.addView(linearLayout2);
        final ArrayList arrayList = new ArrayList();
        final int i5 = 0;
        while (i5 < strArr.length) {
            Button button = new Button(linearLayout.getContext());
            button.setText(strArr[i5]);
            button.setAllCaps(false);
            button.setTextSize(13.0f);
            button.setMinHeight(dp(linearLayout.getContext(), 44));
            paint(button, i5 == i3);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(i4 != 0 ? 0 : -1, dp(linearLayout.getContext(), 46), i4 != 0 ? 1.0f : 0.0f);
            layoutParams.bottomMargin = dp(linearLayout.getContext(), 7);
            if (i4 != 0 && i5 < strArr.length - 1) {
                layoutParams.rightMargin = dp(linearLayout.getContext(), 7);
            }
            linearLayout2.addView(button, layoutParams);
            arrayList.add(button);
            button.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.PlayerSheet$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    PlayerSheet.lambda$choices$1(pick, i5, arrayList, view);
                }
            });
            i5++;
        }
    }

    static /* synthetic */ void lambda$choices$1(Pick pick, int i3, List list, View view) {
        if (pick.choose(i3)) {
            int i4 = 0;
            while (i4 < list.size()) {
                paint((Button) list.get(i4), i4 == i3);
                i4++;
            }
        }
    }

    static JSONObject captions(Context context) {
        JSONObject jSONObjectOptJSONObject = FriendlyPreferences.read(context).optJSONObject("captions");
        if (jSONObjectOptJSONObject != null) {
            return jSONObjectOptJSONObject;
        }
        try {
            return new JSONObject().put("size", 22).put("color", "#ffffff").put(AppStateModule.APP_STATE_BACKGROUND, 75);
        } catch (Exception e4) {
            return new JSONObject();
        }
    }

    static void captionChoices(final Activity activity, LinearLayout linearLayout, final Runnable runnable) {
        int i3;
        final JSONObject jSONObjectCaptions = captions(activity);
        String[] strArr = {"Small", "Medium", "Large"};
        int i4 = 2;
        if (jSONObjectCaptions.optInt("size", 22) == 16) {
            i3 = 0;
        } else {
            i3 = jSONObjectCaptions.optInt("size", 22) == 30 ? 2 : 1;
        }
        choices(linearLayout, "Subtitle size", strArr, i3, new Pick() { // from class: mod.netmirror.PlayerSheet$$ExternalSyntheticLambda2
            @Override // mod.netmirror.PlayerSheet.Pick
            public final boolean choose(int i5) {
                return PlayerSheet.lambda$captionChoices$2(jSONObjectCaptions, activity, runnable, i5);
            }
        });
        choices(linearLayout, "Subtitle colour", new String[]{"White", "Yellow"}, "#ffff00".equals(jSONObjectCaptions.optString("color")) ? 1 : 0, new Pick() { // from class: mod.netmirror.PlayerSheet$$ExternalSyntheticLambda3
            @Override // mod.netmirror.PlayerSheet.Pick
            public final boolean choose(int i5) {
                return PlayerSheet.lambda$captionChoices$3(jSONObjectCaptions, activity, runnable, i5);
            }
        });
        String[] strArr2 = {"Clear", "Dark", "Black"};
        if (jSONObjectCaptions.optInt(AppStateModule.APP_STATE_BACKGROUND, 75) == 0) {
            i4 = 0;
        } else if (jSONObjectCaptions.optInt(AppStateModule.APP_STATE_BACKGROUND, 75) != 100) {
            i4 = 1;
        }
        choices(linearLayout, "Subtitle background", strArr2, i4, new Pick() { // from class: mod.netmirror.PlayerSheet$$ExternalSyntheticLambda4
            @Override // mod.netmirror.PlayerSheet.Pick
            public final boolean choose(int i5) {
                return PlayerSheet.lambda$captionChoices$4(jSONObjectCaptions, activity, runnable, i5);
            }
        });
    }

    static /* synthetic */ boolean lambda$captionChoices$2(JSONObject jSONObject, Activity activity, Runnable runnable, int i3) {
        try {
            jSONObject.put("size", new int[]{16, 22, 30}[i3]);
            FriendlyPreferences.patch(activity, new JSONObject().put("captions", jSONObject));
            runnable.run();
            return true;
        } catch (Exception e4) {
            return false;
        }
    }

    static /* synthetic */ boolean lambda$captionChoices$3(JSONObject jSONObject, Activity activity, Runnable runnable, int i3) {
        try {
            jSONObject.put("color", i3 == 0 ? "#ffffff" : "#ffff00");
            FriendlyPreferences.patch(activity, new JSONObject().put("captions", jSONObject));
            runnable.run();
            return true;
        } catch (Exception e4) {
            return false;
        }
    }

    static /* synthetic */ boolean lambda$captionChoices$4(JSONObject jSONObject, Activity activity, Runnable runnable, int i3) {
        try {
            jSONObject.put(AppStateModule.APP_STATE_BACKGROUND, new int[]{0, 75, 100}[i3]);
            FriendlyPreferences.patch(activity, new JSONObject().put("captions", jSONObject));
            runnable.run();
            return true;
        } catch (Exception e4) {
            return false;
        }
    }
}
