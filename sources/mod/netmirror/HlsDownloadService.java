package mod.netmirror;

import android.R;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Intent;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.PowerManager;
import android.util.Base64;
import android.webkit.CookieManager;
import com.facebook.react.views.progressbar.ReactProgressBarViewManager;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class HlsDownloadService extends Service {
    private static final int NOTE = 4828;
    private static final Set<Long> active = ConcurrentHashMap.newKeySet();
    private static final Set<Long> cancelled = ConcurrentHashMap.newKeySet();
    private volatile long currentJob;
    private long lastNote;
    private String manifestAddress;
    private boolean running;
    private final ExecutorService worker = Executors.newSingleThreadExecutor();
    private final Handler main = new Handler(Looper.getMainLooper());

    static boolean active(long j3) {
        return active.contains(Long.valueOf(j3));
    }

    static void cancel(long j3) {
        if (active.contains(Long.valueOf(j3))) {
            cancelled.add(Long.valueOf(j3));
        }
    }

    static void claim(long j3) {
        active.add(Long.valueOf(j3));
        cancelled.remove(Long.valueOf(j3));
    }

    static boolean interruptedJob(long j3) {
        return cancelled.contains(Long.valueOf(j3));
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        HlsDownloads.recoverRunning(this);
        if (Build.VERSION.SDK_INT >= 26) {
            ((NotificationManager) getSystemService("notification")).createNotificationChannel(new NotificationChannel("nm-offline", "Offline downloads", 2));
        }
    }

    private Notification notice(String str) {
        PendingIntent activity = PendingIntent.getActivity(this, NOTE, new Intent(this, (Class<?>) OfflineActivity.class), 201326592);
        Notification.Builder builder = Build.VERSION.SDK_INT >= 26 ? new Notification.Builder(this, "nm-offline") : new Notification.Builder(this);
        TransferActions.buttons(this, builder, this.currentJob, false);
        builder.setOnlyAlertOnce(true).setCategory(ReactProgressBarViewManager.PROP_PROGRESS);
        int i3 = -1;
        try {
            int iIndexOf = str.indexOf(37);
            if (iIndexOf > 0) {
                i3 = Integer.parseInt(str.substring(0, iIndexOf));
            }
        } catch (Exception e4) {
        }
        builder.setProgress(100, Math.max(0, i3), i3 < 0);
        return builder.setSmallIcon(R.drawable.stat_sys_download).setContentTitle("DRT offline download").setContentText(str).setOngoing(true).setContentIntent(activity).build();
    }

    /* JADX INFO: renamed from: lambda$onStartCommand$0$mod-netmirror-HlsDownloadService, reason: not valid java name */
    /* synthetic */ void m42lambda$onStartCommand$0$modnetmirrorHlsDownloadService() {
        synchronized (this) {
            if (!this.running) {
                stopForeground(true);
                stopSelf();
            }
        }
    }

    /* JADX INFO: renamed from: lambda$onStartCommand$1$mod-netmirror-HlsDownloadService, reason: not valid java name */
    /* synthetic */ void m43lambda$onStartCommand$1$modnetmirrorHlsDownloadService() {
        JSONObject jSONObjectClaim;
        while (!Thread.currentThread().isInterrupted()) {
            synchronized (this) {
                jSONObjectClaim = HlsDownloads.claim(this);
                if (jSONObjectClaim == null) {
                    this.running = false;
                    this.main.post(new Runnable() { // from class: mod.netmirror.HlsDownloadService$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m42lambda$onStartCommand$0$modnetmirrorHlsDownloadService();
                        }
                    });
                    return;
                }
            }
            long jOptLong = jSONObjectClaim.optLong("id");
            this.currentJob = jOptLong;
            this.lastNote = 0L;
            try {
                TransferActions.clear(this, jOptLong);
                report(jSONObjectClaim.optString("title", "Downloading"));
                download(jOptLong);
                this.currentJob = 0L;
                active.remove(Long.valueOf(jOptLong));
                cancelled.remove(Long.valueOf(jOptLong));
            } catch (Throwable th) {
                this.currentJob = 0L;
                active.remove(Long.valueOf(jOptLong));
                cancelled.remove(Long.valueOf(jOptLong));
                throw th;
            }
        }
    }

    @Override // android.app.Service
    public synchronized int onStartCommand(Intent intent, int i3, int i4) {
        startForeground(NOTE, notice("Download queue"));
        if (!this.running) {
            this.running = true;
            this.worker.execute(new Runnable() { // from class: mod.netmirror.HlsDownloadService$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m43lambda$onStartCommand$1$modnetmirrorHlsDownloadService();
                }
            });
        }
        return 1;
    }

    private void report(String str) {
        ((NotificationManager) getSystemService("notification")).notify(NOTE, notice(str));
    }

    private void check(long j3) throws IOException {
        if (cancelled.contains(Long.valueOf(j3)) || Thread.currentThread().isInterrupted() || HlsDownloads.get(this, j3) == null) {
            throw new IOException("Download cancelled");
        }
    }

    private void wifi(long j3, JSONObject jSONObject) throws IOException {
        if (!jSONObject.optBoolean("wifi", true)) {
            return;
        }
        ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
        while (true) {
            check(j3);
            Network activeNetwork = connectivityManager.getActiveNetwork();
            NetworkCapabilities networkCapabilities = activeNetwork == null ? null : connectivityManager.getNetworkCapabilities(activeNetwork);
            if (networkCapabilities != null && networkCapabilities.hasTransport(1)) {
                return;
            }
            JSONObject jSONObject2 = HlsDownloads.get(this, j3);
            HlsDownloads.update(this, j3, "wifi", "", jSONObject2.optInt("done"), jSONObject2.optInt("total"), jSONObject2.optLong("bytes"));
            try {
                Thread.sleep(3000L);
            } catch (InterruptedException e4) {
                Thread.currentThread().interrupt();
                throw new IOException("Download paused");
            }
        }
    }

    private HttpURLConnection connection(String str, JSONObject jSONObject, long j3, long j4) throws IOException {
        String string = str;
        for (int i3 = 0; i3 < 5; i3++) {
            if (!HlsManifest.remote(string)) {
                throw new IOException("Unsupported video address");
            }
            SourceCooldown.check(this, string);
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(string).openConnection();
            httpURLConnection.setInstanceFollowRedirects(false);
            httpURLConnection.setConnectTimeout(20000);
            httpURLConnection.setReadTimeout(30000);
            httpURLConnection.setRequestProperty("User-Agent", jSONObject.optString("agent"));
            httpURLConnection.setRequestProperty("Referer", jSONObject.optString("referer"));
            httpURLConnection.setRequestProperty("Accept-Encoding", "identity");
            String cookie = CookieManager.getInstance().getCookie(string);
            if (cookie != null) {
                httpURLConnection.setRequestProperty("Cookie", cookie);
            }
            if (j4 > 0 || j3 > 0) {
                httpURLConnection.setRequestProperty("Range", "bytes=" + j3 + "-" + (j4 > 0 ? Long.toString((j3 + j4) - 1) : ""));
            }
            if (j3 > 0 && !jSONObject.optString("resumeValidator").isEmpty()) {
                httpURLConnection.setRequestProperty("If-Range", jSONObject.optString("resumeValidator"));
            }
            int responseCode = httpURLConnection.getResponseCode();
            if (responseCode < 300 || responseCode >= 400) {
                if (responseCode == 429) {
                    SourceCooldown.limit(this, string, httpURLConnection.getHeaderField("Retry-After"));
                    SourceCooldown.limit(this, jSONObject.optString("url"), httpURLConnection.getHeaderField("Retry-After"));
                    httpURLConnection.disconnect();
                    throw new SourceCooldown.Waiting();
                }
                if (responseCode == 200 || responseCode == 206) {
                    return httpURLConnection;
                }
                httpURLConnection.disconnect();
                throw new IOException("Video server returned " + responseCode + ". Reopen the episode and try again.");
            }
            String headerField = httpURLConnection.getHeaderField("Location");
            httpURLConnection.disconnect();
            if (headerField == null) {
                throw new IOException("Download redirected without an address");
            }
            string = new URL(new URL(string), headerField).toString();
        }
        throw new IOException("Too many video redirects");
    }

    private String manifest(String str, JSONObject jSONObject) throws IOException {
        HttpURLConnection httpURLConnectionConnection = connection(str, jSONObject, 0L, -1L);
        this.manifestAddress = httpURLConnectionConnection.getURL().toString();
        try {
            InputStream inputStream = httpURLConnectionConnection.getInputStream();
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                try {
                    byte[] bArr = new byte[8192];
                    do {
                        int i3 = inputStream.read(bArr);
                        if (i3 < 0) {
                            String str2 = new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8);
                            byteArrayOutputStream.close();
                            if (inputStream != null) {
                                inputStream.close();
                            }
                            httpURLConnectionConnection.disconnect();
                            return str2;
                        }
                        byteArrayOutputStream.write(bArr, 0, i3);
                    } while (byteArrayOutputStream.size() <= 2000000);
                    throw new IOException("Video playlist is too large");
                } catch (Throwable th) {
                    try {
                        byteArrayOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th4) {
                        th3.addSuppressed(th4);
                    }
                }
                throw th3;
            }
        } catch (Throwable th5) {
            httpURLConnectionConnection.disconnect();
            throw th5;
        }
    }

    private static void atomic(File file, String str, String str2) throws IOException {
        File file2 = new File(file, str + ".part");
        File file3 = new File(file, str);
        FileOutputStream fileOutputStream = new FileOutputStream(file2);
        try {
            fileOutputStream.write(str2.getBytes(StandardCharsets.UTF_8));
            fileOutputStream.close();
            if (!file2.renameTo(file3)) {
                throw new IOException("Could not save video playlist");
            }
        } catch (Throwable th) {
            try {
                fileOutputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private void segment(long j3, HlsManifest.Part part, File file, JSONObject jSONObject) throws IOException {
        File file2 = new File(file, part.name);
        File file3 = new File(file, part.name + ".sha");
        long j4 = 0;
        if (file2.isFile() && file2.length() > 0 && file3.isFile() && new String(DownloadIntegrity.read(file3, 128), StandardCharsets.UTF_8).equals(DownloadIntegrity.hash(file2))) {
            SourceResponse.segment(file2, part.name.startsWith("v"));
            return;
        }
        file2.delete();
        if (file.getUsableSpace() < 16777216) {
            throw new IOException("Not enough free storage");
        }
        File file4 = new File(file, part.name + ".part");
        HttpURLConnection httpURLConnectionConnection = connection(part.url, jSONObject, part.offset, part.length);
        long contentLengthLong = part.length > 0 ? part.length : httpURLConnectionConnection.getContentLengthLong();
        try {
            int i3 = 65536;
            BufferedInputStream bufferedInputStream = new BufferedInputStream(httpURLConnectionConnection.getInputStream(), 65536);
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file4);
                try {
                    if (part.length > 0 && httpURLConnectionConnection.getResponseCode() != 206) {
                        long j5 = part.offset;
                        while (j5 > 0) {
                            long jSkip = bufferedInputStream.skip(j5);
                            if (jSkip <= 0) {
                                if (bufferedInputStream.read() < 0) {
                                    throw new IOException("Segment range is unavailable");
                                }
                                jSkip = 1;
                                try {
                                    bufferedInputStream.close();
                                    throw th;
                                } catch (Throwable th) {
                                    th.addSuppressed(th);
                                    throw th;
                                }
                            }
                            j5 -= jSkip;
                        }
                    }
                    SourceResponse.verify(bufferedInputStream, part.name.startsWith("v") ? 1 : 2);
                    byte[] bArr = new byte[65536];
                    long j6 = 0;
                    while (true) {
                        if (contentLengthLong >= j4 && j6 >= contentLengthLong) {
                            break;
                        }
                        check(j3);
                        int iMin = contentLengthLong > j4 ? (int) Math.min(i3, contentLengthLong - j6) : 65536;
                        byte[] bArr2 = bArr;
                        int i4 = bufferedInputStream.read(bArr2, 0, iMin);
                        if (i4 < 0) {
                            break;
                        }
                        fileOutputStream.write(bArr2, 0, i4);
                        j6 += (long) i4;
                        if (j6 > 67108864) {
                            throw new IOException("Video segment is too large");
                        }
                        bArr = bArr2;
                        j4 = 0;
                        i3 = 65536;
                    }
                    if (j6 == 0 || (contentLengthLong > j4 && j6 != contentLengthLong)) {
                        throw new IOException("Incomplete video segment. Tap Retry.");
                    }
                    fileOutputStream.close();
                    bufferedInputStream.close();
                    httpURLConnectionConnection.disconnect();
                    SourceResponse.segment(file4, part.name.startsWith("v"));
                    if (!file4.renameTo(file2)) {
                        throw new IOException("Could not save video segment");
                    }
                    atomic(file, part.name + ".sha", DownloadIntegrity.hash(file2));
                } catch (Throwable th2) {
                    try {
                        fileOutputStream.close();
                        throw th2;
                    } catch (Throwable th3) {
                        th2.addSuppressed(th3);
                        throw th2;
                    }
                }
            } catch (Throwable th4) {
                bufferedInputStream.close();
                throw th4;
            }
        } catch (Throwable th5) {
            httpURLConnectionConnection.disconnect();
            throw th5;
        }
    }

    /* JADX WARN: Code duplicated, block: B:117:0x0381  */
    /* JADX WARN: Code duplicated, block: B:122:0x038d A[Catch: all -> 0x0439, TRY_ENTER, TRY_LEAVE, TryCatch #9 {all -> 0x0439, blocks: (B:53:0x0115, B:58:0x014b, B:59:0x0151, B:61:0x0157, B:62:0x0183, B:64:0x01ac, B:66:0x01c2, B:80:0x01e3, B:82:0x01ec, B:83:0x01f1, B:84:0x01fb, B:86:0x0201, B:88:0x0227, B:90:0x027b, B:92:0x02c2, B:94:0x0300, B:97:0x0313, B:70:0x01d3, B:98:0x0323, B:100:0x0332, B:101:0x0339, B:69:0x01cc, B:78:0x01df, B:77:0x01dc, B:79:0x01e0, B:115:0x0375, B:122:0x038d, B:124:0x0396, B:126:0x03a4, B:132:0x03ad, B:134:0x03b1, B:137:0x03c2, B:139:0x03c8, B:141:0x03d6, B:143:0x03e2, B:145:0x03ec, B:150:0x03f6, B:158:0x0414, B:154:0x0406, B:157:0x040f), top: B:179:0x0013 }] */
    /* JADX WARN: Code duplicated, block: B:131:0x03ab  */
    /* JADX WARN: Code duplicated, block: B:149:0x03f4  */
    /* JADX WARN: Code duplicated, block: B:152:0x0402  */
    /* JADX WARN: Code duplicated, block: B:154:0x0406 A[Catch: all -> 0x0439, TryCatch #9 {all -> 0x0439, blocks: (B:53:0x0115, B:58:0x014b, B:59:0x0151, B:61:0x0157, B:62:0x0183, B:64:0x01ac, B:66:0x01c2, B:80:0x01e3, B:82:0x01ec, B:83:0x01f1, B:84:0x01fb, B:86:0x0201, B:88:0x0227, B:90:0x027b, B:92:0x02c2, B:94:0x0300, B:97:0x0313, B:70:0x01d3, B:98:0x0323, B:100:0x0332, B:101:0x0339, B:69:0x01cc, B:78:0x01df, B:77:0x01dc, B:79:0x01e0, B:115:0x0375, B:122:0x038d, B:124:0x0396, B:126:0x03a4, B:132:0x03ad, B:134:0x03b1, B:137:0x03c2, B:139:0x03c8, B:141:0x03d6, B:143:0x03e2, B:145:0x03ec, B:150:0x03f6, B:158:0x0414, B:154:0x0406, B:157:0x040f), top: B:179:0x0013 }] */
    /* JADX WARN: Code duplicated, block: B:156:0x040c  */
    /* JADX WARN: Code duplicated, block: B:157:0x040f A[Catch: all -> 0x0439, TryCatch #9 {all -> 0x0439, blocks: (B:53:0x0115, B:58:0x014b, B:59:0x0151, B:61:0x0157, B:62:0x0183, B:64:0x01ac, B:66:0x01c2, B:80:0x01e3, B:82:0x01ec, B:83:0x01f1, B:84:0x01fb, B:86:0x0201, B:88:0x0227, B:90:0x027b, B:92:0x02c2, B:94:0x0300, B:97:0x0313, B:70:0x01d3, B:98:0x0323, B:100:0x0332, B:101:0x0339, B:69:0x01cc, B:78:0x01df, B:77:0x01dc, B:79:0x01e0, B:115:0x0375, B:122:0x038d, B:124:0x0396, B:126:0x03a4, B:132:0x03ad, B:134:0x03b1, B:137:0x03c2, B:139:0x03c8, B:141:0x03d6, B:143:0x03e2, B:145:0x03ec, B:150:0x03f6, B:158:0x0414, B:154:0x0406, B:157:0x040f), top: B:179:0x0013 }] */
    /* JADX WARN: Code duplicated, block: B:171:0x0396 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:183:0x03b1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    private void download(long j3) throws Throwable {
        Exception exc;
        PowerManager.WakeLock wakeLock;
        long j4;
        JSONObject jSONObject;
        String str;
        String message;
        String str2;
        String str3;
        long j5 = j3;
        String str4 = "v";
        String str5 = "\n";
        JSONObject jSONObject2 = HlsDownloads.get(this, j3);
        if (jSONObject2 == null) {
            return;
        }
        PowerManager.WakeLock wakeLock2 = null;
        try {
            try {
                wifi(j5, jSONObject2);
                PowerManager.WakeLock wakeLockNewWakeLock = ((PowerManager) getSystemService("power")).newWakeLock(1, "DRT:OfflineDownload");
                try {
                    wakeLockNewWakeLock.acquire(7200000L);
                    File fileDirectory = HlsDownloads.directory(this, j3);
                    if (!fileDirectory.isDirectory()) {
                        try {
                            if (!fileDirectory.mkdirs()) {
                                throw new IOException("Could not create download folder");
                            }
                        } catch (Exception e4) {
                            exc = e4;
                            wakeLock = wakeLockNewWakeLock;
                            if (cancelled.contains(Long.valueOf(j3))) {
                                if (wakeLock == null) {
                                    return;
                                } else {
                                    return;
                                }
                            }
                            DownloadIssue.failure(this, "TRANSFER", exc);
                            if (exc instanceof SourceResponse.Rejected) {
                                try {
                                    j4 = j3;
                                    try {
                                        HlsDownloads.patch(this, j4, new JSONObject().put("sourceRejected", true));
                                    } catch (Exception e5) {
                                    }
                                } catch (Exception e6) {
                                    j4 = j3;
                                }
                            } else {
                                j4 = j3;
                            }
                            if (exc instanceof HlsManifest.OptionsUnavailable) {
                                try {
                                    HlsDownloads.patch(this, j4, new JSONObject().put("optionsRequired", true));
                                } catch (Exception e7) {
                                }
                            }
                            jSONObject = HlsDownloads.get(this, j3);
                            if (jSONObject != null) {
                                if (cancelled.contains(Long.valueOf(j3))) {
                                    str = "paused";
                                } else {
                                    str = "paused";
                                }
                                if (cancelled.contains(Long.valueOf(j3))) {
                                    message = "Paused · Resume when ready";
                                } else if (exc.getMessage() == null) {
                                    message = "Download failed. Tap Retry.";
                                } else {
                                    message = exc.getMessage();
                                }
                                HlsDownloads.update(this, j3, str, message, jSONObject.optInt("done"), jSONObject.optInt("total"), jSONObject.optLong("bytes"));
                            }
                            if (wakeLock != null) {
                                return;
                            } else {
                                return;
                            }
                        } catch (Throwable th) {
                            th = th;
                            wakeLock2 = wakeLockNewWakeLock;
                            if (wakeLock2 != null && wakeLock2.isHeld()) {
                                wakeLock2.release();
                            }
                            throw th;
                        }
                    }
                    if (!jSONObject2.optBoolean("hls", true)) {
                        direct(j5, jSONObject2, fileDirectory);
                        if (wakeLockNewWakeLock == null || !wakeLockNewWakeLock.isHeld()) {
                            return;
                        }
                        wakeLockNewWakeLock.release();
                        return;
                    }
                    String strManifest = manifest(jSONObject2.optString("url"), jSONObject2);
                    String str6 = this.manifestAddress;
                    HlsManifest.Choice choiceExact = jSONObject2.optBoolean("explicitChoice") ? HlsManifest.exact(str6, strManifest, jSONObject2.optString("variantKey"), jSONObject2.optString("audioKey")) : HlsManifest.choose(str6, strManifest, jSONObject2.optInt("quality", 720), jSONObject2.optString("audio"));
                    if (!choiceExact.video.equals(str6)) {
                        strManifest = manifest(choiceExact.video, jSONObject2);
                    }
                    if (!choiceExact.video.equals(str6)) {
                        str6 = this.manifestAddress;
                    }
                    HlsManifest.Media media = HlsManifest.media(str6, strManifest, "v");
                    HlsManifest.Media media2 = choiceExact.audio != null ? HlsManifest.media(this.manifestAddress, manifest(choiceExact.audio, jSONObject2), "a") : null;
                    StringBuilder sbAppend = new StringBuilder(media.text).append("\n").append(str6).append("\n").append(media2 == null ? "" : media2.text + "\n" + choiceExact.audio);
                    Iterator<HlsManifest.Part> it = media.parts.iterator();
                    while (true) {
                        wakeLock = wakeLockNewWakeLock;
                        str2 = "@";
                        if (!it.hasNext()) {
                            break;
                        }
                        try {
                            HlsManifest.Part next = it.next();
                            sbAppend.append("\n").append(next.url).append("@").append(next.offset).append(":").append(next.length);
                            wakeLockNewWakeLock = wakeLock;
                            it = it;
                            choiceExact = choiceExact;
                        } catch (Exception e8) {
                            e = e8;
                        }
                    }
                    HlsManifest.Choice choice = choiceExact;
                    if (media2 != null) {
                        for (HlsManifest.Part part : media2.parts) {
                            sbAppend.append(str5).append(part.url).append(str2).append(part.offset).append(":").append(part.length);
                            str5 = str5;
                            str2 = str2;
                        }
                    }
                    String str7 = str2;
                    String strEncodeToString = Base64.encodeToString(MessageDigest.getInstance("SHA-256").digest(sbAppend.toString().getBytes(StandardCharsets.UTF_8)), 2);
                    File file = new File(fileDirectory, "source.hash");
                    if (file.isFile()) {
                        FileInputStream fileInputStream = new FileInputStream(file);
                        try {
                            byte[] bArr = new byte[128];
                            String str8 = new String(bArr, 0, Math.max(0, fileInputStream.read(bArr)), StandardCharsets.UTF_8);
                            fileInputStream.close();
                            if (!strEncodeToString.equals(str8)) {
                                throw new IOException("The video changed. Remove this partial download and download the episode again.");
                            }
                        } catch (Throwable th2) {
                            try {
                                fileInputStream.close();
                                throw th2;
                            } catch (Throwable th3) {
                                th2.addSuppressed(th3);
                                throw th2;
                            }
                        }
                    } else {
                        atomic(fileDirectory, "source.hash", strEncodeToString);
                    }
                    ArrayList arrayList = new ArrayList(media.parts);
                    if (media2 != null) {
                        arrayList.addAll(media2.parts);
                    }
                    SourceResponse.Repeats repeats = new SourceResponse.Repeats();
                    long length = 0;
                    int i3 = 0;
                    while (i3 < arrayList.size()) {
                        check(j3);
                        wifi(j5, jSONObject2);
                        HlsManifest.Media media3 = media2;
                        HlsManifest.Media media4 = media;
                        segment(j3, (HlsManifest.Part) arrayList.get(i3), fileDirectory, jSONObject2);
                        HlsManifest.Part part2 = (HlsManifest.Part) arrayList.get(i3);
                        if (part2.name.startsWith(str4)) {
                            str3 = str7;
                            repeats.add(new String(DownloadIntegrity.read(new File(fileDirectory, part2.name + ".sha"), 128), StandardCharsets.UTF_8), part2.url + str3 + part2.offset + ":" + part2.length);
                        } else {
                            str3 = str7;
                        }
                        length += new File(fileDirectory, ((HlsManifest.Part) arrayList.get(i3)).name).length();
                        int i4 = i3 + 1;
                        String str9 = str3;
                        SourceResponse.Repeats repeats2 = repeats;
                        String str10 = str4;
                        File file2 = fileDirectory;
                        HlsDownloads.update(this, j3, "downloading", "", i4, arrayList.size(), length);
                        long jCurrentTimeMillis = System.currentTimeMillis();
                        if (jCurrentTimeMillis - this.lastNote > 1500) {
                            this.lastNote = jCurrentTimeMillis;
                            ((NotificationManager) getSystemService("notification")).notify(NOTE, notice(((i4 * 100) / arrayList.size()) + "% · " + (length / 1048576) + " MB"));
                        }
                        try {
                            Thread.sleep(100L);
                            media2 = media3;
                            media = media4;
                            fileDirectory = file2;
                            str4 = str10;
                            i3 = i4;
                            repeats = repeats2;
                            str7 = str9;
                            j5 = j3;
                        } catch (InterruptedException e9) {
                            Thread.currentThread().interrupt();
                            throw new IOException("Download paused");
                        }
                    }
                    HlsManifest.Media media5 = media2;
                    File file3 = fileDirectory;
                    check(j3);
                    atomic(file3, "video.m3u8", media.text);
                    if (media5 != null) {
                        atomic(file3, "audio.m3u8", media5.text);
                    }
                    atomic(file3, "master.m3u8", HlsManifest.master(choice));
                    DownloadIntegrity.write(file3);
                    HlsDownloads.update(this, j3, "ready", "", arrayList.size(), arrayList.size(), length);
                    if (wakeLock == null || !wakeLock.isHeld()) {
                        return;
                    }
                    wakeLock.release();
                } catch (Exception e10) {
                    e = e10;
                    wakeLock = wakeLockNewWakeLock;
                } catch (Throwable th4) {
                    th = th4;
                    PowerManager.WakeLock wakeLock3 = wakeLockNewWakeLock;
                    wakeLock2 = wakeLock3;
                    if (wakeLock2 != null) {
                        wakeLock2.release();
                    }
                    throw th;
                }
                exc = e;
            } catch (Throwable th5) {
                th = th5;
            }
        } catch (Exception e11) {
            exc = e11;
            wakeLock = null;
        } catch (Throwable th6) {
            th = th6;
        }
        if (cancelled.contains(Long.valueOf(j3))) {
            if (wakeLock == null && wakeLock.isHeld()) {
                wakeLock.release();
                return;
            }
            return;
        }
        DownloadIssue.failure(this, "TRANSFER", exc);
        if (exc instanceof SourceResponse.Rejected) {
            j4 = j3;
            HlsDownloads.patch(this, j4, new JSONObject().put("sourceRejected", true));
        } else {
            j4 = j3;
        }
        if (exc instanceof HlsManifest.OptionsUnavailable) {
            HlsDownloads.patch(this, j4, new JSONObject().put("optionsRequired", true));
        }
        jSONObject = HlsDownloads.get(this, j3);
        if (jSONObject != null && !"queued".equals(jSONObject.optString("status"))) {
            if (cancelled.contains(Long.valueOf(j3)) || Thread.currentThread().isInterrupted() || (exc instanceof SourceCooldown.Waiting)) {
                str = "paused";
            } else {
                str = "failed";
            }
            if (cancelled.contains(Long.valueOf(j3))) {
                message = "Paused · Resume when ready";
            } else if (exc.getMessage() == null) {
                message = "Download failed. Tap Retry.";
            } else {
                message = exc.getMessage();
            }
            HlsDownloads.update(this, j3, str, message, jSONObject.optInt("done"), jSONObject.optInt("total"), jSONObject.optLong("bytes"));
        }
        if (wakeLock != null || !wakeLock.isHeld()) {
            return;
        }
        wakeLock.release();
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0075  */
    private void direct(long j3, JSONObject jSONObject, File file) throws Exception {
        long j4;
        HttpURLConnection httpURLConnection;
        boolean z3;
        BufferedInputStream bufferedInputStream;
        FileOutputStream fileOutputStream;
        Throwable th;
        int i3;
        int iMin;
        File fileMediaFile = HlsDownloads.mediaFile(this, j3);
        File file2 = new File(file, fileMediaFile.getName() + ".part");
        long length = file2.isFile() ? file2.length() : 0L;
        if (length <= 0 || !jSONObject.optString("resumeValidator").isEmpty()) {
            j4 = length;
        } else {
            file2.delete();
            j4 = 0;
        }
        long j5 = j4;
        HttpURLConnection httpURLConnectionConnection = connection(jSONObject.optString("url"), jSONObject, j4, -1L);
        int i4 = 0;
        if (j5 <= 0) {
            z3 = false;
        } else {
            try {
                if (httpURLConnectionConnection.getResponseCode() == 206) {
                    z3 = true;
                } else {
                    z3 = false;
                }
            } catch (Throwable th2) {
                th = th2;
                httpURLConnection = httpURLConnectionConnection;
                httpURLConnection.disconnect();
                throw th;
            }
        }
        String headerField = httpURLConnectionConnection.getHeaderField("Content-Range");
        if (z3 && (headerField == null || !headerField.startsWith("bytes " + j5 + "-"))) {
            throw new IOException("Invalid resumed file range");
        }
        if (!z3) {
            j5 = 0;
        }
        String headerField2 = httpURLConnectionConnection.getHeaderField("ETag");
        if (headerField2 == null) {
            headerField2 = httpURLConnectionConnection.getHeaderField("Last-Modified");
        }
        JSONObject jSONObject2 = new JSONObject();
        if (headerField2 == null) {
            headerField2 = "";
        }
        try {
            HlsDownloads.patch(this, j3, jSONObject2.put("resumeValidator", headerField2));
            long contentLengthLong = httpURLConnectionConnection.getContentLengthLong();
            BufferedInputStream bufferedInputStream2 = new BufferedInputStream(httpURLConnectionConnection.getInputStream(), 65536);
            try {
                File file3 = file2;
                FileOutputStream fileOutputStream2 = new FileOutputStream(file3, z3);
                try {
                    try {
                        SourceResponse.verify(bufferedInputStream2, z3 ? 3 : 0);
                        byte[] bArr = new byte[65536];
                        long j6 = 0;
                        while (true) {
                            int i5 = bufferedInputStream2.read(bArr);
                            try {
                                if (i5 == -1) {
                                    File file4 = file3;
                                    BufferedInputStream bufferedInputStream3 = bufferedInputStream2;
                                    HttpURLConnection httpURLConnection2 = httpURLConnectionConnection;
                                    fileOutputStream2.close();
                                    bufferedInputStream3.close();
                                    if (j6 == 0 || (contentLengthLong > 0 && j6 != contentLengthLong)) {
                                        throw new IOException("Incomplete video file. Tap Resume.");
                                    }
                                    check(j3);
                                    SourceResponse.file(file4);
                                    if (!file4.renameTo(fileMediaFile)) {
                                        throw new IOException("Could not save video file");
                                    }
                                    DownloadIntegrity.write(file);
                                    HlsDownloads.update(this, j3, "ready", "", 100, 100, fileMediaFile.length());
                                    httpURLConnection2.disconnect();
                                    return;
                                }
                                check(j3);
                                wifi(j3, jSONObject);
                                if (file.getUsableSpace() < 16777216) {
                                    fileOutputStream = fileOutputStream2;
                                    bufferedInputStream = bufferedInputStream2;
                                    httpURLConnection = httpURLConnectionConnection;
                                    throw new IOException("Not enough free storage");
                                }
                                fileOutputStream2.write(bArr, i4, i5);
                                j6 += (long) i5;
                                bufferedInputStream = bufferedInputStream2;
                                try {
                                    if (System.currentTimeMillis() - this.lastNote > 1000) {
                                        this.lastNote = System.currentTimeMillis();
                                        if (contentLengthLong > 0) {
                                            try {
                                                iMin = (int) Math.min(99L, ((j5 + j6) * 100) / (j5 + contentLengthLong));
                                            } catch (Throwable th3) {
                                                th = th3;
                                                fileOutputStream = fileOutputStream2;
                                                httpURLConnection = httpURLConnectionConnection;
                                            }
                                        } else {
                                            iMin = 0;
                                        }
                                        long j7 = j5 + j6;
                                        fileOutputStream = fileOutputStream2;
                                        i3 = 0;
                                        httpURLConnection = httpURLConnectionConnection;
                                        try {
                                            HlsDownloads.update(this, j3, "downloading", "", iMin, 100, j7);
                                            report(iMin + "% · " + (j7 / 1048576) + " MB");
                                        } catch (Throwable th4) {
                                            th = th4;
                                        }
                                    } else {
                                        fileOutputStream = fileOutputStream2;
                                        httpURLConnection = httpURLConnectionConnection;
                                        i3 = 0;
                                    }
                                    httpURLConnectionConnection = httpURLConnection;
                                    i4 = i3;
                                    bufferedInputStream2 = bufferedInputStream;
                                    file3 = file3;
                                    bArr = bArr;
                                    fileOutputStream2 = fileOutputStream;
                                } catch (Throwable th5) {
                                    th = th5;
                                    fileOutputStream = fileOutputStream2;
                                    httpURLConnection = httpURLConnectionConnection;
                                    th = th;
                                }
                                th = th4;
                                th = th;
                                fileOutputStream.close();
                                throw th;
                                fileOutputStream.close();
                                throw th;
                            } catch (Throwable th6) {
                                th.addSuppressed(th6);
                                throw th;
                            }
                            httpURLConnection = httpURLConnectionConnection;
                            th = th;
                        }
                    } catch (Throwable th7) {
                        th = th7;
                        fileOutputStream = fileOutputStream2;
                        bufferedInputStream = bufferedInputStream2;
                    }
                } catch (Throwable th8) {
                    th = th8;
                    Throwable th9 = th;
                    try {
                        bufferedInputStream.close();
                        throw th9;
                    } catch (Throwable th10) {
                        th9.addSuppressed(th10);
                        throw th9;
                    }
                }
            } catch (Throwable th11) {
                th = th11;
                bufferedInputStream = bufferedInputStream2;
                httpURLConnection = httpURLConnectionConnection;
            }
        } catch (Throwable th12) {
            th = th12;
            httpURLConnection.disconnect();
            throw th;
        }
    }

    public void onTimeout(int i3, int i4) {
        this.worker.shutdownNow();
        stopForeground(true);
        stopSelf();
    }

    @Override // android.app.Service
    public void onDestroy() {
        this.worker.shutdownNow();
        super.onDestroy();
    }
}
