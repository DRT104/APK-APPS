package mod.netmirror;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.media.MediaMetadataRetriever;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.LruCache;
import android.widget.ImageView;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class OfflineThumbnails {
    private static final ExecutorService worker = Executors.newSingleThreadExecutor();
    private static final ExecutorService decoder = Executors.newSingleThreadExecutor();
    private static final Set<Long> pending = ConcurrentHashMap.newKeySet();
    private static final Map<Long, Long> failed = new ConcurrentHashMap();
    private static final Map<Long, List<WeakReference<ImageView>>> waiting = new HashMap();
    private static final LruCache<Long, Bitmap> cache = new LruCache<Long, Bitmap>(8192) { // from class: mod.netmirror.OfflineThumbnails.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.util.LruCache
        public int sizeOf(Long l3, Bitmap bitmap) {
            return Math.max(1, bitmap.getByteCount() / 1024);
        }
    };
    private static final Handler main = new Handler(Looper.getMainLooper());

    static File file(Context context, long j3) {
        File file = new File(context.getFilesDir(), "offline-thumbnails-v2");
        file.mkdirs();
        return new File(file, j3 + ".jpg");
    }

    static void remove(Context context, long j3) {
        file(context, j3).delete();
        new File(new File(context.getFilesDir(), "offline-thumbnails"), j3 + ".jpg").delete();
        cache.remove(Long.valueOf(j3));
        failed.remove(Long.valueOf(j3));
        synchronized (waiting) {
            waiting.remove(Long.valueOf(j3));
        }
    }

    static boolean useful(Bitmap bitmap) {
        if (bitmap == null) {
            return false;
        }
        long j3 = 0;
        int i3 = 0;
        for (int i4 = 0; i4 < 9; i4++) {
            for (int i5 = 0; i5 < 16; i5++) {
                int pixel = bitmap.getPixel(Math.min(bitmap.getWidth() - 1, (bitmap.getWidth() * i5) / 16), Math.min(bitmap.getHeight() - 1, (bitmap.getHeight() * i4) / 9));
                int iRed = (((Color.red(pixel) * 3) + (Color.green(pixel) * 6)) + Color.blue(pixel)) / 10;
                j3 += (long) iRed;
                if (iRed > 24) {
                    i3++;
                }
            }
        }
        return j3 / 144 > 12 && i3 > 5;
    }

    static void bind(Context context, final long j3, final ImageView imageView, final boolean z3) {
        final Context applicationContext = context.getApplicationContext();
        imageView.setTag(Long.valueOf(j3));
        imageView.setContentDescription("Video thumbnail");
        Bitmap bitmap = cache.get(Long.valueOf(j3));
        if (bitmap != null) {
            imageView.setImageBitmap(bitmap);
            imageView.setContentDescription("Downloaded video thumbnail");
            return;
        }
        synchronized (waiting) {
            List<WeakReference<ImageView>> listComputeIfAbsent = waiting.computeIfAbsent(Long.valueOf(j3), new Function() { // from class: mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda5
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    return OfflineThumbnails.lambda$bind$0((Long) obj);
                }
            });
            listComputeIfAbsent.removeIf(new Predicate() { // from class: mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda6
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return OfflineThumbnails.lambda$bind$1(imageView, (WeakReference) obj);
                }
            });
            listComputeIfAbsent.add(new WeakReference<>(imageView));
        }
        if ((!z3 && !file(applicationContext, j3).isFile()) || failed.getOrDefault(Long.valueOf(j3), 0L).longValue() > SystemClock.elapsedRealtime() || !pending.add(Long.valueOf(j3))) {
            return;
        }
        worker.execute(new Runnable() { // from class: mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                OfflineThumbnails.lambda$bind$7(applicationContext, j3, z3);
            }
        });
    }

    static /* synthetic */ List lambda$bind$0(Long l3) {
        return new ArrayList();
    }

    static /* synthetic */ boolean lambda$bind$1(ImageView imageView, WeakReference weakReference) {
        return weakReference.get() == null || weakReference.get() == imageView;
    }

    static /* synthetic */ Bitmap lambda$bind$2(Context context, long j3, AtomicBoolean atomicBoolean) throws Exception {
        Bitmap bitmapCreate = create(context, j3);
        if (!atomicBoolean.get() || bitmapCreate == null) {
            return bitmapCreate;
        }
        bitmapCreate.recycle();
        return null;
    }

    static /* synthetic */ void lambda$bind$4(Context context, final long j3, final Bitmap bitmap) {
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file(context, j3));
            try {
                bitmap.compress(Bitmap.CompressFormat.JPEG, 84, fileOutputStream);
                fileOutputStream.close();
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Exception e4) {
        }
        cache.put(Long.valueOf(j3), bitmap);
        failed.remove(Long.valueOf(j3));
        main.post(new Runnable() { // from class: mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                OfflineThumbnails.deliver(j3, bitmap);
            }
        });
    }

    static /* synthetic */ void lambda$bind$5(final long j3, final Context context, final Bitmap bitmap) {
        if (bitmap == null) {
            deliver(j3, null);
        } else {
            worker.execute(new Runnable() { // from class: mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    OfflineThumbnails.lambda$bind$4(context, j3, bitmap);
                }
            });
        }
    }

    static /* synthetic */ void lambda$bind$6(Bitmap bitmap, final long j3, boolean z3, final Context context) {
        ImageView imageView;
        if (bitmap != null) {
            deliver(j3, bitmap);
            return;
        }
        synchronized (waiting) {
            List<WeakReference<ImageView>> list = waiting.get(Long.valueOf(j3));
            if (list == null) {
                imageView = null;
                break;
            }
            Iterator<WeakReference<ImageView>> it = list.iterator();
            while (true) {
                if (!it.hasNext()) {
                    imageView = null;
                    break;
                }
                imageView = it.next().get();
                if (imageView != null && imageView.isAttachedToWindow() && Long.valueOf(j3).equals(imageView.getTag())) {
                    break;
                }
            }
        }
        if (!z3 || imageView == null) {
            deliver(j3, null);
        } else {
            ThumbnailFrame.create(context, j3, imageView, new Consumer() { // from class: mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda1
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    OfflineThumbnails.lambda$bind$5(j3, context, (Bitmap) obj);
                }
            });
        }
    }

    static /* synthetic */ void lambda$bind$7(final Context context, final long j3, final boolean z3) {
        Bitmap bitmapCachedPoster = null;
        try {
            File file = file(context, j3);
            if (file.isFile()) {
                Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(file.getAbsolutePath());
                try {
                    if (useful(bitmapDecodeFile)) {
                        bitmapCachedPoster = bitmapDecodeFile;
                    } else {
                        if (bitmapDecodeFile != null) {
                            bitmapDecodeFile.recycle();
                        }
                        file.delete();
                    }
                } catch (Exception e4) {
                    bitmapCachedPoster = bitmapDecodeFile;
                    failed.put(Long.valueOf(j3), Long.valueOf(SystemClock.elapsedRealtime() + 60000));
                }
            }
            if (bitmapCachedPoster == null && z3) {
                try {
                    final AtomicBoolean atomicBoolean = new AtomicBoolean();
                    Future futureSubmit = decoder.submit(new Callable() { // from class: mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda3
                        @Override // java.util.concurrent.Callable
                        public final Object call() {
                            return OfflineThumbnails.lambda$bind$2(context, j3, atomicBoolean);
                        }
                    });
                    try {
                        bitmapCachedPoster = (Bitmap) futureSubmit.get(8L, TimeUnit.SECONDS);
                    } catch (Exception e5) {
                        atomicBoolean.set(true);
                        futureSubmit.cancel(true);
                    }
                } catch (Exception e6) {
                }
            }
            if (bitmapCachedPoster == null) {
                bitmapCachedPoster = cachedPoster(context, j3);
            }
            if (bitmapCachedPoster != null) {
                File file2 = new File(file.getPath() + ".part");
                FileOutputStream fileOutputStream = new FileOutputStream(file2);
                try {
                    bitmapCachedPoster.compress(Bitmap.CompressFormat.JPEG, 84, fileOutputStream);
                    fileOutputStream.close();
                    if (!file2.renameTo(file)) {
                        file2.delete();
                    }
                    cache.put(Long.valueOf(j3), bitmapCachedPoster);
                    failed.remove(Long.valueOf(j3));
                } catch (Throwable th) {
                    try {
                        fileOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } else {
                failed.put(Long.valueOf(j3), Long.valueOf(SystemClock.elapsedRealtime() + 60000));
            }
        } catch (Exception e7) {
        }
        final Bitmap bitmap = bitmapCachedPoster;
        main.post(new Runnable() { // from class: mod.netmirror.OfflineThumbnails$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                OfflineThumbnails.lambda$bind$6(bitmap, j3, z3, context);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void deliver(long j3, Bitmap bitmap) {
        List<WeakReference<ImageView>> listRemove;
        pending.remove(Long.valueOf(j3));
        synchronized (waiting) {
            listRemove = waiting.remove(Long.valueOf(j3));
        }
        if (listRemove != null) {
            Iterator<WeakReference<ImageView>> it = listRemove.iterator();
            while (it.hasNext()) {
                ImageView imageView = it.next().get();
                if (imageView != null && Long.valueOf(j3).equals(imageView.getTag())) {
                    if (bitmap != null) {
                        imageView.setImageBitmap(bitmap);
                    }
                    imageView.setContentDescription(bitmap != null ? "Downloaded video thumbnail" : "Thumbnail unavailable");
                }
            }
        }
    }

    private static Bitmap frame(MediaMetadataRetriever mediaMetadataRetriever) {
        long[] jArr = {5000000, 12000000, 30000000, 60000000, 120000000, -1, 2000000, 0};
        for (int i3 = 0; i3 < 8; i3++) {
            long j3 = jArr[i3];
            try {
                Bitmap scaledFrameAtTime = Build.VERSION.SDK_INT >= 27 ? mediaMetadataRetriever.getScaledFrameAtTime(j3, 2, 384, 216) : mediaMetadataRetriever.getFrameAtTime(j3, 2);
                if (useful(scaledFrameAtTime)) {
                    return scaledFrameAtTime;
                }
                if (scaledFrameAtTime != null) {
                    scaledFrameAtTime.recycle();
                }
            } catch (Exception e4) {
            }
        }
        return null;
    }

    private static Bitmap read(File file) {
        MediaMetadataRetriever mediaMetadataRetriever = new MediaMetadataRetriever();
        try {
            mediaMetadataRetriever.setDataSource(file.getAbsolutePath());
            return frame(mediaMetadataRetriever);
        } catch (Exception e4) {
            try {
                return null;
            } catch (Exception e5) {
                return null;
            }
        } finally {
            try {
                mediaMetadataRetriever.release();
            } catch (Exception e6) {
            }
        }
    }

    private static Bitmap cachedPoster(Context context, long j3) {
        JSONObject jSONObjectOptJSONObject;
        if (j3 < -1) {
            try {
                jSONObjectOptJSONObject = HlsDownloads.get(context, j3);
            } catch (Exception e4) {
                return null;
            }
        } else {
            jSONObjectOptJSONObject = null;
        }
        int i3 = 0;
        if (jSONObjectOptJSONObject == null) {
            JSONArray jSONArrayEntries = OfflineDownloads.entries(context);
            for (int i4 = 0; i4 < jSONArrayEntries.length(); i4++) {
                if (jSONArrayEntries.optJSONObject(i4) != null && jSONArrayEntries.optJSONObject(i4).optLong("id") == j3) {
                    jSONObjectOptJSONObject = jSONArrayEntries.optJSONObject(i4);
                    break;
                }
            }
        }
        if (jSONObjectOptJSONObject == null) {
            return null;
        }
        String strOptString = jSONObjectOptJSONObject.optString("poster");
        if (strOptString.isEmpty()) {
            String strOptString2 = jSONObjectOptJSONObject.optString("provider");
            String strOptString3 = jSONObjectOptJSONObject.optString("episodeKey");
            String strSubstring = strOptString3.contains("|") ? strOptString3.substring(strOptString3.indexOf(124) + 1) : "";
            if (strOptString2.isEmpty() && strOptString3.contains("|")) {
                strOptString2 = strOptString3.substring(0, strOptString3.indexOf(124));
            }
            if (!FriendlyPreferences.service(strOptString2)) {
                return null;
            }
            JSONArray jSONArrayOptJSONArray = HomeCache.snapshot(context, strOptString2).optJSONArray("rows");
            if (jSONArrayOptJSONArray != null) {
                int i5 = 0;
                while (i5 < jSONArrayOptJSONArray.length()) {
                    JSONArray jSONArrayOptJSONArray2 = jSONArrayOptJSONArray.getJSONObject(i5).optJSONArray("cards");
                    if (jSONArrayOptJSONArray2 != null) {
                        for (int i6 = i3; i6 < jSONArrayOptJSONArray2.length(); i6++) {
                            JSONObject jSONObject = jSONArrayOptJSONArray2.getJSONObject(i6);
                            String strOptString4 = jSONObject.optString("title");
                            if ((!strSubstring.isEmpty() && strSubstring.equals(jSONObject.optString("id"))) || ((!jSONObjectOptJSONObject.optString("seriesId").isEmpty() && jSONObjectOptJSONObject.optString("seriesId").equals(jSONObject.optString("id"))) || (!strOptString4.isEmpty() && (strOptString4.equalsIgnoreCase(jSONObjectOptJSONObject.optString("title")) || strOptString4.equalsIgnoreCase(jSONObjectOptJSONObject.optString("seriesTitle")))))) {
                                strOptString = jSONObject.optString("poster");
                                break;
                            }
                        }
                        if (!strOptString.isEmpty()) {
                            break;
                        }
                    }
                    i5++;
                    i3 = 0;
                }
            }
        }
        if (strOptString.isEmpty()) {
            return null;
        }
        File fileImage = HomeCache.image(context, strOptString);
        if (!fileImage.isFile()) {
            return null;
        }
        Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(fileImage.getAbsolutePath());
        if (useful(bitmapDecodeFile)) {
            return bitmapDecodeFile;
        }
        if (bitmapDecodeFile == null) {
            return null;
        }
        bitmapDecodeFile.recycle();
        return null;
    }

    private static long copyTransport(File file, OutputStream outputStream) throws IOException {
        boolean z3;
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            byte[] bArr = new byte[65536];
            int i3 = 0;
            while (i3 < 65536) {
                int i4 = fileInputStream.read(bArr, i3, 65536 - i3);
                if (i4 <= 0) {
                    break;
                }
                i3 += i4;
            }
            int i5 = 0;
            while (true) {
                if (i5 + 752 >= i3) {
                    i5 = 0;
                    break;
                }
                int i6 = 0;
                while (true) {
                    if (i6 >= 5) {
                        z3 = true;
                        break;
                    }
                    if ((bArr[(i6 * 188) + i5] & 255) != 71) {
                        z3 = false;
                        break;
                    }
                    i6++;
                }
                if (z3) {
                    break;
                }
                i5++;
            }
            int i7 = i3 - i5;
            outputStream.write(bArr, i5, i7);
            long j3 = i7;
            byte[] bArr2 = new byte[65536];
            while (true) {
                int i8 = fileInputStream.read(bArr2);
                if (i8 == -1) {
                    fileInputStream.close();
                    return j3;
                }
                outputStream.write(bArr2, 0, i8);
                j3 += (long) i8;
            }
        } catch (Throwable th) {
            try {
                fileInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x0102 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    private static android.graphics.Bitmap create(android.content.Context r11, long r12) throws java.lang.Exception {
        /*
            Method dump skipped, instruction units count: 282
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: mod.netmirror.OfflineThumbnails.create(android.content.Context, long):android.graphics.Bitmap");
    }
}
