package mod.netmirror;

import android.R;
import android.app.Activity;
import android.content.Intent;
import android.content.res.AssetFileDescriptor;
import android.content.res.ColorStateList;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.SurfaceTexture;
import android.media.MediaPlayer;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.DecelerateInterpolator;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class StartupTransition implements TextureView.SurfaceTextureListener {
    private static StartupTransition current;
    private final Activity activity;
    private boolean dismissing;
    private final Button downloads;
    private long finishAt;
    private boolean held;
    private final FrameLayout layer;
    private final LinearLayout loading;
    private MediaPlayer media;
    private final Button openApp;
    private boolean pageReady;
    private long pausedAt;
    private final ImageView placeholder;
    private int position;
    private boolean prepared;
    private final int previousCutout;
    private final int previousFlags;
    private final int previousOrientation;
    private final int previousUi;
    private boolean released;
    private long stableSince;
    private Surface surface;
    private final TextureView texture;
    private boolean videoFinished;
    private int videoHeight;
    private int videoWidth;
    private boolean waitLogged;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private boolean foreground = true;
    private long started = SystemClock.uptimeMillis();
    private final Runnable tick = new Runnable() { // from class: mod.netmirror.StartupTransition.1
        @Override // java.lang.Runnable
        public void run() {
            if (StartupTransition.this.released || !StartupTransition.this.foreground) {
                return;
            }
            StartupTransition.enforce(StartupTransition.this.activity);
            long jUptimeMillis = SystemClock.uptimeMillis();
            if (StartupTransition.this.media != null && StartupTransition.this.prepared && !StartupTransition.this.videoFinished && !StartupTransition.this.held) {
                try {
                    if (StartupTransition.this.media.getDuration() > 2000 && StartupTransition.this.media.getCurrentPosition() >= StartupTransition.this.media.getDuration() - 1000) {
                        StartupTransition.this.hold();
                    }
                } catch (Exception e4) {
                }
            }
            boolean z3 = true;
            if (!StartupTransition.this.videoFinished && jUptimeMillis - StartupTransition.this.started > 12000) {
                StartupTransition.this.videoFinished = true;
                StartupTransition.this.releaseMedia();
                StartupTransition.this.showLoading();
                Log.i("DRTStartup", "Intro fallback");
            }
            if (StartupTransition.this.held && !StartupTransition.this.videoFinished && StartupTransition.this.finishAt > 0 && jUptimeMillis >= StartupTransition.this.finishAt) {
                StartupTransition.this.videoFinished = true;
                Log.i("DRTStartup", "Intro completed; retaining video frame");
            }
            boolean zNativeSpinner = StartupTransition.this.nativeSpinner(StartupTransition.this.activity.getWindow().getDecorView());
            boolean z4 = StartupTransition.this.foreground;
            if (!StartupTransition.this.videoFinished && !StartupTransition.this.pageReady) {
                z3 = false;
            }
            if (StartupMath.reveal(z4, z3, StartupTransition.this.pageReady, zNativeSpinner)) {
                if (StartupTransition.this.stableSince == 0) {
                    StartupTransition.this.stableSince = jUptimeMillis;
                }
                if (jUptimeMillis - StartupTransition.this.stableSince >= 100) {
                    StartupTransition.this.fade();
                    return;
                }
            } else {
                StartupTransition.this.stableSince = 0L;
            }
            if (StartupTransition.this.videoFinished && (!StartupTransition.this.pageReady || zNativeSpinner)) {
                StartupTransition.this.showLoading();
            }
            if (jUptimeMillis - StartupTransition.this.started > 10000 && StartupTransition.this.videoFinished) {
                StartupTransition.this.downloads.setVisibility(0);
                if (jUptimeMillis - StartupTransition.this.started > 16000) {
                    StartupTransition.this.openApp.setVisibility(0);
                }
            }
            StartupTransition.this.handler.postDelayed(this, 100L);
        }
    };

    public static boolean showing(Activity activity) {
        return (current == null || current.released || current.activity != activity) ? false : true;
    }

    public static boolean active() {
        return (current == null || current.released || current.dismissing) ? false : true;
    }

    public static void show(Activity activity, boolean z3) {
        HomeCache.show(activity);
        if (FriendlyPreferences.fast(activity)) {
            if (current != null) {
                current.release(true);
            }
        } else if (showing(activity)) {
            StartupTransition startupTransition = current;
            startupTransition.pageReady = z3 | startupTransition.pageReady;
            resume(activity);
        } else {
            if (current != null) {
                current.release(true);
            }
            current = new StartupTransition(activity, z3);
            current.begin();
        }
    }

    public static void ready(Activity activity) {
        if (!showing(activity) || current.pageReady) {
            return;
        }
        current.pageReady = true;
        Log.i("DRTStartup", "Destination ready");
    }

    public static void pause(Activity activity) {
        if (showing(activity)) {
            StartupTransition startupTransition = current;
            if (startupTransition.dismissing) {
                startupTransition.release(true);
                return;
            }
            startupTransition.foreground = false;
            startupTransition.pausedAt = SystemClock.uptimeMillis();
            startupTransition.stableSince = 0L;
            startupTransition.handler.removeCallbacks(startupTransition.tick);
            if (startupTransition.media == null || !startupTransition.prepared || startupTransition.videoFinished) {
                return;
            }
            try {
                startupTransition.position = startupTransition.media.getCurrentPosition();
                startupTransition.media.pause();
            } catch (Exception e4) {
            }
        }
    }

    public static void resume(Activity activity) {
        if (showing(activity)) {
            StartupTransition startupTransition = current;
            if (!startupTransition.foreground && startupTransition.pausedAt > 0) {
                long jUptimeMillis = SystemClock.uptimeMillis() - startupTransition.pausedAt;
                startupTransition.started += jUptimeMillis;
                if (startupTransition.finishAt > 0) {
                    startupTransition.finishAt += jUptimeMillis;
                }
            }
            startupTransition.foreground = true;
            startupTransition.pausedAt = 0L;
            enforce(activity);
            if (!startupTransition.videoFinished) {
                if (startupTransition.media != null && startupTransition.prepared && !startupTransition.held) {
                    try {
                        startupTransition.media.start();
                    } catch (Exception e4) {
                    }
                } else if (startupTransition.texture.isAvailable()) {
                    startupTransition.prepare(startupTransition.texture.getSurfaceTexture());
                }
            }
            startupTransition.handler.removeCallbacks(startupTransition.tick);
            startupTransition.handler.post(startupTransition.tick);
        }
    }

    public static void destroy(Activity activity) {
        if (showing(activity)) {
            current.release(false);
        }
    }

    public static boolean back(Activity activity) {
        if (!showing(activity)) {
            return false;
        }
        current.release(true);
        activity.finish();
        return true;
    }

    public static void enforce(Activity activity) {
        if (!showing(activity) || current.dismissing) {
            return;
        }
        try {
            Window window = activity.getWindow();
            window.clearFlags(201326592);
            window.addFlags(1152);
            if (Build.VERSION.SDK_INT >= 30) {
                window.setDecorFitsSystemWindows(false);
            }
            if (Build.VERSION.SDK_INT >= 28) {
                WindowManager.LayoutParams attributes = window.getAttributes();
                if (attributes.layoutInDisplayCutoutMode != 1) {
                    attributes.layoutInDisplayCutoutMode = 1;
                    window.setAttributes(attributes);
                }
            }
            if (window.getDecorView().getSystemUiVisibility() != 5894) {
                window.getDecorView().setSystemUiVisibility(5894);
            }
        } catch (Exception e4) {
        }
    }

    private StartupTransition(Activity activity, boolean z3) {
        this.activity = activity;
        this.pageReady = z3;
        Window window = activity.getWindow();
        this.previousUi = window.getDecorView().getSystemUiVisibility();
        this.previousFlags = window.getAttributes().flags;
        this.previousCutout = Build.VERSION.SDK_INT >= 28 ? window.getAttributes().layoutInDisplayCutoutMode : 0;
        this.previousOrientation = activity.getRequestedOrientation();
        this.layer = new FrameLayout(activity);
        this.layer.setBackgroundColor(-16643301);
        this.layer.setClickable(true);
        this.layer.setContentDescription("DRT opening screen");
        this.texture = new TextureView(activity);
        this.texture.setOpaque(false);
        this.texture.setAlpha(0.0f);
        this.texture.setSurfaceTextureListener(this);
        this.layer.addView(this.texture, new FrameLayout.LayoutParams(-1, -1));
        this.placeholder = new ImageView(activity);
        this.placeholder.setScaleType(ImageView.ScaleType.FIT_CENTER);
        int identifier = activity.getResources().getIdentifier("drt_logo", "drawable", activity.getPackageName());
        if (identifier != 0) {
            this.placeholder.setImageResource(identifier);
        }
        int iRound = Math.round(Math.min(activity.getResources().getDisplayMetrics().widthPixels, activity.getResources().getDisplayMetrics().heightPixels) * 0.65f);
        this.layer.addView(this.placeholder, new FrameLayout.LayoutParams(iRound, iRound, 17));
        this.loading = new LinearLayout(activity);
        this.loading.setOrientation(1);
        this.loading.setGravity(17);
        this.loading.setVisibility(8);
        ProgressBar progressBar = new ProgressBar(activity);
        progressBar.setIndeterminateTintList(ColorStateList.valueOf(-11938305));
        this.loading.addView(progressBar, new LinearLayout.LayoutParams(dp(28), dp(28)));
        TextView textView = new TextView(activity);
        textView.setText("Loading DRT…");
        textView.setTextSize(14.0f);
        textView.setTextColor(-2691585);
        textView.setGravity(17);
        textView.setPadding(dp(12), dp(12), dp(12), dp(10));
        this.loading.addView(textView);
        this.downloads = button("Offline downloads", new Runnable() { // from class: mod.netmirror.StartupTransition$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m125lambda$new$0$modnetmirrorStartupTransition();
            }
        });
        this.downloads.setVisibility(8);
        this.loading.addView(this.downloads);
        this.openApp = button("Open app", new Runnable() { // from class: mod.netmirror.StartupTransition$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.fade();
            }
        });
        this.openApp.setVisibility(8);
        this.loading.addView(this.openApp);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2, 81);
        layoutParams.bottomMargin = dp(52);
        this.layer.addView(this.loading, layoutParams);
    }

    /* JADX INFO: renamed from: lambda$new$0$mod-netmirror-StartupTransition, reason: not valid java name */
    /* synthetic */ void m125lambda$new$0$modnetmirrorStartupTransition() {
        Activity activity = this.activity;
        activity.startActivity(new Intent(activity, (Class<?>) OfflineActivity.class));
        activity.overridePendingTransition(R.anim.fade_in, R.anim.fade_out);
        release(true);
        activity.finish();
    }

    private int dp(int i3) {
        return Math.round(i3 * this.activity.getResources().getDisplayMetrics().density);
    }

    private Button button(String str, final Runnable runnable) {
        Button button = new Button(this.activity);
        button.setText(str);
        button.setTextColor(-1);
        button.setAllCaps(false);
        button.setMinHeight(dp(44));
        button.setBackgroundColor(-1256508339);
        button.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.StartupTransition$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return button;
    }

    private void begin() {
        ((ViewGroup) this.activity.getWindow().getDecorView()).addView(this.layer, new FrameLayout.LayoutParams(-1, -1));
        this.activity.setRequestedOrientation(7);
        enforce(this.activity);
        this.placeholder.setScaleX(0.88f);
        this.placeholder.setScaleY(0.88f);
        this.placeholder.animate().scaleX(1.0f).scaleY(1.0f).setDuration(280L).start();
        this.handler.post(this.tick);
        Log.i("DRTStartup", "Intro overlay attached; destination loading");
    }

    private void prepare(SurfaceTexture surfaceTexture) {
        if (this.released) {
            return;
        }
        if ((!this.videoFinished || this.held) && this.media == null && surfaceTexture != null) {
            try {
                int identifier = this.activity.getResources().getIdentifier("drt_intro", "raw", this.activity.getPackageName());
                if (identifier == 0) {
                    throw new IllegalStateException();
                }
                this.surface = new Surface(surfaceTexture);
                this.media = new MediaPlayer();
                this.media.setSurface(this.surface);
                AssetFileDescriptor assetFileDescriptorOpenRawResourceFd = this.activity.getResources().openRawResourceFd(identifier);
                try {
                    this.media.setDataSource(assetFileDescriptorOpenRawResourceFd.getFileDescriptor(), assetFileDescriptorOpenRawResourceFd.getStartOffset(), assetFileDescriptorOpenRawResourceFd.getLength());
                    if (assetFileDescriptorOpenRawResourceFd != null) {
                        assetFileDescriptorOpenRawResourceFd.close();
                    }
                    this.media.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: mod.netmirror.StartupTransition$$ExternalSyntheticLambda4
                        @Override // android.media.MediaPlayer.OnPreparedListener
                        public final void onPrepared(MediaPlayer mediaPlayer) {
                            this.f$0.m126lambda$prepare$2$modnetmirrorStartupTransition(mediaPlayer);
                        }
                    });
                    this.media.setOnInfoListener(new MediaPlayer.OnInfoListener() { // from class: mod.netmirror.StartupTransition$$ExternalSyntheticLambda5
                        @Override // android.media.MediaPlayer.OnInfoListener
                        public final boolean onInfo(MediaPlayer mediaPlayer, int i3, int i4) {
                            return this.f$0.m128lambda$prepare$4$modnetmirrorStartupTransition(mediaPlayer, i3, i4);
                        }
                    });
                    this.media.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: mod.netmirror.StartupTransition$$ExternalSyntheticLambda6
                        @Override // android.media.MediaPlayer.OnCompletionListener
                        public final void onCompletion(MediaPlayer mediaPlayer) {
                            this.f$0.m129lambda$prepare$5$modnetmirrorStartupTransition(mediaPlayer);
                        }
                    });
                    this.media.setOnErrorListener(new MediaPlayer.OnErrorListener() { // from class: mod.netmirror.StartupTransition$$ExternalSyntheticLambda7
                        @Override // android.media.MediaPlayer.OnErrorListener
                        public final boolean onError(MediaPlayer mediaPlayer, int i3, int i4) {
                            return this.f$0.m130lambda$prepare$6$modnetmirrorStartupTransition(mediaPlayer, i3, i4);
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
                this.videoFinished = true;
                releaseMedia();
                showLoading();
            }
        }
    }

    /* JADX INFO: renamed from: lambda$prepare$2$mod-netmirror-StartupTransition, reason: not valid java name */
    /* synthetic */ void m126lambda$prepare$2$modnetmirrorStartupTransition(MediaPlayer mediaPlayer) {
        if (this.released) {
            return;
        }
        this.prepared = true;
        this.videoWidth = mediaPlayer.getVideoWidth();
        this.videoHeight = mediaPlayer.getVideoHeight();
        transform();
        if (this.position > 0) {
            mediaPlayer.seekTo(this.position);
        }
        Log.i("DRTStartup", "Intro prepared duration=" + mediaPlayer.getDuration());
        if (!this.foreground || this.held) {
            return;
        }
        mediaPlayer.start();
    }

    /* JADX INFO: renamed from: lambda$prepare$3$mod-netmirror-StartupTransition, reason: not valid java name */
    /* synthetic */ void m127lambda$prepare$3$modnetmirrorStartupTransition() {
        this.placeholder.setVisibility(8);
    }

    /* JADX INFO: renamed from: lambda$prepare$4$mod-netmirror-StartupTransition, reason: not valid java name */
    /* synthetic */ boolean m128lambda$prepare$4$modnetmirrorStartupTransition(MediaPlayer mediaPlayer, int i3, int i4) {
        if (i3 != 3 || this.released) {
            return false;
        }
        this.texture.animate().alpha(1.0f).setDuration(240L).start();
        this.placeholder.animate().alpha(0.0f).setDuration(240L).withEndAction(new Runnable() { // from class: mod.netmirror.StartupTransition$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m127lambda$prepare$3$modnetmirrorStartupTransition();
            }
        }).start();
        Log.i("DRTStartup", "Intro full-screen rendering");
        return false;
    }

    /* JADX INFO: renamed from: lambda$prepare$5$mod-netmirror-StartupTransition, reason: not valid java name */
    /* synthetic */ void m129lambda$prepare$5$modnetmirrorStartupTransition(MediaPlayer mediaPlayer) {
        if (this.released) {
            return;
        }
        if (!this.held && this.media != null) {
            try {
                this.position = Math.max(0, this.media.getDuration() - 1100);
                this.media.seekTo(this.position);
                this.held = true;
            } catch (Exception e4) {
            }
        }
        this.videoFinished = true;
        Log.i("DRTStartup", "Intro completed; retaining final frame");
        if (this.pageReady) {
            return;
        }
        showLoading();
    }

    /* JADX INFO: renamed from: lambda$prepare$6$mod-netmirror-StartupTransition, reason: not valid java name */
    /* synthetic */ boolean m130lambda$prepare$6$modnetmirrorStartupTransition(MediaPlayer mediaPlayer, int i3, int i4) {
        if (!this.released) {
            this.videoFinished = true;
            showLoading();
            Log.i("DRTStartup", "Intro unavailable; loading destination");
        }
        return true;
    }

    private void transform() {
        if (this.videoWidth <= 0 || this.videoHeight <= 0 || this.texture.getWidth() == 0 || this.texture.getHeight() == 0) {
            return;
        }
        float[] fArrCover = StartupMath.cover(this.texture.getWidth(), this.texture.getHeight(), this.videoWidth, this.videoHeight);
        Matrix matrix = new Matrix();
        matrix.setScale(fArrCover[0], fArrCover[1], this.texture.getWidth() / 2.0f, this.texture.getHeight() / 2.0f);
        this.texture.setTransform(matrix);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean nativeSpinner(View view) {
        if (view != this.layer && view.isShown() && view.getAlpha() >= 0.01f) {
            if ((view instanceof ProgressBar) && ((ProgressBar) view).isIndeterminate() && view.getWidth() > 0 && view.getHeight() > 0) {
                Rect rect = new Rect();
                if (view.getGlobalVisibleRect(rect) && rect.width() > 0 && rect.height() > 0) {
                    return true;
                }
            }
            if (view instanceof ViewGroup) {
                int i3 = 0;
                while (true) {
                    ViewGroup viewGroup = (ViewGroup) view;
                    if (i3 >= viewGroup.getChildCount()) {
                        break;
                    }
                    if (nativeSpinner(viewGroup.getChildAt(i3))) {
                        return true;
                    }
                    i3++;
                }
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hold() {
        if (this.held || this.released || this.media == null || !this.prepared) {
            return;
        }
        try {
            this.position = this.media.getCurrentPosition();
            int iMax = Math.max(0, this.media.getDuration() - this.position);
            this.media.pause();
            this.held = true;
            this.finishAt = SystemClock.uptimeMillis() + ((long) iMax);
            Log.i("DRTStartup", "Hold branded video frame");
        } catch (Exception e4) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showLoading() {
        if (this.released || this.dismissing) {
            return;
        }
        if (this.loading.getVisibility() != 0) {
            this.loading.setAlpha(0.0f);
            this.loading.setVisibility(0);
            this.loading.animate().alpha(1.0f).setDuration(180L).start();
        }
        if (this.waitLogged) {
            return;
        }
        this.waitLogged = true;
        Log.i("DRTStartup", "Loading on retained intro frame");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fade() {
        if (this.released || this.dismissing || !this.foreground) {
            return;
        }
        this.dismissing = true;
        this.handler.removeCallbacks(this.tick);
        restoreWindow();
        this.layer.animate().alpha(0.0f).setDuration(160L).setInterpolator(new DecelerateInterpolator()).withEndAction(new Runnable() { // from class: mod.netmirror.StartupTransition$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m124lambda$fade$7$modnetmirrorStartupTransition();
            }
        }).start();
    }

    /* JADX INFO: renamed from: lambda$fade$7$mod-netmirror-StartupTransition, reason: not valid java name */
    /* synthetic */ void m124lambda$fade$7$modnetmirrorStartupTransition() {
        Log.i("DRTStartup", "Destination revealed");
        release(false);
    }

    private void restoreWindow() {
        try {
            Window window = this.activity.getWindow();
            window.setFlags(this.previousFlags, 201327744);
            if (Build.VERSION.SDK_INT >= 30) {
                window.setDecorFitsSystemWindows(this.activity instanceof OfflineActivity);
            }
            if (Build.VERSION.SDK_INT >= 28) {
                WindowManager.LayoutParams attributes = window.getAttributes();
                attributes.layoutInDisplayCutoutMode = this.previousCutout;
                window.setAttributes(attributes);
            }
            window.getDecorView().setSystemUiVisibility(this.previousUi);
            this.activity.setRequestedOrientation(this.previousOrientation);
        } catch (Exception e4) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void releaseMedia() {
        this.prepared = false;
        if (this.media != null) {
            MediaPlayer mediaPlayer = this.media;
            this.media = null;
            try {
                mediaPlayer.reset();
            } catch (Exception e4) {
            }
            try {
                mediaPlayer.release();
            } catch (Exception e5) {
            }
        }
        if (this.surface != null) {
            this.surface.release();
            this.surface = null;
        }
    }

    private void release(boolean z3) {
        if (this.released) {
            return;
        }
        this.released = true;
        this.handler.removeCallbacksAndMessages(null);
        this.layer.animate().cancel();
        releaseMedia();
        if (z3) {
            restoreWindow();
        }
        if (this.layer.getParent() instanceof ViewGroup) {
            ((ViewGroup) this.layer.getParent()).removeView(this.layer);
        }
        if (current == this) {
            current = null;
        }
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i3, int i4) {
        prepare(surfaceTexture);
        transform();
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i3, int i4) {
        transform();
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        if (this.media != null && this.prepared && !this.videoFinished) {
            try {
                this.position = this.media.getCurrentPosition();
            } catch (Exception e4) {
            }
        }
        releaseMedia();
        return true;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
    }
}
