package mod.netmirror;

import android.app.Activity;
import android.content.res.AssetFileDescriptor;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.SurfaceTexture;
import android.media.MediaPlayer;
import android.os.Handler;
import android.os.Looper;
import android.view.Surface;
import android.view.TextureView;
import android.view.ViewGroup;
import android.widget.FrameLayout;

/* JADX INFO: loaded from: classes.dex */
public final class PlaybackLoading implements TextureView.SurfaceTextureListener {
    private static PlaybackLoading current;
    private int height;
    private FrameLayout layer;
    private MediaPlayer media;
    private final Activity owner;
    private boolean released;
    private Surface surface;
    private TextureView texture;
    private int width;

    private PlaybackLoading(Activity activity) {
        this.owner = activity;
    }

    public static void update(Activity activity, boolean z3) {
        clear();
    }

    public static boolean active(Activity activity) {
        return current != null && current.owner == activity;
    }

    public static void clear() {
        if (current != null) {
            current.remove();
        }
    }

    private void attach() {
        this.layer = new FrameLayout(this.owner);
        this.layer.setBackgroundColor(0);
        this.layer.setContentDescription("Preparing video");
        this.texture = new TextureView(this.owner);
        this.texture.setOpaque(false);
        Paint paint = new Paint(3);
        paint.setColorFilter(new ColorMatrixColorFilter(new ColorMatrix(new float[]{1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, 0.0f, 16.0f, 32.0f, -16.0f, 0.0f, -160.0f})));
        this.texture.setLayerPaint(paint);
        this.texture.setSurfaceTextureListener(this);
        this.layer.addView(this.texture, new FrameLayout.LayoutParams(-1, -1));
        ((ViewGroup) this.owner.getWindow().getDecorView()).addView(this.layer, new ViewGroup.LayoutParams(-1, -1));
        new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: mod.netmirror.PlaybackLoading$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m120lambda$attach$0$modnetmirrorPlaybackLoading();
            }
        }, 30000L);
    }

    /* JADX INFO: renamed from: lambda$attach$0$mod-netmirror-PlaybackLoading, reason: not valid java name */
    /* synthetic */ void m120lambda$attach$0$modnetmirrorPlaybackLoading() {
        if (current == this) {
            remove();
        }
    }

    private void prepare(SurfaceTexture surfaceTexture) {
        if (this.released || this.media != null) {
            return;
        }
        try {
            int identifier = this.owner.getResources().getIdentifier("drt_video_loading", "raw", this.owner.getPackageName());
            if (identifier == 0) {
                remove();
                return;
            }
            this.surface = new Surface(surfaceTexture);
            this.media = new MediaPlayer();
            this.media.setSurface(this.surface);
            this.media.setVolume(0.0f, 0.0f);
            this.media.setLooping(true);
            AssetFileDescriptor assetFileDescriptorOpenRawResourceFd = this.owner.getResources().openRawResourceFd(identifier);
            try {
                this.media.setDataSource(assetFileDescriptorOpenRawResourceFd.getFileDescriptor(), assetFileDescriptorOpenRawResourceFd.getStartOffset(), assetFileDescriptorOpenRawResourceFd.getLength());
                if (assetFileDescriptorOpenRawResourceFd != null) {
                    assetFileDescriptorOpenRawResourceFd.close();
                }
                this.media.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: mod.netmirror.PlaybackLoading$$ExternalSyntheticLambda0
                    @Override // android.media.MediaPlayer.OnPreparedListener
                    public final void onPrepared(MediaPlayer mediaPlayer) {
                        this.f$0.m121lambda$prepare$1$modnetmirrorPlaybackLoading(mediaPlayer);
                    }
                });
                this.media.setOnErrorListener(new MediaPlayer.OnErrorListener() { // from class: mod.netmirror.PlaybackLoading$$ExternalSyntheticLambda1
                    @Override // android.media.MediaPlayer.OnErrorListener
                    public final boolean onError(MediaPlayer mediaPlayer, int i3, int i4) {
                        return this.f$0.m122lambda$prepare$2$modnetmirrorPlaybackLoading(mediaPlayer, i3, i4);
                    }
                });
                this.media.prepareAsync();
            } catch (Throwable th) {
                if (assetFileDescriptorOpenRawResourceFd != null) {
                    try {
                        assetFileDescriptorOpenRawResourceFd.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Exception e4) {
            remove();
        }
    }

    /* JADX INFO: renamed from: lambda$prepare$1$mod-netmirror-PlaybackLoading, reason: not valid java name */
    /* synthetic */ void m121lambda$prepare$1$modnetmirrorPlaybackLoading(MediaPlayer mediaPlayer) {
        if (this.released) {
            return;
        }
        this.width = mediaPlayer.getVideoWidth();
        this.height = mediaPlayer.getVideoHeight();
        fit();
        mediaPlayer.start();
    }

    /* JADX INFO: renamed from: lambda$prepare$2$mod-netmirror-PlaybackLoading, reason: not valid java name */
    /* synthetic */ boolean m122lambda$prepare$2$modnetmirrorPlaybackLoading(MediaPlayer mediaPlayer, int i3, int i4) {
        remove();
        return true;
    }

    private void fit() {
        if (this.texture == null || this.width == 0 || this.height == 0) {
            return;
        }
        float[] fArrContain = SwitchMath.contain(this.texture.getWidth(), this.texture.getHeight(), this.width, this.height);
        Matrix matrix = new Matrix();
        matrix.setScale(fArrContain[0], fArrContain[1], this.texture.getWidth() / 2.0f, this.texture.getHeight() / 2.0f);
        this.texture.setTransform(matrix);
    }

    private void remove() {
        if (this.released) {
            return;
        }
        this.released = true;
        if (current == this) {
            current = null;
        }
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: mod.netmirror.PlaybackLoading$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.dispose();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void dispose() {
        if (this.texture != null) {
            this.texture.setSurfaceTextureListener(null);
        }
        if (this.media != null) {
            try {
                this.media.release();
            } catch (Exception e4) {
            }
            this.media = null;
        }
        if (this.surface != null) {
            this.surface.release();
            this.surface = null;
        }
        if (this.layer != null && (this.layer.getParent() instanceof ViewGroup)) {
            ((ViewGroup) this.layer.getParent()).removeView(this.layer);
        }
        this.layer = null;
        if (current == this) {
            current = null;
        }
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i3, int i4) {
        prepare(surfaceTexture);
        fit();
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        remove();
        return true;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i3, int i4) {
        fit();
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
    }
}
