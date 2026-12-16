package mod.netmirror;

import android.app.DownloadManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.SurfaceTexture;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Surface;
import android.view.TextureView;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import java.lang.ref.WeakReference;
import java.util.ArrayDeque;
import java.util.function.Consumer;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class ThumbnailFrame implements TextureView.SurfaceTextureListener {
    private static ThumbnailFrame current;
    private static final ArrayDeque<ThumbnailFrame> queue = new ArrayDeque<>();
    private int attempt;
    private final Consumer<Bitmap> callback;
    private final Context context;
    private boolean done;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final long id;
    private long lastCapture;
    private MediaPlayer player;
    private LocalHlsServer server;
    private Surface surface;
    private final WeakReference<ImageView> target;
    private TextureView texture;

    private ThumbnailFrame(Context context, long j3, ImageView imageView, Consumer<Bitmap> consumer) {
        this.context = context.getApplicationContext();
        this.id = j3;
        this.target = new WeakReference<>(imageView);
        this.callback = consumer;
    }

    static void create(Context context, long j3, ImageView imageView, Consumer<Bitmap> consumer) {
        queue.add(new ThumbnailFrame(context, j3, imageView, consumer));
        next();
    }

    private static void next() {
        if (current != null || queue.isEmpty()) {
            return;
        }
        current = queue.remove();
        current.attach();
    }

    private void attach() {
        ImageView imageView = this.target.get();
        if (imageView == null || !imageView.isAttachedToWindow() || !(imageView.getParent() instanceof FrameLayout)) {
            finish(null);
            return;
        }
        this.texture = new TextureView(imageView.getContext());
        this.texture.setOpaque(true);
        this.texture.setClickable(false);
        this.texture.setSurfaceTextureListener(this);
        ((FrameLayout) imageView.getParent()).addView(this.texture, new FrameLayout.LayoutParams(-1, -1));
        this.handler.postDelayed(new Runnable() { // from class: mod.netmirror.ThumbnailFrame$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m131lambda$attach$0$modnetmirrorThumbnailFrame();
            }
        }, 12000L);
    }

    /* JADX INFO: renamed from: lambda$attach$0$mod-netmirror-ThumbnailFrame, reason: not valid java name */
    /* synthetic */ void m131lambda$attach$0$modnetmirrorThumbnailFrame() {
        finish(null);
    }

    /* JADX INFO: renamed from: lambda$onSurfaceTextureAvailable$1$mod-netmirror-ThumbnailFrame, reason: not valid java name */
    /* synthetic */ void m133lambda$onSurfaceTextureAvailable$1$modnetmirrorThumbnailFrame(MediaPlayer mediaPlayer) {
        if (this.done) {
            return;
        }
        mediaPlayer.seekTo(Math.min(5000, Math.max(0, mediaPlayer.getDuration() - 1000)));
        mediaPlayer.start();
    }

    /* JADX INFO: renamed from: lambda$onSurfaceTextureAvailable$2$mod-netmirror-ThumbnailFrame, reason: not valid java name */
    /* synthetic */ boolean m134lambda$onSurfaceTextureAvailable$2$modnetmirrorThumbnailFrame(MediaPlayer mediaPlayer, int i3, int i4) {
        finish(null);
        return true;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i3, int i4) throws Exception {
        try {
            this.player = new MediaPlayer();
            this.surface = new Surface(surfaceTexture);
            this.player.setSurface(this.surface);
            this.player.setVolume(0.0f, 0.0f);
            if (this.id < -1) {
                JSONObject jSONObject = HlsDownloads.get(this.context, this.id);
                if (jSONObject == null) {
                    throw new Exception();
                }
                if (jSONObject.optBoolean("hls", true)) {
                    this.server = new LocalHlsServer(HlsDownloads.directory(this.context, this.id));
                    this.player.setDataSource(this.context, Uri.parse(this.server.address()));
                } else {
                    this.player.setDataSource(HlsDownloads.mediaFile(this.context, this.id).getAbsolutePath());
                }
            } else {
                Uri uriForDownloadedFile = ((DownloadManager) this.context.getSystemService("download")).getUriForDownloadedFile(this.id);
                if (uriForDownloadedFile == null) {
                    throw new Exception();
                }
                this.player.setDataSource(this.context, uriForDownloadedFile);
            }
            this.player.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: mod.netmirror.ThumbnailFrame$$ExternalSyntheticLambda1
                @Override // android.media.MediaPlayer.OnPreparedListener
                public final void onPrepared(MediaPlayer mediaPlayer) {
                    this.f$0.m133lambda$onSurfaceTextureAvailable$1$modnetmirrorThumbnailFrame(mediaPlayer);
                }
            });
            this.player.setOnErrorListener(new MediaPlayer.OnErrorListener() { // from class: mod.netmirror.ThumbnailFrame$$ExternalSyntheticLambda2
                @Override // android.media.MediaPlayer.OnErrorListener
                public final boolean onError(MediaPlayer mediaPlayer, int i5, int i6) {
                    return this.f$0.m134lambda$onSurfaceTextureAvailable$2$modnetmirrorThumbnailFrame(mediaPlayer, i5, i6);
                }
            });
            this.player.prepareAsync();
        } catch (Exception e4) {
            finish(null);
        }
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
        if (this.done || this.player == null || SystemClock.elapsedRealtime() - this.lastCapture < 600) {
            return;
        }
        this.lastCapture = SystemClock.elapsedRealtime();
        try {
            Bitmap bitmap = this.texture.getBitmap(384, 216);
            if (OfflineThumbnails.useful(bitmap)) {
                finish(bitmap);
                return;
            }
            if (bitmap != null) {
                bitmap.recycle();
            }
            if (this.attempt < 3) {
                MediaPlayer mediaPlayer = this.player;
                int i3 = this.attempt;
                this.attempt = i3 + 1;
                mediaPlayer.seekTo(Math.min(new int[]{30000, 60000, 120000}[i3], Math.max(0, this.player.getDuration() - 1000)));
            }
        } catch (Exception e4) {
            finish(null);
        }
    }

    private void finish(final Bitmap bitmap) {
        if (this.done) {
            return;
        }
        this.done = true;
        this.handler.removeCallbacksAndMessages(null);
        this.handler.post(new Runnable() { // from class: mod.netmirror.ThumbnailFrame$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m132lambda$finish$3$modnetmirrorThumbnailFrame(bitmap);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$finish$3$mod-netmirror-ThumbnailFrame, reason: not valid java name */
    /* synthetic */ void m132lambda$finish$3$modnetmirrorThumbnailFrame(Bitmap bitmap) {
        if (this.player != null) {
            try {
                this.player.release();
            } catch (Exception e4) {
            }
            this.player = null;
        }
        if (this.surface != null) {
            this.surface.release();
            this.surface = null;
        }
        if (this.server != null) {
            this.server.close();
            this.server = null;
        }
        if (this.texture != null && (this.texture.getParent() instanceof ViewGroup)) {
            ((ViewGroup) this.texture.getParent()).removeView(this.texture);
        }
        this.texture = null;
        current = null;
        try {
            this.callback.accept(bitmap);
        } finally {
            next();
        }
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        finish(null);
        return true;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i3, int i4) {
    }
}
