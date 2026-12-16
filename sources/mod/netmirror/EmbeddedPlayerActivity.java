package mod.netmirror;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.drawable.GradientDrawable;
import android.media.AudioManager;
import android.media.session.MediaSession;
import android.media.session.PlaybackState;
import android.net.Uri;
import android.net.http.SslError;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Base64;
import android.view.DisplayCutout;
import android.view.GestureDetector;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.webkit.CookieManager;
import android.webkit.PermissionRequest;
import android.webkit.SslErrorHandler;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupMenu;
import android.widget.SeekBar;
import android.widget.TextView;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import org.chromium.support_lib_boundary.WebSettingsBoundaryInterface;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class EmbeddedPlayerActivity extends Activity {
    private boolean available;
    private LinearLayout bar;
    private LinearLayout bottom;
    private FrameLayout center;
    private TextView chooser;
    private volatile HttpURLConnection connection;
    private double duration;
    private TextView elapsed;
    private View full;
    private WebChromeClient.CustomViewCallback fullCallback;
    private volatile int generation;
    private TextView gestureHud;
    private GestureDetector gestures;
    private long lastMovingAt;
    private double lastPosition;
    private long lastProgressSave;
    private long lastSeekAttempt;
    private AudioManager mediaAudio;
    private MediaSession mediaSession;
    private TextView message;
    private String movieTitle;
    private boolean originalControls;
    private String page;
    private Glyph play;
    private TextView preview;
    private ImageView previewImage;
    private TextView remaining;
    private boolean resumeFailed;
    private FrameLayout root;
    private boolean screenLocked;
    private boolean scrubbing;
    private SeekBar seek;
    private int selected;
    private FrameLayout stage;
    private float startBrightness;
    private int startVolume;
    private boolean stopped;
    private long switchDeadline;
    private double switchDuration;
    private double switchPosition;
    private TextView title;
    private float touchX;
    private float touchY;
    private TextView unlock;
    private boolean verticalGesture;
    private WebView web;
    private final Handler main = new Handler(Looper.getMainLooper());
    private double previewRequested = -1.0d;
    private boolean previousPaused = true;
    private double lastMovingPosition = -1.0d;
    private final Runnable hideHud = new Runnable() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda10
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.m10lambda$new$0$modnetmirrorEmbeddedPlayerActivity();
        }
    };
    private List<String> players = Collections.emptyList();
    private boolean paused = true;
    private boolean chrome = true;
    private boolean resumePlaying = true;
    private final Runnable hide = new Runnable() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda11
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.m11lambda$new$1$modnetmirrorEmbeddedPlayerActivity();
        }
    };
    private final Runnable poll = new AnonymousClass1();
    private final Runnable previewRequest = new Runnable() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda12
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.m14lambda$new$27$modnetmirrorEmbeddedPlayerActivity();
        }
    };

    /* JADX INFO: renamed from: lambda$new$0$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m10lambda$new$0$modnetmirrorEmbeddedPlayerActivity() {
        if (this.gestureHud != null) {
            this.gestureHud.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: mod.netmirror.EmbeddedPlayerActivity$1, reason: invalid class name */
    class AnonymousClass1 implements Runnable {
        AnonymousClass1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            final WebView webView = EmbeddedPlayerActivity.this.web;
            if (webView == null || EmbeddedPlayerActivity.this.stopped) {
                return;
            }
            if (EmbeddedPlayerUrls.allowed(webView.getUrl())) {
                webView.evaluateJavascript("window.drtEmbedControls?JSON.stringify(window.drtEmbedControls.state()):'{}'", new ValueCallback() { // from class: mod.netmirror.EmbeddedPlayerActivity$1$$ExternalSyntheticLambda0
                    @Override // android.webkit.ValueCallback
                    public final void onReceiveValue(Object obj) {
                        this.f$0.m39lambda$run$0$modnetmirrorEmbeddedPlayerActivity$1(webView, (String) obj);
                    }
                });
            }
            EmbeddedPlayerActivity.this.updateMediaSession();
            PlayerPip.prepare(EmbeddedPlayerActivity.this, EmbeddedPlayerActivity.this.available && !EmbeddedPlayerActivity.this.paused);
            EmbeddedPlayerActivity.this.main.postDelayed(this, 750L);
        }

        /* JADX INFO: renamed from: lambda$run$0$mod-netmirror-EmbeddedPlayerActivity$1, reason: not valid java name */
        /* synthetic */ void m39lambda$run$0$modnetmirrorEmbeddedPlayerActivity$1(WebView webView, String str) {
            if (EmbeddedPlayerActivity.this.web != webView || EmbeddedPlayerActivity.this.stopped) {
                return;
            }
            try {
                JSONObject jSONObject = new JSONObject(new JSONArray("[" + str + "]").getString(0));
                boolean z3 = EmbeddedPlayerActivity.this.available;
                EmbeddedPlayerActivity.this.available = jSONObject.optBoolean("available");
                EmbeddedPlayerActivity.this.paused = jSONObject.optBoolean("paused", true);
                EmbeddedPlayerActivity.this.duration = jSONObject.optDouble("duration", 0.0d);
                if (!Double.isFinite(EmbeddedPlayerActivity.this.duration) || EmbeddedPlayerActivity.this.duration <= 0.0d || EmbeddedPlayerActivity.this.duration > 604800.0d) {
                    EmbeddedPlayerActivity.this.available = false;
                    EmbeddedPlayerActivity.this.duration = 0.0d;
                }
                EmbeddedPlayerActivity.this.center.setVisibility((!EmbeddedPlayerActivity.this.available || !EmbeddedPlayerActivity.this.chrome || EmbeddedPlayerActivity.this.screenLocked || PlayerPip.active(EmbeddedPlayerActivity.this)) ? 8 : 0);
                EmbeddedPlayerActivity.this.bottom.setVisibility((!EmbeddedPlayerActivity.this.available || !EmbeddedPlayerActivity.this.chrome || EmbeddedPlayerActivity.this.screenLocked || PlayerPip.active(EmbeddedPlayerActivity.this)) ? 8 : 0);
                if (EmbeddedPlayerActivity.this.available) {
                    EmbeddedPlayerActivity.this.message.setVisibility(8);
                    String str2 = "play";
                    EmbeddedPlayerActivity.this.play.icon = EmbeddedPlayerActivity.this.paused ? "play" : "pause";
                    EmbeddedPlayerActivity.this.play.invalidate();
                    double dOptDouble = jSONObject.optDouble("position", 0.0d);
                    if (!Double.isFinite(dOptDouble)) {
                        dOptDouble = 0.0d;
                    }
                    EmbeddedPlayerActivity.this.lastPosition = dOptDouble;
                    if (!EmbeddedPlayerActivity.this.paused && !EmbeddedPlayerActivity.this.scrubbing) {
                        long jElapsedRealtime = SystemClock.elapsedRealtime();
                        if (EmbeddedPlayerActivity.this.lastMovingPosition < 0.0d || Math.abs(dOptDouble - EmbeddedPlayerActivity.this.lastMovingPosition) > 0.4d) {
                            EmbeddedPlayerActivity.this.lastMovingPosition = dOptDouble;
                            EmbeddedPlayerActivity.this.lastMovingAt = jElapsedRealtime;
                        } else if (EmbeddedPlayerActivity.this.lastMovingAt > 0 && jElapsedRealtime - EmbeddedPlayerActivity.this.lastMovingAt > 15000) {
                            EmbeddedPlayerActivity.this.lastMovingAt = jElapsedRealtime;
                            EmbeddedPlayerActivity.this.status("Playback has stalled. Open Options to continue in another player.");
                        }
                    }
                    if (EmbeddedPlayerActivity.this.switchPosition <= 0.0d) {
                        if (!EmbeddedPlayerActivity.this.resumeFailed) {
                            EmbeddedPlayerActivity.this.saveProgress(false);
                        }
                    } else {
                        long jElapsedRealtime2 = SystemClock.elapsedRealtime();
                        if (EmbeddedPlayerActivity.this.switchDeadline == 0) {
                            EmbeddedPlayerActivity.this.switchDeadline = 45000 + jElapsedRealtime2;
                        }
                        if (Math.abs(dOptDouble - EmbeddedPlayerActivity.this.switchPosition) < 2.0d) {
                            EmbeddedPlayerActivity.this.switchPosition = 0.0d;
                            EmbeddedPlayerActivity.this.resumeFailed = false;
                            EmbeddedPlayerActivity embeddedPlayerActivity = EmbeddedPlayerActivity.this;
                            if (!EmbeddedPlayerActivity.this.resumePlaying) {
                                str2 = "pause";
                            }
                            embeddedPlayerActivity.command(str2, 0.0d);
                            EmbeddedPlayerActivity.this.saveProgress(true);
                        } else if (jElapsedRealtime2 >= EmbeddedPlayerActivity.this.switchDeadline) {
                            EmbeddedPlayerActivity.this.resumeFailed = true;
                            EmbeddedPlayerActivity.this.switchPosition = 0.0d;
                            EmbeddedPlayerActivity.this.status("This player could not resume the saved time. Try the other player, or seek to a new position.");
                        } else if (EmbeddedPlayerActivity.this.switchPosition < EmbeddedPlayerActivity.this.duration - 1.0d && jElapsedRealtime2 - EmbeddedPlayerActivity.this.lastSeekAttempt >= 1500) {
                            EmbeddedPlayerActivity.this.lastSeekAttempt = jElapsedRealtime2;
                            EmbeddedPlayerActivity.this.command("seek", EmbeddedPlayerActivity.this.switchPosition);
                        }
                    }
                    if (!EmbeddedPlayerActivity.this.scrubbing) {
                        EmbeddedPlayerActivity.this.seek.setProgress((int) Math.max(0.0d, Math.min(1000.0d, (dOptDouble / EmbeddedPlayerActivity.this.duration) * 1000.0d)));
                        EmbeddedPlayerActivity.this.elapsed.setText(EmbeddedPlayerActivity.clock(dOptDouble));
                        EmbeddedPlayerActivity.this.remaining.setText("−" + EmbeddedPlayerActivity.clock(Math.max(0.0d, EmbeddedPlayerActivity.this.duration - dOptDouble)));
                    }
                    if (!z3) {
                        EmbeddedPlayerActivity.this.setChrome(true);
                        EmbeddedPlayerActivity.this.scheduleHide();
                    }
                    if (EmbeddedPlayerActivity.this.paused) {
                        EmbeddedPlayerActivity.this.main.removeCallbacks(EmbeddedPlayerActivity.this.hide);
                        if (!EmbeddedPlayerActivity.this.previousPaused) {
                            EmbeddedPlayerActivity.this.setChrome(true);
                        }
                    }
                    EmbeddedPlayerActivity.this.previousPaused = EmbeddedPlayerActivity.this.paused;
                    return;
                }
                if (z3) {
                    EmbeddedPlayerActivity.this.setChrome(true);
                }
            } catch (Exception e4) {
            }
        }
    }

    /* JADX INFO: renamed from: lambda$new$1$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m11lambda$new$1$modnetmirrorEmbeddedPlayerActivity() {
        if (!this.available || this.paused) {
            return;
        }
        setChrome(false);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.page = getIntent().getStringExtra("page");
        if (this.page != null && TamilGunSearch.page(this.page)) {
            this.movieTitle = getIntent().getStringExtra("title");
            if (this.movieTitle == null || this.movieTitle.trim().isEmpty()) {
                this.movieTitle = "DRT player";
            }
            this.movieTitle = this.movieTitle.substring(0, Math.min(160, this.movieTitle.length()));
            SharedPreferences sharedPreferences = getSharedPreferences("drt-embed-progress", 0);
            String strProgressKey = progressKey();
            this.selected = bundle == null ? sharedPreferences.getInt(strProgressKey + ".player", 0) : bundle.getInt("selected", 0);
            this.switchPosition = Double.longBitsToDouble(sharedPreferences.getLong(strProgressKey + ".position", 0L));
            this.switchDuration = Double.longBitsToDouble(sharedPreferences.getLong(strProgressKey + ".duration", 0L));
            if (!Double.isFinite(this.switchPosition) || this.switchPosition < 0.0d) {
                this.switchPosition = 0.0d;
            }
            this.resumePlaying = sharedPreferences.getBoolean(strProgressKey + ".playing", true);
            setRequestedOrientation(6);
            getWindow().addFlags(128);
            getWindow().getDecorView().setSystemUiVisibility(5894);
            this.root = new FrameLayout(this);
            this.root.setBackgroundColor(-16777216);
            this.stage = new FrameLayout(this);
            this.root.addView(this.stage, new FrameLayout.LayoutParams(-1, -1));
            this.bar = new LinearLayout(this);
            this.bar.setGravity(16);
            this.bar.setPadding(dp(16), 0, dp(16), 0);
            this.bar.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-436207616, 0}));
            this.root.addView(this.bar, new FrameLayout.LayoutParams(-1, dp(72), 48));
            TextView textViewText = text("‹", 36);
            textViewText.setGravity(17);
            textViewText.setContentDescription("Back");
            this.bar.addView(textViewText, new LinearLayout.LayoutParams(dp(48), dp(48)));
            textViewText.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda18
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m19lambda$onCreate$2$modnetmirrorEmbeddedPlayerActivity(view);
                }
            });
            this.title = text(this.movieTitle, 16);
            this.title.setSingleLine(true);
            this.title.setEllipsize(TextUtils.TruncateAt.END);
            this.bar.addView(this.title, new LinearLayout.LayoutParams(0, -2, 1.0f));
            this.chooser = text("Finding players…", 14);
            this.chooser.setGravity(17);
            this.chooser.setPadding(dp(12), 0, dp(12), 0);
            this.chooser.setContentDescription("Choose video player");
            this.chooser.setEnabled(false);
            this.bar.addView(this.chooser, new LinearLayout.LayoutParams(-2, dp(48)));
            this.chooser.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda21
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m20lambda$onCreate$3$modnetmirrorEmbeddedPlayerActivity(view);
                }
            });
            addGlyph(this.bar, "settings", "Switch between DRT and website controls", new Runnable() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda22
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m21lambda$onCreate$4$modnetmirrorEmbeddedPlayerActivity();
                }
            }, 48);
            TextView textViewText2 = text("Options", 14);
            textViewText2.setGravity(17);
            textViewText2.setPadding(dp(8), 0, dp(8), 0);
            this.bar.addView(textViewText2, new LinearLayout.LayoutParams(-2, dp(48)));
            textViewText2.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda23
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m22lambda$onCreate$5$modnetmirrorEmbeddedPlayerActivity(view);
                }
            });
            addGlyph(this.bar, "retry", "Reload player", new Runnable() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda24
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m23lambda$onCreate$6$modnetmirrorEmbeddedPlayerActivity();
                }
            }, 48);
            this.center = new FrameLayout(this);
            LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setGravity(17);
            this.center.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
            addGlyph(linearLayout, "rewind", "Back 10 seconds", new Runnable() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda25
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m24lambda$onCreate$7$modnetmirrorEmbeddedPlayerActivity();
                }
            }, 88);
            this.play = addGlyph(linearLayout, "play", "Play or pause", new Runnable() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda26
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m25lambda$onCreate$8$modnetmirrorEmbeddedPlayerActivity();
                }
            }, 112);
            addGlyph(linearLayout, "forward", "Forward 10 seconds", new Runnable() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda27
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m26lambda$onCreate$9$modnetmirrorEmbeddedPlayerActivity();
                }
            }, 88);
            this.root.addView(this.center, new FrameLayout.LayoutParams(-1, dp(100), 17));
            this.center.setVisibility(8);
            this.bottom = new LinearLayout(this);
            this.bottom.setOrientation(1);
            this.bottom.setPadding(dp(24), dp(20), dp(24), dp(12));
            this.bottom.setBackground(new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP, new int[]{-587202560, 0}));
            LinearLayout linearLayout2 = new LinearLayout(this);
            linearLayout2.setGravity(16);
            this.elapsed = text("0:00", 12);
            this.remaining = text("0:00", 12);
            this.elapsed.setGravity(17);
            this.remaining.setGravity(17);
            linearLayout2.addView(this.elapsed, new LinearLayout.LayoutParams(dp(56), -2));
            this.seek = new SeekBar(this);
            this.seek.setMax(1000);
            this.seek.setProgressTintList(ColorStateList.valueOf(-1767148));
            this.seek.setThumbTintList(ColorStateList.valueOf(-1767148));
            linearLayout2.addView(this.seek, new LinearLayout.LayoutParams(0, dp(48), 1.0f));
            linearLayout2.addView(this.remaining, new LinearLayout.LayoutParams(dp(56), -2));
            this.bottom.addView(linearLayout2);
            this.seek.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: mod.netmirror.EmbeddedPlayerActivity.2
                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onProgressChanged(SeekBar seekBar, int i3, boolean z3) {
                    if (z3) {
                        double d4 = i3;
                        EmbeddedPlayerActivity.this.elapsed.setText(EmbeddedPlayerActivity.clock((EmbeddedPlayerActivity.this.duration * d4) / 1000.0d));
                        EmbeddedPlayerActivity.this.remaining.setText("−" + EmbeddedPlayerActivity.clock(EmbeddedPlayerActivity.this.duration * (1.0d - (d4 / 1000.0d))));
                        EmbeddedPlayerActivity.this.preview.setText("Seek to " + EmbeddedPlayerActivity.clock((EmbeddedPlayerActivity.this.duration * d4) / 1000.0d));
                        EmbeddedPlayerActivity.this.requestPreview((EmbeddedPlayerActivity.this.duration * d4) / 1000.0d);
                    }
                }

                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onStartTrackingTouch(SeekBar seekBar) {
                    EmbeddedPlayerActivity.this.scrubbing = true;
                    EmbeddedPlayerActivity.this.main.removeCallbacks(EmbeddedPlayerActivity.this.hide);
                    EmbeddedPlayerActivity.this.preview.setVisibility(0);
                }

                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onStopTrackingTouch(SeekBar seekBar) {
                    EmbeddedPlayerActivity.this.switchPosition = 0.0d;
                    EmbeddedPlayerActivity.this.resumeFailed = false;
                    EmbeddedPlayerActivity.this.command("seek", (EmbeddedPlayerActivity.this.duration * ((double) seekBar.getProgress())) / 1000.0d);
                    EmbeddedPlayerActivity.this.scrubbing = false;
                    EmbeddedPlayerActivity.this.preview.setVisibility(8);
                    EmbeddedPlayerActivity.this.previewImage.setVisibility(8);
                    EmbeddedPlayerActivity.this.scheduleHide();
                }
            });
            TextView textViewText3 = text("↓  Download", 14);
            textViewText3.setGravity(17);
            textViewText3.setContentDescription("Download this video");
            textViewText3.setMinimumHeight(dp(44));
            textViewText3.setPadding(dp(16), 0, dp(16), 0);
            LinearLayout linearLayout3 = new LinearLayout(this);
            linearLayout3.setGravity(8388613);
            linearLayout3.addView(textViewText3, new LinearLayout.LayoutParams(-2, dp(44)));
            TextView textViewText4 = text("Cast", 14);
            textViewText4.setPadding(dp(16), 0, dp(16), 0);
            textViewText4.setGravity(17);
            linearLayout3.addView(textViewText4, new LinearLayout.LayoutParams(-2, dp(44)));
            textViewText4.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda28
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m15lambda$onCreate$10$modnetmirrorEmbeddedPlayerActivity(view);
                }
            });
            this.bottom.addView(linearLayout3);
            textViewText3.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda29
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m16lambda$onCreate$11$modnetmirrorEmbeddedPlayerActivity(view);
                }
            });
            this.root.addView(this.bottom, new FrameLayout.LayoutParams(-1, -2, 80));
            this.bottom.setVisibility(8);
            this.preview = text("", 13);
            this.preview.setGravity(17);
            this.preview.setPadding(dp(12), dp(8), dp(12), dp(8));
            this.preview.setBackgroundColor(-871296751);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 81);
            layoutParams.bottomMargin = dp(110);
            this.root.addView(this.preview, layoutParams);
            this.preview.setVisibility(8);
            this.previewImage = new ImageView(this);
            this.previewImage.setScaleType(ImageView.ScaleType.CENTER_CROP);
            this.previewImage.setBackgroundColor(-16777216);
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(dp(160), dp(90), 81);
            layoutParams2.bottomMargin = dp(145);
            this.root.addView(this.previewImage, layoutParams2);
            this.previewImage.setVisibility(8);
            this.unlock = text("Unlock", 14);
            this.unlock.setGravity(17);
            this.unlock.setPadding(dp(16), 0, dp(16), 0);
            this.unlock.setBackgroundColor(-1155390942);
            FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(-2, dp(48), 8388661);
            layoutParams3.topMargin = dp(12);
            layoutParams3.rightMargin = dp(12);
            this.root.addView(this.unlock, layoutParams3);
            this.unlock.setVisibility(8);
            this.unlock.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda19
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m17lambda$onCreate$12$modnetmirrorEmbeddedPlayerActivity(view);
                }
            });
            this.gestureHud = text("", 15);
            this.gestureHud.setGravity(17);
            this.gestureHud.setPadding(dp(16), dp(10), dp(16), dp(10));
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(-870836200);
            gradientDrawable.setCornerRadius(dp(10));
            this.gestureHud.setBackground(gradientDrawable);
            FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(-2, -2, 49);
            layoutParams4.topMargin = dp(84);
            this.root.addView(this.gestureHud, layoutParams4);
            this.gestureHud.setVisibility(8);
            this.mediaAudio = (AudioManager) getSystemService("audio");
            this.gestures = new GestureDetector(this, new GestureDetector.SimpleOnGestureListener() { // from class: mod.netmirror.EmbeddedPlayerActivity.3
                @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
                public boolean onDown(MotionEvent motionEvent) {
                    EmbeddedPlayerActivity.this.touchX = motionEvent.getX();
                    EmbeddedPlayerActivity.this.touchY = motionEvent.getY();
                    EmbeddedPlayerActivity.this.verticalGesture = false;
                    EmbeddedPlayerActivity.this.startBrightness = EmbeddedPlayerActivity.this.getWindow().getAttributes().screenBrightness;
                    if (EmbeddedPlayerActivity.this.startBrightness < 0.0f) {
                        try {
                            EmbeddedPlayerActivity.this.startBrightness = Settings.System.getInt(EmbeddedPlayerActivity.this.getContentResolver(), "screen_brightness") / 255.0f;
                        } catch (Exception e4) {
                            EmbeddedPlayerActivity.this.startBrightness = 0.5f;
                        }
                    }
                    EmbeddedPlayerActivity.this.startVolume = EmbeddedPlayerActivity.this.mediaAudio != null ? EmbeddedPlayerActivity.this.mediaAudio.getStreamVolume(3) : 0;
                    return true;
                }

                @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
                public boolean onSingleTapConfirmed(MotionEvent motionEvent) {
                    if (!EmbeddedPlayerActivity.this.verticalGesture && !EmbeddedPlayerActivity.this.screenLocked) {
                        EmbeddedPlayerActivity.this.setChrome(!EmbeddedPlayerActivity.this.chrome);
                        EmbeddedPlayerActivity.this.scheduleHide();
                    }
                    return true;
                }

                @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
                public boolean onDoubleTap(MotionEvent motionEvent) {
                    if (EmbeddedPlayerActivity.this.screenLocked) {
                        return true;
                    }
                    double d4 = motionEvent.getX() < ((float) EmbeddedPlayerActivity.this.web.getWidth()) / 2.0f ? -10.0d : 10.0d;
                    EmbeddedPlayerActivity.this.command("skip", d4);
                    EmbeddedPlayerActivity.this.hud(d4 < 0.0d ? "Back 10 seconds" : "Forward 10 seconds");
                    return true;
                }

                @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
                public boolean onScroll(MotionEvent motionEvent, MotionEvent motionEvent2, float f3, float f4) {
                    if (EmbeddedPlayerActivity.this.screenLocked || motionEvent == null || motionEvent2 == null || EmbeddedPlayerActivity.this.web == null) {
                        return false;
                    }
                    float y3 = EmbeddedPlayerActivity.this.touchY - motionEvent2.getY();
                    if (!EmbeddedPlayerActivity.this.verticalGesture && (Math.abs(y3) < EmbeddedPlayerActivity.this.dp(20) || Math.abs(y3) < Math.abs(EmbeddedPlayerActivity.this.touchX - motionEvent2.getX()) * 1.4f)) {
                        return true;
                    }
                    EmbeddedPlayerActivity.this.verticalGesture = true;
                    float fMax = y3 / Math.max(EmbeddedPlayerActivity.this.dp(160), EmbeddedPlayerActivity.this.web.getHeight() * 0.7f);
                    if (EmbeddedPlayerActivity.this.touchX < EmbeddedPlayerActivity.this.web.getWidth() / 2.0f) {
                        float fMax2 = Math.max(0.03f, Math.min(1.0f, EmbeddedPlayerActivity.this.startBrightness + fMax));
                        WindowManager.LayoutParams attributes = EmbeddedPlayerActivity.this.getWindow().getAttributes();
                        attributes.screenBrightness = fMax2;
                        EmbeddedPlayerActivity.this.getWindow().setAttributes(attributes);
                        SideLevelBar.show(EmbeddedPlayerActivity.this, true, Math.round(fMax2 * 100.0f));
                    } else if (EmbeddedPlayerActivity.this.mediaAudio != null) {
                        try {
                            int streamMaxVolume = EmbeddedPlayerActivity.this.mediaAudio.getStreamMaxVolume(3);
                            float f5 = streamMaxVolume;
                            int iMax = Math.max(0, Math.min(streamMaxVolume, Math.round(EmbeddedPlayerActivity.this.startVolume + (fMax * f5))));
                            EmbeddedPlayerActivity.this.mediaAudio.setStreamVolume(3, iMax, 0);
                            SideLevelBar.show(EmbeddedPlayerActivity.this, false, streamMaxVolume == 0 ? 0 : Math.round((iMax * 100.0f) / f5));
                        } catch (SecurityException e4) {
                            EmbeddedPlayerActivity.this.hud("Use the device volume buttons");
                        }
                    }
                    return true;
                }
            });
            this.message = text("", 13);
            this.message.setGravity(17);
            this.message.setPadding(dp(24), dp(12), dp(24), dp(12));
            this.message.setBackgroundColor(-1342177280);
            FrameLayout.LayoutParams layoutParams5 = new FrameLayout.LayoutParams(-1, -2, 80);
            layoutParams5.bottomMargin = dp(8);
            this.root.addView(this.message, layoutParams5);
            this.root.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda20
                @Override // android.view.View.OnApplyWindowInsetsListener
                public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                    return this.f$0.m18lambda$onCreate$13$modnetmirrorEmbeddedPlayerActivity(view, windowInsets);
                }
            });
            setContentView(this.root);
            initMediaSession();
            m23lambda$onCreate$6$modnetmirrorEmbeddedPlayerActivity();
            return;
        }
        finish();
    }

    /* JADX INFO: renamed from: lambda$onCreate$2$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m19lambda$onCreate$2$modnetmirrorEmbeddedPlayerActivity(View view) {
        onBackPressed();
    }

    /* JADX INFO: renamed from: lambda$onCreate$3$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m20lambda$onCreate$3$modnetmirrorEmbeddedPlayerActivity(View view) {
        showPlayers();
    }

    /* JADX INFO: renamed from: lambda$onCreate$4$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m21lambda$onCreate$4$modnetmirrorEmbeddedPlayerActivity() {
        if (this.web != null) {
            this.originalControls = !this.originalControls;
            command("native", this.originalControls ? 0.0d : 1.0d);
            status(this.originalControls ? "Website controls enabled. Tap the options icon again for DRT controls." : "DRT controls enabled.");
        }
    }

    /* JADX INFO: renamed from: lambda$onCreate$5$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m22lambda$onCreate$5$modnetmirrorEmbeddedPlayerActivity(View view) {
        showOptions();
    }

    /* JADX INFO: renamed from: lambda$onCreate$7$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m24lambda$onCreate$7$modnetmirrorEmbeddedPlayerActivity() {
        command("skip", -10.0d);
    }

    /* JADX INFO: renamed from: lambda$onCreate$8$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m25lambda$onCreate$8$modnetmirrorEmbeddedPlayerActivity() {
        command("toggle", 0.0d);
    }

    /* JADX INFO: renamed from: lambda$onCreate$9$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m26lambda$onCreate$9$modnetmirrorEmbeddedPlayerActivity() {
        command("skip", 10.0d);
    }

    /* JADX INFO: renamed from: lambda$onCreate$10$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m15lambda$onCreate$10$modnetmirrorEmbeddedPlayerActivity(View view) {
        CastMenu.open(this);
    }

    /* JADX INFO: renamed from: lambda$onCreate$11$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m16lambda$onCreate$11$modnetmirrorEmbeddedPlayerActivity(View view) {
        download();
    }

    /* JADX INFO: renamed from: lambda$onCreate$12$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m17lambda$onCreate$12$modnetmirrorEmbeddedPlayerActivity(View view) {
        setLocked(false);
    }

    /* JADX INFO: renamed from: lambda$onCreate$13$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ WindowInsets m18lambda$onCreate$13$modnetmirrorEmbeddedPlayerActivity(View view, WindowInsets windowInsets) {
        DisplayCutout displayCutout;
        if (Build.VERSION.SDK_INT >= 28 && (displayCutout = windowInsets.getDisplayCutout()) != null) {
            this.root.setPadding(displayCutout.getSafeInsetLeft(), displayCutout.getSafeInsetTop(), displayCutout.getSafeInsetRight(), displayCutout.getSafeInsetBottom());
        }
        return windowInsets;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(int i3) {
        return Math.round(i3 * getResources().getDisplayMetrics().density);
    }

    private TextView text(String str, int i3) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextColor(-1);
        textView.setTextSize(i3);
        return textView;
    }

    private Glyph addGlyph(LinearLayout linearLayout, String str, String str2, final Runnable runnable, int i3) {
        Glyph glyph = new Glyph(str);
        glyph.setContentDescription(str2);
        glyph.setFocusable(true);
        glyph.setClickable(true);
        linearLayout.addView(glyph, new LinearLayout.LayoutParams(dp(i3), dp(i3 > 48 ? 88 : 48)));
        glyph.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m8lambda$addGlyph$14$modnetmirrorEmbeddedPlayerActivity(runnable, view);
            }
        });
        return glyph;
    }

    /* JADX INFO: renamed from: lambda$addGlyph$14$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m8lambda$addGlyph$14$modnetmirrorEmbeddedPlayerActivity(Runnable runnable, View view) {
        runnable.run();
        scheduleHide();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hud(String str) {
        this.gestureHud.setText(str);
        this.gestureHud.setVisibility(0);
        this.gestureHud.bringToFront();
        this.main.removeCallbacks(this.hideHud);
        this.main.postDelayed(this.hideHud, 1000L);
    }

    private void download() {
        final WebView webView = this.web;
        if (webView == null || !EmbeddedPlayerUrls.allowed(webView.getUrl())) {
            return;
        }
        webView.evaluateJavascript("window.drtEmbedControls?window.drtEmbedControls.download():''", new ValueCallback() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda14
            @Override // android.webkit.ValueCallback
            public final void onReceiveValue(Object obj) {
                this.f$0.m9lambda$download$15$modnetmirrorEmbeddedPlayerActivity(webView, (String) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$download$15$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m9lambda$download$15$modnetmirrorEmbeddedPlayerActivity(WebView webView, String str) {
        if (this.web != webView || isFinishing()) {
            return;
        }
        try {
            String string = new JSONArray("[" + str + "]").getString(0);
            if (!DownloadFile.supported(string)) {
                new AlertDialog.Builder(this).setTitle("Download unavailable").setMessage("This player has not provided a downloadable MP4 or WebM file. Try the other player; streaming and protected videos may not support offline downloads.").setPositiveButton("OK", (DialogInterface.OnClickListener) null).show();
            } else {
                startActivity(new Intent(this, (Class<?>) DownloadOptionsActivity.class).putExtra("download", new JSONObject().put("url", string).put("format", "file").put("title", this.movieTitle).put("provider", "tg").put("page", this.page).put("episodeKey", "tg:" + this.page).put("referer", webView.getUrl()).put("agent", webView.getSettings().getUserAgentString()).toString()));
            }
        } catch (Exception e4) {
            status("Cannot prepare this download. Try the other player.");
        }
    }

    private String progressKey() {
        return Uri.parse(this.page).getPath();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void saveProgress(boolean z3) {
        if (this.page == null || !this.available || this.switchPosition > 0.0d || this.resumeFailed || !Double.isFinite(this.lastPosition) || !Double.isFinite(this.duration) || this.duration <= 0.0d) {
            return;
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (z3 || jElapsedRealtime - this.lastProgressSave >= 5000) {
            this.lastProgressSave = jElapsedRealtime;
            SharedPreferences.Editor editorEdit = getSharedPreferences("drt-embed-progress", 0).edit();
            String strProgressKey = progressKey();
            if (this.lastPosition >= this.duration - 2.0d) {
                editorEdit.remove(strProgressKey + ".position").remove(strProgressKey + ".duration");
            } else if (this.lastPosition >= 1.0d) {
                editorEdit.putLong(strProgressKey + ".position", Double.doubleToLongBits(this.lastPosition)).putLong(strProgressKey + ".duration", Double.doubleToLongBits(this.duration));
            }
            editorEdit.putInt(strProgressKey + ".player", this.selected).putBoolean(strProgressKey + ".playing", !this.paused).apply();
        }
    }

    private void captureResume() {
        if (this.resumeFailed) {
            SharedPreferences sharedPreferences = getSharedPreferences("drt-embed-progress", 0);
            this.switchPosition = Double.longBitsToDouble(sharedPreferences.getLong(progressKey() + ".position", 0L));
            this.resumePlaying = sharedPreferences.getBoolean(progressKey() + ".playing", true);
        }
        if (this.available) {
            if (this.switchPosition <= 0.0d && !this.resumeFailed) {
                saveProgress(true);
                this.switchPosition = this.lastPosition < this.duration - 2.0d ? this.lastPosition : 0.0d;
                this.switchDuration = this.duration;
                this.resumePlaying = !this.paused;
            }
        }
        this.switchDeadline = 0L;
        this.lastSeekAttempt = 0L;
    }

    private void showPlayers() {
        if (this.players.isEmpty()) {
            return;
        }
        this.main.removeCallbacks(this.hide);
        PopupMenu popupMenu = new PopupMenu(this, this.chooser);
        int i3 = 0;
        while (true) {
            boolean z3 = true;
            if (i3 >= this.players.size()) {
                popupMenu.getMenu().setGroupCheckable(0, true, true);
                popupMenu.setOnMenuItemClickListener(new PopupMenu.OnMenuItemClickListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda3
                    @Override // android.widget.PopupMenu.OnMenuItemClickListener
                    public final boolean onMenuItemClick(MenuItem menuItem) {
                        return this.f$0.m35lambda$showPlayers$16$modnetmirrorEmbeddedPlayerActivity(menuItem);
                    }
                });
                popupMenu.setOnDismissListener(new PopupMenu.OnDismissListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda4
                    @Override // android.widget.PopupMenu.OnDismissListener
                    public final void onDismiss(PopupMenu popupMenu2) {
                        this.f$0.m36lambda$showPlayers$17$modnetmirrorEmbeddedPlayerActivity(popupMenu2);
                    }
                });
                popupMenu.show();
                return;
            }
            int i4 = i3 + 1;
            MenuItem checkable = popupMenu.getMenu().add(0, i3, i3, "Player " + i4).setCheckable(true);
            if (i3 != this.selected) {
                z3 = false;
            }
            checkable.setChecked(z3);
            i3 = i4;
        }
    }

    /* JADX INFO: renamed from: lambda$showPlayers$16$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ boolean m35lambda$showPlayers$16$modnetmirrorEmbeddedPlayerActivity(MenuItem menuItem) {
        if (menuItem.getItemId() != this.selected) {
            captureResume();
            select(menuItem.getItemId());
            return true;
        }
        return true;
    }

    /* JADX INFO: renamed from: lambda$showPlayers$17$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m36lambda$showPlayers$17$modnetmirrorEmbeddedPlayerActivity(PopupMenu popupMenu) {
        scheduleHide();
    }

    private void showOptions() {
        if (this.screenLocked || this.web == null) {
            return;
        }
        this.main.removeCallbacks(this.hide);
        final WebView webView = this.web;
        webView.evaluateJavascript("window.drtEmbedControls?JSON.stringify(window.drtEmbedControls.features()):'{}'", new ValueCallback() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda7
            @Override // android.webkit.ValueCallback
            public final void onReceiveValue(Object obj) {
                this.f$0.m34lambda$showOptions$20$modnetmirrorEmbeddedPlayerActivity(webView, (String) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$showOptions$20$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m34lambda$showOptions$20$modnetmirrorEmbeddedPlayerActivity(WebView webView, String str) {
        if (this.web != webView || isFinishing()) {
            return;
        }
        try {
            final JSONObject jSONObject = new JSONObject(new JSONArray("[" + str + "]").getString(0));
            new AlertDialog.Builder(this).setTitle("Player options").setItems(new String[]{"Playback speed", jSONObject.optString("fit", "fit").equals("fill") ? "Screen fit" : "Fill screen", "Lock screen", "Save scene bookmark", "Scene bookmarks", "Player health", "Continue in Player " + (this.selected == 0 ? 2 : 1), "Audio & subtitles", "Website controls"}, new DialogInterface.OnClickListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda8
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i3) {
                    this.f$0.m32lambda$showOptions$18$modnetmirrorEmbeddedPlayerActivity(jSONObject, dialogInterface, i3);
                }
            }).setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda9
                @Override // android.content.DialogInterface.OnDismissListener
                public final void onDismiss(DialogInterface dialogInterface) {
                    this.f$0.m33lambda$showOptions$19$modnetmirrorEmbeddedPlayerActivity(dialogInterface);
                }
            }).show();
        } catch (Exception e4) {
            status("Player options are temporarily unavailable.");
        }
    }

    /* JADX INFO: renamed from: lambda$showOptions$18$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m32lambda$showOptions$18$modnetmirrorEmbeddedPlayerActivity(JSONObject jSONObject, DialogInterface dialogInterface, int i3) {
        switch (i3) {
            case WebSettingsBoundaryInterface.ForceDarkBehavior.FORCE_DARK_ONLY /* 0 */:
                showSpeeds();
                break;
            case 1:
                command("fit", jSONObject.optString("fit", "fit").equals("fill") ? 0.0d : 1.0d);
                break;
            case 2:
                setLocked(true);
                break;
            case 3:
                saveBookmark();
                break;
            case 4:
                showBookmarks();
                break;
            case 5:
                showHealth();
                break;
            case 6:
                if (this.players.size() <= 1) {
                    status("Another player is not available for this title.");
                } else {
                    captureResume();
                    select(this.selected != 0 ? 0 : 1);
                }
                break;
            case 7:
                showTracks(jSONObject);
                break;
            case 8:
                this.originalControls = !this.originalControls;
                command("native", this.originalControls ? 0.0d : 1.0d);
                break;
        }
    }

    /* JADX INFO: renamed from: lambda$showOptions$19$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m33lambda$showOptions$19$modnetmirrorEmbeddedPlayerActivity(DialogInterface dialogInterface) {
        scheduleHide();
    }

    private void showSpeeds() {
        final String[] strArr = {"0.75×", "1×", "1.25×", "1.5×", "2×"};
        final double[] dArr = {0.75d, 1.0d, 1.25d, 1.5d, 2.0d};
        new AlertDialog.Builder(this).setTitle("Playback speed").setItems(strArr, new DialogInterface.OnClickListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                this.f$0.m37lambda$showSpeeds$21$modnetmirrorEmbeddedPlayerActivity(dArr, strArr, dialogInterface, i3);
            }
        }).show();
    }

    /* JADX INFO: renamed from: lambda$showSpeeds$21$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m37lambda$showSpeeds$21$modnetmirrorEmbeddedPlayerActivity(double[] dArr, String[] strArr, DialogInterface dialogInterface, int i3) {
        command("speed", dArr[i3]);
        status("Speed: " + strArr[i3]);
    }

    private String bookmarkKey() {
        return progressKey() + ".bookmarks";
    }

    private void saveBookmark() {
        if (!this.available || this.duration <= 0.0d) {
            return;
        }
        try {
            SharedPreferences sharedPreferences = getSharedPreferences("drt-embed-progress", 0);
            JSONArray jSONArray = new JSONArray(sharedPreferences.getString(bookmarkKey(), "[]"));
            JSONArray jSONArray2 = new JSONArray();
            for (int i3 = 0; i3 < jSONArray.length() && jSONArray2.length() < 9; i3++) {
                double dOptDouble = jSONArray.optDouble(i3, -1.0d);
                if (dOptDouble >= 0.0d && Math.abs(dOptDouble - this.lastPosition) > 3.0d) {
                    jSONArray2.put(dOptDouble);
                }
            }
            jSONArray2.put(this.lastPosition);
            sharedPreferences.edit().putString(bookmarkKey(), jSONArray2.toString()).apply();
            status("Scene saved at " + clock(this.lastPosition));
        } catch (Exception e4) {
            status("Could not save this scene.");
        }
    }

    private void showBookmarks() {
        try {
            final JSONArray jSONArray = new JSONArray(getSharedPreferences("drt-embed-progress", 0).getString(bookmarkKey(), "[]"));
            if (jSONArray.length() == 0) {
                status("No scene bookmarks yet.");
                return;
            }
            String[] strArr = new String[jSONArray.length() + 1];
            for (int i3 = 0; i3 < jSONArray.length(); i3++) {
                strArr[i3] = "Resume at " + clock(jSONArray.optDouble(i3, 0.0d));
            }
            strArr[jSONArray.length()] = "Clear bookmarks";
            new AlertDialog.Builder(this).setTitle("Scene bookmarks").setItems(strArr, new DialogInterface.OnClickListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda30
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i4) {
                    this.f$0.m30lambda$showBookmarks$22$modnetmirrorEmbeddedPlayerActivity(jSONArray, dialogInterface, i4);
                }
            }).show();
        } catch (Exception e4) {
            status("Could not open bookmarks.");
        }
    }

    /* JADX INFO: renamed from: lambda$showBookmarks$22$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m30lambda$showBookmarks$22$modnetmirrorEmbeddedPlayerActivity(JSONArray jSONArray, DialogInterface dialogInterface, int i3) {
        if (i3 != jSONArray.length()) {
            command("seek", jSONArray.optDouble(i3, 0.0d));
        } else {
            getSharedPreferences("drt-embed-progress", 0).edit().remove(bookmarkKey()).apply();
            status("Scene bookmarks cleared.");
        }
    }

    private void showHealth() {
        String str;
        if (this.available) {
            str = this.paused ? "Paused" : "Playing";
        } else {
            str = "Waiting for the video source";
        }
        new AlertDialog.Builder(this).setTitle("Player health").setMessage("Player " + (this.selected + 1) + " · " + str + "\n" + (this.duration > 0.0d ? clock(this.lastPosition) + " / " + clock(this.duration) : "Duration unavailable") + "\n" + (this.resumeFailed ? "Saved position could not be restored." : "Saved position is available across players.")).setPositiveButton("OK", (DialogInterface.OnClickListener) null).setNeutralButton("Retry", new DialogInterface.OnClickListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i3) {
                this.f$0.m31lambda$showHealth$23$modnetmirrorEmbeddedPlayerActivity(dialogInterface, i3);
            }
        }).show();
    }

    /* JADX INFO: renamed from: lambda$showHealth$23$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m31lambda$showHealth$23$modnetmirrorEmbeddedPlayerActivity(DialogInterface dialogInterface, int i3) {
        m23lambda$onCreate$6$modnetmirrorEmbeddedPlayerActivity();
    }

    private void showTracks(JSONObject jSONObject) {
        final JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("audio");
        final JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("subtitles");
        int i3 = 0;
        final int length = jSONArrayOptJSONArray == null ? 0 : jSONArrayOptJSONArray.length();
        final int length2 = jSONArrayOptJSONArray2 == null ? 0 : jSONArrayOptJSONArray2.length();
        int i4 = length + length2;
        if (i4 == 0) {
            status("This video source does not expose audio or subtitle choices.");
            return;
        }
        String[] strArr = new String[(length2 > 0 ? 1 : 0) + i4];
        int i5 = 0;
        while (i5 < length) {
            int i6 = i5 + 1;
            strArr[i5] = "Audio · " + jSONArrayOptJSONArray.optJSONObject(i5).optString("label", "Track " + i6);
            i5 = i6;
        }
        while (i3 < length2) {
            int i7 = length + i3;
            StringBuilder sbAppend = new StringBuilder().append("Subtitle · ");
            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray2.optJSONObject(i3);
            i3++;
            strArr[i7] = sbAppend.append(jSONObjectOptJSONObject.optString("label", "Track " + i3)).toString();
        }
        if (length2 > 0) {
            strArr[i4] = "Subtitles off";
        }
        new AlertDialog.Builder(this).setTitle("Audio & subtitles").setItems(strArr, new DialogInterface.OnClickListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda16
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i8) {
                this.f$0.m38lambda$showTracks$24$modnetmirrorEmbeddedPlayerActivity(length, jSONArrayOptJSONArray, length2, jSONArrayOptJSONArray2, dialogInterface, i8);
            }
        }).show();
    }

    /* JADX INFO: renamed from: lambda$showTracks$24$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m38lambda$showTracks$24$modnetmirrorEmbeddedPlayerActivity(int i3, JSONArray jSONArray, int i4, JSONArray jSONArray2, DialogInterface dialogInterface, int i5) {
        double dOptInt;
        if (i5 < i3) {
            command("audio", jSONArray.optJSONObject(i5).optInt("index", i5));
            return;
        }
        if (i5 < i4 + i3) {
            int i6 = i5 - i3;
            dOptInt = jSONArray2.optJSONObject(i6).optInt("index", i6);
        } else {
            dOptInt = -1.0d;
        }
        command("subtitle", dOptInt);
    }

    private void setLocked(boolean z3) {
        this.screenLocked = z3;
        setChrome(!z3);
        this.unlock.setVisibility(z3 ? 0 : 8);
        if (z3) {
            this.message.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: lambda$new$25$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m12lambda$new$25$modnetmirrorEmbeddedPlayerActivity(WebView webView, double d4, String str) {
        try {
            if (this.web == webView && this.scrubbing && Math.abs(this.previewRequested - d4) <= 0.8d) {
                String string = new JSONArray("[" + str + "]").getString(0);
                if (string.startsWith("data:image/jpeg;base64,") && string.length() <= 120000) {
                    byte[] bArrDecode = Base64.decode(string.substring(23), 0);
                    Bitmap bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArrDecode, 0, bArrDecode.length);
                    if (bitmapDecodeByteArray != null) {
                        this.previewImage.setImageBitmap(bitmapDecodeByteArray);
                        this.previewImage.setVisibility(0);
                    }
                }
            }
        } catch (Exception e4) {
        }
    }

    /* JADX INFO: renamed from: lambda$new$26$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m13lambda$new$26$modnetmirrorEmbeddedPlayerActivity(final WebView webView, final double d4) {
        if (this.web == webView && this.scrubbing && Math.abs(this.previewRequested - d4) <= 0.8d) {
            webView.evaluateJavascript("window.drtEmbedControls&&window.drtEmbedControls.previewAt(" + d4 + ")", new ValueCallback() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda6
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    this.f$0.m12lambda$new$25$modnetmirrorEmbeddedPlayerActivity(webView, d4, (String) obj);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$new$27$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m14lambda$new$27$modnetmirrorEmbeddedPlayerActivity() {
        final WebView webView = this.web;
        final double d4 = this.previewRequested;
        if (webView != null && this.scrubbing && this.available) {
            webView.evaluateJavascript("window.drtEmbedControls&&window.drtEmbedControls.previewAt(" + d4 + ")", null);
            this.main.postDelayed(new Runnable() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda17
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m13lambda$new$26$modnetmirrorEmbeddedPlayerActivity(webView, d4);
                }
            }, 850L);
        }
    }

    /* JADX INFO: renamed from: mod.netmirror.EmbeddedPlayerActivity$4, reason: invalid class name */
    class AnonymousClass4 extends MediaSession.Callback {
        AnonymousClass4() {
        }

        /* JADX INFO: renamed from: lambda$onPause$1$mod-netmirror-EmbeddedPlayerActivity$4, reason: not valid java name */
        /* synthetic */ void m40lambda$onPause$1$modnetmirrorEmbeddedPlayerActivity$4() {
            EmbeddedPlayerActivity.this.command("pause", 0.0d);
        }

        /* JADX INFO: renamed from: lambda$onPlay$0$mod-netmirror-EmbeddedPlayerActivity$4, reason: not valid java name */
        /* synthetic */ void m41lambda$onPlay$0$modnetmirrorEmbeddedPlayerActivity$4() {
            EmbeddedPlayerActivity.this.command("play", 0.0d);
        }

        @Override // android.media.session.MediaSession.Callback
        public void onPause() {
            EmbeddedPlayerActivity.this.main.post(new Runnable() { // from class: mod.netmirror.EmbeddedPlayerActivity$4$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m40lambda$onPause$1$modnetmirrorEmbeddedPlayerActivity$4();
                }
            });
        }

        @Override // android.media.session.MediaSession.Callback
        public void onPlay() {
            EmbeddedPlayerActivity.this.main.post(new Runnable() { // from class: mod.netmirror.EmbeddedPlayerActivity$4$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m41lambda$onPlay$0$modnetmirrorEmbeddedPlayerActivity$4();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void requestPreview(double d4) {
        this.previewRequested = d4;
        if (this.previewImage != null) {
            this.previewImage.setVisibility(8);
        }
        this.main.removeCallbacks(this.previewRequest);
        this.main.postDelayed(this.previewRequest, 350L);
    }

    private void initMediaSession() {
        try {
            this.mediaSession = new MediaSession(this, "DRT TamilGun player");
            this.mediaSession.setCallback(new AnonymousClass4());
            this.mediaSession.setFlags(3);
            this.mediaSession.setActive(true);
            updateMediaSession();
        } catch (RuntimeException e4) {
            this.mediaSession = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateMediaSession() {
        int i3;
        if (this.mediaSession == null) {
            return;
        }
        try {
            if (this.available) {
                i3 = this.paused ? 2 : 3;
            } else {
                i3 = 6;
            }
            this.mediaSession.setPlaybackState(new PlaybackState.Builder().setActions(518L).setState(i3, (long) (this.lastPosition * 1000.0d), this.paused ? 0.0f : 1.0f).build());
        } catch (RuntimeException e4) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setChrome(boolean z3) {
        this.chrome = z3;
        this.bar.setVisibility((!z3 || this.screenLocked) ? 8 : 0);
        this.center.setVisibility((z3 && this.available && !this.screenLocked) ? 0 : 8);
        this.bottom.setVisibility((z3 && this.available && !this.screenLocked) ? 0 : 8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void scheduleHide() {
        this.main.removeCallbacks(this.hide);
        if (!this.available || this.paused) {
            return;
        }
        this.main.postDelayed(this.hide, 4000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String clock(double d4) {
        int iMax = (int) Math.max(0.0d, d4);
        return iMax >= 3600 ? String.format(Locale.ROOT, "%d:%02d:%02d", Integer.valueOf(iMax / 3600), Integer.valueOf((iMax / 60) % 60), Integer.valueOf(iMax % 60)) : String.format(Locale.ROOT, "%d:%02d", Integer.valueOf(iMax / 60), Integer.valueOf(iMax % 60));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void command(String str, double d4) {
        if (this.web != null) {
            if ((this.available || str.equals("native")) && Double.isFinite(d4)) {
                this.web.evaluateJavascript("window.drtEmbedControls&&window.drtEmbedControls.command('" + str + "'," + d4 + ")", null);
                scheduleHide();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void status(String str) {
        if (isFinishing() || this.message == null) {
            return;
        }
        this.message.setText(str);
        this.message.setVisibility(0);
        setChrome(true);
    }

    private final class Glyph extends View {
        String icon;
        final Paint paint;

        Glyph(String str) {
            super(EmbeddedPlayerActivity.this);
            this.paint = new Paint(3);
            this.icon = str;
            setMinimumHeight(EmbeddedPlayerActivity.this.dp(48));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            canvas.save();
            canvas.translate(getWidth() / 2.0f, getHeight() / 2.0f);
            float fDp = EmbeddedPlayerActivity.this.dp(1);
            canvas.scale(fDp, fDp);
            this.paint.setColor(-1);
            this.paint.setStrokeWidth(2.5f);
            this.paint.setStyle(Paint.Style.STROKE);
            this.paint.setStrokeCap(Paint.Cap.ROUND);
            if (this.icon.equals("back")) {
                canvas.drawLine(11.0f, 0.0f, -10.0f, 0.0f, this.paint);
                canvas.drawLine(-10.0f, 0.0f, 0.0f, -10.0f, this.paint);
                canvas.drawLine(-10.0f, 0.0f, 0.0f, 10.0f, this.paint);
            } else if (this.icon.equals("play")) {
                this.paint.setStyle(Paint.Style.FILL);
                Path path = new Path();
                path.moveTo(-9.0f, -17.0f);
                path.lineTo(18.0f, 0.0f);
                path.lineTo(-9.0f, 17.0f);
                path.close();
                canvas.drawPath(path, this.paint);
            } else if (this.icon.equals("pause")) {
                this.paint.setStyle(Paint.Style.FILL);
                canvas.drawRect(-13.0f, -17.0f, -5.0f, 17.0f, this.paint);
                canvas.drawRect(5.0f, -17.0f, 13.0f, 17.0f, this.paint);
            } else if (this.icon.equals("settings")) {
                canvas.drawCircle(0.0f, 0.0f, 5.0f, this.paint);
                canvas.drawCircle(0.0f, 0.0f, 11.0f, this.paint);
                for (int i3 = 0; i3 < 8; i3++) {
                    canvas.save();
                    canvas.rotate(i3 * 45);
                    canvas.drawLine(0.0f, -11.0f, 0.0f, -15.0f, this.paint);
                    canvas.restore();
                }
            } else if (this.icon.equals("retry")) {
                canvas.drawArc(-11.0f, -11.0f, 11.0f, 11.0f, -55.0f, 290.0f, false, this.paint);
                canvas.drawLine(10.0f, -10.0f, 10.0f, -2.0f, this.paint);
                canvas.drawLine(10.0f, -2.0f, 2.0f, -4.0f, this.paint);
            } else {
                boolean zEquals = this.icon.equals("forward");
                if (!zEquals) {
                    canvas.scale(-1.0f, 1.0f);
                }
                canvas.drawArc(-17.0f, -17.0f, 17.0f, 17.0f, -65.0f, 300.0f, false, this.paint);
                canvas.drawLine(9.0f, -19.0f, 15.0f, -14.0f, this.paint);
                canvas.drawLine(15.0f, -14.0f, 9.0f, -10.0f, this.paint);
                if (!zEquals) {
                    canvas.scale(-1.0f, 1.0f);
                }
                this.paint.setStyle(Paint.Style.FILL);
                this.paint.setTextSize(14.0f);
                this.paint.setTextAlign(Paint.Align.CENTER);
                canvas.drawText("10", 0.0f, 5.0f, this.paint);
            }
            canvas.restore();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: resolve, reason: merged with bridge method [inline-methods] */
    public void m23lambda$onCreate$6$modnetmirrorEmbeddedPlayerActivity() {
        captureResume();
        destroyPlayer();
        final int i3 = this.generation + 1;
        this.generation = i3;
        HttpURLConnection httpURLConnection = this.connection;
        if (httpURLConnection != null) {
            httpURLConnection.disconnect();
        }
        this.players = Collections.emptyList();
        this.chooser.setText("Finding players…");
        this.chooser.setEnabled(false);
        status("Finding available players…");
        new Thread(new Runnable() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() throws Throwable {
                this.f$0.m28lambda$resolve$29$modnetmirrorEmbeddedPlayerActivity(i3);
            }
        }, "DRT-embed-page").start();
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x00f6 */
    /* JADX WARN: Code duplicated, block: B:87:0x0129  */
    /* JADX WARN: Code duplicated, block: B:91:0x00ed A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX INFO: renamed from: lambda$resolve$29$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    /* synthetic */ void m28lambda$resolve$29$modnetmirrorEmbeddedPlayerActivity(final int r14) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 312
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: mod.netmirror.EmbeddedPlayerActivity.m28lambda$resolve$29$modnetmirrorEmbeddedPlayerActivity(int):void");
    }

    /* JADX INFO: renamed from: lambda$resolve$28$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ void m27lambda$resolve$28$modnetmirrorEmbeddedPlayerActivity(int i3, List list, String str) {
        if (i3 != this.generation || isFinishing() || isDestroyed() || this.stopped) {
            return;
        }
        if (list == null) {
            status(str);
            return;
        }
        this.players = list;
        if (this.players.isEmpty()) {
            status("No supported embedded player was found for this title.");
        } else {
            this.chooser.setEnabled(true);
            select(Math.min(this.selected, this.players.size() - 1));
        }
    }

    private void select(int i3) {
        if (i3 < 0 || i3 >= this.players.size()) {
            status("This player is not available for this title.");
            return;
        }
        captureResume();
        destroyPlayer();
        this.switchDeadline = 0L;
        this.lastSeekAttempt = 0L;
        this.resumeFailed = false;
        this.originalControls = false;
        this.selected = i3;
        this.stopped = false;
        int i4 = i3 + 1;
        this.chooser.setText("Player " + i4 + "  ▾");
        setChrome(true);
        status("Loading Player " + i4 + "…");
        final String str = this.players.get(i3);
        this.web = new WebView(this);
        this.web.setBackgroundColor(-16777216);
        CookieManager.getInstance().setAcceptThirdPartyCookies(this.web, true);
        WebSettings settings = this.web.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setMediaPlaybackRequiresUserGesture(false);
        settings.setAllowFileAccess(false);
        settings.setAllowContentAccess(false);
        settings.setMixedContentMode(1);
        settings.setSupportMultipleWindows(true);
        settings.setJavaScriptCanOpenWindowsAutomatically(false);
        this.web.setOnTouchListener(new View.OnTouchListener() { // from class: mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return this.f$0.m29lambda$select$30$modnetmirrorEmbeddedPlayerActivity(view, motionEvent);
            }
        });
        this.web.setWebViewClient(new WebViewClient() { // from class: mod.netmirror.EmbeddedPlayerActivity.5
            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView webView, String str2) {
                if (EmbeddedPlayerActivity.this.web != webView || !EmbeddedPlayerUrls.allowed(str2)) {
                    return;
                }
                try {
                    InputStream inputStreamOpen = EmbeddedPlayerActivity.this.getAssets().open("drt-embedded-controls.js");
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    byte[] bArr = new byte[4096];
                    while (true) {
                        int i5 = inputStreamOpen.read(bArr);
                        if (i5 == -1) {
                            inputStreamOpen.close();
                            webView.evaluateJavascript(byteArrayOutputStream.toString("UTF-8"), null);
                            EmbeddedPlayerActivity.this.main.removeCallbacks(EmbeddedPlayerActivity.this.poll);
                            EmbeddedPlayerActivity.this.main.post(EmbeddedPlayerActivity.this.poll);
                            EmbeddedPlayerActivity.this.status("Tap Play to start. Change player using the menu above.");
                            return;
                        }
                        byteArrayOutputStream.write(bArr, 0, i5);
                    }
                } catch (Exception e4) {
                    EmbeddedPlayerActivity.this.status("Use the website player controls to start playback.");
                }
            }

            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView webView, WebResourceRequest webResourceRequest) {
                return webResourceRequest.isForMainFrame();
            }

            @Override // android.webkit.WebViewClient
            public void onReceivedSslError(WebView webView, SslErrorHandler sslErrorHandler, SslError sslError) {
                sslErrorHandler.cancel();
                EmbeddedPlayerActivity.this.status("The player certificate could not be verified.");
            }

            @Override // android.webkit.WebViewClient
            public void onReceivedError(WebView webView, WebResourceRequest webResourceRequest, WebResourceError webResourceError) {
                if (EmbeddedPlayerActivity.this.web == webView) {
                    if (webResourceRequest.isForMainFrame() || webResourceRequest.getUrl().toString().equals(str)) {
                        EmbeddedPlayerActivity.this.status("Player unavailable. Try the other player or Retry.");
                    }
                }
            }

            @Override // android.webkit.WebViewClient
            public void onReceivedHttpError(WebView webView, WebResourceRequest webResourceRequest, WebResourceResponse webResourceResponse) {
                if (EmbeddedPlayerActivity.this.web == webView) {
                    if (webResourceRequest.isForMainFrame() || webResourceRequest.getUrl().toString().equals(str)) {
                        EmbeddedPlayerActivity.this.status("The website player returned an error. Try the other player or Retry.");
                    }
                }
            }
        });
        this.web.setWebChromeClient(new WebChromeClient() { // from class: mod.netmirror.EmbeddedPlayerActivity.6
            @Override // android.webkit.WebChromeClient
            public Bitmap getDefaultVideoPoster() {
                Bitmap bitmapCreateBitmap = Bitmap.createBitmap(2, 2, Bitmap.Config.ARGB_8888);
                bitmapCreateBitmap.eraseColor(-16777216);
                return bitmapCreateBitmap;
            }

            @Override // android.webkit.WebChromeClient
            public boolean onCreateWindow(WebView webView, boolean z3, boolean z4, Message message) {
                EmbeddedPlayerActivity.this.status("An external window was blocked. Continue in this player.");
                return false;
            }

            @Override // android.webkit.WebChromeClient
            public void onPermissionRequest(PermissionRequest permissionRequest) {
                permissionRequest.deny();
            }

            @Override // android.webkit.WebChromeClient
            public void onShowCustomView(View view, WebChromeClient.CustomViewCallback customViewCallback) {
                if (EmbeddedPlayerActivity.this.full != null) {
                    customViewCallback.onCustomViewHidden();
                    return;
                }
                EmbeddedPlayerActivity.this.full = view;
                EmbeddedPlayerActivity.this.fullCallback = customViewCallback;
                EmbeddedPlayerActivity.this.stage.addView(view, new FrameLayout.LayoutParams(-1, -1));
                EmbeddedPlayerActivity.this.bar.setVisibility(8);
                EmbeddedPlayerActivity.this.message.setVisibility(8);
            }

            @Override // android.webkit.WebChromeClient
            public void onHideCustomView() {
                EmbeddedPlayerActivity.this.hideFull();
            }
        });
        this.stage.addView(this.web, new FrameLayout.LayoutParams(-1, -1));
        HashMap map = new HashMap();
        map.put("Referer", this.page);
        this.web.loadUrl(str, map);
    }

    /* JADX INFO: renamed from: lambda$select$30$mod-netmirror-EmbeddedPlayerActivity, reason: not valid java name */
    /* synthetic */ boolean m29lambda$select$30$modnetmirrorEmbeddedPlayerActivity(View view, MotionEvent motionEvent) {
        if (!this.available) {
            return false;
        }
        this.gestures.onTouchEvent(motionEvent);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideFull() {
        if (this.full != null) {
            this.stage.removeView(this.full);
            this.full = null;
            WebChromeClient.CustomViewCallback customViewCallback = this.fullCallback;
            this.fullCallback = null;
            if (customViewCallback != null) {
                customViewCallback.onCustomViewHidden();
            }
        }
        if (this.bar != null) {
            setChrome(true);
        }
    }

    private void destroyPlayer() {
        this.main.removeCallbacks(this.poll);
        this.main.removeCallbacks(this.hide);
        this.main.removeCallbacks(this.hideHud);
        this.main.removeCallbacks(this.previewRequest);
        if (this.previewImage != null) {
            this.previewImage.setVisibility(8);
        }
        if (this.gestureHud != null) {
            this.gestureHud.setVisibility(8);
        }
        this.available = false;
        this.duration = 0.0d;
        hideFull();
        if (this.web != null) {
            this.stage.removeView(this.web);
            this.web.stopLoading();
            this.web.loadUrl("about:blank");
            this.web.onPause();
            this.web.destroy();
            this.web = null;
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.full != null) {
            hideFull();
        } else {
            finish();
        }
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        saveProgress(true);
        bundle.putInt("selected", this.selected);
        super.onSaveInstanceState(bundle);
    }

    @Override // android.app.Activity
    protected void onUserLeaveHint() {
        PlayerPip.leave(this, this.available && !this.paused);
        super.onUserLeaveHint();
    }

    @Override // android.app.Activity
    public void onPictureInPictureModeChanged(boolean z3, Configuration configuration) {
        super.onPictureInPictureModeChanged(z3, configuration);
        if (this.bar != null) {
            this.bar.setVisibility(z3 ? 8 : 0);
        }
        if (z3) {
            this.center.setVisibility(8);
            this.bottom.setVisibility(8);
            this.message.setVisibility(8);
        } else if (this.available) {
            setChrome(true);
        }
    }

    @Override // android.app.Activity
    protected void onStop() {
        if (PlayerPip.active(this)) {
            super.onStop();
            return;
        }
        captureResume();
        this.stopped = true;
        this.generation++;
        HttpURLConnection httpURLConnection = this.connection;
        if (httpURLConnection != null) {
            httpURLConnection.disconnect();
        }
        destroyPlayer();
        super.onStop();
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        if (!this.stopped || isFinishing()) {
            return;
        }
        this.stopped = false;
        if (this.players.isEmpty()) {
            m23lambda$onCreate$6$modnetmirrorEmbeddedPlayerActivity();
        } else {
            select(this.selected);
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        saveProgress(true);
        this.generation++;
        destroyPlayer();
        if (this.mediaSession != null) {
            this.mediaSession.release();
            this.mediaSession = null;
        }
        this.main.removeCallbacksAndMessages(null);
        super.onDestroy();
    }
}
