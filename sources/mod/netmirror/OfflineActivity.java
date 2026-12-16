package mod.netmirror;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.DownloadManager;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.database.Cursor;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupMenu;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Function;
import java.util.function.Predicate;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class OfflineActivity extends Activity {
    private static WeakReference<OfflineActivity> current = new WeakReference<>(null);
    private volatile boolean batchRemoving;
    private boolean checking;
    private LinearLayout lastDownloadsPage;
    private long lastSaved;
    private LocalHlsServer localServer;
    private OfflinePlayer player;
    private int restorePosition;
    private boolean resumePlayback;
    private ScrollView scroll;
    private TextView storageCount;
    private TextView storageTitle;
    private TextView totalSummary;
    private boolean visible;
    private final LandscapePlayback orientation = new LandscapePlayback();
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Map<Long, DownloadRow> downloadRows = new HashMap();
    private final Map<String, TextView> seriesLabels = new HashMap();
    private String openingGroup = "";
    private final Set<Long> transfers = new HashSet();
    private String providerFilter = "all";
    private final Set<String> expandedSeries = new HashSet();
    private long playing = -1;
    private String signature = "";
    private final ExecutorService checks = Executors.newSingleThreadExecutor();
    private final Runnable refresh = new Runnable() { // from class: mod.netmirror.OfflineActivity.1
        @Override // java.lang.Runnable
        public void run() throws Throwable {
            if (OfflineActivity.this.visible && OfflineActivity.this.player == null) {
                OfflineActivity.this.render();
                OfflineActivity.this.handler.postDelayed(this, 1500L);
            }
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    final class TransferRing extends View {
        final Paint paint;
        final boolean paused;
        int progress;
        final int tint;

        TransferRing(final Item item) {
            super(OfflineActivity.this);
            this.paint = new Paint(1);
            this.tint = OfflineActivity.accent(item);
            this.paused = "paused".equals(item.state);
            this.paint.setStrokeCap(Paint.Cap.ROUND);
            setContentDescription(this.paused ? "Resume download" : "Pause download");
            setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.OfflineActivity$TransferRing$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) throws Throwable {
                    this.f$0.m74lambda$new$0$modnetmirrorOfflineActivity$TransferRing(item, view);
                }
            });
        }

        /* JADX INFO: renamed from: lambda$new$0$mod-netmirror-OfflineActivity$TransferRing, reason: not valid java name */
        /* synthetic */ void m74lambda$new$0$modnetmirrorOfflineActivity$TransferRing(Item item, View view) throws Throwable {
            if (this.paused) {
                HlsDownloads.start(OfflineActivity.this, item.id);
            } else {
                HlsDownloads.pause(OfflineActivity.this, item.id);
            }
            OfflineActivity.this.signature = "";
            OfflineActivity.this.render();
        }

        void update(int i3) {
            if (this.progress == i3) {
                return;
            }
            this.progress = i3;
            invalidate();
            setContentDescription((this.paused ? "Resume" : "Pause") + " download, " + (i3 / 10) + " percent");
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth() / 2.0f;
            float height = getHeight() / 2.0f;
            float fDp = OfflineActivity.this.dp(19);
            this.paint.setStyle(Paint.Style.FILL);
            this.paint.setColor(-1123020520);
            canvas.drawCircle(width, height, OfflineActivity.this.dp(4) + fDp, this.paint);
            this.paint.setStyle(Paint.Style.STROKE);
            this.paint.setStrokeWidth(OfflineActivity.this.dp(3));
            this.paint.setColor(1442840575);
            canvas.drawCircle(width, height, fDp, this.paint);
            this.paint.setColor(this.tint);
            canvas.drawArc(width - fDp, height - fDp, width + fDp, height + fDp, -90.0f, this.progress * 0.36f, false, this.paint);
            this.paint.setColor(-1);
            if (this.paused) {
                canvas.drawLine(width - OfflineActivity.this.dp(4), height - OfflineActivity.this.dp(6), width + OfflineActivity.this.dp(5), height, this.paint);
                canvas.drawLine(width + OfflineActivity.this.dp(5), height, width - OfflineActivity.this.dp(4), height + OfflineActivity.this.dp(6), this.paint);
                return;
            }
            int[] iArr = {-1, 1};
            for (int i3 = 0; i3 < 2; i3++) {
                int i4 = iArr[i3];
                canvas.drawLine((OfflineActivity.this.dp(4) * i4) + width, height - OfflineActivity.this.dp(6), width + (i4 * OfflineActivity.this.dp(4)), height + OfflineActivity.this.dp(6), this.paint);
            }
        }
    }

    private static final class DownloadRow {
        ProgressBar bar;
        TextView meta;
        Button play;
        TransferRing ring;
        TextView status;

        private DownloadRow() {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Item {
        boolean active;
        long bytes;
        JSONObject data;
        long id;
        String note;
        boolean ready;
        String state;
        long total;
        Uri uri;

        private Item() {
        }
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) throws Throwable {
        super.onCreate(bundle);
        HlsDownloads.recoverRunning(this);
        DownloadIssue.existing(this);
        IntroCleanup.run(this);
        current = new WeakReference<>(this);
        getWindow().setBackgroundDrawable(new ColorDrawable(CinemaPalette.bg(this)));
        if (Build.VERSION.SDK_INT >= 28) {
            WindowManager.LayoutParams attributes = getWindow().getAttributes();
            attributes.layoutInDisplayCutoutMode = 1;
            getWindow().setAttributes(attributes);
        }
        if (bundle == null && getIntent().getBooleanExtra("drtTabs", false)) {
            this.providerFilter = getPreferences(0).getString("lastFilter", "all");
            this.expandedSeries.addAll(getPreferences(0).getStringSet("lastGroups", Collections.emptySet()));
        }
        if (bundle != null) {
            this.providerFilter = bundle.getString("providerFilter", "all");
            ArrayList<String> stringArrayList = bundle.getStringArrayList("expandedSeries");
            if (stringArrayList != null) {
                this.expandedSeries.addAll(stringArrayList);
            }
            this.playing = bundle.getLong("playing", -1L);
            this.restorePosition = bundle.getInt("position");
            this.resumePlayback = bundle.getBoolean("running");
        }
        if (this.playing != -1) {
            play(this.playing, this.restorePosition, this.resumePlayback);
        } else {
            render();
        }
        if (getIntent().getBooleanExtra("drt_intro_start", false)) {
            getIntent().removeExtra("drt_intro_start");
            StartupTransition.show(this, true);
        }
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        BackBridge.attach(this);
        this.visible = true;
        StartupTransition.resume(this);
        if (this.player != null) {
            this.player.resume(this.resumePlayback);
            immersive(true);
            PlayerPip.prepare(this, this.player.playing());
        } else {
            JSONObject next = HlsDownloads.next(this);
            if (next != null && !HlsDownloadService.active(next.optLong("id"))) {
                HlsDownloads.start(this, next.optLong("id"));
            }
            this.handler.removeCallbacks(this.refresh);
            this.handler.post(this.refresh);
        }
    }

    /* JADX INFO: renamed from: lambda$onPause$0$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m53lambda$onPause$0$modnetmirrorOfflineActivity() {
        if (this.visible || PlayerPip.active(this) || this.player == null) {
            return;
        }
        this.player.pause();
    }

    @Override // android.app.Activity
    protected void onPause() {
        if (this.scroll != null) {
            getPreferences(0).edit().putInt("lastScroll", this.scroll.getScrollY()).putString("lastFilter", this.providerFilter).putStringSet("lastGroups", new HashSet(this.expandedSeries)).apply();
        }
        BackBridge.detach(this);
        StartupTransition.pause(this);
        this.visible = false;
        this.handler.removeCallbacks(this.refresh);
        if (this.player != null) {
            this.restorePosition = this.player.position();
            this.resumePlayback = this.player.playing();
            if (!this.player.completed()) {
                save(this.restorePosition);
            }
            if (!PlayerPip.active(this)) {
                this.handler.postDelayed(new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda25
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m53lambda$onPause$0$modnetmirrorOfflineActivity();
                    }
                }, 250L);
            }
        }
        super.onPause();
    }

    @Override // android.app.Activity
    protected void onUserLeaveHint() {
        if (this.player != null) {
            PlayerPip.leave(this, this.player.playing());
        }
        super.onUserLeaveHint();
    }

    @Override // android.app.Activity
    public void onPictureInPictureModeChanged(boolean z3, Configuration configuration) {
        super.onPictureInPictureModeChanged(z3, configuration);
        if (this.player != null) {
            this.player.pip(z3);
            if (z3) {
                return;
            }
            this.player.resume(this.resumePlayback);
            immersive(true);
        }
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putString("providerFilter", this.providerFilter);
        bundle.putStringArrayList("expandedSeries", new ArrayList<>(this.expandedSeries));
        bundle.putLong("playing", this.playing);
        bundle.putInt("position", this.player == null ? this.restorePosition : this.player.position());
        bundle.putBoolean("running", this.player == null ? this.resumePlayback : this.player.playing());
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z3) {
        super.onWindowFocusChanged(z3);
        if (!z3 || this.player == null) {
            return;
        }
        immersive(true);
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
        textView.setGravity(16);
        return textView;
    }

    private Button button(String str, final Runnable runnable) {
        Button button = new Button(this);
        button.setText(str);
        button.setTextColor(-1);
        button.setTextSize(12.0f);
        button.setAllCaps(false);
        button.setMinHeight(dp(44));
        button.setMinimumHeight(dp(44));
        button.setMinWidth(dp(64));
        button.setMinimumWidth(dp(64));
        button.setPadding(dp(14), 0, dp(14), 0);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{1716607334, 1143154992, 1715422288});
        gradientDrawable.setCornerRadius(dp(14));
        gradientDrawable.setStroke(dp(1), 1442840575);
        button.setBackground(gradientDrawable);
        CinemaMotion.press(button);
        button.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return button;
    }

    private DownloadManager manager() {
        return (DownloadManager) getSystemService("download");
    }

    private List<Item> items() throws Throwable {
        String string;
        StringBuilder sbAppend;
        StringBuilder sbAppend2;
        JSONArray jSONArrayEntries = OfflineDownloads.entries(this);
        ArrayList arrayList = new ArrayList();
        for (int length = jSONArrayEntries.length() - 1; length >= 0; length--) {
            JSONObject jSONObjectOptJSONObject = jSONArrayEntries.optJSONObject(length);
            if (jSONObjectOptJSONObject != null) {
                Item item = new Item();
                item.data = jSONObjectOptJSONObject;
                item.id = jSONObjectOptJSONObject.optLong("id");
                if (item.id < -1) {
                    item.state = jSONObjectOptJSONObject.optString("status");
                    item.active = HlsDownloadService.active(item.id) || Arrays.asList("queued", "wifi", "downloading").contains(item.state);
                    if (!HlsDownloadService.active(item.id) && Arrays.asList("downloading", "wifi").contains(item.state) && System.currentTimeMillis() - jSONObjectOptJSONObject.optLong("updated") > 6000) {
                        HlsDownloads.update(this, item.id, "paused", "Paused after app restart · Resume to continue", jSONObjectOptJSONObject.optInt("done"), jSONObjectOptJSONObject.optInt("total"), jSONObjectOptJSONObject.optLong("bytes"));
                        item.state = "paused";
                    }
                    item.ready = HlsDownloads.ready(this, item.id);
                    item.bytes = jSONObjectOptJSONObject.optLong("bytes");
                    item.total = jSONObjectOptJSONObject.optInt("total");
                    item.note = HlsDownloads.label(jSONObjectOptJSONObject);
                    if ("ready".equals(item.state) && !item.ready) {
                        item.note = "File check failed · Remove and download again";
                        item.state = "damaged";
                    }
                } else {
                    int i3 = -1;
                    try {
                        Cursor cursorQuery = manager().query(new DownloadManager.Query().setFilterById(item.id));
                        if (cursorQuery != null) {
                            try {
                                if (cursorQuery.moveToFirst()) {
                                    int i4 = cursorQuery.getInt(cursorQuery.getColumnIndexOrThrow("status"));
                                    try {
                                        item.bytes = cursorQuery.getLong(cursorQuery.getColumnIndexOrThrow("bytes_so_far"));
                                        item.total = cursorQuery.getLong(cursorQuery.getColumnIndexOrThrow("total_size"));
                                        i3 = i4;
                                    } catch (Throwable th) {
                                        th = th;
                                        i3 = i4;
                                        Throwable th2 = th;
                                        if (cursorQuery != null) {
                                            try {
                                                cursorQuery.close();
                                            } catch (Throwable th3) {
                                                th2.addSuppressed(th3);
                                            }
                                        }
                                        throw th2;
                                    }
                                }
                            } catch (Throwable th4) {
                                th = th4;
                            }
                        }
                        if (cursorQuery != null) {
                            cursorQuery.close();
                        }
                    } catch (Exception e4) {
                    }
                    item.ready = i3 == 8;
                    item.active = i3 == 1 || i3 == 2 || i3 == 4;
                    item.state = Integer.toString(i3);
                    String string2 = "";
                    if (item.ready) {
                        sbAppend = new StringBuilder().append("Ready to watch offline").append(jSONObjectOptJSONObject.optString("qualityLabel").isEmpty() ? "" : " · " + jSONObjectOptJSONObject.optString("qualityLabel"));
                        if (!jSONObjectOptJSONObject.optString("audio").isEmpty()) {
                            sbAppend2 = new StringBuilder().append(" · ").append(jSONObjectOptJSONObject.optString("audio"));
                            string2 = sbAppend2.toString();
                        }
                        string = sbAppend.append(string2).toString();
                    } else if (i3 == 2) {
                        sbAppend = new StringBuilder().append("Downloading");
                        if (item.total > 0) {
                            sbAppend2 = new StringBuilder().append(" · ").append((item.bytes * 100) / item.total).append("%");
                            string2 = sbAppend2.toString();
                        }
                        string = sbAppend.append(string2).toString();
                    } else if (i3 == 1) {
                        string = "Waiting to download";
                    } else if (i3 == 4) {
                        string = "Waiting for Wi-Fi or connection";
                    } else {
                        string = i3 == 16 ? "Download failed. Reopen the title to try again." : "File is no longer available";
                    }
                    item.note = string;
                    if (item.ready) {
                        item.uri = manager().getUriForDownloadedFile(item.id);
                        if (item.uri == null) {
                            item.ready = false;
                            item.note = "File is no longer available";
                        }
                    }
                }
                arrayList.add(item);
            }
        }
        arrayList.sort(new Comparator() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda5
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return OfflineActivity.lambda$items$2((OfflineActivity.Item) obj, (OfflineActivity.Item) obj2);
            }
        });
        return arrayList;
    }

    static /* synthetic */ int lambda$items$2(Item item, Item item2) {
        int iCompareToIgnoreCase = group(item).compareToIgnoreCase(group(item2));
        if (iCompareToIgnoreCase != 0) {
            return iCompareToIgnoreCase;
        }
        if (group(item).equals("0|Download queue")) {
            return Long.compare(item.data.optLong("queueOrder", item.data.optLong("created")), item2.data.optLong("queueOrder", item2.data.optLong("created")));
        }
        int iCompare = Integer.compare(seasonNumber(item), seasonNumber(item2));
        return iCompare != 0 ? iCompare : Integer.compare(item.data.optInt("episode"), item2.data.optInt("episode"));
    }

    private Item entry(long j3) {
        for (Item item : items()) {
            if (item.id == j3) {
                return item;
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v21, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r1v27, types: [android.widget.FrameLayout] */
    /* JADX WARN: Type inference failed for: r1v37, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r23v0 */
    /* JADX WARN: Type inference failed for: r2v28, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r30v0, types: [android.app.Activity, android.content.Context, mod.netmirror.OfflineActivity] */
    /* JADX WARN: Type inference failed for: r3v24, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r6v18, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r6v19, types: [android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r6v23 */
    /* JADX WARN: Type inference failed for: r6v67 */
    /* JADX WARN: Type inference failed for: r7v2, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r9v7, types: [android.widget.ScrollView] */
    public void render() throws Throwable {
        String str;
        int i3;
        String str2;
        String strLabel;
        int i4;
        int i5;
        Button button;
        LinearLayout.LayoutParams layoutParams;
        View viewSeriesHeader;
        if (this.player != null || this.batchRemoving) {
            return;
        }
        List<Item> listItems = items();
        if (!"all".equals(this.providerFilter)) {
            listItems.removeIf(new Predicate() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda9
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return this.f$0.m64lambda$render$3$modnetmirrorOfflineActivity((OfflineActivity.Item) obj);
                }
            });
        }
        boolean zOnline = OfflineStartup.online(this);
        StringBuilder sb = new StringBuilder(this.providerFilter + (zOnline ? "on" : "off"));
        Iterator<Item> it = listItems.iterator();
        while (true) {
            str = "season";
            if (!it.hasNext()) {
                break;
            }
            Item next = it.next();
            sb.append('|').append(next.id).append(':').append(next.state).append(':').append(next.ready).append(':').append(next.active).append(':').append(next.data.optBoolean("watched")).append(':').append(DownloadRecovery.needsChoice(next.data)).append(':').append(group(next)).append(':').append(next.data.optString("season")).append(':').append(next.data.optString("title")).append(':').append(next.data.optString("episodeTitle")).append(':').append(next.data.optString("qualityLabel")).append(':').append(next.data.optString("audio"));
        }
        if (this.scroll != null && sb.toString().equals(this.signature)) {
            updateProgress(listItems);
            return;
        }
        HashSet hashSet = new HashSet();
        for (Item item : listItems) {
            if (item.active && !item.ready) {
                this.transfers.add(Long.valueOf(item.id));
            }
            if (item.ready && this.transfers.remove(Long.valueOf(item.id))) {
                hashSet.add(Long.valueOf(item.id));
            }
        }
        this.downloadRows.clear();
        this.seriesLabels.clear();
        this.signature = sb.toString();
        int scrollY = (this.scroll != null || !getIntent().getBooleanExtra("drtTabs", false)) ? this.scroll == null ? 0 : this.scroll.getScrollY() : getPreferences(0).getInt("lastScroll", 0);
        immersive(false);
        getWindow().clearFlags(128);
        ?? linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(CinemaPalette.bg(this));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setPadding(dp(4), dp(6), dp(12), dp(4));
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(dp(20), dp(6), dp(12), dp(4));
        TextView textViewText = text("Downloads", 24, -1);
        textViewText.setTypeface(null, 1);
        linearLayout2.addView(textViewText, new LinearLayout.LayoutParams(0, dp(48), 1.0f));
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(dp(20), 0, dp(20), dp(8));
        TextView textViewText2 = text(zOnline ? "Saved movies, series episodes, and active transfer queue" : "Offline mode active · Saved videos ready without connection", 12, CinemaPalette.muted(this));
        linearLayout3.addView(textViewText2);
        if (zOnline || getResources().getConfiguration().screenHeightDp < 480) {
            textViewText2.setVisibility(8);
        }
        long jMax = 0;
        int i6 = 0;
        for (Item item2 : listItems) {
            String str3 = str;
            jMax += Math.max(0L, item2.bytes);
            if (item2.ready) {
                i6++;
            }
            str = str3;
        }
        String str4 = str;
        TextView textViewText3 = text(i6 + " ready · " + size(jMax) + " saved", 12, -8026739);
        textViewText3.setPadding(0, dp(8), 0, dp(14));
        this.totalSummary = textViewText3;
        textViewText3.setVisibility(8);
        if (getResources().getConfiguration().screenHeightDp < 480) {
            textViewText3.setVisibility(8);
        }
        linearLayout3.addView(storageCard(listItems, jMax, i6));
        linearLayout3.addView(providerTabs(), new LinearLayout.LayoutParams(-1, dp(56)));
        linearLayout.addView(linearLayout3);
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setPadding(0, dp(4), 0, dp(4));
        linearLayout4.setGravity(8388613);
        linearLayout4.addView(button("Pause all", new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() throws Throwable {
                this.f$0.m65lambda$render$4$modnetmirrorOfflineActivity();
            }
        }), new LinearLayout.LayoutParams(-2, dp(44)));
        linearLayout4.addView(button("Resume paused", new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() throws Throwable {
                this.f$0.m66lambda$render$5$modnetmirrorOfflineActivity();
            }
        }), new LinearLayout.LayoutParams(-2, dp(44)));
        boolean zAnyMatch = listItems.stream().anyMatch(new Predicate() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda14
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return OfflineActivity.lambda$render$6((OfflineActivity.Item) obj);
            }
        });
        this.scroll = new ScrollView(this);
        this.scroll.setClipToPadding(false);
        this.scroll.setPadding(dp(20), 0, dp(20), dp(24));
        ?? linearLayout5 = new LinearLayout(this);
        linearLayout5.setOrientation(1);
        this.scroll.addView(linearLayout5);
        if (zAnyMatch) {
            linearLayout5.addView(linearLayout4);
        }
        linearLayout.addView(this.scroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        if (listItems.isEmpty()) {
            TextView textViewText4 = text("all".equals(this.providerFilter) ? "Movies and shows, ready to go\n\nDownload a title to watch it here without internet." : "No " + providerName(this.providerFilter) + " downloads yet\n\nChoose All to see your other saved titles.", 16, -5395019);
            textViewText4.setPadding(dp(8), dp(24), dp(8), dp(24));
            linearLayout5.addView(textViewText4);
        }
        Iterator<Item> it2 = listItems.iterator();
        String str5 = "";
        String str6 = str5;
        int i7 = 0;
        while (it2.hasNext()) {
            final Item next2 = it2.next();
            String strGroup = group(next2);
            boolean z3 = !next2.data.optString("seriesId").isEmpty();
            ArrayList arrayList = new ArrayList();
            for (Item item3 : listItems) {
                Iterator<Item> it3 = it2;
                if (group(item3).equals(strGroup)) {
                    arrayList.add(item3);
                }
                it2 = it3;
            }
            it2 = it2;
            if (!strGroup.equals(str5)) {
                if (z3) {
                    viewSeriesHeader = seriesHeader(arrayList, strGroup);
                } else {
                    TextView textViewText5 = text(z3 ? next2.data.optString("seriesTitle", "Series") : strGroup.substring(2), 17, -1);
                    textViewText5.setTypeface(null, 1);
                    textViewText5.setPadding(dp(4), dp(16), 0, dp(12));
                    viewSeriesHeader = textViewText5;
                }
                linearLayout5.addView(viewSeriesHeader);
                str6 = "";
                str5 = strGroup;
            }
            if (!z3 || this.expandedSeries.contains(strGroup)) {
                if (z3) {
                    str2 = str4;
                    if (!next2.data.optString(str2, "1").equals(str6)) {
                        String strOptString = next2.data.optString(str2, "1");
                        TextView textViewText6 = text("Season " + strOptString, 14, -4671037);
                        textViewText6.setPadding(dp(5), dp(10), 0, dp(8));
                        linearLayout5.addView(textViewText6);
                        str6 = strOptString;
                    }
                } else {
                    str2 = str4;
                }
                ?? linearLayout6 = new LinearLayout(this);
                linearLayout6.setOrientation(1);
                String str7 = str6;
                String str8 = str2;
                linearLayout6.setPadding(dp(12), dp(12), dp(12), dp(12));
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setColor(CinemaPalette.surface(this));
                gradientDrawable.setCornerRadius(dp(14));
                gradientDrawable.setStroke(dp(1), CinemaPalette.line(this));
                linearLayout6.setBackground(gradientDrawable);
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams2.bottomMargin = dp(10);
                linearLayout5.addView(linearLayout6, layoutParams2);
                if (strGroup.equals(this.openingGroup) && i7 < 10) {
                    linearLayout6.setPivotY(0.0f);
                    linearLayout6.setScaleY(0.85f);
                    linearLayout6.setAlpha(0.15f);
                    linearLayout6.setTranslationY(-dp(12));
                    linearLayout6.animate().scaleY(1.0f).alpha(1.0f).translationY(0.0f).setStartDelay(((long) i7) * 18).setDuration(200L);
                    i7++;
                }
                DownloadRow downloadRow = new DownloadRow();
                this.downloadRows.put(Long.valueOf(next2.id), downloadRow);
                ?? linearLayout7 = new LinearLayout(this);
                linearLayout7.setGravity(16);
                FrameLayout frameLayout = new FrameLayout(this);
                ?? r23 = linearLayout5;
                GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{-13027007, -14671836});
                gradientDrawable2.setCornerRadius(dp(7));
                frameLayout.setBackground(gradientDrawable2);
                frameLayout.setClipToOutline(true);
                TextView textViewText7 = text("▶", 26, -3355437);
                textViewText7.setGravity(17);
                frameLayout.addView(textViewText7, new FrameLayout.LayoutParams(-1, -1));
                ImageView imageView = new ImageView(this);
                imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
                imageView.setContentDescription("Video thumbnail");
                frameLayout.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
                int i8 = i7;
                int i9 = scrollY;
                linearLayout7.addView(frameLayout, new LinearLayout.LayoutParams(dp(getResources().getConfiguration().screenWidthDp >= 600 ? 180 : 124), dp(getResources().getConfiguration().screenWidthDp >= 600 ? 110 : 84)));
                OfflineThumbnails.bind(this, next2.id, imageView, next2.ready);
                if (next2.id < -1 && ((next2.active || "paused".equals(next2.state)) && !DownloadRecovery.needsChoice(next2.data))) {
                    textViewText7.setVisibility(8);
                    downloadRow.ring = new TransferRing(next2);
                    frameLayout.addView(downloadRow.ring, new FrameLayout.LayoutParams(dp(48), dp(48), 17));
                }
                if (next2.ready) {
                    frameLayout.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda15
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            this.f$0.m67lambda$render$7$modnetmirrorOfflineActivity(next2, view);
                        }
                    });
                    frameLayout.setContentDescription("Play downloaded video");
                    TextView textViewText8 = text("▶", 24, -1);
                    textViewText8.setGravity(17);
                    textViewText8.setShadowLayer(dp(4), 0.0f, 0.0f, -16777216);
                    frameLayout.addView(textViewText8, new FrameLayout.LayoutParams(-1, -1));
                }
                ?? linearLayout8 = new LinearLayout(this);
                linearLayout8.setOrientation(1);
                linearLayout8.setPadding(dp(12), 0, 0, 0);
                TextView textViewText9 = text(next2.data.optString("seriesId").isEmpty() ? next2.data.optString("title", "Downloaded video") : (next2.data.optInt("episode") > 0 ? "E" + next2.data.optInt("episode") + " · " : "") + next2.data.optString("episodeTitle", next2.data.optString("title")), 16, -1);
                textViewText9.setMaxLines(2);
                textViewText9.setEllipsize(TextUtils.TruncateAt.END);
                textViewText9.setTypeface(null, 1);
                linearLayout8.addView(textViewText9);
                if (next2.ready) {
                    strLabel = next2.data.optBoolean("watched") ? "Watched" : "Downloaded";
                } else if (DownloadRecovery.needsChoice(next2.data)) {
                    strLabel = next2.data.optBoolean("sourceRejected") ? DownloadIssue.label(next2.data) : "Quality unavailable · Choose quality to continue";
                } else {
                    strLabel = next2.note;
                }
                TextView textViewText10 = text(strLabel, 11, next2.ready ? -5000269 : accent(next2));
                downloadRow.status = textViewText10;
                textViewText10.setMaxLines(2);
                textViewText10.setMinLines(next2.active ? 2 : 1);
                textViewText10.setPadding(0, dp(5), 0, 0);
                linearLayout8.addView(textViewText10);
                TextView textViewText11 = text(downloadMeta(next2), 11, -7170397);
                downloadRow.meta = textViewText11;
                textViewText11.setMaxLines(2);
                linearLayout8.addView(textViewText11);
                linearLayout7.addView(linearLayout8, new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayout6.addView(linearLayout7);
                int i10 = getPreferences(0).getInt("position-" + next2.id, 0);
                int iOptInt = next2.data.optInt("duration");
                ProgressBar progressBar = new ProgressBar(this, null, R.attr.progressBarStyleHorizontal);
                downloadRow.bar = progressBar;
                progressBar.setVisibility(((next2.total <= 0 || !next2.active) && (i10 <= 0 || iOptInt <= 0)) ? 8 : 0);
                progressBar.setMax(1000);
                progressBar.setProgress(next2.active ? OfflineMath.progress(next2.id < -1 ? next2.data.optInt("done") : next2.bytes, next2.total) : OfflineMath.progress(i10, iOptInt));
                progressBar.setProgressTintList(ColorStateList.valueOf(accent(next2)));
                progressBar.setProgressBackgroundTintList(ColorStateList.valueOf(-13290187));
                frameLayout.addView(progressBar, new FrameLayout.LayoutParams(-1, dp(3), 80));
                ?? linearLayout9 = new LinearLayout(this);
                linearLayout9.setGravity(16);
                linearLayout9.setPadding(0, dp(4), 0, 0);
                int i11 = getPreferences(0).getInt("position-" + next2.id, 0);
                if (next2.ready) {
                    if (hashSet.contains(Long.valueOf(next2.id))) {
                        CinemaMotion.complete(frameLayout);
                    }
                    button = button(i11 >= 5000 ? "Resume · " + OfflinePlayer.time(i11) : "▶ Play", new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda16
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m68lambda$render$8$modnetmirrorOfflineActivity(next2);
                        }
                    });
                    downloadRow.play = button;
                    GradientDrawable gradientDrawable3 = new GradientDrawable();
                    gradientDrawable3.setColor(CinemaPalette.accent(this));
                    button.setTextColor(CinemaPalette.ink(this));
                    gradientDrawable3.setCornerRadius(dp(10));
                    button.setBackground(gradientDrawable3);
                    layoutParams = new LinearLayout.LayoutParams(-2, dp(44));
                } else if (next2.id >= -1 || (!"failed".equals(next2.state) && !"paused".equals(next2.state))) {
                    if (next2.id < -1 && next2.active) {
                        button = button("Pause", new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda18
                            @Override // java.lang.Runnable
                            public final void run() throws Throwable {
                                this.f$0.m61lambda$render$10$modnetmirrorOfflineActivity(next2);
                            }
                        });
                        layoutParams = new LinearLayout.LayoutParams(0, dp(44), 1.0f);
                    } else if ("planned".equals(next2.state)) {
                        i4 = 44;
                        linearLayout9.addView(button("Download now", new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda19
                            @Override // java.lang.Runnable
                            public final void run() throws Throwable {
                                this.f$0.m62lambda$render$11$modnetmirrorOfflineActivity(next2);
                            }
                        }), new LinearLayout.LayoutParams(0, dp(44), 1.0f));
                        i5 = 0;
                    } else {
                        i4 = 44;
                        i5 = 0;
                        linearLayout9.addView(text(size(next2.bytes), 12, -6645086), new LinearLayout.LayoutParams(0, dp(44), 1.0f));
                    }
                    final Button button2 = button("⋮", new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda20
                        @Override // java.lang.Runnable
                        public final void run() {
                            OfflineActivity.lambda$render$12();
                        }
                    });
                    button2.setBackgroundColor(i5);
                    button2.setMinWidth(dp(i4));
                    button2.setMinimumWidth(dp(i4));
                    button2.setTextSize(22.0f);
                    button2.setContentDescription("More download options");
                    button2.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda10
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            this.f$0.m63lambda$render$13$modnetmirrorOfflineActivity(next2, button2, view);
                        }
                    });
                    LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(dp(48), dp(i4));
                    layoutParams3.leftMargin = dp(8);
                    linearLayout7.addView(button2, layoutParams3);
                    linearLayout8.addView(linearLayout9);
                    listItems = listItems;
                    str6 = str7;
                    str5 = str5;
                    str4 = str8;
                    linearLayout5 = r23;
                    i7 = i8;
                    scrollY = i9;
                } else {
                    button = button(DownloadRecovery.needsChoice(next2.data) ? next2.data.optBoolean("sourceRejected") ? "Download again" : "Choose quality" : "failed".equals(next2.state) ? "Retry" : "Resume", new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda17
                        @Override // java.lang.Runnable
                        public final void run() throws Throwable {
                            this.f$0.m69lambda$render$9$modnetmirrorOfflineActivity(next2);
                        }
                    });
                    layoutParams = new LinearLayout.LayoutParams(-2, dp(44));
                }
                linearLayout9.addView(button, layoutParams);
                i5 = 0;
                i4 = 44;
                final Button button3 = button("⋮", new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda20
                    @Override // java.lang.Runnable
                    public final void run() {
                        OfflineActivity.lambda$render$12();
                    }
                });
                button3.setBackgroundColor(i5);
                button3.setMinWidth(dp(i4));
                button3.setMinimumWidth(dp(i4));
                button3.setTextSize(22.0f);
                button3.setContentDescription("More download options");
                button3.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda10
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        this.f$0.m63lambda$render$13$modnetmirrorOfflineActivity(next2, button3, view);
                    }
                });
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(dp(48), dp(i4));
                layoutParams4.leftMargin = dp(8);
                linearLayout7.addView(button3, layoutParams4);
                linearLayout8.addView(linearLayout9);
                listItems = listItems;
                str6 = str7;
                str5 = str5;
                str4 = str8;
                linearLayout5 = r23;
                i7 = i8;
                scrollY = i9;
            }
        }
        List<Item> list = listItems;
        final int i12 = scrollY;
        this.openingGroup = "";
        if (this.lastDownloadsPage == null || !(this.lastDownloadsPage.getParent() instanceof FrameLayout) || !this.lastDownloadsPage.isAttachedToWindow() || !(this.lastDownloadsPage.getTag() instanceof Integer) || ((Integer) this.lastDownloadsPage.getTag()).intValue() != getResources().getConfiguration().screenWidthDp) {
            setContentView(DownloadTabs.wrap(this, linearLayout, this.scroll));
        } else {
            ?? r3 = (FrameLayout) this.lastDownloadsPage.getParent();
            ViewGroup.LayoutParams layoutParams5 = this.lastDownloadsPage.getLayoutParams();
            if (((ScrollView) this.lastDownloadsPage.findViewWithTag("drt-scroll")) != null) {
                i3 = 0;
                this.scroll.setPadding(this.scroll.getPaddingLeft(), 0, this.scroll.getPaddingRight(), this.lastDownloadsPage.findViewWithTag("drt-scroll").getPaddingBottom());
            } else {
                i3 = 0;
            }
            r3.removeView(this.lastDownloadsPage);
            r3.addView(linearLayout, i3, layoutParams5);
        }
        this.lastDownloadsPage = linearLayout;
        linearLayout.setTag(Integer.valueOf(getResources().getConfiguration().screenWidthDp));
        this.scroll.setTag("drt-scroll");
        updateProgress(list);
        final ScrollView scrollView = this.scroll;
        scrollView.post(new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                scrollView.scrollTo(0, i12);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$render$3$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ boolean m64lambda$render$3$modnetmirrorOfflineActivity(Item item) {
        return (this.providerFilter.equals(item.data.optString("provider")) || ("hs".equals(this.providerFilter) && "dp".equals(item.data.optString("provider")))) ? false : true;
    }

    static /* synthetic */ boolean lambda$render$6(Item item) {
        return item.id < -1 && (item.active || "paused".equals(item.state));
    }

    /* JADX INFO: renamed from: lambda$render$4$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m65lambda$render$4$modnetmirrorOfflineActivity() throws Throwable {
        for (Item item : items()) {
            if (item.id < -1 && item.active) {
                HlsDownloads.pause(this, item.id);
            }
        }
        this.signature = "";
        render();
    }

    /* JADX INFO: renamed from: lambda$render$5$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m66lambda$render$5$modnetmirrorOfflineActivity() throws Throwable {
        for (Item item : items()) {
            if (item.id < -1 && "paused".equals(item.state)) {
                HlsDownloads.start(this, item.id);
            }
        }
        this.signature = "";
        render();
    }

    /* JADX INFO: renamed from: lambda$render$7$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m67lambda$render$7$modnetmirrorOfflineActivity(Item item, View view) {
        play(item.id, getPreferences(0).getInt("position-" + item.id, 0), true);
    }

    static /* synthetic */ void lambda$render$12() {
    }

    /* JADX INFO: renamed from: lambda$render$10$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m61lambda$render$10$modnetmirrorOfflineActivity(Item item) throws Throwable {
        HlsDownloads.pause(this, item.id);
        this.signature = "";
        render();
    }

    /* JADX INFO: renamed from: lambda$render$11$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m62lambda$render$11$modnetmirrorOfflineActivity(Item item) throws Throwable {
        HlsDownloads.start(this, item.id);
        this.signature = "";
        render();
    }

    /* JADX INFO: renamed from: lambda$render$13$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m63lambda$render$13$modnetmirrorOfflineActivity(Item item, Button button, View view) {
        options(item, button);
    }

    /* JADX INFO: renamed from: lambda$render$8$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m68lambda$render$8$modnetmirrorOfflineActivity(Item item) {
        play(item.id, getPreferences(0).getInt("position-" + item.id, 0), true);
    }

    /* JADX INFO: renamed from: lambda$render$9$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m69lambda$render$9$modnetmirrorOfflineActivity(Item item) throws Throwable {
        if (DownloadRecovery.needsChoice(item.data)) {
            DownloadRecovery.open(this, item.id);
        } else {
            HlsDownloads.start(this, item.id);
        }
        this.signature = "";
        render();
    }

    private static String providerName(String str) {
        if ("nf".equals(str)) {
            return "Netflix";
        }
        if ("pv".equals(str)) {
            return "Prime Video";
        }
        if ("hs".equals(str)) {
            return "Hotstar";
        }
        return "dp".equals(str) ? "Disney+" : "DRT";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int accent(Item item) {
        String strOptString = item.data.optString("provider");
        if ("pv".equals(strOptString)) {
            return -16733983;
        }
        if ("hs".equals(strOptString)) {
            return -51015;
        }
        return "dp".equals(strOptString) ? -9853185 : -1767148;
    }

    private String downloadMeta(Item item) {
        String strOptString = item.data.optString("qualityLabel");
        String strReplaceFirst = item.data.optString("audio").replaceFirst("^\\d+[.)]\\s*", "");
        ArrayList arrayList = new ArrayList();
        if ("all".equals(this.providerFilter) && item.data.optString("seriesId").isEmpty()) {
            arrayList.add(providerName(item.data.optString("provider")));
        }
        if (!strOptString.isEmpty()) {
            arrayList.add(strOptString);
        }
        if (!strReplaceFirst.isEmpty()) {
            arrayList.add(strReplaceFirst);
        }
        arrayList.add(size(item.bytes));
        return TextUtils.join(" · ", arrayList);
    }

    private View providerTabs() {
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setGravity(16);
        String[] strArr = {"all", "nf", "pv", "hs"};
        for (int i3 = 0; i3 < 4; i3++) {
            final String str = strArr[i3];
            Button button = button("all".equals(str) ? "All" : providerName(str), new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda23
                @Override // java.lang.Runnable
                public final void run() throws Throwable {
                    this.f$0.m60lambda$providerTabs$15$modnetmirrorOfflineActivity(str);
                }
            });
            boolean zEquals = str.equals(this.providerFilter);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(zEquals ? CinemaPalette.accent(this) : CinemaPalette.surface(this));
            gradientDrawable.setCornerRadius(dp(10));
            if (!zEquals) {
                gradientDrawable.setStroke(dp(1), CinemaPalette.line(this));
            }
            button.setBackground(gradientDrawable);
            button.setTextColor(zEquals ? CinemaPalette.ink(this) : CinemaPalette.text(this));
            button.setSelected(zEquals);
            button.setContentDescription(("all".equals(str) ? "All platforms" : providerName(str)) + " downloads" + (zEquals ? ", selected" : ""));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, dp(40));
            layoutParams.rightMargin = dp(8);
            linearLayout.addView(button, layoutParams);
        }
        horizontalScrollView.addView(linearLayout);
        return horizontalScrollView;
    }

    /* JADX INFO: renamed from: lambda$providerTabs$15$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m60lambda$providerTabs$15$modnetmirrorOfflineActivity(String str) throws Throwable {
        this.providerFilter = str;
        this.signature = "";
        this.scroll = null;
        render();
    }

    private View storageCard(List<Item> list, long j3, int i3) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(16), dp(12), dp(16), dp(14));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(CinemaPalette.surface(this));
        gradientDrawable.setCornerRadius(dp(15));
        gradientDrawable.setStroke(dp(1), CinemaPalette.line(this));
        linearLayout.setBackground(gradientDrawable);
        TextView textViewText = text("◉  Offline storage  ·  " + size(j3), 14, CinemaPalette.text(this));
        linearLayout.addView(textViewText);
        this.storageTitle = textViewText;
        TextView textViewText2 = text(i3 + " ready " + (i3 == 1 ? "file" : "files"), 12, CinemaPalette.muted(this));
        final int i4 = 0;
        textViewText2.setPadding(0, dp(6), 0, 0);
        linearLayout.addView(textViewText2);
        this.storageCount = textViewText2;
        for (Item item : list) {
            if (item.ready && item.data.optBoolean("watched")) {
                i4++;
            }
        }
        if (i4 > 0) {
            Button button = button("▤  Remove watched (" + i4 + ")", new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda26
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m73lambda$storageCard$17$modnetmirrorOfflineActivity(i4);
                }
            });
            button.setTextColor(CinemaPalette.text(this));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, dp(42));
            layoutParams.topMargin = dp(12);
            linearLayout.addView(button, layoutParams);
        }
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.bottomMargin = dp(15);
        linearLayout.setLayoutParams(layoutParams2);
        return linearLayout;
    }

    /* JADX INFO: renamed from: lambda$storageCard$16$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m72lambda$storageCard$16$modnetmirrorOfflineActivity(DialogInterface dialogInterface, int i3) throws Throwable {
        this.batchRemoving = true;
        try {
            for (Item item : new ArrayList(items())) {
                if (item.ready && item.data.optBoolean("watched")) {
                    remove(item.id);
                }
            }
            this.batchRemoving = false;
            this.signature = "";
            render();
        } catch (Throwable th) {
            this.batchRemoving = false;
            this.signature = "";
            render();
            throw th;
        }
    }

    /* JADX INFO: renamed from: lambda$storageCard$17$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m73lambda$storageCard$17$modnetmirrorOfflineActivity(int i3) {
        new AlertDialog.Builder(this).setTitle("Remove watched downloads?").setMessage("Remove " + i3 + " watched " + (i3 == 1 ? "video" : "videos") + " from this phone?").setNegativeButton("Keep", (DialogInterface.OnClickListener) null).setPositiveButton("Remove", new DialogInterface.OnClickListener() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda22
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i4) throws Throwable {
                this.f$0.m72lambda$storageCard$16$modnetmirrorOfflineActivity(dialogInterface, i4);
            }
        }).show();
    }

    private void options(final Item item, View view) {
        PopupMenu popupMenu = new PopupMenu(this, view);
        if ("failed".equals(item.state) || "paused".equals(item.state)) {
            popupMenu.getMenu().add(0, 6, 0, "Why did this fail?");
        }
        if (item.id < -1 && !HlsDownloadService.active(item.id) && Arrays.asList("failed", "paused").contains(item.state)) {
            popupMenu.getMenu().add(0, 4, 0, "Change quality / audio");
        }
        if (item.ready && item.id < -1) {
            popupMenu.getMenu().add(0, 5, 1, "Report wrong / error video");
        }
        if (item.ready && !item.data.optString("seriesId").isEmpty()) {
            popupMenu.getMenu().add(0, 1, 0, item.data.optBoolean("watched") ? "Mark unwatched" : "Mark watched");
        }
        if (item.id < -1 && "queued".equals(item.state)) {
            popupMenu.getMenu().add(0, 2, 1, "Download next");
        }
        popupMenu.getMenu().add(0, 3, 2, item.active ? "Cancel download" : "Remove download");
        popupMenu.setOnMenuItemClickListener(new PopupMenu.OnMenuItemClickListener() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda27
            @Override // android.widget.PopupMenu.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return this.f$0.m55lambda$options$19$modnetmirrorOfflineActivity(item, menuItem);
            }
        });
        popupMenu.show();
    }

    /* JADX INFO: renamed from: lambda$options$18$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m54lambda$options$18$modnetmirrorOfflineActivity(Item item, DialogInterface dialogInterface, int i3) throws Throwable {
        remove(item.id);
    }

    /* JADX INFO: renamed from: lambda$options$19$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ boolean m55lambda$options$19$modnetmirrorOfflineActivity(final Item item, MenuItem menuItem) throws Throwable {
        AlertDialog.Builder positiveButton;
        if (menuItem.getItemId() != 6) {
            if (menuItem.getItemId() == 5) {
                DownloadRecovery.report(this, item.id);
            } else if (menuItem.getItemId() == 4) {
                DownloadRecovery.open(this, item.id);
            } else {
                if (menuItem.getItemId() == 1) {
                    if (item.data.optBoolean("watched")) {
                        try {
                            HlsDownloads.patch(this, item.id, new JSONObject().put("watched", false).put("watchCleared", true));
                        } catch (Exception e4) {
                        }
                    } else {
                        HlsDownloads.progress(this, item.id, 0, item.data.optInt("duration"), true);
                    }
                    getPreferences(0).edit().remove("position-" + item.id).apply();
                } else if (menuItem.getItemId() == 2) {
                    HlsDownloads.first(this, item.id);
                } else {
                    positiveButton = new AlertDialog.Builder(this).setTitle(item.active ? "Cancel download?" : "Remove download?").setMessage("The saved video will be removed from this phone.").setNegativeButton("Keep", (DialogInterface.OnClickListener) null).setPositiveButton("Remove", new DialogInterface.OnClickListener() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda28
                        @Override // android.content.DialogInterface.OnClickListener
                        public final void onClick(DialogInterface dialogInterface, int i3) throws Throwable {
                            this.f$0.m54lambda$options$18$modnetmirrorOfflineActivity(item, dialogInterface, i3);
                        }
                    });
                }
                this.signature = "";
                render();
            }
            return true;
        }
        positiveButton = new AlertDialog.Builder(this).setTitle("Download details").setMessage(DownloadIssue.details(item.data)).setPositiveButton("OK", (DialogInterface.OnClickListener) null);
        positiveButton.show();
        return true;
    }

    private static String group(Item item) {
        if (item.data.optString("seriesId").isEmpty()) {
            return (item.id >= -1 || !Arrays.asList("queued", "downloading", "wifi", "paused", "failed").contains(item.state)) ? "2|Movies & videos" : "0|Download queue";
        }
        return "1|" + item.data.optString("provider") + "|" + item.data.optString("seriesId");
    }

    private static int seasonNumber(Item item) {
        try {
            return Integer.parseInt(item.data.optString("season", "1"));
        } catch (Exception e4) {
            return Integer.MAX_VALUE;
        }
    }

    private View seriesHeader(List<Item> list, final String str) {
        Item item = list.get(0);
        int i3 = 0;
        int i4 = 0;
        int i5 = 0;
        for (Item item2 : list) {
            if (item2.ready) {
                i3++;
                item = item2;
            } else if (item2.active) {
                i4++;
            } else if ("failed".equals(item2.state) || "paused".equals(item2.state)) {
                i5++;
            }
        }
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setGravity(16);
        linearLayout.setPadding(0, dp(14), 0, dp(14));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(CinemaPalette.raised(this));
        gradientDrawable.setCornerRadius(dp(14));
        gradientDrawable.setStroke(dp(1), CinemaPalette.line(this));
        linearLayout.setBackground(gradientDrawable);
        ImageView imageView = new ImageView(this);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        imageView.setBackgroundColor(-14079437);
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(dp(110), dp(78)));
        OfflineThumbnails.bind(this, item.id, imageView, item.ready);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(12), 0, dp(8), 0);
        TextView textViewText = text(list.get(0).data.optString("seriesTitle", "Series"), 16, -1);
        textViewText.setTypeface(null, 1);
        textViewText.setMaxLines(2);
        TextView textViewText2 = text(providerName(list.get(0).data.optString("provider")).toUpperCase(Locale.ROOT), 10, accent(list.get(0)));
        textViewText2.setLetterSpacing(0.12f);
        linearLayout2.addView(textViewText2);
        linearLayout2.addView(textViewText);
        TextView textViewText3 = text(list.size() + " episodes · " + i3 + " ready" + (i4 > 0 ? " · " + i4 + " downloading" : "") + (i5 > 0 ? " · " + i5 + " need attention" : ""), 12, -4671035);
        this.seriesLabels.put(str, textViewText3);
        linearLayout2.addView(textViewText3);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(text(this.expandedSeries.contains(str) ? "⌃" : "⌄", 24, -1));
        linearLayout.setContentDescription("Series download group");
        linearLayout.setFocusable(true);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m70lambda$seriesHeader$20$modnetmirrorOfflineActivity(str, view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(12);
        layoutParams.bottomMargin = dp(10);
        linearLayout.setLayoutParams(layoutParams);
        if (!this.expandedSeries.contains(str)) {
            return linearLayout;
        }
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        linearLayout3.addView(linearLayout);
        final String strOptString = list.get(0).data.optString("seriesTitle", "Series");
        Button button = button("Delete whole series", new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() throws Throwable {
                this.f$0.m71lambda$seriesHeader$21$modnetmirrorOfflineActivity(str, strOptString);
            }
        });
        button.setContentDescription("Delete all downloaded episodes of " + strOptString);
        button.setTextColor(-28785);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(CinemaPalette.surface(this));
        gradientDrawable2.setCornerRadius(dp(10));
        gradientDrawable2.setStroke(dp(1), -7651007);
        button.setBackground(gradientDrawable2);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, dp(44));
        layoutParams2.gravity = 8388613;
        layoutParams2.bottomMargin = dp(8);
        linearLayout3.addView(button, layoutParams2);
        return linearLayout3;
    }

    /* JADX INFO: renamed from: lambda$seriesHeader$20$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m70lambda$seriesHeader$20$modnetmirrorOfflineActivity(String str, View view) throws Throwable {
        if (!this.expandedSeries.add(str)) {
            this.expandedSeries.remove(str);
        } else if (CinemaMotion.enabled(this)) {
            this.openingGroup = str;
        }
        this.signature = "";
        render();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: confirmRemoveSeries, reason: merged with bridge method [inline-methods] */
    public void m71lambda$seriesHeader$21$modnetmirrorOfflineActivity(final String str, String str2) throws Throwable {
        final ArrayList arrayList = new ArrayList();
        int i3 = 0;
        for (Item item : items()) {
            if (str.equals(group(item))) {
                arrayList.add(Long.valueOf(item.id));
                if (item.active) {
                    i3++;
                }
            }
        }
        if (arrayList.isEmpty()) {
            this.signature = "";
            render();
        } else {
            new AlertDialog.Builder(this).setTitle("Delete whole series?").setMessage(new StringBuilder().append("Remove all ").append(arrayList.size()).append(" downloaded ").append(arrayList.size() == 1 ? "episode" : "episodes").append(" of ").append(str2).append(" from this phone?").append(i3 > 0 ? " This will also cancel " + i3 + " active " + (i3 == 1 ? "download" : "downloads") + "." : "").toString()).setNegativeButton("Keep", (DialogInterface.OnClickListener) null).setPositiveButton("Delete", new DialogInterface.OnClickListener() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda21
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i4) {
                    this.f$0.m52lambda$confirmRemoveSeries$24$modnetmirrorOfflineActivity(arrayList, str, dialogInterface, i4);
                }
            }).show();
        }
    }

    /* JADX INFO: renamed from: lambda$confirmRemoveSeries$24$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m52lambda$confirmRemoveSeries$24$modnetmirrorOfflineActivity(final List list, final String str, DialogInterface dialogInterface, int i3) {
        this.batchRemoving = true;
        this.handler.removeCallbacks(this.refresh);
        this.checks.execute(new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() throws Throwable {
                this.f$0.m51lambda$confirmRemoveSeries$23$modnetmirrorOfflineActivity(list, str);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$confirmRemoveSeries$23$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m51lambda$confirmRemoveSeries$23$modnetmirrorOfflineActivity(List list, final String str) throws Throwable {
        Iterator it = list.iterator();
        final int i3 = 0;
        while (it.hasNext()) {
            try {
                remove(((Long) it.next()).longValue());
            } catch (Exception e4) {
                i3++;
            }
        }
        this.handler.post(new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda24
            @Override // java.lang.Runnable
            public final void run() throws Throwable {
                this.f$0.m50lambda$confirmRemoveSeries$22$modnetmirrorOfflineActivity(str, i3);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$confirmRemoveSeries$22$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m50lambda$confirmRemoveSeries$22$modnetmirrorOfflineActivity(String str, int i3) throws Throwable {
        this.batchRemoving = false;
        this.expandedSeries.remove(str);
        this.signature = "";
        if (isFinishing() || isDestroyed()) {
            return;
        }
        render();
        if (i3 > 0) {
            Toast.makeText(this, i3 + " episodes could not be removed", 1).show();
        }
        if (this.visible) {
            this.handler.postDelayed(this.refresh, 1500L);
        }
    }

    private void changed(TextView textView, String str) {
        if (textView == null || str.contentEquals(textView.getText())) {
            return;
        }
        textView.setText(str);
    }

    /* JADX WARN: Code duplicated, block: B:122:0x0184 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:45:0x0102 A[PHI: r15
      0x0102: PHI (r15v6 long) = (r15v4 long), (r15v7 long) binds: [B:44:0x0100, B:40:0x00f9] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:49:0x0109  */
    /* JADX WARN: Code duplicated, block: B:50:0x010b  */
    /* JADX WARN: Code duplicated, block: B:53:0x0114  */
    /* JADX WARN: Code duplicated, block: B:55:0x011c  */
    /* JADX WARN: Code duplicated, block: B:56:0x0124  */
    /* JADX WARN: Code duplicated, block: B:58:0x012d  */
    /* JADX WARN: Code duplicated, block: B:61:0x0137  */
    /* JADX WARN: Code duplicated, block: B:62:0x014c  */
    /* JADX WARN: Code duplicated, block: B:65:0x0158  */
    /* JADX WARN: Code duplicated, block: B:68:0x0161  */
    /* JADX WARN: Code duplicated, block: B:70:0x0167  */
    /* JADX WARN: Code duplicated, block: B:71:0x017f  */
    private void updateProgress(List<Item> list) {
        String strLabel;
        long j3;
        int i3;
        int i4;
        int iProgress;
        String str;
        long jOptInt;
        int iMax = -1;
        for (Item item : list) {
            if (item.active && !item.ready) {
                iMax = Math.max(iMax, OfflineMath.progress(item.id < -1 ? item.data.optLong("done") : item.bytes, item.total) / 10);
            }
        }
        DownloadTabs.progress(this, iMax);
        HashMap map = new HashMap();
        long j4 = 0;
        int i5 = 0;
        int i6 = 0;
        long jMax = 0;
        for (Item item2 : list) {
            jMax += Math.max(j4, item2.bytes);
            if (item2.ready) {
                i6++;
            }
            ((List) map.computeIfAbsent(group(item2), new Function() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda29
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return OfflineActivity.lambda$updateProgress$25((String) obj);
                }
            })).add(item2);
            DownloadRow downloadRow = this.downloadRows.get(Long.valueOf(item2.id));
            if (downloadRow == null) {
                j3 = j4;
            } else {
                TextView textView = downloadRow.status;
                if (item2.ready) {
                    strLabel = item2.data.optBoolean("watched") ? "Watched" : "Downloaded";
                } else if (DownloadRecovery.needsChoice(item2.data)) {
                    strLabel = item2.data.optBoolean("sourceRejected") ? DownloadIssue.label(item2.data) : "Quality unavailable · Choose quality to continue";
                } else {
                    strLabel = item2.note;
                }
                changed(textView, strLabel);
                changed(downloadRow.meta, downloadMeta(item2));
                int i7 = getPreferences(i5).getInt("position-" + item2.id, i5);
                int iOptInt = item2.data.optInt("duration");
                if (item2.active) {
                    j3 = 0;
                    if (item2.total > 0) {
                        i3 = 1;
                    }
                    ProgressBar progressBar = downloadRow.bar;
                    if (i3 != 0) {
                        i4 = i5;
                    } else {
                        i4 = 8;
                    }
                    progressBar.setVisibility(i4);
                    if (item2.active) {
                        if (item2.id < -1) {
                            jOptInt = item2.data.optInt("done");
                        } else {
                            jOptInt = item2.bytes;
                        }
                        iProgress = OfflineMath.progress(jOptInt, item2.total);
                    } else {
                        iProgress = OfflineMath.progress(i7, iOptInt);
                    }
                    if (downloadRow.ring != null) {
                        downloadRow.ring.update(OfflineMath.progress(item2.data.optInt("done"), item2.total));
                    }
                    if (downloadRow.bar.getProgress() != iProgress) {
                        downloadRow.bar.setProgress(iProgress);
                    }
                    if (downloadRow.play != null) {
                        Button button = downloadRow.play;
                        if (i7 >= 5000) {
                            str = "Resume · " + OfflinePlayer.time(i7);
                        } else {
                            str = "▶ Play";
                        }
                        changed(button, str);
                    }
                } else {
                    j3 = 0;
                }
                if (i7 <= 0 || iOptInt <= 0) {
                    i3 = i5;
                } else {
                    i3 = 1;
                }
                ProgressBar progressBar2 = downloadRow.bar;
                if (i3 != 0) {
                    i4 = i5;
                } else {
                    i4 = 8;
                }
                progressBar2.setVisibility(i4);
                if (item2.active) {
                    if (item2.id < -1) {
                        jOptInt = item2.data.optInt("done");
                    } else {
                        jOptInt = item2.bytes;
                    }
                    iProgress = OfflineMath.progress(jOptInt, item2.total);
                } else {
                    iProgress = OfflineMath.progress(i7, iOptInt);
                }
                if (downloadRow.ring != null) {
                    downloadRow.ring.update(OfflineMath.progress(item2.data.optInt("done"), item2.total));
                }
                if (downloadRow.bar.getProgress() != iProgress) {
                    downloadRow.bar.setProgress(iProgress);
                }
                if (downloadRow.play != null) {
                    Button button2 = downloadRow.play;
                    if (i7 >= 5000) {
                        str = "Resume · " + OfflinePlayer.time(i7);
                    } else {
                        str = "▶ Play";
                    }
                    changed(button2, str);
                }
            }
            j4 = j3;
            i5 = 0;
        }
        changed(this.totalSummary, i6 + " ready · " + size(jMax) + " saved");
        changed(this.storageTitle, "◉  Offline storage  ·  " + size(jMax));
        changed(this.storageCount, i6 + " ready " + (i6 == 1 ? "file" : "files"));
        for (Map.Entry<String, TextView> entry : this.seriesLabels.entrySet()) {
            List<Item> list2 = (List) map.get(entry.getKey());
            if (list2 != null) {
                int i8 = 0;
                int i9 = 0;
                int i10 = 0;
                for (Item item3 : list2) {
                    if (item3.ready) {
                        i8++;
                    } else if (item3.active) {
                        i9++;
                    } else if ("failed".equals(item3.state) || "paused".equals(item3.state)) {
                        i10++;
                    }
                }
                TextView value = entry.getValue();
                StringBuilder sbAppend = new StringBuilder().append(list2.size()).append(" episodes · ").append(i8).append(" ready");
                String str2 = "";
                StringBuilder sbAppend2 = sbAppend.append(i9 > 0 ? " · " + i9 + " downloading" : "");
                if (i10 > 0) {
                    str2 = " · " + i10 + (i10 == 1 ? " needs attention" : " need attention");
                }
                changed(value, sbAppend2.append(str2).toString());
            }
        }
    }

    static /* synthetic */ List lambda$updateProgress$25(String str) {
        return new ArrayList();
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) throws Throwable {
        super.onConfigurationChanged(configuration);
        this.lastDownloadsPage = null;
        if (this.player == null) {
            this.signature = "";
            render();
        } else {
            this.orientation.sync(this, true);
            this.player.viewportChanged();
            immersive(true);
        }
    }

    private static String size(long j3) {
        return j3 >= 1073741824 ? String.format(Locale.ROOT, "%.1f GB", Double.valueOf(j3 / 1.073741824E9d)) : String.format(Locale.ROOT, "%.1f MB", Double.valueOf(Math.max(0L, j3) / 1048576.0d));
    }

    private void remove(long j3) throws Throwable {
        if (j3 < -1) {
            HlsDownloads.remove(this, j3);
        } else {
            try {
                manager().remove(j3);
            } catch (Exception e4) {
            }
            JSONArray jSONArrayEntries = OfflineDownloads.entries(this);
            JSONArray jSONArray = new JSONArray();
            for (int i3 = 0; i3 < jSONArrayEntries.length(); i3++) {
                JSONObject jSONObjectOptJSONObject = jSONArrayEntries.optJSONObject(i3);
                if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.optLong("id") != j3) {
                    jSONArray.put(jSONObjectOptJSONObject);
                }
            }
            OfflineDownloads.write(this, jSONArray);
        }
        OfflineThumbnails.remove(this, j3);
        getPreferences(0).edit().remove("position-" + j3).apply();
        this.signature = "";
        if (this.batchRemoving) {
            return;
        }
        render();
    }

    private void play(final long j3, final int i3, final boolean z3) {
        if (this.checking) {
            return;
        }
        this.orientation.sync(this, true);
        if (j3 >= -1) {
            playChecked(j3, i3, z3);
            return;
        }
        this.checking = true;
        Toast.makeText(this, "Checking saved video…", 0).show();
        this.checks.execute(new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m57lambda$play$27$modnetmirrorOfflineActivity(j3, i3, z3);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$play$26$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m56lambda$play$26$modnetmirrorOfflineActivity(boolean z3, long j3, int i3, boolean z4) throws Throwable {
        this.checking = false;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        if (z3) {
            playChecked(j3, i3, z4);
            return;
        }
        this.orientation.sync(this, false);
        JSONObject jSONObject = HlsDownloads.get(this, j3);
        if (jSONObject != null) {
            HlsDownloads.update(this, j3, "failed", "File check failed. Remove and download again.", jSONObject.optInt("done"), jSONObject.optInt("total"), jSONObject.optLong("bytes"));
        }
        this.signature = "";
        render();
        Toast.makeText(this, "Saved video is incomplete or damaged", 1).show();
    }

    /* JADX INFO: renamed from: lambda$play$27$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m57lambda$play$27$modnetmirrorOfflineActivity(final long j3, final int i3, final boolean z3) {
        boolean zValidate;
        try {
            zValidate = DownloadIntegrity.validate(HlsDownloads.directory(this, j3));
        } catch (Exception e4) {
            zValidate = false;
        }
        final boolean z4 = zValidate;
        this.handler.post(new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() throws Throwable {
                this.f$0.m56lambda$play$26$modnetmirrorOfflineActivity(z4, j3, i3, z3);
            }
        });
    }

    private void playChecked(long j3, int i3, boolean z3) {
        String str;
        int i4;
        Runnable runnable;
        Runnable runnable2;
        Item itemEntry = entry(j3);
        if (itemEntry != null && itemEntry.ready) {
            Uri uriFromFile = itemEntry.uri;
            int i5 = 1;
            if (j3 < -1) {
                try {
                    if (itemEntry.data.optBoolean("hls", true)) {
                        this.localServer = new LocalHlsServer(HlsDownloads.directory(this, j3));
                        uriFromFile = Uri.parse(this.localServer.address());
                    } else {
                        uriFromFile = Uri.fromFile(HlsDownloads.mediaFile(this, j3));
                    }
                } catch (Exception e4) {
                    str = "Downloaded file is unavailable";
                    i4 = 1;
                }
            }
            Uri uri = uriFromFile;
            if (uri != null) {
                this.handler.removeCallbacks(this.refresh);
                this.playing = j3;
                this.restorePosition = i3;
                this.resumePlayback = z3;
                this.orientation.sync(this, true);
                immersive(true);
                getWindow().addFlags(128);
                this.player = new OfflinePlayer(this, itemEntry.data.optString("title", "Downloaded video"), uri, i3, z3, new OfflinePlayer.Listener() { // from class: mod.netmirror.OfflineActivity.2
                    @Override // mod.netmirror.OfflinePlayer.Listener
                    public void back() throws Throwable {
                        OfflineActivity.this.leavePlayer();
                    }

                    @Override // mod.netmirror.OfflinePlayer.Listener
                    public void completed() {
                        OfflineActivity.this.getPreferences(0).edit().remove("position-" + OfflineActivity.this.playing).apply();
                        OfflineActivity.this.restorePosition = 0;
                        OfflineActivity.this.resumePlayback = false;
                        if (OfflineActivity.this.playing < -1) {
                            HlsDownloads.progress(OfflineActivity.this, OfflineActivity.this.playing, 0, OfflineActivity.this.player != null ? OfflineActivity.this.player.duration() : 0, true);
                        }
                    }

                    @Override // mod.netmirror.OfflinePlayer.Listener
                    public void error() throws Throwable {
                        Toast.makeText(OfflineActivity.this, "This saved video could not play on this phone", 1).show();
                        OfflineActivity.this.leavePlayer();
                    }

                    @Override // mod.netmirror.OfflinePlayer.Listener
                    public void progress(int i6, int i7) {
                        long jCurrentTimeMillis = System.currentTimeMillis();
                        if (jCurrentTimeMillis - OfflineActivity.this.lastSaved > 2000) {
                            OfflineActivity.this.lastSaved = jCurrentTimeMillis;
                            OfflineActivity.this.save(i6);
                            if (OfflineActivity.this.playing < -1) {
                                HlsDownloads.progress(OfflineActivity.this, OfflineActivity.this.playing, i6, i7, false);
                            }
                        }
                    }
                });
                this.player.setIntroInfo(itemEntry.data, j3);
                this.player.preferAudio(itemEntry.data.optString("audioLanguage"), itemEntry.data.optString("audioDefault"));
                this.player.setDownloadInfo(itemEntry.data.optString("qualityLabel"), itemEntry.data.optString("audio"), itemEntry.data.optString("provider", "nf"));
                String strOptString = itemEntry.data.optString("seriesId");
                if (!strOptString.isEmpty()) {
                    int iOptInt = itemEntry.data.optInt("episode");
                    if (iOptInt > 0) {
                        runnable = null;
                        runnable2 = null;
                        for (final Item item : items()) {
                            if (!item.ready || !strOptString.equals(item.data.optString("seriesId")) || !itemEntry.data.optString("provider").equals(item.data.optString("provider")) || !itemEntry.data.optString("season").equals(item.data.optString("season"))) {
                                i5 = 1;
                            } else {
                                int iOptInt2 = item.data.optInt("episode");
                                if (iOptInt > i5 && iOptInt2 == iOptInt - 1 && runnable == null) {
                                    runnable = new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda0
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            this.f$0.m58lambda$playChecked$28$modnetmirrorOfflineActivity(item);
                                        }
                                    };
                                }
                                if (iOptInt2 == iOptInt + 1 && runnable2 == null) {
                                    Runnable runnable3 = new Runnable() { // from class: mod.netmirror.OfflineActivity$$ExternalSyntheticLambda1
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            this.f$0.m59lambda$playChecked$29$modnetmirrorOfflineActivity(item);
                                        }
                                    };
                                    this.player.nextEpisode(item.id, item.data.optString("title", "Next episode"), runnable3);
                                    runnable2 = runnable3;
                                }
                                i5 = 1;
                            }
                        }
                    } else {
                        runnable = null;
                        runnable2 = null;
                    }
                    this.player.episodeNavigation(runnable, runnable2);
                }
                this.lastDownloadsPage = null;
                setContentView(this.player);
                PlayerPip.prepare(this, this.player.playing());
                return;
            }
            throw new IOException();
        }
        str = "This download is not ready yet";
        i4 = 0;
        Toast.makeText(this, str, i4).show();
    }

    /* JADX INFO: renamed from: lambda$playChecked$28$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m58lambda$playChecked$28$modnetmirrorOfflineActivity(Item item) {
        advanceTo(item.id);
    }

    /* JADX INFO: renamed from: lambda$playChecked$29$mod-netmirror-OfflineActivity, reason: not valid java name */
    /* synthetic */ void m59lambda$playChecked$29$modnetmirrorOfflineActivity(Item item) {
        advanceTo(item.id);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void save(int i3) {
        if (this.playing == -1 || i3 <= 0) {
            return;
        }
        getPreferences(0).edit().putInt("position-" + this.playing, i3).apply();
    }

    private void advanceTo(long j3) {
        if (this.player != null) {
            if (!this.player.completed()) {
                save(this.player.position());
            }
            this.player.release();
            this.player = null;
        }
        if (this.localServer != null) {
            this.localServer.close();
            this.localServer = null;
        }
        this.playing = -1L;
        this.restorePosition = 0;
        this.resumePlayback = true;
        play(j3, getPreferences(0).getInt("position-" + j3, 0), true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void leavePlayer() throws Throwable {
        if (this.player != null) {
            if (!this.player.completed()) {
                save(this.player.position());
            }
            this.player.release();
            this.player = null;
        }
        if (this.localServer != null) {
            this.localServer.close();
            this.localServer = null;
        }
        this.playing = -1L;
        this.orientation.sync(this, false);
        this.scroll = null;
        this.signature = "";
        render();
        if (this.visible) {
            this.handler.removeCallbacks(this.refresh);
            this.handler.postDelayed(this.refresh, 1500L);
        }
    }

    private void immersive(boolean z3) {
        if (StartupTransition.showing(this) && !z3) {
            StartupTransition.enforce(this);
            return;
        }
        getWindow().clearFlags(201326592);
        getWindow().addFlags(Integer.MIN_VALUE);
        if (Build.VERSION.SDK_INT >= 30) {
            getWindow().setDecorFitsSystemWindows(!z3);
        }
        getWindow().setStatusBarColor(CinemaPalette.bg(this));
        getWindow().setNavigationBarColor(-16777216);
        getWindow().getDecorView().setSystemUiVisibility(z3 ? 5894 : 0);
    }

    @Override // android.app.Activity
    public void onBackPressed() throws Throwable {
        if (StartupTransition.back(this)) {
            return;
        }
        if (this.player != null) {
            if (this.player.back()) {
                return;
            }
            leavePlayer();
        } else if (getIntent().getBooleanExtra("drtTabs", false)) {
            DownloadTabs.go(this, "back");
        } else {
            super.onBackPressed();
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        this.checks.shutdownNow();
        StartupTransition.destroy(this);
        this.handler.removeCallbacksAndMessages(null);
        if (this.player != null) {
            this.player.release();
        }
        if (this.localServer != null) {
            this.localServer.close();
        }
        this.orientation.sync(this, false);
        super.onDestroy();
    }
}
