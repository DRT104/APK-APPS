package mod.netmirror;

import android.app.Activity;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.drawable.GradientDrawable;
import android.media.AudioManager;
import android.media.MediaMetadataRetriever;
import android.media.MediaPlayer;
import android.media.TimedText;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.text.TextUtils;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import android.widget.VideoView;
import com.facebook.react.modules.appstate.AppStateModule;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class OfflinePlayer extends FrameLayout {
    private TextView activeBadges;
    private final Activity activity;
    private String badgeSignature;
    private boolean cancelledNext;
    private int captionTrack;
    private TextView captions;
    private final Runnable clearHud;
    private FrameLayout controls;
    private TextView countdown;
    private boolean desiredPlay;
    private String downloadAudio;
    private String downloadQuality;
    private final TextView elapsed;
    private JSONObject embeddedIntro;
    private LinearLayout episodeActions;
    private LinearLayout episodeBar;
    private boolean fill;
    private boolean finished;
    private Runnable frameRequest;
    private final ExecutorService frames;
    private int generation;
    private final Handler handler;
    private final Runnable hide;
    private TextView hud;
    private boolean inPip;
    private int initialPosition;
    private String introSeason;
    private String introTitle;
    private boolean languageAvailable;
    private final Listener listener;
    private boolean locked;
    private MediaPlayer media;
    private Runnable nextEpisodeAction;
    private String nextName;
    private View nightShade;
    private final float originalBrightness;
    private String preferredAudio;
    private String preferredLanguage;
    private boolean prepared;
    private Uri previewUri;
    private LinearLayout primary;
    private String provider;
    private boolean released;
    private final TextView remaining;
    private final SeekBar seek;
    private TextView seekTime;
    private boolean seeking;
    private Button skipIntro;
    private long sleepAt;
    private float speed;
    private ImageView still;
    private final Map<String, Button> toolbar;
    private String toolbarSignature;
    private final Icon transport;
    private final Button unlock;
    private LinearLayout upNext;
    private final Runnable update;
    private final VideoView video;

    public interface Listener {
        void back();

        void completed();

        void error();

        void progress(int i3, int i4);
    }

    static /* synthetic */ int access$1908(OfflinePlayer offlinePlayer) {
        int i3 = offlinePlayer.generation;
        offlinePlayer.generation = i3 + 1;
        return i3;
    }

    /* JADX INFO: renamed from: lambda$new$0$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m85lambda$new$0$modnetmirrorOfflinePlayer() {
        this.controls.setVisibility(8);
    }

    /* JADX INFO: renamed from: lambda$new$1$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m86lambda$new$1$modnetmirrorOfflinePlayer() {
        if (this.locked || !playing()) {
            return;
        }
        this.controls.animate().alpha(0.0f).setDuration(CinemaMotion.enabled(getContext()) ? 170L : 0L).withEndAction(new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda36
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m85lambda$new$0$modnetmirrorOfflinePlayer();
            }
        });
    }

    public OfflinePlayer(Activity activity, String str, Uri uri, int i3, boolean z3, Listener listener) {
        super(activity);
        this.handler = new Handler(Looper.getMainLooper());
        this.introTitle = "";
        this.introSeason = "";
        this.toolbar = new LinkedHashMap();
        this.toolbarSignature = "";
        this.badgeSignature = "";
        this.downloadQuality = "Original file";
        this.downloadAudio = "";
        this.provider = "nf";
        this.captionTrack = -1;
        this.preferredLanguage = "";
        this.preferredAudio = "";
        this.speed = 1.0f;
        this.hide = new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m86lambda$new$1$modnetmirrorOfflinePlayer();
            }
        };
        this.update = new Runnable() { // from class: mod.netmirror.OfflinePlayer.1
            @Override // java.lang.Runnable
            public void run() {
                if (OfflinePlayer.this.released) {
                    return;
                }
                OfflinePlayer.this.refreshToolbar();
                OfflinePlayer.this.refreshBadges();
                OfflinePlayer.this.refreshIntro();
                if (OfflinePlayer.this.prepared) {
                    int iPosition = OfflinePlayer.this.position();
                    int iDuration = OfflinePlayer.this.duration();
                    int i4 = iDuration - iPosition;
                    OfflinePlayer.this.nextStatus(i4);
                    if (!OfflinePlayer.this.seeking) {
                        OfflinePlayer.this.seek.setProgress(iDuration > 0 ? (int) ((((long) iPosition) * 1000) / ((long) iDuration)) : 0);
                        OfflinePlayer.this.elapsed.setText(OfflinePlayer.time(iPosition));
                    }
                    OfflinePlayer.this.remaining.setText("−" + OfflinePlayer.time(Math.max(0, i4)));
                    OfflinePlayer.this.transport.type = OfflinePlayer.this.playing() ? "pause" : "play";
                    OfflinePlayer.this.transport.setContentDescription(OfflinePlayer.this.playing() ? "Pause" : "Play");
                    OfflinePlayer.this.transport.invalidate();
                    if (!OfflinePlayer.this.finished) {
                        OfflinePlayer.this.listener.progress(iPosition, iDuration);
                    }
                }
                if (OfflinePlayer.this.sleepAt > 0 && System.currentTimeMillis() >= OfflinePlayer.this.sleepAt) {
                    OfflinePlayer.this.sleepAt = 0L;
                    OfflinePlayer.this.pause();
                    OfflinePlayer.this.show();
                    Toast.makeText(OfflinePlayer.this.activity, "Sleep timer finished", 0).show();
                }
                PlayerPip.prepare(OfflinePlayer.this.activity, OfflinePlayer.this.playing());
                OfflinePlayer.this.handler.postDelayed(this, 500L);
            }
        };
        this.frames = Executors.newSingleThreadExecutor();
        this.clearHud = new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m93lambda$new$22$modnetmirrorOfflinePlayer();
            }
        };
        this.activity = activity;
        this.listener = listener;
        this.initialPosition = Math.max(0, i3);
        this.desiredPlay = z3;
        this.originalBrightness = activity.getWindow().getAttributes().screenBrightness;
        setBackgroundColor(-16777216);
        this.video = new VideoView(activity);
        addView(this.video, new FrameLayout.LayoutParams(-1, -1, 17));
        this.nightShade = new View(activity);
        this.nightShade.setBackgroundColor(-16777216);
        this.nightShade.setAlpha(NightDim.level(activity) / 100.0f);
        this.nightShade.setClickable(false);
        this.nightShade.setFocusable(false);
        addView(this.nightShade, new FrameLayout.LayoutParams(-1, -1));
        View view = new View(activity);
        addView(view, new FrameLayout.LayoutParams(-1, -1));
        wireGestures(view);
        this.captions = label("", 22);
        this.captions.setGravity(17);
        this.captions.setVisibility(8);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 81);
        layoutParams.setMargins(dp(24), 0, dp(24), dp(105));
        addView(this.captions, layoutParams);
        this.controls = new FrameLayout(activity);
        this.controls.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-1207959552, 134217728, -822083584}));
        addView(this.controls, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(8), 0, dp(12), 0);
        linearLayout.addView(icon("back", "Back to downloads", new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m92lambda$new$2$modnetmirrorOfflinePlayer();
            }
        }), new LinearLayout.LayoutParams(dp(48), dp(48)));
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        TextView textViewLabel = label(str, 15);
        textViewLabel.setSingleLine(true);
        textViewLabel.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(textViewLabel);
        this.activeBadges = label("", 11);
        this.activeBadges.setTextColor(-2046323);
        linearLayout2.addView(this.activeBadges);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, dp(56), 1.0f));
        this.primary = new LinearLayout(activity);
        this.primary.setGravity(16);
        linearLayout.addView(this.primary);
        this.controls.addView(linearLayout, new FrameLayout.LayoutParams(-1, dp(64), 48));
        this.transport = icon("play", "Play", new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.toggle();
            }
        });
        this.controls.addView(this.transport, new FrameLayout.LayoutParams(dp(72), dp(72), 17));
        LinearLayout linearLayout3 = new LinearLayout(activity);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(dp(24), 0, dp(24), dp(10));
        LinearLayout linearLayout4 = new LinearLayout(activity);
        linearLayout4.setGravity(16);
        this.elapsed = label("0:00", 12);
        this.remaining = label("−0:00", 12);
        this.elapsed.setMinWidth(dp(48));
        this.remaining.setMinWidth(dp(55));
        this.remaining.setGravity(21);
        this.seek = new SeekBar(activity);
        this.seek.setMax(1000);
        this.seek.setProgressTintList(ColorStateList.valueOf(-1767148));
        this.seek.setThumbTintList(ColorStateList.valueOf(-1767148));
        this.seek.setProgressBackgroundTintList(ColorStateList.valueOf(-9737360));
        this.seek.setContentDescription("Playback position");
        linearLayout4.addView(this.elapsed, new LinearLayout.LayoutParams(-2, dp(40)));
        linearLayout4.addView(this.seek, new LinearLayout.LayoutParams(0, dp(40), 1.0f));
        linearLayout4.addView(this.remaining, new LinearLayout.LayoutParams(-2, dp(40)));
        linearLayout3.addView(linearLayout4);
        LinearLayout linearLayout5 = new LinearLayout(activity);
        this.episodeActions = linearLayout5;
        linearLayout5.setGravity(17);
        linearLayout5.addView(action("Playback", new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.optionsMenu();
            }
        }));
        linearLayout5.addView(action("Cast", new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m94lambda$new$3$modnetmirrorOfflinePlayer();
            }
        }));
        this.episodeBar = new LinearLayout(activity);
        this.episodeBar.setGravity(16);
        this.episodeBar.addView(linearLayout5, new LinearLayout.LayoutParams(0, dp(44), 1.0f));
        linearLayout3.addView(this.episodeBar, new LinearLayout.LayoutParams(-1, dp(44)));
        this.controls.addView(linearLayout3, new FrameLayout.LayoutParams(-1, -2, 80));
        refreshToolbar();
        this.previewUri = uri;
        this.seekTime = label("", 13);
        this.seekTime.setGravity(17);
        this.seekTime.setBackground(pane());
        this.seekTime.setVisibility(8);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(dp(92), dp(34), 81);
        layoutParams2.bottomMargin = dp(98);
        this.controls.addView(this.seekTime, layoutParams2);
        this.still = new ImageView(activity);
        this.still.setVisibility(8);
        FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(dp(144), dp(81), 81);
        layoutParams3.bottomMargin = dp(134);
        this.controls.addView(this.still, layoutParams3);
        this.transport.setBackground(pane());
        this.seek.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: mod.netmirror.OfflinePlayer.2
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i4, boolean z4) {
                if (z4) {
                    int iDuration = (int) ((((long) i4) * ((long) OfflinePlayer.this.duration())) / 1000);
                    OfflinePlayer.this.elapsed.setText(OfflinePlayer.time(iDuration));
                    OfflinePlayer.this.preview(iDuration);
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
                OfflinePlayer.this.seeking = true;
                OfflinePlayer.this.handler.removeCallbacks(OfflinePlayer.this.hide);
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                OfflinePlayer.access$1908(OfflinePlayer.this);
                if (OfflinePlayer.this.frameRequest != null) {
                    OfflinePlayer.this.handler.removeCallbacks(OfflinePlayer.this.frameRequest);
                }
                OfflinePlayer.this.seekTime.setVisibility(8);
                OfflinePlayer.this.still.setVisibility(8);
                if (OfflinePlayer.this.prepared) {
                    OfflinePlayer.this.finished = false;
                    OfflinePlayer.this.video.seekTo((int) ((((long) seekBar.getProgress()) * ((long) OfflinePlayer.this.duration())) / 1000));
                }
                OfflinePlayer.this.seeking = false;
                OfflinePlayer.this.show();
            }
        });
        this.hud = label("", 15);
        this.hud.setGravity(17);
        this.hud.setBackgroundColor(-1071636448);
        this.hud.setVisibility(8);
        FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(dp(200), dp(48), 49);
        layoutParams4.topMargin = dp(62);
        addView(this.hud, layoutParams4);
        this.skipIntro = action("Skip Intro", new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m95lambda$new$4$modnetmirrorOfflinePlayer();
            }
        });
        this.skipIntro.setBackgroundColor(-1118482);
        this.skipIntro.setTextColor(-16777216);
        this.skipIntro.setVisibility(8);
        FrameLayout.LayoutParams layoutParams5 = new FrameLayout.LayoutParams(-2, dp(46), 85);
        layoutParams5.setMargins(dp(24), 0, dp(24), dp(122));
        addView(this.skipIntro, layoutParams5);
        this.unlock = action("Unlock", new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m96lambda$new$5$modnetmirrorOfflinePlayer();
            }
        });
        this.unlock.setVisibility(8);
        FrameLayout.LayoutParams layoutParams6 = new FrameLayout.LayoutParams(-2, dp(48), 83);
        layoutParams6.setMargins(dp(24), 0, 0, dp(24));
        addView(this.unlock, layoutParams6);
        setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda13
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view2, WindowInsets windowInsets) {
                return this.f$0.m97lambda$new$6$modnetmirrorOfflinePlayer(view2, windowInsets);
            }
        });
        this.video.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda14
            @Override // android.media.MediaPlayer.OnPreparedListener
            public final void onPrepared(MediaPlayer mediaPlayer) {
                this.f$0.m99lambda$new$8$modnetmirrorOfflinePlayer(mediaPlayer);
            }
        });
        this.video.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda2
            @Override // android.media.MediaPlayer.OnCompletionListener
            public final void onCompletion(MediaPlayer mediaPlayer) {
                this.f$0.m87lambda$new$10$modnetmirrorOfflinePlayer(mediaPlayer);
            }
        });
        this.video.setOnErrorListener(new MediaPlayer.OnErrorListener() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda3
            @Override // android.media.MediaPlayer.OnErrorListener
            public final boolean onError(MediaPlayer mediaPlayer, int i4, int i5) {
                return this.f$0.m88lambda$new$11$modnetmirrorOfflinePlayer(mediaPlayer, i4, i5);
            }
        });
        this.video.setOnInfoListener(new MediaPlayer.OnInfoListener() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda4
            @Override // android.media.MediaPlayer.OnInfoListener
            public final boolean onInfo(MediaPlayer mediaPlayer, int i4, int i5) {
                return this.f$0.m90lambda$new$13$modnetmirrorOfflinePlayer(mediaPlayer, i4, i5);
            }
        });
        this.video.setVideoURI(uri);
        if (z3) {
            post(new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m91lambda$new$14$modnetmirrorOfflinePlayer();
                }
            });
        }
        this.handler.post(this.update);
    }

    /* JADX INFO: renamed from: lambda$new$2$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m92lambda$new$2$modnetmirrorOfflinePlayer() {
        this.listener.back();
    }

    /* JADX INFO: renamed from: lambda$new$3$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m94lambda$new$3$modnetmirrorOfflinePlayer() {
        CastMenu.open(this.activity);
    }

    /* JADX INFO: renamed from: lambda$new$4$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m95lambda$new$4$modnetmirrorOfflinePlayer() {
        JSONObject jSONObjectIntroRange = introRange();
        if (!this.locked && this.prepared && IntroTimings.inside(jSONObjectIntroRange, ((double) position()) / 1000.0d)) {
            this.video.seekTo((int) (jSONObjectIntroRange.optDouble("end") * 1000.0d));
        }
        refreshIntro();
    }

    /* JADX INFO: renamed from: lambda$new$5$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m96lambda$new$5$modnetmirrorOfflinePlayer() {
        setLocked(false);
    }

    /* JADX INFO: renamed from: lambda$new$6$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ WindowInsets m97lambda$new$6$modnetmirrorOfflinePlayer(View view, WindowInsets windowInsets) {
        int systemWindowInsetLeft = windowInsets.getSystemWindowInsetLeft();
        int systemWindowInsetRight = windowInsets.getSystemWindowInsetRight();
        if (Build.VERSION.SDK_INT >= 28 && windowInsets.getDisplayCutout() != null) {
            systemWindowInsetLeft = Math.max(systemWindowInsetLeft, windowInsets.getDisplayCutout().getSafeInsetLeft());
            systemWindowInsetRight = Math.max(systemWindowInsetRight, windowInsets.getDisplayCutout().getSafeInsetRight());
        }
        this.controls.setPadding(systemWindowInsetLeft, 0, systemWindowInsetRight, 0);
        return windowInsets;
    }

    /* JADX INFO: renamed from: lambda$new$7$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m98lambda$new$7$modnetmirrorOfflinePlayer(MediaPlayer mediaPlayer, TimedText timedText) {
        this.captions.setText(timedText == null ? "" : timedText.getText());
        this.captions.setVisibility((timedText == null || timedText.getText() == null || timedText.getText().isEmpty()) ? 8 : 0);
    }

    /* JADX INFO: renamed from: lambda$new$8$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m99lambda$new$8$modnetmirrorOfflinePlayer(MediaPlayer mediaPlayer) {
        if (this.released) {
            return;
        }
        this.media = mediaPlayer;
        this.prepared = true;
        this.languageAvailable = hasTrackChoice();
        this.toolbarSignature = "";
        applyPreferredAudio();
        applyCaptionStyle();
        mediaPlayer.setOnTimedTextListener(new MediaPlayer.OnTimedTextListener() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda28
            @Override // android.media.MediaPlayer.OnTimedTextListener
            public final void onTimedText(MediaPlayer mediaPlayer2, TimedText timedText) {
                this.f$0.m98lambda$new$7$modnetmirrorOfflinePlayer(mediaPlayer2, timedText);
            }
        });
        int i3 = this.initialPosition;
        if (i3 >= Math.max(0, mediaPlayer.getDuration() - 1000)) {
            i3 = 0;
        }
        this.video.seekTo(i3);
        if (this.desiredPlay) {
            this.video.start();
        }
        post(new OfflinePlayer$$ExternalSyntheticLambda23(this));
        show();
    }

    /* JADX INFO: renamed from: lambda$new$10$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m87lambda$new$10$modnetmirrorOfflinePlayer(MediaPlayer mediaPlayer) {
        this.finished = true;
        this.desiredPlay = false;
        this.listener.completed();
        if (this.nextEpisodeAction == null || this.cancelledNext) {
            show();
        } else {
            this.handler.postDelayed(new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda30
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m100lambda$new$9$modnetmirrorOfflinePlayer();
                }
            }, 300L);
        }
    }

    /* JADX INFO: renamed from: lambda$new$9$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m100lambda$new$9$modnetmirrorOfflinePlayer() {
        if (this.released || !this.finished || this.cancelledNext || this.nextEpisodeAction == null) {
            return;
        }
        this.nextEpisodeAction.run();
    }

    /* JADX INFO: renamed from: lambda$new$11$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ boolean m88lambda$new$11$modnetmirrorOfflinePlayer(MediaPlayer mediaPlayer, int i3, int i4) {
        this.prepared = false;
        PlaybackLoading.update(this.activity, false);
        this.listener.error();
        return true;
    }

    /* JADX INFO: renamed from: lambda$new$13$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ boolean m90lambda$new$13$modnetmirrorOfflinePlayer(MediaPlayer mediaPlayer, int i3, int i4) {
        if (i3 == 3) {
            PlaybackLoading.update(this.activity, false);
            if (CinemaMotion.enabled(this.activity) && !this.released && !this.inPip) {
                final View view = new View(this.activity);
                view.setBackgroundColor(-16777216);
                view.setAlpha(0.82f);
                addView(view, 1, new FrameLayout.LayoutParams(-1, -1));
                view.animate().alpha(0.0f).setDuration(235L).withEndAction(new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda26
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m89lambda$new$12$modnetmirrorOfflinePlayer(view);
                    }
                });
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: lambda$new$12$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m89lambda$new$12$modnetmirrorOfflinePlayer(View view) {
        removeView(view);
    }

    /* JADX INFO: renamed from: lambda$new$14$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m91lambda$new$14$modnetmirrorOfflinePlayer() {
        if (this.released || playing()) {
            return;
        }
        PlaybackLoading.update(this.activity, true);
    }

    private int dp(int i3) {
        return Math.round(i3 * getResources().getDisplayMetrics().density);
    }

    private TextView label(String str, int i3) {
        TextView textView = new TextView(this.activity);
        textView.setText(str);
        textView.setTextColor(-1);
        textView.setTextSize(i3);
        textView.setGravity(16);
        return textView;
    }

    private Button action(String str, final Runnable runnable) {
        Button button = new Button(this.activity);
        button.setText(str);
        button.setTextColor(-1);
        button.setTextSize(12.0f);
        button.setAllCaps(false);
        button.setMinWidth(dp(64));
        button.setMinimumWidth(dp(64));
        button.setMinHeight(dp(44));
        button.setPadding(dp(14), 0, dp(14), 0);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{1442840575, 858270773, 1145787235});
        gradientDrawable.setCornerRadius(dp(14));
        gradientDrawable.setStroke(dp(1), 1442840575);
        button.setBackground(gradientDrawable);
        CinemaMotion.press(button);
        button.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m77lambda$action$15$modnetmirrorOfflinePlayer(runnable, view);
            }
        });
        return button;
    }

    /* JADX INFO: renamed from: lambda$action$15$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m77lambda$action$15$modnetmirrorOfflinePlayer(Runnable runnable, View view) {
        show();
        runnable.run();
    }

    private Icon icon(String str, String str2, final Runnable runnable) {
        Icon icon = new Icon(this.activity, str);
        icon.setContentDescription(str2);
        icon.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m78lambda$icon$16$modnetmirrorOfflinePlayer(runnable, view);
            }
        });
        return icon;
    }

    /* JADX INFO: renamed from: lambda$icon$16$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m78lambda$icon$16$modnetmirrorOfflinePlayer(Runnable runnable, View view) {
        show();
        runnable.run();
    }

    public static String time(int i3) {
        return OfflineMath.time(i3);
    }

    public static int bounded(int i3, int i4, int i5) {
        return OfflineMath.seek(i3, i4, i5);
    }

    public int position() {
        try {
            return this.prepared ? this.video.getCurrentPosition() : this.initialPosition;
        } catch (Exception e4) {
            return this.initialPosition;
        }
    }

    public int duration() {
        try {
            if (this.prepared) {
                return Math.max(0, this.video.getDuration());
            }
            return 0;
        } catch (Exception e4) {
            return 0;
        }
    }

    public boolean playing() {
        try {
            return this.prepared && this.video.isPlaying();
        } catch (Exception e4) {
            return false;
        }
    }

    public void pip(boolean z3) {
        this.inPip = z3;
        if (z3 && this.upNext != null) {
            this.upNext.setVisibility(8);
        }
        this.controls.setVisibility(z3 ? 8 : 0);
        this.skipIntro.setVisibility(8);
        this.unlock.setVisibility(8);
        if (z3) {
            return;
        }
        show();
    }

    public void pause() {
        this.desiredPlay = false;
        if (this.prepared) {
            this.video.pause();
        }
    }

    public void resume(boolean z3) {
        this.desiredPlay = z3;
        if (z3 && this.prepared && !this.finished) {
            this.video.start();
            show();
        }
    }

    private GradientDrawable pane() {
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{-634112447, -434825957});
        gradientDrawable.setCornerRadius(dp(20));
        gradientDrawable.setStroke(dp(1), 1358954495);
        return gradientDrawable;
    }

    public void episodeNavigation(Runnable runnable, Runnable runnable2) {
        this.episodeBar.addView(episodeButton("previous", "Previous episode", runnable), 0, new LinearLayout.LayoutParams(dp(44), dp(44)));
        this.episodeBar.addView(episodeButton("next", "Next episode", runnable2), new LinearLayout.LayoutParams(dp(44), dp(44)));
    }

    private Icon episodeButton(String str, String str2, final Runnable runnable) {
        Icon icon = icon(str, str2, new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                OfflinePlayer.lambda$episodeButton$17(runnable);
            }
        });
        icon.setEnabled(runnable != null);
        icon.setAlpha(runnable == null ? 0.45f : 1.0f);
        icon.setBackground(pane());
        return icon;
    }

    static /* synthetic */ void lambda$episodeButton$17(Runnable runnable) {
        if (runnable != null) {
            runnable.run();
        }
    }

    public void nextEpisode(long j3, String str, Runnable runnable) {
        this.nextEpisodeAction = runnable;
        this.nextName = str;
        this.upNext = new LinearLayout(this.activity);
        this.upNext.setOrientation(1);
        this.upNext.setPadding(dp(10), dp(8), dp(10), dp(8));
        this.upNext.setBackground(pane());
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setGravity(16);
        ImageView imageView = new ImageView(this.activity);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        OfflineThumbnails.bind(this.activity, j3, imageView, true);
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(dp(68), dp(38)));
        this.countdown = label("", 13);
        this.countdown.setSingleLine();
        this.countdown.setEllipsize(TextUtils.TruncateAt.END);
        this.countdown.setPadding(dp(8), 0, 0, 0);
        linearLayout.addView(this.countdown, new LinearLayout.LayoutParams(0, -2, 1.0f));
        this.upNext.addView(linearLayout);
        LinearLayout linearLayout2 = new LinearLayout(this.activity);
        linearLayout2.setPadding(0, dp(6), 0, 0);
        linearLayout2.addView(action("Cancel", new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m101lambda$nextEpisode$18$modnetmirrorOfflinePlayer();
            }
        }), new LinearLayout.LayoutParams(0, dp(44), 1.0f));
        linearLayout2.addView(action("Play now", runnable), new LinearLayout.LayoutParams(0, dp(44), 1.0f));
        this.upNext.addView(linearLayout2);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(dp(256), -2, 85);
        layoutParams.rightMargin = dp(20);
        layoutParams.bottomMargin = dp(108);
        this.upNext.setVisibility(8);
        addView(this.upNext, layoutParams);
    }

    /* JADX INFO: renamed from: lambda$nextEpisode$18$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m101lambda$nextEpisode$18$modnetmirrorOfflinePlayer() {
        this.cancelledNext = true;
        this.upNext.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void nextStatus(int i3) {
        if (this.upNext == null) {
            return;
        }
        boolean z3 = (this.finished || this.cancelledNext || this.inPip || this.locked || this.seeking || i3 <= 0 || i3 > 20000) ? false : true;
        this.upNext.setVisibility(z3 ? 0 : 8);
        if (z3) {
            this.countdown.setText(((i3 + 999) / 1000) + "s · " + this.nextName);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void preview(final int i3) {
        final int i4 = this.generation + 1;
        this.generation = i4;
        if (this.frameRequest != null) {
            this.handler.removeCallbacks(this.frameRequest);
        }
        this.seekTime.setVisibility(0);
        this.seekTime.setText(time(i3));
        this.still.setVisibility(8);
        if ("file".equals(this.previewUri.getScheme()) || "content".equals(this.previewUri.getScheme())) {
            this.frameRequest = new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda24
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m108lambda$preview$21$modnetmirrorOfflinePlayer(i3, i4);
                }
            };
            this.handler.postDelayed(this.frameRequest, 160L);
        }
    }

    /* JADX INFO: renamed from: lambda$preview$21$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m108lambda$preview$21$modnetmirrorOfflinePlayer(final int i3, final int i4) {
        this.frames.execute(new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m107lambda$preview$20$modnetmirrorOfflinePlayer(i3, i4);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$preview$20$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m107lambda$preview$20$modnetmirrorOfflinePlayer(int i3, final int i4) {
        MediaMetadataRetriever mediaMetadataRetriever = new MediaMetadataRetriever();
        try {
            try {
                mediaMetadataRetriever.setDataSource(this.activity, this.previewUri);
                final Bitmap scaledFrameAtTime = Build.VERSION.SDK_INT >= 27 ? mediaMetadataRetriever.getScaledFrameAtTime(((long) i3) * 1000, 2, 256, 144) : mediaMetadataRetriever.getFrameAtTime(((long) i3) * 1000, 2);
                if (scaledFrameAtTime != null) {
                    this.handler.post(new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda37
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m106lambda$preview$19$modnetmirrorOfflinePlayer(i4, scaledFrameAtTime);
                        }
                    });
                }
                mediaMetadataRetriever.release();
            } catch (Exception e4) {
                mediaMetadataRetriever.release();
            } catch (Throwable th) {
                try {
                    mediaMetadataRetriever.release();
                } catch (Exception e5) {
                }
                throw th;
            }
        } catch (Exception e6) {
        }
    }

    private static final class LevelMeter extends View {
        boolean brightness;
        private final Paint paint;
        int percent;

        LevelMeter(Context context) {
            super(context);
            this.paint = new Paint(1);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            canvas.save();
            canvas.scale(getWidth() / 52.0f, getHeight() / 134.0f);
            this.paint.setColor(-1340071904);
            canvas.drawRoundRect(1.0f, 0.0f, 51.0f, 134.0f, 23.0f, 23.0f, this.paint);
            this.paint.setColor(1895825407);
            canvas.drawRoundRect(22.0f, 26.0f, 30.0f, 105.0f, 4.0f, 4.0f, this.paint);
            this.paint.setColor(-1);
            if (this.percent > 0) {
                canvas.drawRoundRect(22.0f, 105.0f - ((this.percent * 79) / 100.0f), 30.0f, 105.0f, 4.0f, 4.0f, this.paint);
            }
            this.paint.setTextAlign(Paint.Align.CENTER);
            this.paint.setTextSize(10.0f);
            canvas.drawText(this.brightness ? "Bright" : "Volume", 26.0f, 17.0f, this.paint);
            this.paint.setTextSize(13.0f);
            canvas.drawText(this.percent + "%", 26.0f, 124.0f, this.paint);
            canvas.restore();
        }
    }

    /* JADX INFO: renamed from: lambda$preview$19$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m106lambda$preview$19$modnetmirrorOfflinePlayer(int i3, Bitmap bitmap) {
        if (i3 != this.generation || !this.seeking || this.released) {
            bitmap.recycle();
        } else {
            this.still.setImageBitmap(bitmap);
            this.still.setVisibility(0);
        }
    }

    public boolean completed() {
        return this.finished;
    }

    public boolean back() {
        if (!this.locked) {
            return false;
        }
        setLocked(false);
        return true;
    }

    public void release() {
        this.released = true;
        this.frames.shutdownNow();
        PlaybackLoading.update(this.activity, false);
        PlayerSheet.dismiss(this.activity);
        this.handler.removeCallbacksAndMessages(null);
        this.video.stopPlayback();
        this.media = null;
        WindowManager.LayoutParams attributes = this.activity.getWindow().getAttributes();
        attributes.screenBrightness = this.originalBrightness;
        this.activity.getWindow().setAttributes(attributes);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggle() {
        if (this.prepared) {
            if (playing()) {
                pause();
            } else {
                if (this.finished) {
                    this.video.seekTo(0);
                    this.finished = false;
                }
                this.desiredPlay = true;
                this.video.start();
            }
            show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void skip(int i3) {
        if (this.prepared) {
            this.finished = false;
            this.video.seekTo(bounded(position(), i3, duration()));
            message((i3 < 0 ? "−" : "+") + Math.abs(i3 / 1000) + " seconds");
            show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void show() {
        if (this.locked) {
            return;
        }
        this.controls.animate().cancel();
        this.controls.setVisibility(0);
        this.controls.animate().alpha(1.0f).setDuration(CinemaMotion.enabled(this.activity) ? 140L : 0L);
        this.handler.removeCallbacks(this.hide);
        if (playing()) {
            this.handler.postDelayed(this.hide, 3500L);
        }
    }

    private void setLocked(boolean z3) {
        this.locked = z3;
        this.controls.setVisibility(z3 ? 8 : 0);
        this.unlock.setVisibility(z3 ? 0 : 8);
        if (z3) {
            return;
        }
        show();
    }

    /* JADX INFO: renamed from: lambda$new$22$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m93lambda$new$22$modnetmirrorOfflinePlayer() {
        this.hud.setVisibility(8);
    }

    private void message(String str) {
        this.hud.setText(str);
        this.hud.setVisibility(0);
        this.handler.removeCallbacks(this.clearHud);
        this.handler.postDelayed(this.clearHud, 1000L);
    }

    private boolean hasTrackChoice() {
        if (!this.prepared || this.media == null) {
            return false;
        }
        try {
            int i3 = 0;
            for (MediaPlayer.TrackInfo trackInfo : this.media.getTrackInfo()) {
                int trackType = trackInfo.getTrackType();
                if ((trackType == 2 && (i3 = i3 + 1) > 1) || trackType == 4 || trackType == 3) {
                    return true;
                }
            }
        } catch (RuntimeException e4) {
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshToolbar() {
        if (this.primary == null) {
            return;
        }
        String[] strArrPins = PlayerSheet.pins(this.activity, true);
        String str = this.provider + Arrays.toString(strArrPins);
        if (str.equals(this.toolbarSignature)) {
            return;
        }
        this.toolbarSignature = str;
        for (Button button : this.toolbar.values()) {
            if (button.getParent() instanceof ViewGroup) {
                ((ViewGroup) button.getParent()).removeView(button);
            }
        }
        this.toolbar.clear();
        for (final String str2 : strArrPins) {
            if (!str2.equals("quality") && (!str2.equals("language") || this.languageAvailable)) {
                Button buttonAction = action(str2.equals("language") ? "Audio & subtitles" : PlayerSheet.label(str2), new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda25
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m109lambda$refreshToolbar$23$modnetmirrorOfflinePlayer(str2);
                    }
                });
                buttonAction.setTextSize(11.0f);
                buttonAction.setMinWidth(dp(64));
                buttonAction.setMinimumWidth(dp(64));
                buttonAction.setPadding(dp(8), 0, dp(8), 0);
                if (!str2.equals("language") || this.provider.equals("pv")) {
                    this.primary.addView(buttonAction, new LinearLayout.LayoutParams(-2, dp(48)));
                } else {
                    this.episodeActions.addView(buttonAction, 0, new LinearLayout.LayoutParams(-2, dp(48)));
                }
                this.toolbar.put(str2, buttonAction);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:26:0x004f  */
    /* JADX INFO: renamed from: perform, reason: merged with bridge method [inline-methods] */
    public void m109lambda$refreshToolbar$23$modnetmirrorOfflinePlayer(String str) {
        switch (str) {
            case "language":
                audioMenu();
                break;
            case "quality":
                qualityMenu();
                break;
            case "night":
                NightDim.append(this.activity, panel("Night Dim").body, new NightDim.Changed() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda27
                    @Override // mod.netmirror.NightDim.Changed
                    public final void level(int i3) {
                        this.f$0.m105lambda$perform$24$modnetmirrorOfflinePlayer(i3);
                    }
                });
                break;
            case "lock":
                setLocked(true);
                break;
            case "speed":
                speedMenu();
                break;
            case "size":
                sizeMenu();
                break;
            case "timer":
                sleepMenu();
                break;
        }
    }

    /* JADX INFO: renamed from: lambda$perform$24$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m105lambda$perform$24$modnetmirrorOfflinePlayer(int i3) {
        this.nightShade.setAlpha(i3 / 100.0f);
        refreshBadges();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshBadges() {
        if (this.activeBadges == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        int iLevel = NightDim.level(this.activity);
        if (iLevel > 0) {
            arrayList.add("Night " + iLevel + "%");
        }
        if (Math.abs(this.speed - 1.0f) > 0.01d) {
            arrayList.add(this.speed + "×");
        }
        if (this.sleepAt > System.currentTimeMillis()) {
            arrayList.add("Timer " + ((int) Math.ceil((this.sleepAt - System.currentTimeMillis()) / 60000.0d)) + " min");
        }
        String strJoin = TextUtils.join(" · ", arrayList);
        if (!strJoin.equals(this.badgeSignature)) {
            this.badgeSignature = strJoin;
            this.activeBadges.setText(strJoin);
            this.activeBadges.setVisibility(strJoin.isEmpty() ? 8 : 0);
        }
        if (this.captions != null) {
            FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.captions.getLayoutParams();
            int iDp = dp((this.controls == null || this.controls.getVisibility() != 0) ? 32 : 105);
            if (layoutParams.bottomMargin != iDp) {
                layoutParams.bottomMargin = iDp;
                this.captions.setLayoutParams(layoutParams);
            }
        }
    }

    private PlayerSheet.Panel panel(String str) {
        return PlayerSheet.open(this.activity, str, new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda42
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m104lambda$panel$25$modnetmirrorOfflinePlayer();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$panel$25$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m104lambda$panel$25$modnetmirrorOfflinePlayer() {
        if (this.released) {
            return;
        }
        show();
    }

    private void qualityMenu() {
        qualitySection(panel("Video quality").body);
    }

    private void qualitySection(LinearLayout linearLayout) {
        PlayerSheet.heading(linearLayout, "Downloaded video");
        PlayerSheet.note(linearLayout, "Saved quality: " + this.downloadQuality);
        PlayerSheet.note(linearLayout, "Choose another quality when downloading this title.");
    }

    public void viewportChanged() {
        requestLayout();
        this.video.requestLayout();
        post(new OfflinePlayer$$ExternalSyntheticLambda23(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applySize() {
        if (this.video.getWidth() == 0 || this.video.getHeight() == 0) {
            return;
        }
        float fMax = this.fill ? Math.max(getWidth() / this.video.getWidth(), getHeight() / this.video.getHeight()) : 1.0f;
        this.video.setScaleX(fMax);
        this.video.setScaleY(fMax);
    }

    @Override // android.view.View
    protected void onSizeChanged(int i3, int i4, int i5, int i6) {
        super.onSizeChanged(i3, i4, i5, i6);
        post(new OfflinePlayer$$ExternalSyntheticLambda23(this));
    }

    private void sizeMenu() {
        screenSection(panel("Screen size").body);
    }

    private void screenSection(LinearLayout linearLayout) {
        boolean z3 = this.fill;
        PlayerSheet.choices(linearLayout, "Screen size", new String[]{"Fit", "Fill"}, z3 ? 1 : 0, new PlayerSheet.Pick() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda31
            @Override // mod.netmirror.PlayerSheet.Pick
            public final boolean choose(int i3) {
                return this.f$0.m110lambda$screenSection$26$modnetmirrorOfflinePlayer(i3);
            }
        });
        PlayerSheet.note(linearLayout, "Fit shows the whole picture. Fill covers the screen and crops the edges.");
    }

    /* JADX INFO: renamed from: lambda$screenSection$26$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ boolean m110lambda$screenSection$26$modnetmirrorOfflinePlayer(int i3) {
        this.fill = i3 == 1;
        applySize();
        return true;
    }

    private void speedMenu() {
        speedSection(panel("Playback speed").body);
    }

    private void speedSection(LinearLayout linearLayout) {
        final float[] fArr = {0.75f, 1.0f, 1.25f, 1.5f, 2.0f};
        int i3 = 1;
        for (int i4 = 0; i4 < 5; i4++) {
            if (Math.abs(fArr[i4] - this.speed) < 0.01d) {
                i3 = i4;
            }
        }
        PlayerSheet.choices(linearLayout, "Playback speed", new String[]{"0.75×", "1× · Normal", "1.25×", "1.5×", "2×"}, i3, new PlayerSheet.Pick() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda41
            @Override // mod.netmirror.PlayerSheet.Pick
            public final boolean choose(int i5) {
                return this.f$0.m111lambda$speedSection$27$modnetmirrorOfflinePlayer(fArr, i5);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$speedSection$27$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ boolean m111lambda$speedSection$27$modnetmirrorOfflinePlayer(float[] fArr, int i3) {
        if (this.prepared && this.media != null) {
            boolean zPlaying = playing();
            try {
                this.media.setPlaybackParams(this.media.getPlaybackParams().setSpeed(fArr[i3]));
                float speed = this.media.getPlaybackParams().getSpeed();
                if (Math.abs(speed - fArr[i3]) > 0.01d) {
                    return false;
                }
                this.speed = speed;
                if (!zPlaying) {
                    this.video.pause();
                }
                refreshBadges();
                return true;
            } catch (Exception e4) {
                Toast.makeText(this.activity, "Speed is unavailable for this video", 0).show();
            }
        }
        return false;
    }

    private void sleepMenu() {
        timerSection(panel("Sleep timer").body);
    }

    private void timerSection(LinearLayout linearLayout) {
        PlayerSheet.choices(linearLayout, "Sleep timer", new String[]{"Off", "15 minutes", "30 minutes", "60 minutes"}, this.sleepAt > 0 ? -1 : 0, new PlayerSheet.Pick() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda18
            @Override // mod.netmirror.PlayerSheet.Pick
            public final boolean choose(int i3) {
                return this.f$0.m112lambda$timerSection$28$modnetmirrorOfflinePlayer(i3);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$timerSection$28$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ boolean m112lambda$timerSection$28$modnetmirrorOfflinePlayer(int i3) {
        this.sleepAt = i3 == 0 ? 0L : System.currentTimeMillis() + (((long) new int[]{0, 15, 30, 60}[i3]) * 60000);
        refreshBadges();
        return true;
    }

    private void audioMenu() {
        languageSection(panel("Audio & subtitles").body);
    }

    private String trackName(String str, int i3) {
        if (str == null || str.equals("und") || str.isEmpty()) {
            return "Saved track " + (i3 + 1);
        }
        String displayLanguage = new Locale(str).getDisplayLanguage();
        return displayLanguage.isEmpty() ? "Saved track " + (i3 + 1) : displayLanguage;
    }

    private void languageSection(LinearLayout linearLayout) {
        if (!this.prepared || this.media == null) {
            PlayerSheet.note(linearLayout, "Tracks are loading. Open Audio again when playback starts.");
            return;
        }
        try {
            MediaPlayer.TrackInfo[] trackInfo = this.media.getTrackInfo();
            final ArrayList arrayList = new ArrayList();
            final ArrayList arrayList2 = new ArrayList();
            ArrayList arrayList3 = new ArrayList();
            ArrayList arrayList4 = new ArrayList();
            arrayList4.add("Off");
            int i3 = 2;
            int selectedTrack = this.media.getSelectedTrack(2);
            int size = -1;
            int i4 = 0;
            int size2 = 0;
            while (i4 < trackInfo.length) {
                int trackType = trackInfo[i4].getTrackType();
                if (trackType == i3) {
                    if (i4 == selectedTrack) {
                        size = arrayList.size();
                    }
                    arrayList3.add(((trackInfo[i4].getLanguage() == null || trackInfo[i4].getLanguage().equals("und")) && arrayList.isEmpty() && !this.downloadAudio.isEmpty()) ? this.downloadAudio : trackName(trackInfo[i4].getLanguage(), arrayList.size()));
                    arrayList.add(Integer.valueOf(i4));
                }
                if (trackType == 4 || trackType == 3) {
                    arrayList2.add(Integer.valueOf(i4));
                    arrayList4.add(trackName(trackInfo[i4].getLanguage(), arrayList2.size() - 1));
                    if (i4 == this.captionTrack) {
                        size2 = arrayList2.size();
                    }
                }
                i4++;
                i3 = 2;
            }
            if (arrayList.size() > 1) {
                PlayerSheet.choices(linearLayout, "Audio language", (String[]) arrayList3.toArray(new String[0]), size, new PlayerSheet.Pick() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda33
                    @Override // mod.netmirror.PlayerSheet.Pick
                    public final boolean choose(int i5) {
                        return this.f$0.m83lambda$languageSection$29$modnetmirrorOfflinePlayer(arrayList, i5);
                    }
                });
            }
            if (arrayList2.isEmpty()) {
                return;
            }
            PlayerSheet.choices(linearLayout, "Subtitle language", (String[]) arrayList4.toArray(new String[0]), size2, new PlayerSheet.Pick() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda34
                @Override // mod.netmirror.PlayerSheet.Pick
                public final boolean choose(int i5) {
                    return this.f$0.m84lambda$languageSection$30$modnetmirrorOfflinePlayer(arrayList2, i5);
                }
            });
            Iterator it = arrayList2.iterator();
            boolean z3 = false;
            while (it.hasNext()) {
                if (trackInfo[((Integer) it.next()).intValue()].getTrackType() == 3) {
                    z3 = true;
                }
            }
            if (z3) {
                PlayerSheet.captionChoices(this.activity, linearLayout, new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda35
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.applyCaptionStyle();
                    }
                });
            } else {
                PlayerSheet.note(linearLayout, "Subtitle appearance for this track follows Android's caption settings.");
            }
        } catch (Exception e4) {
            PlayerSheet.note(linearLayout, "Track information is unavailable for this saved video.");
        }
    }

    /* JADX INFO: renamed from: lambda$languageSection$29$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ boolean m83lambda$languageSection$29$modnetmirrorOfflinePlayer(List list, int i3) {
        try {
            this.media.selectTrack(((Integer) list.get(i3)).intValue());
            return true;
        } catch (Exception e4) {
            return false;
        }
    }

    /* JADX INFO: renamed from: lambda$languageSection$30$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ boolean m84lambda$languageSection$30$modnetmirrorOfflinePlayer(List list, int i3) {
        try {
            if (this.captionTrack >= 0) {
                this.media.deselectTrack(this.captionTrack);
            }
            this.captionTrack = i3 == 0 ? -1 : ((Integer) list.get(i3 - 1)).intValue();
            this.captions.setText("");
            this.captions.setVisibility(8);
            if (this.captionTrack >= 0) {
                this.media.selectTrack(this.captionTrack);
                this.video.seekTo(position());
            }
            return true;
        } catch (Exception e4) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyCaptionStyle() {
        if (this.captions == null) {
            return;
        }
        JSONObject jSONObjectCaptions = PlayerSheet.captions(this.activity);
        this.captions.setTextSize(jSONObjectCaptions.optInt("size", 22));
        this.captions.setTextColor("#ffff00".equals(jSONObjectCaptions.optString("color")) ? -256 : -1);
        this.captions.setBackgroundColor(Math.round(jSONObjectCaptions.optInt(AppStateModule.APP_STATE_BACKGROUND, 75) * 2.55f) << 24);
        this.captions.setPadding(dp(6), dp(3), dp(6), dp(3));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void optionsMenu() {
        LinearLayout linearLayout = panel("Playback options").body;
        linearLayout.addView(action("Intro timing", new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda38
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.introMenu();
            }
        }));
        HashSet hashSet = new HashSet(Arrays.asList(PlayerSheet.pins(this.activity, true)));
        String[] strArr = {"language", "speed", "size", "night", "timer", "lock"};
        int i3 = 0;
        while (true) {
            if (i3 >= 6) {
                return;
            }
            String str = strArr[i3];
            if (!hashSet.contains(str)) {
                switch (str) {
                    case "quality":
                        qualitySection(linearLayout);
                        break;
                    case "language":
                        if (!this.languageAvailable) {
                            break;
                        } else {
                            languageSection(linearLayout);
                            break;
                        }
                        break;
                    case "speed":
                        speedSection(linearLayout);
                        break;
                    case "size":
                        screenSection(linearLayout);
                        break;
                    case "night":
                        PlayerSheet.heading(linearLayout, "Night Dim");
                        NightDim.append(this.activity, linearLayout, new NightDim.Changed() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda39
                            @Override // mod.netmirror.NightDim.Changed
                            public final void level(int i4) {
                                this.f$0.m102lambda$optionsMenu$31$modnetmirrorOfflinePlayer(i4);
                            }
                        });
                        break;
                    case "timer":
                        timerSection(linearLayout);
                        break;
                    case "lock":
                        PlayerSheet.choices(linearLayout, "Screen lock", new String[]{"Lock screen"}, -1, new PlayerSheet.Pick() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda40
                            @Override // mod.netmirror.PlayerSheet.Pick
                            public final boolean choose(int i4) {
                                return this.f$0.m103lambda$optionsMenu$32$modnetmirrorOfflinePlayer(i4);
                            }
                        });
                        break;
                }
            }
            i3++;
        }
    }

    /* JADX INFO: renamed from: lambda$optionsMenu$31$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m102lambda$optionsMenu$31$modnetmirrorOfflinePlayer(int i3) {
        this.nightShade.setAlpha(i3 / 100.0f);
        refreshBadges();
    }

    /* JADX INFO: renamed from: lambda$optionsMenu$32$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ boolean m103lambda$optionsMenu$32$modnetmirrorOfflinePlayer(int i3) {
        PlayerSheet.dismiss(this.activity);
        setLocked(true);
        return true;
    }

    public void setIntroInfo(JSONObject jSONObject, long j3) {
        this.introTitle = IntroTimings.title(jSONObject, j3);
        this.introSeason = IntroTimings.season(jSONObject);
        this.embeddedIntro = jSONObject.optJSONObject("intro");
    }

    private JSONObject introRange() {
        return IntroTimings.range(this.activity, this.introTitle, this.introSeason, this.embeddedIntro, ((double) duration()) / 1000.0d);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshIntro() {
        if (this.skipIntro != null) {
            this.skipIntro.setVisibility((!this.prepared || this.released || this.locked || PlayerPip.active(this.activity) || this.introTitle.isEmpty() || PlayerSheet.showing(this.activity) || !IntroTimings.inside(introRange(), ((double) position()) / 1000.0d)) ? 8 : 0);
        }
    }

    private double introSeconds(String str) {
        try {
            if (!str.matches("[0-9]{1,3}:[0-5][0-9]")) {
                return Double.NaN;
            }
            String[] strArrSplit = str.split(":");
            return (Integer.parseInt(strArrSplit[0]) * 60) + Integer.parseInt(strArrSplit[1]);
        } catch (Exception e4) {
            return Double.NaN;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void introMenu() {
        double dOptDouble;
        LinearLayout linearLayout = panel("Intro timing").body;
        PlayerSheet.note(linearLayout, "Save an opening range for this title. Skip Intro appears only inside that range.");
        JSONObject jSONObjectIntroRange = introRange();
        final EditText[] editTextArr = new EditText[2];
        final int i3 = 0;
        while (i3 < 2) {
            PlayerSheet.heading(linearLayout, i3 == 0 ? "Start (m:ss)" : "End (m:ss)");
            EditText editText = new EditText(this.activity);
            editText.setSingleLine(true);
            editText.setTextColor(-1);
            if (jSONObjectIntroRange == null) {
                dOptDouble = i3 == 0 ? 0 : position();
            } else {
                dOptDouble = jSONObjectIntroRange.optDouble(i3 == 0 ? "start" : "end") * 1000.0d;
            }
            editText.setText(time((int) dOptDouble));
            linearLayout.addView(editText, new LinearLayout.LayoutParams(-1, dp(48)));
            linearLayout.addView(action("Use current position", new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda19
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m79lambda$introMenu$33$modnetmirrorOfflinePlayer(editTextArr, i3);
                }
            }));
            editTextArr[i3] = editText;
            i3++;
        }
        final CheckBox checkBox = new CheckBox(this.activity);
        checkBox.setText("Also use for this season");
        checkBox.setTextColor(-1);
        if (!this.introSeason.isEmpty()) {
            linearLayout.addView(checkBox);
        }
        final TextView textViewNote = PlayerSheet.note(linearLayout, "");
        linearLayout.addView(action("Save timing", new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m80lambda$introMenu$34$modnetmirrorOfflinePlayer(editTextArr, textViewNote, checkBox);
            }
        }));
        linearLayout.addView(action("Clear this title timing", new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m81lambda$introMenu$35$modnetmirrorOfflinePlayer();
            }
        }));
        if (this.introSeason.isEmpty()) {
            return;
        }
        linearLayout.addView(action("Clear season timing", new Runnable() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda22
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m82lambda$introMenu$36$modnetmirrorOfflinePlayer();
            }
        }));
    }

    /* JADX INFO: renamed from: lambda$introMenu$33$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m79lambda$introMenu$33$modnetmirrorOfflinePlayer(EditText[] editTextArr, int i3) {
        editTextArr[i3].setText(time(position()));
    }

    /* JADX INFO: renamed from: lambda$introMenu$34$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m80lambda$introMenu$34$modnetmirrorOfflinePlayer(EditText[] editTextArr, TextView textView, CheckBox checkBox) {
        double dIntroSeconds = introSeconds(editTextArr[0].getText().toString());
        double dIntroSeconds2 = introSeconds(editTextArr[1].getText().toString());
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("start", dIntroSeconds).put("end", dIntroSeconds2);
        } catch (Exception e4) {
        }
        if (this.introTitle.isEmpty() || IntroTimings.valid(jSONObject, ((double) duration()) / 1000.0d) == null) {
            textView.setText("Enter a valid range before the video ends (maximum 10 minutes).");
            return;
        }
        IntroTimings.save(this.activity, this.introTitle, dIntroSeconds, dIntroSeconds2, false);
        if (checkBox.isChecked() && !this.introSeason.isEmpty()) {
            IntroTimings.save(this.activity, this.introSeason, dIntroSeconds, dIntroSeconds2, false);
        }
        PlayerSheet.dismiss(this.activity);
        refreshIntro();
    }

    /* JADX INFO: renamed from: lambda$introMenu$35$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m81lambda$introMenu$35$modnetmirrorOfflinePlayer() {
        IntroTimings.save(this.activity, this.introTitle, 0.0d, 0.0d, true);
        PlayerSheet.dismiss(this.activity);
    }

    /* JADX INFO: renamed from: lambda$introMenu$36$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ void m82lambda$introMenu$36$modnetmirrorOfflinePlayer() {
        IntroTimings.save(this.activity, this.introSeason, 0.0d, 0.0d, true);
        PlayerSheet.dismiss(this.activity);
    }

    public void setDownloadInfo(String str, String str2) {
        setDownloadInfo(str, str2, "nf");
    }

    public void setDownloadInfo(String str, String str2, String str3) {
        if (str3 == null) {
            str3 = "nf";
        }
        this.provider = str3;
        refreshToolbar();
        if (str == null || str.isEmpty()) {
            str = "Original file";
        }
        this.downloadQuality = str;
        if (str2 == null) {
            str2 = "";
        }
        this.downloadAudio = str2;
    }

    public void preferAudio(String str, String str2) {
        if (str == null) {
            str = "";
        }
        this.preferredLanguage = str;
        if (str2 == null) {
            str2 = "";
        }
        this.preferredAudio = str2;
        if (this.prepared) {
            applyPreferredAudio();
        }
    }

    private void applyPreferredAudio() {
        String language;
        if (this.media != null) {
            if (this.preferredLanguage.isEmpty() && this.preferredAudio.isEmpty()) {
                return;
            }
            try {
                MediaPlayer.TrackInfo[] trackInfo = this.media.getTrackInfo();
                for (int i3 = 0; i3 < trackInfo.length; i3++) {
                    if (trackInfo[i3].getTrackType() == 2 && (language = trackInfo[i3].getLanguage()) != null && !language.equals("und")) {
                        Locale locale = new Locale(language);
                        String displayLanguage = locale.getDisplayLanguage(Locale.ENGLISH);
                        if ((!this.preferredLanguage.isEmpty() && (language.equalsIgnoreCase(this.preferredLanguage) || locale.getISO3Language().equalsIgnoreCase(this.preferredLanguage) || displayLanguage.equalsIgnoreCase(Locale.forLanguageTag(this.preferredLanguage.replace('_', '-')).getDisplayLanguage(Locale.ENGLISH)))) || (!this.preferredAudio.isEmpty() && displayLanguage.equalsIgnoreCase(this.preferredAudio))) {
                            this.media.selectTrack(i3);
                            return;
                        }
                    }
                }
            } catch (Exception e4) {
            }
        }
    }

    private void showLevel(boolean z3, int i3) {
        SideLevelBar.show(this.activity, z3, i3);
    }

    /* JADX INFO: renamed from: mod.netmirror.OfflinePlayer$3, reason: invalid class name */
    class AnonymousClass3 extends GestureDetector.SimpleOnGestureListener {
        AnonymousClass3() {
        }

        /* JADX INFO: renamed from: lambda$onSingleTapConfirmed$0$mod-netmirror-OfflinePlayer$3, reason: not valid java name */
        /* synthetic */ void m114lambda$onSingleTapConfirmed$0$modnetmirrorOfflinePlayer$3() {
            OfflinePlayer.this.controls.setVisibility(8);
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
        public boolean onDoubleTap(MotionEvent motionEvent) {
            if (OfflinePlayer.this.locked) {
                return true;
            }
            CinemaMotion.pulse(OfflinePlayer.this, motionEvent.getX(), motionEvent.getY());
            OfflinePlayer.this.skip(motionEvent.getX() < ((float) (OfflinePlayer.this.getWidth() / 2)) ? -10000 : 10000);
            return true;
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
        public boolean onDown(MotionEvent motionEvent) {
            return true;
        }

        @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
        public boolean onSingleTapConfirmed(MotionEvent motionEvent) {
            if (OfflinePlayer.this.locked) {
                OfflinePlayer.this.unlock.setVisibility(0);
                return true;
            }
            if (OfflinePlayer.this.controls.getVisibility() == 0) {
                OfflinePlayer.this.controls.animate().alpha(0.0f).setDuration(CinemaMotion.enabled(OfflinePlayer.this.activity) ? 160L : 0L).withEndAction(new Runnable() { // from class: mod.netmirror.OfflinePlayer$3$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m114lambda$onSingleTapConfirmed$0$modnetmirrorOfflinePlayer$3();
                    }
                });
            } else {
                OfflinePlayer.this.show();
            }
            return true;
        }
    }

    private void wireGestures(View view) {
        final float[] fArr = new float[2];
        final float[] fArr2 = new float[2];
        final boolean[] zArr = {false};
        final AudioManager audioManager = (AudioManager) this.activity.getSystemService("audio");
        final GestureDetector gestureDetector = new GestureDetector(this.activity, new AnonymousClass3());
        view.setOnTouchListener(new View.OnTouchListener() { // from class: mod.netmirror.OfflinePlayer$$ExternalSyntheticLambda0
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view2, MotionEvent motionEvent) {
                return this.f$0.m113lambda$wireGestures$37$modnetmirrorOfflinePlayer(gestureDetector, fArr, zArr, fArr2, audioManager, view2, motionEvent);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$wireGestures$37$mod-netmirror-OfflinePlayer, reason: not valid java name */
    /* synthetic */ boolean m113lambda$wireGestures$37$modnetmirrorOfflinePlayer(GestureDetector gestureDetector, float[] fArr, boolean[] zArr, float[] fArr2, AudioManager audioManager, View view, MotionEvent motionEvent) {
        if (this.locked) {
            return gestureDetector.onTouchEvent(motionEvent);
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            fArr[0] = motionEvent.getX();
            fArr[1] = motionEvent.getY();
            zArr[0] = false;
            fArr2[0] = audioManager.getStreamVolume(3);
            float f3 = this.activity.getWindow().getAttributes().screenBrightness;
            if (f3 < 0.0f) {
                try {
                    f3 = Settings.System.getInt(this.activity.getContentResolver(), "screen_brightness") / 255.0f;
                } catch (Exception e4) {
                    f3 = 0.5f;
                }
            }
            fArr2[1] = f3;
        } else if (actionMasked == 2) {
            float y3 = fArr[1] - motionEvent.getY();
            float x3 = motionEvent.getX() - fArr[0];
            if (Math.abs(y3) > dp(18) && Math.abs(y3) > Math.abs(x3) * 1.4f) {
                zArr[0] = true;
            }
            if (zArr[0]) {
                float fMax = (y3 / Math.max(1, getHeight())) * 1.5f;
                if (fArr[0] < getWidth() / 2.0f) {
                    float fMax2 = Math.max(0.03f, Math.min(1.0f, fArr2[1] + fMax));
                    WindowManager.LayoutParams attributes = this.activity.getWindow().getAttributes();
                    attributes.screenBrightness = fMax2;
                    this.activity.getWindow().setAttributes(attributes);
                    showLevel(true, Math.round(fMax2 * 100.0f));
                } else {
                    int streamMaxVolume = audioManager.getStreamMaxVolume(3);
                    float f4 = streamMaxVolume;
                    audioManager.setStreamVolume(3, Math.max(0, Math.min(streamMaxVolume, Math.round(fArr2[0] + (fMax * f4)))), 0);
                    showLevel(false, streamMaxVolume == 0 ? 0 : Math.round((audioManager.getStreamVolume(3) * 100.0f) / f4));
                }
                return true;
            }
        }
        if (!zArr[0] || (actionMasked != 1 && actionMasked != 3)) {
            return gestureDetector.onTouchEvent(motionEvent);
        }
        MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent.getDownTime(), motionEvent.getEventTime(), 3, motionEvent.getX(), motionEvent.getY(), 0);
        gestureDetector.onTouchEvent(motionEventObtain);
        motionEventObtain.recycle();
        return true;
    }

    static final class Icon extends View {

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        final Paint f9841p;
        String type;

        Icon(Context context, String str) {
            super(context);
            this.f9841p = new Paint(3);
            this.type = str;
            setFocusable(true);
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float fMin = Math.min(getWidth(), getHeight());
            float f3 = fMin / 64.0f;
            canvas.save();
            canvas.translate((getWidth() - fMin) / 2.0f, (getHeight() - fMin) / 2.0f);
            canvas.scale(f3, f3);
            this.f9841p.setColor(-1);
            this.f9841p.setStrokeWidth(2.5f);
            this.f9841p.setStyle(Paint.Style.STROKE);
            this.f9841p.setStrokeCap(Paint.Cap.ROUND);
            if (this.type.equals("previous") || this.type.equals("next")) {
                if (this.type.equals("previous")) {
                    canvas.scale(-1.0f, 1.0f, 32.0f, 32.0f);
                }
                canvas.drawLine(21.0f, 19.0f, 39.0f, 32.0f, this.f9841p);
                canvas.drawLine(39.0f, 32.0f, 21.0f, 45.0f, this.f9841p);
                canvas.drawLine(44.0f, 19.0f, 44.0f, 45.0f, this.f9841p);
            } else if (this.type.equals("back")) {
                canvas.drawLine(40.0f, 18.0f, 24.0f, 32.0f, this.f9841p);
                canvas.drawLine(24.0f, 32.0f, 40.0f, 46.0f, this.f9841p);
                canvas.drawLine(24.0f, 32.0f, 48.0f, 32.0f, this.f9841p);
            } else if (this.type.equals("play")) {
                this.f9841p.setStyle(Paint.Style.FILL);
                Path path = new Path();
                path.moveTo(25.0f, 17.0f);
                path.lineTo(25.0f, 47.0f);
                path.lineTo(48.0f, 32.0f);
                path.close();
                canvas.drawPath(path, this.f9841p);
            } else if (this.type.equals("pause")) {
                this.f9841p.setStyle(Paint.Style.FILL);
                canvas.drawRect(22.0f, 17.0f, 29.0f, 47.0f, this.f9841p);
                canvas.drawRect(36.0f, 17.0f, 43.0f, 47.0f, this.f9841p);
            }
            canvas.restore();
        }
    }
}
