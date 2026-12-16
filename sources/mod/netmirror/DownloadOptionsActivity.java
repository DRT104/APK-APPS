package mod.netmirror;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import android.widget.Toast;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class DownloadOptionsActivity extends Activity {
    private static final int ALERT_PERMISSION = 111;
    private LinearLayout actions;
    private Spinner audio;
    private LinearLayout audioBlock;
    private TextView audioNote;
    private JSONObject command;
    private TextView estimate;
    private int estimateToken;
    private TextView heading;
    private boolean hls;
    private LinearLayout pickers;
    private Spinner quality;
    private LinearLayout qualityBlock;
    private boolean ready;
    private boolean rememberedDownload;
    private Button save;
    private TextView status;
    private boolean submitted;
    private CheckBox wifi;
    private List<HlsManifest.Choice> variants = new ArrayList();
    private List<HlsManifest.Audio> tracks = new ArrayList();
    private List<JSONObject> files = new ArrayList();
    private List<JSONObject> embeddedAudio = new ArrayList();
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService worker = Executors.newSingleThreadExecutor();

    /* JADX WARN: Code restructure failed: missing block: B:17:0x00a1, code lost:
    
        if (mod.netmirror.DownloadFile.supported(r6.command.optString("url")) != false) goto L18;
     */
    @Override // android.app.Activity
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public void onCreate(android.os.Bundle r7) throws java.lang.Exception {
        /*
            Method dump skipped, instruction units count: 297
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: mod.netmirror.DownloadOptionsActivity.onCreate(android.os.Bundle):void");
    }

    /* JADX INFO: renamed from: lambda$onCreate$0$mod-netmirror-DownloadOptionsActivity, reason: not valid java name */
    /* synthetic */ void m5lambda$onCreate$0$modnetmirrorDownloadOptionsActivity(DownloadManifests.Result result, List list) {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        try {
            this.command.put("url", result.address);
        } catch (Exception e4) {
        }
        this.variants = list;
        renderHls();
    }

    /* JADX INFO: renamed from: lambda$onCreate$1$mod-netmirror-DownloadOptionsActivity, reason: not valid java name */
    /* synthetic */ void m6lambda$onCreate$1$modnetmirrorDownloadOptionsActivity(Exception exc) {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        this.status.setText(exc.getMessage() == null ? "Could not load download options. Reopen Download to try again." : exc.getMessage());
        this.ready = false;
        this.save.setEnabled(false);
    }

    /* JADX INFO: renamed from: lambda$onCreate$2$mod-netmirror-DownloadOptionsActivity, reason: not valid java name */
    /* synthetic */ void m7lambda$onCreate$2$modnetmirrorDownloadOptionsActivity() {
        try {
            final DownloadManifests.Result resultLoad = DownloadManifests.load(this.command.optString("url"), this.command);
            final List<HlsManifest.Choice> listOptions = HlsManifest.options(resultLoad.address, resultLoad.text);
            this.main.post(new Runnable() { // from class: mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m5lambda$onCreate$0$modnetmirrorDownloadOptionsActivity(resultLoad, listOptions);
                }
            });
        } catch (Exception e4) {
            this.main.post(new Runnable() { // from class: mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m6lambda$onCreate$1$modnetmirrorDownloadOptionsActivity(e4);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(int i3) {
        return Math.round(i3 * getResources().getDisplayMetrics().density);
    }

    private TextView text(String str, int i3, int i4) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextSize(i3);
        textView.setTextColor(i4);
        textView.setPadding(0, dp(8), 0, dp(8));
        return textView;
    }

    private Button button(String str, final Runnable runnable) {
        Button button = new Button(this);
        button.setText(str);
        button.setAllCaps(false);
        button.setTextColor(-1);
        button.setTextSize(14.0f);
        button.setMinHeight(dp(48));
        button.setMinimumHeight(dp(48));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(CinemaPalette.raised(this));
        gradientDrawable.setCornerRadius(dp(12));
        gradientDrawable.setStroke(dp(1), CinemaPalette.line(this));
        button.setBackground(gradientDrawable);
        button.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return button;
    }

    private static final class ChoiceSpinner extends Spinner {
        private final Paint arrow;

        ChoiceSpinner(Context context) {
            super(context);
            this.arrow = new Paint(3);
            setWillNotDraw(false);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            if (isEnabled()) {
                float f3 = getResources().getDisplayMetrics().density;
                float width = getWidth() - (20.0f * f3);
                float height = getHeight() / 2.0f;
                this.arrow.setColor(-2763297);
                float f4 = 2.0f * f3;
                this.arrow.setStrokeWidth(f4);
                this.arrow.setStrokeCap(Paint.Cap.ROUND);
                float f5 = f3 * 4.0f;
                float f6 = height - f4;
                float f7 = height + f4;
                canvas.drawLine(width - f5, f6, width, f7, this.arrow);
                canvas.drawLine(width, f7, width + f5, f6, this.arrow);
            }
        }
    }

    private Spinner picker(String str) {
        ChoiceSpinner choiceSpinner = new ChoiceSpinner(this);
        choiceSpinner.setContentDescription(str);
        choiceSpinner.setPrompt(str);
        choiceSpinner.setMinimumHeight(dp(52));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(CinemaPalette.raised(this));
        gradientDrawable.setCornerRadius(dp(12));
        gradientDrawable.setStroke(dp(1), CinemaPalette.line(this));
        choiceSpinner.setBackground(gradientDrawable);
        return choiceSpinner;
    }

    private void build() {
        int i3;
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(CinemaPalette.bg(this));
        this.heading = text("Download options", 23, -1);
        this.heading.setTypeface(null, 1);
        this.heading.setPadding(dp(20), dp(12), dp(20), dp(12));
        linearLayout.addView(this.heading);
        ScrollView scrollView = new ScrollView(this);
        scrollView.setFillViewport(false);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(20), 0, dp(20), dp(16));
        TextView textViewText = text(this.command.optString("title", "Video") + (this.command.optInt("batchCount") > 1 ? " · " + this.command.optInt("batchCount") + " episodes" : ""), 18, -1);
        textViewText.setTypeface(null, 1);
        linearLayout2.addView(textViewText);
        this.status = text(this.hls ? "Loading available quality and audio…" : "Choose your download settings", 14, -4342329);
        linearLayout2.addView(this.status);
        this.pickers = new LinearLayout(this);
        this.qualityBlock = new LinearLayout(this);
        this.qualityBlock.setOrientation(1);
        this.audioBlock = new LinearLayout(this);
        this.audioBlock.setOrientation(1);
        this.qualityBlock.addView(text("Video quality", 14, -1));
        this.quality = picker("Video quality");
        this.qualityBlock.addView(this.quality, new LinearLayout.LayoutParams(-1, -2));
        this.audioBlock.addView(text("Audio language", 14, -1));
        this.audio = picker("Audio language");
        this.audioBlock.addView(this.audio, new LinearLayout.LayoutParams(-1, -2));
        this.pickers.addView(this.qualityBlock);
        this.pickers.addView(this.audioBlock);
        linearLayout2.addView(this.pickers);
        this.audioNote = text("", 12, -5526598);
        linearLayout2.addView(this.audioNote);
        this.wifi = new CheckBox(this);
        this.wifi.setText("Download on Wi-Fi only");
        this.wifi.setTextColor(-1);
        this.wifi.setTextSize(14.0f);
        this.wifi.setChecked(true);
        if (this.command.optBoolean("smart")) {
            this.wifi.setEnabled(false);
            this.wifi.setText("Smart downloads use Wi-Fi only");
        }
        this.wifi.setMinHeight(dp(48));
        linearLayout2.addView(this.wifi);
        this.estimate = text("Size estimate loads after quality selection.", 13, -4342329);
        linearLayout2.addView(this.estimate);
        linearLayout2.addView(text("This saves the selected video on this phone and uses storage and data.", 13, -5526598));
        scrollView.addView(linearLayout2);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.actions = new LinearLayout(this);
        this.actions.setPadding(dp(20), dp(12), dp(20), dp(16));
        this.actions.setGravity(16);
        this.actions.addView(button("Cancel", new Runnable() { // from class: mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m0lambda$build$4$modnetmirrorDownloadOptionsActivity();
            }
        }), new LinearLayout.LayoutParams(0, dp(48), 1.0f));
        this.save = button("Download", new Runnable() { // from class: mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.confirm();
            }
        });
        this.save.setEnabled(false);
        this.save.setAlpha(0.45f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        if ("pv".equals(this.command.optString("provider"))) {
            i3 = -16733983;
        } else {
            i3 = "hs".equals(this.command.optString("provider")) ? -1693017 : -1767148;
        }
        gradientDrawable.setColor(i3);
        gradientDrawable.setCornerRadius(dp(12));
        this.save.setBackground(gradientDrawable);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, dp(48), 1.0f);
        layoutParams.leftMargin = dp(12);
        this.actions.addView(this.save, layoutParams);
        linearLayout.addView(this.actions);
        setContentView(linearLayout);
        responsive();
    }

    /* JADX INFO: renamed from: lambda$build$4$mod-netmirror-DownloadOptionsActivity, reason: not valid java name */
    /* synthetic */ void m0lambda$build$4$modnetmirrorDownloadOptionsActivity() {
        finish();
    }

    private void responsive() {
        if (this.pickers == null) {
            return;
        }
        int i3 = getResources().getConfiguration().orientation == 2 ? 1 : 0;
        this.pickers.setOrientation(i3 ^ 1);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(i3 != 0 ? 0 : -1, -2, i3 != 0 ? 1.0f : 0.0f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(i3 != 0 ? 0 : -1, -2, i3 == 0 ? 0.0f : 1.0f);
        layoutParams2.leftMargin = i3 != 0 ? dp(14) : 0;
        layoutParams2.topMargin = i3 == 0 ? dp(8) : 0;
        this.qualityBlock.setLayoutParams(layoutParams);
        this.audioBlock.setLayoutParams(layoutParams2);
        this.heading.setTextSize(i3 != 0 ? 20.0f : 23.0f);
        this.heading.setPadding(dp(20), dp(i3 != 0 ? 8 : 12), dp(20), dp(i3 != 0 ? 8 : 12));
        this.actions.setPadding(dp(20), dp(i3 != 0 ? 8 : 12), dp(20), dp(i3 == 0 ? 16 : 8));
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        responsive();
    }

    private void choices(Spinner spinner, List<String> list) {
        ArrayAdapter<String> arrayAdapter = new ArrayAdapter<String>(this, R.layout.simple_spinner_item, list) { // from class: mod.netmirror.DownloadOptionsActivity.1
            @Override // android.widget.ArrayAdapter, android.widget.BaseAdapter, android.widget.SpinnerAdapter
            public View getDropDownView(int i3, View view, ViewGroup viewGroup) {
                TextView textView = (TextView) super.getDropDownView(i3, view, viewGroup);
                textView.setTextColor(-1);
                textView.setBackgroundColor(CinemaPalette.raised(DownloadOptionsActivity.this));
                textView.setMinHeight(DownloadOptionsActivity.this.dp(48));
                textView.setPadding(DownloadOptionsActivity.this.dp(16), DownloadOptionsActivity.this.dp(10), DownloadOptionsActivity.this.dp(16), DownloadOptionsActivity.this.dp(10));
                return textView;
            }

            @Override // android.widget.ArrayAdapter, android.widget.Adapter
            public View getView(int i3, View view, ViewGroup viewGroup) {
                TextView textView = (TextView) super.getView(i3, view, viewGroup);
                textView.setTextColor(-1);
                textView.setTextSize(15.0f);
                textView.setSingleLine(false);
                textView.setMaxLines(2);
                textView.setPadding(DownloadOptionsActivity.this.dp(14), DownloadOptionsActivity.this.dp(8), DownloadOptionsActivity.this.dp(36), DownloadOptionsActivity.this.dp(8));
                return textView;
            }
        };
        arrayAdapter.setDropDownViewResource(R.layout.simple_spinner_dropdown_item);
        spinner.setAdapter((SpinnerAdapter) arrayAdapter);
        spinner.setEnabled(list.size() > 1);
    }

    private static String qualityLabel(HlsManifest.Choice choice) {
        return choice.height > 0 ? choice.height + "p" : "Original quality";
    }

    private void renderHls() {
        int i3;
        ArrayList arrayList = new ArrayList();
        int iOptInt = this.command.optInt("quality", 720);
        HashMap map = new HashMap();
        Iterator<HlsManifest.Choice> it = this.variants.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            HlsManifest.Choice next = it.next();
            map.put(Integer.valueOf(next.height), Integer.valueOf(((Integer) map.getOrDefault(Integer.valueOf(next.height), 0)).intValue() + 1));
        }
        int i4 = -1;
        int i5 = 0;
        for (i3 = 0; i3 < this.variants.size(); i3++) {
            HlsManifest.Choice choice = this.variants.get(i3);
            String strQualityLabel = qualityLabel(choice);
            if (((Integer) map.get(Integer.valueOf(choice.height))).intValue() > 1) {
                strQualityLabel = strQualityLabel + " · " + String.format(Locale.ROOT, "%.1f Mbps", Double.valueOf(choice.bandwidth / 1000000.0d));
            }
            arrayList.add(strQualityLabel);
            if (choice.height <= iOptInt && choice.height > i4) {
                i4 = choice.height;
                i5 = i3;
            }
        }
        if (i4 < 0) {
            for (int i6 = 1; i6 < this.variants.size(); i6++) {
                if (this.variants.get(i6).height < this.variants.get(i5).height) {
                    i5 = i6;
                }
            }
        }
        choices(this.quality, arrayList);
        this.quality.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: mod.netmirror.DownloadOptionsActivity.2
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view, int i7, long j3) {
                DownloadOptionsActivity.this.updateAudio(i7);
                DownloadOptionsActivity.this.estimateHls(i7);
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }
        });
        this.quality.setSelection(i5);
        updateAudio(i5);
        this.status.setText(this.command.optBoolean("reselect") ? this.command.optString("qualityReason", "Choose an available quality to continue.") : "Choose the quality and audio language to save.");
        this.ready = !this.variants.isEmpty();
        this.save.setEnabled(this.ready);
        this.save.setAlpha(this.ready ? 1.0f : 0.45f);
    }

    private void includedAudio() {
        this.embeddedAudio.clear();
        JSONArray jSONArrayOptJSONArray = this.command.optJSONArray("audioTracks");
        HashSet hashSet = new HashSet();
        if (jSONArrayOptJSONArray != null) {
            for (int i3 = 0; i3 < Math.min(jSONArrayOptJSONArray.length(), 50); i3++) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i3);
                if (jSONObjectOptJSONObject != null && !jSONObjectOptJSONObject.optString("name").isEmpty() && hashSet.add(jSONObjectOptJSONObject.optString("name"))) {
                    this.embeddedAudio.add(jSONObjectOptJSONObject);
                }
            }
        }
        ArrayList arrayList = new ArrayList();
        int i4 = 0;
        for (int i5 = 0; i5 < this.embeddedAudio.size(); i5++) {
            String strOptString = this.embeddedAudio.get(i5).optString("name");
            arrayList.add(strOptString);
            if (strOptString.equalsIgnoreCase(this.command.optString("audio")) || (!this.command.optString("audioLanguage").isEmpty() && this.embeddedAudio.get(i5).optString("language").equalsIgnoreCase(this.command.optString("audioLanguage")))) {
                i4 = i5;
            }
        }
        if (arrayList.isEmpty()) {
            arrayList.add("Included audio");
        }
        choices(this.audio, arrayList);
        this.audio.setSelection(i4);
        this.audioNote.setText(this.embeddedAudio.size() > 1 ? "All audio tracks bundled in this video are saved. This selects the default for offline playback." : "The audio included with this video will be saved.");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateAudio(int i3) {
        boolean z3;
        if (i3 < 0 || i3 >= this.variants.size()) {
            return;
        }
        String strOptString = this.audio.getSelectedItem() == null ? this.command.optString("audio") : this.audio.getSelectedItem().toString();
        this.tracks = new ArrayList(this.variants.get(i3).audios);
        if (this.tracks.isEmpty()) {
            includedAudio();
            return;
        }
        this.embeddedAudio.clear();
        ArrayList arrayList = new ArrayList();
        int i4 = 0;
        for (int i5 = 0; i5 < this.tracks.size(); i5++) {
            HlsManifest.Audio audio = this.tracks.get(i5);
            arrayList.add(audio.name);
            if (audio.preferred) {
                i4 = i5;
            }
        }
        int i6 = 0;
        while (true) {
            if (i6 >= this.tracks.size()) {
                z3 = false;
                break;
            } else {
                if (this.tracks.get(i6).name.equalsIgnoreCase(strOptString) || this.tracks.get(i6).language.equalsIgnoreCase(strOptString)) {
                    i4 = i6;
                    z3 = true;
                    break;
                }
                i6++;
            }
        }
        if (!z3) {
            for (int i7 = 0; i7 < this.tracks.size(); i7++) {
                if (this.tracks.get(i7).name.equalsIgnoreCase(this.command.optString("audio")) || (!this.command.optString("audioLanguage").isEmpty() && this.tracks.get(i7).language.equalsIgnoreCase(this.command.optString("audioLanguage")))) {
                    i4 = i7;
                    break;
                }
            }
        }
        choices(this.audio, arrayList);
        this.audio.setSelection(i4);
        this.audioNote.setText(this.tracks.size() > 1 ? "Only the audio language you choose will be saved." : "This quality offers one audio language.");
    }

    private void renderFiles() {
        String strOptString;
        HashSet hashSet = new HashSet();
        JSONArray jSONArrayOptJSONArray = this.command.optJSONArray("files");
        if (jSONArrayOptJSONArray != null) {
            for (int i3 = 0; i3 < Math.min(jSONArrayOptJSONArray.length(), 100); i3++) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i3);
                if (jSONObjectOptJSONObject != null && DownloadFile.supported(jSONObjectOptJSONObject.optString("url")) && hashSet.add(jSONObjectOptJSONObject.optString("url"))) {
                    this.files.add(jSONObjectOptJSONObject);
                }
            }
        }
        try {
            if (this.files.isEmpty()) {
                this.files.add(new JSONObject().put("url", this.command.optString("url")).put("label", "Original file"));
            }
        } catch (Exception e4) {
        }
        ArrayList arrayList = new ArrayList();
        int i4 = 0;
        for (int i5 = 0; i5 < this.files.size(); i5++) {
            JSONObject jSONObject = this.files.get(i5);
            if (jSONObject.optInt("height") > 0) {
                strOptString = jSONObject.optInt("height") + "p";
            } else {
                strOptString = jSONObject.optString("label", "Original file").isEmpty() ? "Original file" : jSONObject.optString("label");
            }
            arrayList.add(strOptString);
            if (jSONObject.optString("url").equals(this.command.optString("url"))) {
                i4 = i5;
            }
        }
        if (this.rememberedDownload && this.command.optInt("quality") > 0) {
            for (int i6 = 0; i6 < this.files.size(); i6++) {
                if (this.files.get(i6).optInt("height") == this.command.optInt("quality")) {
                    i4 = i6;
                    break;
                }
            }
        }
        choices(this.quality, arrayList);
        this.quality.setSelection(i4);
        this.quality.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: mod.netmirror.DownloadOptionsActivity.3
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view, int i7, long j3) {
                DownloadOptionsActivity.this.estimateFile(i7);
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }
        });
        includedAudio();
        this.status.setText(this.command.optBoolean("reselect") ? this.command.optString("qualityReason", "Choose an available quality to continue.") : "Choose from the files and audio supplied by this video.");
        this.ready = !this.files.isEmpty();
        this.save.setEnabled(this.ready);
        this.save.setAlpha(this.ready ? 1.0f : 0.45f);
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i3, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i3, strArr, iArr);
        if (i3 != ALERT_PERMISSION || isFinishing() || isDestroyed()) {
            return;
        }
        confirm();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void confirm() {
        if (!this.ready || this.submitted) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0 && !getPreferences(0).getBoolean("askedForAlerts", false)) {
            getPreferences(0).edit().putBoolean("askedForAlerts", true).apply();
            requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, ALERT_PERMISSION);
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(this.command.toString());
            int selectedItemPosition = this.quality.getSelectedItemPosition();
            int selectedItemPosition2 = this.audio.getSelectedItemPosition();
            if (!this.hls) {
                if (selectedItemPosition >= 0 && selectedItemPosition < this.files.size()) {
                    jSONObject.put("url", this.files.get(selectedItemPosition).optString("url"));
                    jSONObject.put("quality", this.files.get(selectedItemPosition).optInt("height"));
                    jSONObject.put("qualityLabel", this.quality.getSelectedItem().toString());
                    setDefaultAudio(jSONObject, selectedItemPosition2);
                }
                return;
            }
            if (selectedItemPosition >= 0 && selectedItemPosition < this.variants.size()) {
                HlsManifest.Choice choice = this.variants.get(selectedItemPosition);
                jSONObject.put("explicitChoice", true);
                jSONObject.put("variantKey", choice.key);
                jSONObject.put("quality", choice.height);
                jSONObject.put("qualityLabel", qualityLabel(choice));
                if (!choice.audios.isEmpty()) {
                    if (selectedItemPosition2 >= 0 && selectedItemPosition2 < this.tracks.size()) {
                        HlsManifest.Audio audio = this.tracks.get(selectedItemPosition2);
                        Iterator<HlsManifest.Audio> it = choice.audios.iterator();
                        boolean z3 = false;
                        while (it.hasNext()) {
                            if (it.next().key.equals(audio.key)) {
                                z3 = true;
                            }
                        }
                        if (!z3) {
                            updateAudio(selectedItemPosition);
                            this.status.setText("Choose an audio language for this quality.");
                            return;
                        } else {
                            jSONObject.put("audioKey", audio.key);
                            jSONObject.put("audio", audio.name);
                            jSONObject.put("audioLanguage", audio.language);
                        }
                    }
                    return;
                }
                jSONObject.put("audioKey", "");
                setDefaultAudio(jSONObject, selectedItemPosition2);
            }
            return;
            this.submitted = true;
            this.save.setEnabled(false);
            DownloadBatch.selected(this, jSONObject, this.wifi.isChecked());
            FriendlyPreferences.rememberDownload(this, jSONObject, this.wifi.isChecked());
            finish();
        } catch (Exception e4) {
            DownloadIssue.failure(this, "CONFIRM", e4);
            this.submitted = false;
            this.save.setEnabled(true);
            Toast.makeText(this, e4.getMessage() == null ? "Could not prepare this download" : e4.getMessage(), 1).show();
        }
    }

    private void setDefaultAudio(JSONObject jSONObject, int i3) throws JSONException {
        String strOptString = "";
        jSONObject.put("audioDefault", (i3 < 0 || i3 >= this.embeddedAudio.size()) ? "" : this.embeddedAudio.get(i3).optString("name"));
        if (i3 >= 0 && i3 < this.embeddedAudio.size()) {
            strOptString = this.embeddedAudio.get(i3).optString("language");
        }
        jSONObject.put("audioLanguage", strOptString);
        jSONObject.put("audio", (i3 < 0 || i3 >= this.embeddedAudio.size()) ? "Included audio" : this.embeddedAudio.get(i3).optString("name"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void estimateFile(int i3) {
        final int i4 = this.estimateToken + 1;
        this.estimateToken = i4;
        if (i3 < 0 || i3 >= this.files.size()) {
            return;
        }
        final JSONObject jSONObject = this.files.get(i3);
        this.estimate.setText("Checking file size…");
        this.worker.execute(new Runnable() { // from class: mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m2lambda$estimateFile$6$modnetmirrorDownloadOptionsActivity(jSONObject, i4);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$estimateFile$5$mod-netmirror-DownloadOptionsActivity, reason: not valid java name */
    /* synthetic */ void m1lambda$estimateFile$5$modnetmirrorDownloadOptionsActivity(int i3, long j3) {
        if (i3 != this.estimateToken || isFinishing()) {
            return;
        }
        this.estimate.setText(j3 > 0 ? "File size: " + DownloadEstimate.size(j3) : "Size unavailable from this video server.");
    }

    /* JADX INFO: renamed from: lambda$estimateFile$6$mod-netmirror-DownloadOptionsActivity, reason: not valid java name */
    /* synthetic */ void m2lambda$estimateFile$6$modnetmirrorDownloadOptionsActivity(JSONObject jSONObject, final int i3) {
        final long jOptLong = jSONObject.optLong("size");
        if (jOptLong <= 0) {
            try {
                jOptLong = DownloadManifests.size(jSONObject.optString("url"), this.command);
            } catch (Exception e4) {
            }
        }
        this.main.post(new Runnable() { // from class: mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m1lambda$estimateFile$5$modnetmirrorDownloadOptionsActivity(i3, jOptLong);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void estimateHls(int i3) {
        final int i4 = this.estimateToken + 1;
        this.estimateToken = i4;
        if (i3 < 0 || i3 >= this.variants.size()) {
            return;
        }
        final HlsManifest.Choice choice = this.variants.get(i3);
        this.estimate.setText("Estimating size…");
        this.worker.execute(new Runnable() { // from class: mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m4lambda$estimateHls$8$modnetmirrorDownloadOptionsActivity(i4, choice);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$estimateHls$7$mod-netmirror-DownloadOptionsActivity, reason: not valid java name */
    /* synthetic */ void m3lambda$estimateHls$7$modnetmirrorDownloadOptionsActivity(int i3, long j3) {
        String str;
        if (i3 != this.estimateToken || isFinishing()) {
            return;
        }
        TextView textView = this.estimate;
        if (j3 > 0) {
            str = "Approx. " + DownloadEstimate.size(j3) + (this.command.optString("seriesId").isEmpty() ? " · actual size varies" : " per episode · actual size varies") + (this.command.optInt("batchCount") > 1 ? "\nApprox. " + DownloadEstimate.size(j3 * ((long) this.command.optInt("batchCount"))) + " for selection" : "");
        } else {
            str = "Size unavailable from this video server.";
        }
        textView.setText(str);
    }

    /* JADX INFO: renamed from: lambda$estimateHls$8$mod-netmirror-DownloadOptionsActivity, reason: not valid java name */
    /* synthetic */ void m4lambda$estimateHls$8$modnetmirrorDownloadOptionsActivity(final int i3, HlsManifest.Choice choice) {
        if (i3 != this.estimateToken) {
            return;
        }
        final long jBytes = 0;
        try {
            double dSeconds = DownloadEstimate.seconds(DownloadManifests.load(choice.video, this.command).text);
            if (choice.height > 0) {
                jBytes = DownloadEstimate.bytes(dSeconds, choice.bandwidth);
            }
        } catch (Exception e4) {
        }
        this.main.post(new Runnable() { // from class: mod.netmirror.DownloadOptionsActivity$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m3lambda$estimateHls$7$modnetmirrorDownloadOptionsActivity(i3, jBytes);
            }
        });
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        if (isFinishing() && !this.submitted && this.command != null) {
            DownloadBatch.cancelled(this.command);
        }
        this.worker.shutdownNow();
        this.main.removeCallbacksAndMessages(null);
        super.onDestroy();
    }
}
