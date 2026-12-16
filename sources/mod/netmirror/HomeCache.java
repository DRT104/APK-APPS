package mod.netmirror;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.LruCache;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebView;
import android.widget.Button;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URL;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.ToLongFunction;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class HomeCache {
    static final String STORE = "drt-home-cache";
    private static HomeCache current;
    private static JSONObject selected;
    private final Activity activity;
    private boolean closed;
    private final LinearLayout page;
    private boolean revealing;
    private final long shown = SystemClock.uptimeMillis();
    private final TextView status;
    private static final ExecutorService images = Executors.newFixedThreadPool(2);
    private static final ExecutorService localImages = Executors.newSingleThreadExecutor();
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static final Set<String> fetching = ConcurrentHashMap.newKeySet();
    private static final LruCache<String, Bitmap> recent = new LruCache<String, Bitmap>(4194304) { // from class: mod.netmirror.HomeCache.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.util.LruCache
        public int sizeOf(String str, Bitmap bitmap) {
            return bitmap.getByteCount();
        }
    };

    static boolean showing(Activity activity) {
        return (current == null || current.activity != activity || current.closed) ? false : true;
    }

    static boolean pending() {
        return selected != null;
    }

    static JSONObject snapshot(Context context, String str) {
        try {
            JSONObject jSONObject = new JSONObject(context.getSharedPreferences(STORE, 0).getString(str, "{}"));
            if (System.currentTimeMillis() - jSONObject.optLong("saved") >= 604800000) {
                jSONObject = new JSONObject();
            }
            return jSONObject;
        } catch (Exception e4) {
            return new JSONObject();
        }
    }

    static String safe(String str, int i3) {
        return str == null ? "" : str.substring(0, Math.min(i3, str.length()));
    }

    static synchronized void save(Context context, JSONObject jSONObject) {
        JSONObject jSONObject2;
        int i3;
        JSONObject jSONObject3;
        JSONArray jSONArray;
        JSONObject jSONObject4;
        JSONArray jSONArray2;
        if (jSONObject != null) {
            if (FriendlyPreferences.service(jSONObject.optString("provider"))) {
                Context applicationContext = context.getApplicationContext();
                try {
                    JSONObject jSONObjectPut = new JSONObject().put("provider", jSONObject.optString("provider")).put("saved", System.currentTimeMillis());
                    JSONArray jSONArray3 = new JSONArray();
                    JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("rows");
                    if (jSONArrayOptJSONArray != null) {
                        int i4 = 0;
                        i3 = 0;
                        while (i4 < Math.min(5, jSONArrayOptJSONArray.length())) {
                            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i4);
                            if (jSONObjectOptJSONObject == null) {
                                jSONObject3 = jSONObjectPut;
                                jSONArray = jSONArrayOptJSONArray;
                            } else {
                                JSONArray jSONArray4 = new JSONArray();
                                JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject.optJSONArray("cards");
                                int i5 = 100;
                                if (jSONArrayOptJSONArray2 != null) {
                                    int i6 = 0;
                                    while (i6 < Math.min(8, jSONArrayOptJSONArray2.length())) {
                                        JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray2.optJSONObject(i6);
                                        if (jSONObjectOptJSONObject2 == null || jSONObjectOptJSONObject2.optString("id").isEmpty()) {
                                            jSONObject4 = jSONObjectPut;
                                            jSONArray3 = jSONArray3;
                                            jSONArray2 = jSONArrayOptJSONArray;
                                            jSONArrayOptJSONArray2 = jSONArrayOptJSONArray2;
                                            i6 = i6;
                                        } else if (jSONObjectOptJSONObject2.optString("id").length() > i5) {
                                            jSONObject4 = jSONObjectPut;
                                            jSONArray3 = jSONArray3;
                                            jSONArray2 = jSONArrayOptJSONArray;
                                            jSONArrayOptJSONArray2 = jSONArrayOptJSONArray2;
                                            i6 = i6;
                                        } else {
                                            jSONArray2 = jSONArrayOptJSONArray;
                                            JSONObject jSONObjectPut2 = new JSONObject().put("id", jSONObjectOptJSONObject2.optString("id")).put("title", safe(jSONObjectOptJSONObject2.optString("title", "Title"), 160)).put("poster", poster(jSONObjectOptJSONObject2.optString("poster")) ? jSONObjectOptJSONObject2.optString("poster") : "");
                                            if (jSONObjectOptJSONObject2.optBoolean("resume")) {
                                                JSONObject jSONObject5 = jSONObjectPut;
                                                JSONObject jSONObjectPut3 = jSONObjectPut2.put("resume", true).put("provider", FriendlyPreferences.service(jSONObjectOptJSONObject2.optString("provider")) ? jSONObjectOptJSONObject2.optString("provider") : jSONObject.optString("provider")).put("detailId", safe(jSONObjectOptJSONObject2.optString("detailId", jSONObjectOptJSONObject2.optString("id")), 100)).put("position", Math.max(0.0d, Math.min(1000000.0d, jSONObjectOptJSONObject2.optDouble("position"))));
                                                jSONObject4 = jSONObject5;
                                                jSONObjectPut3.put("duration", Math.max(0.0d, Math.min(1000000.0d, jSONObjectOptJSONObject2.optDouble("duration"))));
                                            } else {
                                                jSONObject4 = jSONObjectPut;
                                            }
                                            jSONArray4.put(jSONObjectPut2);
                                            i3++;
                                            if (!jSONObjectPut2.optString("poster").isEmpty()) {
                                                fetch(applicationContext, jSONObjectPut2.optString("poster"), jSONObject.optString("_agent"), jSONObject.optString("_referer"));
                                            }
                                        }
                                        i6++;
                                        jSONObjectPut = jSONObject4;
                                        jSONArrayOptJSONArray = jSONArray2;
                                        jSONArrayOptJSONArray2 = jSONArrayOptJSONArray2;
                                        jSONArray3 = jSONArray3;
                                        i5 = 100;
                                    }
                                }
                                jSONObject3 = jSONObjectPut;
                                JSONArray jSONArray5 = jSONArray3;
                                jSONArray = jSONArrayOptJSONArray;
                                if (jSONArray4.length() > 0) {
                                    jSONArray3 = jSONArray5;
                                    jSONArray3.put(new JSONObject().put("title", safe(jSONObjectOptJSONObject.optString("title", "For you"), 100)).put("cards", jSONArray4));
                                } else {
                                    jSONArray3 = jSONArray5;
                                }
                            }
                            i4++;
                            jSONObjectPut = jSONObject3;
                            jSONArrayOptJSONArray = jSONArray;
                        }
                        jSONObject2 = jSONObjectPut;
                    } else {
                        jSONObject2 = jSONObjectPut;
                        i3 = 0;
                    }
                    if (i3 != 0) {
                        JSONObject jSONObject6 = jSONObject2;
                        jSONObject6.put("rows", jSONArray3);
                        if (jSONObject6.toString().length() <= 60000) {
                            applicationContext.getSharedPreferences(STORE, 0).edit().putString(jSONObject6.optString("provider"), jSONObject6.toString()).apply();
                        }
                    }
                } catch (Exception e4) {
                }
            }
        }
    }

    static boolean poster(String str) {
        try {
            URI uri = new URI(str);
            String host = uri.getHost();
            return str.length() < 2048 && "https".equals(uri.getScheme()) && host != null && host.contains(".") && !host.matches("[0-9.]+") && !host.endsWith(".local") && uri.getUserInfo() == null;
        } catch (Exception e4) {
            return false;
        }
    }

    static File image(Context context, String str) throws Exception {
        File file = new File(context.getCacheDir(), "home-posters");
        file.mkdirs();
        byte[] bArrDigest = MessageDigest.getInstance("SHA-256").digest(str.getBytes("UTF-8"));
        StringBuilder sb = new StringBuilder();
        for (byte b4 : bArrDigest) {
            sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b4 & 255)));
        }
        return new File(file, ((Object) sb) + ".jpg");
    }

    private static void fetch(final Context context, final String str, final String str2, final String str3) {
        if (poster(str)) {
            try {
                if (image(context, str).isFile() || !fetching.add(str)) {
                    return;
                }
                images.execute(new Runnable() { // from class: mod.netmirror.HomeCache$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() throws Throwable {
                        HomeCache.lambda$fetch$0(context, str, str2, str3);
                    }
                });
            } catch (Exception e4) {
            }
        }
    }

    static /* synthetic */ void lambda$fetch$0(Context context, String str, String str2, String str3) throws Throwable {
        Bitmap bitmap;
        Bitmap bitmap2;
        HttpURLConnection httpURLConnection;
        HttpURLConnection httpURLConnection2 = null;
        bitmapDecodeByteArray = null;
        bitmapDecodeByteArray = null;
        bitmapDecodeByteArray = null;
        bitmapDecodeByteArray = null;
        bitmapDecodeByteArray = null;
        bitmapDecodeByteArray = null;
        bitmapDecodeByteArray = null;
        bitmapDecodeByteArray = null;
        bitmapDecodeByteArray = null;
        bitmapDecodeByteArray = null;
        bitmapDecodeByteArray = null;
        bitmapDecodeByteArray = null;
        bitmapDecodeByteArray = null;
        Bitmap bitmapDecodeByteArray = null;
        HttpURLConnection httpURLConnection3 = null;
        try {
            File fileImage = image(context, str);
            String string = str;
            int i3 = 0;
            while (true) {
                if (i3 >= 4) {
                    httpURLConnection = null;
                    break;
                }
                if (!poster(string)) {
                    throw new IOException();
                }
                httpURLConnection = (HttpURLConnection) new URL(string).openConnection();
                try {
                    httpURLConnection.setInstanceFollowRedirects(false);
                    httpURLConnection.setConnectTimeout(5000);
                    httpURLConnection.setReadTimeout(7000);
                    if (!str2.isEmpty()) {
                        httpURLConnection.setRequestProperty("User-Agent", str2);
                    }
                    if (!str3.isEmpty()) {
                        httpURLConnection.setRequestProperty("Referer", str3);
                    }
                    int responseCode = httpURLConnection.getResponseCode();
                    if (responseCode < 300 || responseCode >= 400) {
                        if (responseCode == 200) {
                            break;
                        } else {
                            throw new IOException();
                        }
                    }
                    String headerField = httpURLConnection.getHeaderField("Location");
                    httpURLConnection.disconnect();
                    if (headerField == null) {
                        throw new IOException();
                    }
                    string = new URL(new URL(string), headerField).toString();
                    i3++;
                } catch (Exception e4) {
                    bitmap2 = bitmapDecodeByteArray;
                    httpURLConnection3 = httpURLConnection;
                } catch (Throwable th) {
                    th = th;
                    bitmap = bitmapDecodeByteArray;
                    httpURLConnection2 = httpURLConnection;
                    if (httpURLConnection2 != null) {
                        httpURLConnection2.disconnect();
                    }
                    if (bitmap != null) {
                        bitmap.recycle();
                    }
                    fetching.remove(str);
                    throw th;
                }
                if (httpURLConnection3 != null) {
                    httpURLConnection3.disconnect();
                }
                if (bitmap2 != null) {
                    bitmap2.recycle();
                }
                fetching.remove(str);
                return;
            }
            if (httpURLConnection == null || httpURLConnection.getResponseCode() != 200) {
                throw new IOException();
            }
            InputStream inputStream = httpURLConnection.getInputStream();
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                try {
                    byte[] bArr = new byte[8192];
                    do {
                        int i4 = inputStream.read(bArr);
                        if (i4 == -1) {
                            byte[] byteArray = byteArrayOutputStream.toByteArray();
                            byteArrayOutputStream.close();
                            if (inputStream != null) {
                                inputStream.close();
                            }
                            BitmapFactory.Options options = new BitmapFactory.Options();
                            options.inJustDecodeBounds = true;
                            BitmapFactory.decodeByteArray(byteArray, 0, byteArray.length, options);
                            options.inSampleSize = 1;
                            while (true) {
                                if (options.outWidth / options.inSampleSize <= 384 && options.outHeight / options.inSampleSize <= 576) {
                                    break;
                                }
                                options.inSampleSize *= 2;
                            }
                            options.inJustDecodeBounds = false;
                            bitmapDecodeByteArray = BitmapFactory.decodeByteArray(byteArray, 0, byteArray.length, options);
                            if (bitmapDecodeByteArray == null) {
                                throw new IOException();
                            }
                            File file = new File(fileImage.getPath() + ".part");
                            FileOutputStream fileOutputStream = new FileOutputStream(file);
                            try {
                                bitmapDecodeByteArray.compress(Bitmap.CompressFormat.JPEG, 80, fileOutputStream);
                                fileOutputStream.close();
                                if (!file.renameTo(fileImage)) {
                                    file.delete();
                                }
                                trim(fileImage.getParentFile());
                                if (httpURLConnection != null) {
                                    httpURLConnection.disconnect();
                                }
                                if (bitmapDecodeByteArray != null) {
                                    bitmapDecodeByteArray.recycle();
                                }
                                fetching.remove(str);
                                return;
                            } catch (Throwable th2) {
                                try {
                                    fileOutputStream.close();
                                    throw th2;
                                } catch (Throwable th3) {
                                    th2.addSuppressed(th3);
                                    throw th2;
                                }
                            }
                        }
                        byteArrayOutputStream.write(bArr, 0, i4);
                    } while (byteArrayOutputStream.size() <= 1500000);
                    throw new IOException();
                } catch (Throwable th4) {
                    try {
                        byteArrayOutputStream.close();
                    } catch (Throwable th5) {
                        th4.addSuppressed(th5);
                    }
                    throw th4;
                }
            } catch (Throwable th6) {
                if (inputStream == null) {
                    throw th6;
                }
                try {
                    inputStream.close();
                } catch (Throwable th7) {
                    th6.addSuppressed(th7);
                }
            }
        } catch (Exception e5) {
            bitmap2 = null;
        } catch (Throwable th8) {
            th = th8;
            bitmap = null;
        }
    }

    private static synchronized void trim(File file) {
        File[] fileArrListFiles = file.listFiles(new FilenameFilter() { // from class: mod.netmirror.HomeCache$$ExternalSyntheticLambda8
            @Override // java.io.FilenameFilter
            public final boolean accept(File file2, String str) {
                return str.endsWith(".jpg");
            }
        });
        if (fileArrListFiles != null) {
            Arrays.sort(fileArrListFiles, Comparator.comparingLong(new ToLongFunction() { // from class: mod.netmirror.HomeCache$$ExternalSyntheticLambda9
                @Override // java.util.function.ToLongFunction
                public final long applyAsLong(Object obj) {
                    return ((File) obj).lastModified();
                }
            }));
            long length = 0;
            for (File file2 : fileArrListFiles) {
                length += file2.length();
            }
            for (File file3 : fileArrListFiles) {
                if (length > 12582912) {
                    long length2 = file3.length();
                    if (file3.delete()) {
                        length -= length2;
                    }
                }
            }
        }
    }

    static void show(Activity activity) {
        if (activity instanceof OfflineActivity) {
            return;
        }
        if (current == null || current.activity != activity || current.closed) {
            clear();
            selected = null;
            current = new HomeCache(activity);
        }
    }

    private int dp(int i3) {
        return Math.round(i3 * this.activity.getResources().getDisplayMetrics().density);
    }

    private TextView text(String str, int i3, int i4) {
        TextView textView = new TextView(this.activity);
        textView.setText(str);
        textView.setTextSize(i3);
        textView.setTextColor(i4);
        textView.setPadding(dp(18), dp(10), dp(18), dp(10));
        return textView;
    }

    private Button button(String str, final Runnable runnable) {
        Button button = new Button(this.activity);
        button.setText(str);
        button.setAllCaps(false);
        button.setTextColor(-1);
        button.setBackgroundColor(-14407629);
        button.setMinHeight(dp(48));
        button.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.HomeCache$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return button;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v2, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r11v1, types: [android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r13v3, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r14v3, types: [android.view.View, android.widget.HorizontalScrollView] */
    /* JADX WARN: Type inference failed for: r15v1, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r7v10 */
    /* JADX WARN: Type inference failed for: r7v14 */
    /* JADX WARN: Type inference failed for: r7v3, types: [int] */
    /* JADX WARN: Type inference failed for: r9v5, types: [android.view.View, android.widget.ScrollView] */
    private HomeCache(Activity activity) {
        JSONArray jSONArray;
        byte b4;
        this.activity = activity;
        this.page = new LinearLayout(activity);
        int i3 = 1;
        this.page.setOrientation(1);
        this.page.setBackgroundColor(-16053489);
        this.page.setClickable(true);
        boolean z3 = false;
        this.page.setPadding(0, dp(22), 0, dp(12));
        byte b5 = -2636905;
        this.page.addView(text("DRT", 24, -2636905));
        final String strOptString = FriendlyPreferences.read(activity).optString("provider", "nf");
        JSONObject jSONObjectSnapshot = snapshot(activity, strOptString);
        this.status = text(jSONObjectSnapshot.has("rows") ? name(strOptString) + " · Saved Home · Updating…" : "Opening DRT…", 13, -4933179);
        this.page.addView(this.status);
        ?? scrollView = new ScrollView(activity);
        ?? linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        scrollView.addView(linearLayout);
        int i4 = -1;
        this.page.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        JSONArray jSONArrayOptJSONArray = jSONObjectSnapshot.optJSONArray("rows");
        int i5 = 10;
        if (jSONArrayOptJSONArray != null) {
            int i6 = 0;
            while (i6 < jSONArrayOptJSONArray.length()) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i6);
                if (jSONObjectOptJSONObject == null) {
                    jSONArray = jSONArrayOptJSONArray;
                    b4 = b5;
                } else {
                    linearLayout.addView(text(jSONObjectOptJSONObject.optString("title"), 18, i4));
                    ?? horizontalScrollView = new HorizontalScrollView(activity);
                    horizontalScrollView.setHorizontalScrollBarEnabled(z3);
                    ?? linearLayout2 = new LinearLayout(activity);
                    linearLayout2.setPadding(dp(14), z3 ? 1 : 0, dp(14), dp(i5));
                    JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject.optJSONArray("cards");
                    if (jSONArrayOptJSONArray2 != null) {
                        int i7 = z3 ? 1 : 0;
                        ?? r7 = z3;
                        while (i7 < jSONArrayOptJSONArray2.length()) {
                            final JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray2.optJSONObject(i7);
                            if (jSONObjectOptJSONObject2 != null) {
                                ?? linearLayout3 = new LinearLayout(activity);
                                linearLayout3.setOrientation(i3);
                                linearLayout3.setPadding(dp(4), r7, dp(4), r7);
                                ImageView imageView = new ImageView(activity);
                                imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
                                imageView.setBackgroundColor(-14671060);
                                imageView.setContentDescription(jSONObjectOptJSONObject2.optString("title", "Open title"));
                                linearLayout3.addView(imageView, new LinearLayout.LayoutParams(dp(112), dp(166)));
                                bindImage(activity, jSONObjectOptJSONObject2.optString("poster"), imageView);
                                TextView textViewText = text(jSONObjectOptJSONObject2.optString("title", "Title"), 12, -1);
                                textViewText.setPadding(0, dp(7), 0, 0);
                                textViewText.setMaxLines(2);
                                linearLayout3.addView(textViewText);
                                if (jSONObjectOptJSONObject2.optBoolean("resume")) {
                                    TextView textViewText2 = text(jSONObjectOptJSONObject2.optDouble("duration") > jSONObjectOptJSONObject2.optDouble("position") ? "Resume · " + ((int) Math.ceil((jSONObjectOptJSONObject2.optDouble("duration") - jSONObjectOptJSONObject2.optDouble("position")) / 60.0d)) + " min left" : "Open saved title", 12, -2636905);
                                    textViewText2.setPadding(0, dp(4), 0, 0);
                                    linearLayout3.addView(textViewText2);
                                }
                                linearLayout3.setContentDescription("Open " + jSONObjectOptJSONObject2.optString("title", "title"));
                                linearLayout3.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.HomeCache$$ExternalSyntheticLambda3
                                    @Override // android.view.View.OnClickListener
                                    public final void onClick(View view) {
                                        this.f$0.m44lambda$new$3$modnetmirrorHomeCache(jSONObjectOptJSONObject2, strOptString, view);
                                    }
                                });
                                linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(dp(120), -2));
                            }
                            i7++;
                            jSONArrayOptJSONArray = jSONArrayOptJSONArray;
                            i3 = 1;
                            r7 = 0;
                        }
                    }
                    jSONArray = jSONArrayOptJSONArray;
                    b4 = -2636905;
                    horizontalScrollView.addView(linearLayout2);
                    linearLayout.addView(horizontalScrollView);
                }
                i6++;
                b5 = b4;
                jSONArrayOptJSONArray = jSONArray;
                i3 = 1;
                i5 = 10;
                z3 = false;
                i4 = -1;
            }
        } else {
            linearLayout.addView(new ProgressBar(activity), new LinearLayout.LayoutParams(dp(32), dp(32)));
        }
        LinearLayout linearLayout4 = new LinearLayout(activity);
        linearLayout4.setPadding(dp(16), dp(10), dp(16), 0);
        linearLayout4.addView(button("Downloads", new Runnable() { // from class: mod.netmirror.HomeCache$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m45lambda$new$4$modnetmirrorHomeCache();
            }
        }), new LinearLayout.LayoutParams(0, dp(48), 1.0f));
        final Button button = button("Show page", new Runnable() { // from class: mod.netmirror.HomeCache$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                HomeCache.lambda$new$5();
            }
        });
        button.setVisibility(8);
        linearLayout4.addView(button, new LinearLayout.LayoutParams(0, dp(48), 1.0f));
        this.page.addView(linearLayout4);
        ((ViewGroup) activity.getWindow().getDecorView()).addView(this.page, new ViewGroup.LayoutParams(-1, -1));
        main.postDelayed(new Runnable() { // from class: mod.netmirror.HomeCache$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m46lambda$new$6$modnetmirrorHomeCache(button);
            }
        }, 10000L);
        main.postDelayed(new Runnable() { // from class: mod.netmirror.HomeCache$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m47lambda$new$7$modnetmirrorHomeCache();
            }
        }, 16000L);
    }

    /* JADX INFO: renamed from: lambda$new$3$mod-netmirror-HomeCache, reason: not valid java name */
    /* synthetic */ void m44lambda$new$3$modnetmirrorHomeCache(JSONObject jSONObject, String str, View view) {
        try {
            selected = new JSONObject(jSONObject.toString()).put("provider", jSONObject.optString("provider", str));
            this.status.setText("Opening selected title when the catalogue is ready…");
        } catch (Exception e4) {
        }
    }

    static /* synthetic */ void lambda$new$5() {
        selected = null;
        clear();
    }

    /* JADX INFO: renamed from: lambda$new$4$mod-netmirror-HomeCache, reason: not valid java name */
    /* synthetic */ void m45lambda$new$4$modnetmirrorHomeCache() {
        clear();
        this.activity.startActivity(new Intent(this.activity, (Class<?>) OfflineActivity.class));
    }

    /* JADX INFO: renamed from: lambda$new$6$mod-netmirror-HomeCache, reason: not valid java name */
    /* synthetic */ void m46lambda$new$6$modnetmirrorHomeCache(Button button) {
        if (this.closed) {
            return;
        }
        button.setVisibility(0);
    }

    /* JADX INFO: renamed from: lambda$new$7$mod-netmirror-HomeCache, reason: not valid java name */
    /* synthetic */ void m47lambda$new$7$modnetmirrorHomeCache() {
        if (this.closed) {
            return;
        }
        this.status.setText("Still updating · Downloads remain available");
    }

    static String name(String str) {
        if ("pv".equals(str)) {
            return "Prime Video";
        }
        if ("hs".equals(str)) {
            return "Hotstar";
        }
        return "dp".equals(str) ? "Disney+" : "Netflix";
    }

    static void bindImage(final Context context, final String str, final ImageView imageView) {
        Bitmap bitmap = recent.get(str);
        if (bitmap != null) {
            imageView.setImageBitmap(bitmap);
        } else {
            localImages.execute(new Runnable() { // from class: mod.netmirror.HomeCache$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    HomeCache.lambda$bindImage$9(context, str, imageView);
                }
            });
        }
    }

    static /* synthetic */ void lambda$bindImage$9(Context context, String str, final ImageView imageView) {
        final Bitmap bitmapDecodeFile;
        try {
            File fileImage = image(context, str);
            if (fileImage.isFile() && (bitmapDecodeFile = BitmapFactory.decodeFile(fileImage.getAbsolutePath())) != null) {
                recent.put(str, bitmapDecodeFile);
                main.post(new Runnable() { // from class: mod.netmirror.HomeCache$$ExternalSyntheticLambda10
                    @Override // java.lang.Runnable
                    public final void run() {
                        imageView.setImageBitmap(bitmapDecodeFile);
                    }
                });
            }
        } catch (Exception e4) {
        }
    }

    static void ready(Activity activity, final WebView webView, final boolean z3, final boolean z4) {
        HomeCache homeCache = current;
        if (homeCache == null || homeCache.activity != activity || homeCache.closed || homeCache.revealing) {
            return;
        }
        if (z3 || z4) {
            homeCache.revealing = true;
            if (z4) {
                selected = null;
            }
            final JSONObject jSONObject = selected;
            selected = null;
            webView.postVisualStateCallback(SystemClock.uptimeMillis(), new WebView.VisualStateCallback() { // from class: mod.netmirror.HomeCache.2
                @Override // android.webkit.WebView.VisualStateCallback
                public void onComplete(long j3) {
                    if (HomeCache.this.closed || HomeCache.current != HomeCache.this) {
                        return;
                    }
                    HomeCache.this.page.animate().alpha(0.0f).setDuration(160L).withEndAction(new Runnable() { // from class: mod.netmirror.HomeCache$2$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            HomeCache.clear();
                        }
                    }).start();
                    if (jSONObject == null || !z3 || z4) {
                        return;
                    }
                    webView.evaluateJavascript("window.nmFriendly?.openCached(" + jSONObject + ")", null);
                }
            });
        }
    }

    static void clear() {
        selected = null;
        if (current == null) {
            return;
        }
        HomeCache homeCache = current;
        current = null;
        homeCache.closed = true;
        homeCache.page.animate().cancel();
        if (homeCache.page.getParent() instanceof ViewGroup) {
            ((ViewGroup) homeCache.page.getParent()).removeView(homeCache.page);
        }
    }
}
