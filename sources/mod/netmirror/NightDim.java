package mod.netmirror;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.view.View;
import android.webkit.WebView;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class NightDim {
    static final String PREFS = "drt-night-dim";
    private static long synced;

    interface Changed {
        void level(int i3);
    }

    NightDim() {
    }

    static int clamp(int i3) {
        return Math.max(0, Math.min(75, i3));
    }

    static int level(Context context) {
        return clamp(context.getSharedPreferences(PREFS, 0).getInt("level", 0));
    }

    static int last(Context context) {
        return Math.max(5, clamp(context.getSharedPreferences(PREFS, 0).getInt("last", 35)));
    }

    static void set(Context context, int i3, int i4) {
        int iClamp = clamp(i3);
        SharedPreferences.Editor editorPutInt = context.getSharedPreferences(PREFS, 0).edit().putInt("level", iClamp);
        if (iClamp <= 0) {
            iClamp = Math.max(5, clamp(i4));
        }
        editorPutInt.putInt("last", iClamp).putLong("updated", System.currentTimeMillis()).commit();
    }

    static void consume(Activity activity, WebView webView, JSONObject jSONObject) {
        if (activity == null || jSONObject == null || !OfflineDownloads.trusted(webView) || Math.abs(System.currentTimeMillis() - jSONObject.optLong("created")) > 10000) {
            return;
        }
        set(activity, jSONObject.optInt("level"), jSONObject.optInt("last", 35));
    }

    static void sync(Activity activity, WebView webView) {
        if (activity == null || !OfflineDownloads.trusted(webView) || SystemClock.elapsedRealtime() - synced < 1800) {
            return;
        }
        synced = SystemClock.elapsedRealtime();
        try {
            webView.evaluateJavascript("window.nmNightDim?.applyNative(" + new JSONObject().put("level", level(activity)).put("last", last(activity)).put("updated", activity.getSharedPreferences(PREFS, 0).getLong("updated", 0L)) + ")", null);
        } catch (Exception e4) {
        }
    }

    static void append(final Activity activity, LinearLayout linearLayout, final Changed changed) {
        final TextView textViewNote = PlayerSheet.note(linearLayout, "");
        final SeekBar seekBar = new SeekBar(activity);
        seekBar.setMax(75);
        seekBar.setContentDescription("Night dim percentage");
        linearLayout.addView(seekBar, new LinearLayout.LayoutParams(-1, PlayerSheet.dp(activity, 48)));
        final Button button = new Button(activity);
        button.setAllCaps(false);
        PlayerSheet.paint(button, false);
        linearLayout.addView(button, new LinearLayout.LayoutParams(-1, PlayerSheet.dp(activity, 46)));
        PlayerSheet.note(linearLayout, "Dims the video while keeping playback controls readable.");
        final Runnable runnable = new Runnable() { // from class: mod.netmirror.NightDim$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                NightDim.lambda$append$0(activity, textViewNote, button, seekBar, changed);
            }
        };
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: mod.netmirror.NightDim.1
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i3, boolean z3) {
                if (z3) {
                    NightDim.set(activity, i3, NightDim.last(activity));
                    runnable.run();
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
            }
        });
        button.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.NightDim$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                NightDim.lambda$append$1(activity, runnable, view);
            }
        });
        runnable.run();
    }

    static /* synthetic */ void lambda$append$0(Activity activity, TextView textView, Button button, SeekBar seekBar, Changed changed) {
        int iLevel = level(activity);
        textView.setText(iLevel > 0 ? "Dimming: " + iLevel + "%" : "Night Dim is off");
        button.setText(iLevel > 0 ? "Turn off" : "Turn on");
        seekBar.setProgress(iLevel);
        changed.level(iLevel);
    }

    static /* synthetic */ void lambda$append$1(Activity activity, Runnable runnable, View view) {
        set(activity, level(activity) > 0 ? 0 : last(activity), last(activity));
        runnable.run();
    }

    static Dialog menu(Activity activity, Changed changed) {
        PlayerSheet.Panel panelOpen = PlayerSheet.open(activity, "Night Dim", null);
        append(activity, panelOpen.body, changed);
        return panelOpen.dialog;
    }
}
