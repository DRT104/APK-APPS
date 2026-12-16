package mod.netmirror;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebView;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class PageTransition {
    private static PageTransition current;
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static long sequence;
    private boolean checking;
    private LinearLayout content;
    private String destination = "";
    private boolean finished;
    private boolean frameReady;
    private long id;
    private TextView label;
    private FrameLayout layer;
    private boolean released;
    private boolean revealing;
    private long shown;
    private boolean switching;
    private final WebView web;

    private PageTransition(WebView webView) {
        long j3 = sequence + 1;
        sequence = j3;
        this.id = j3;
        this.shown = SystemClock.uptimeMillis();
        this.web = webView;
    }

    private static Activity owner(Context context) {
        try {
            Object objInvoke = context.getClass().getMethod("getCurrentActivity", new Class[0]).invoke(context, new Object[0]);
            if (objInvoke instanceof Activity) {
                return (Activity) objInvoke;
            }
        } catch (Exception e4) {
        }
        for (int i3 = 0; i3 < 10 && context != null; i3++) {
            if (context instanceof Activity) {
                return (Activity) context;
            }
            if (!(context instanceof ContextWrapper)) {
                return null;
            }
            context = ((ContextWrapper) context).getBaseContext();
        }
        return null;
    }

    private static boolean trusted(String str) {
        try {
            String host = Uri.parse(str).getHost();
            return host != null && host.matches("(?i)(net[0-9]+\\.cc|(?:[a-z0-9-]+\\.)*netmirror\\.(?:app|gg))");
        } catch (Exception e4) {
            return false;
        }
    }

    private static boolean supported(String str) {
        try {
            String path = Uri.parse(str).getPath();
            return trusted(str) && path != null && path.matches("/mobile/(?:home|movies|series)/?");
        } catch (Exception e4) {
            return false;
        }
    }

    public static boolean route(WebView webView, String str) {
        if (str == null || !str.startsWith("drt-switch://")) {
            return false;
        }
        if (webView == null || !supported(webView.getUrl())) {
            return true;
        }
        String host = Uri.parse(str).getHost();
        if ("begin".equals(host)) {
            String queryParameter = Uri.parse(str).getQueryParameter("provider");
            if (queryParameter == null || !FriendlyPreferences.service(queryParameter)) {
                return true;
            }
            if (current != null && current.web == webView && current.switching && !current.released && queryParameter.equals(current.destination)) {
                return true;
            }
            clear();
            PageTransition pageTransition = new PageTransition(webView);
            current = pageTransition;
            pageTransition.switching = true;
            pageTransition.destination = queryParameter;
            pageTransition.attach();
            Log.i("DRTPage", "Catalogue switch started");
        } else if ("cancel".equals(host) && current != null && current.web == webView && current.switching) {
            clear();
        }
        return true;
    }

    public static void start(WebView webView, String str) {
        if (webView == null || !supported(str)) {
            clear();
            return;
        }
        if (current == null || current.web != webView || !current.switching || current.released || SystemClock.uptimeMillis() - current.shown >= 60000) {
            clear();
            PageTransition pageTransition = new PageTransition(webView);
            current = pageTransition;
            pageTransition.attach();
            return;
        }
        PageTransition pageTransition2 = current;
        long j3 = sequence + 1;
        sequence = j3;
        pageTransition2.id = j3;
        pageTransition2.finished = false;
        pageTransition2.checking = false;
        pageTransition2.frameReady = false;
        pageTransition2.revealing = false;
        if (pageTransition2.layer != null) {
            pageTransition2.layer.animate().cancel();
            pageTransition2.layer.setAlpha(1.0f);
        }
    }

    private void attach() {
        final Activity activityOwner = owner(this.web.getContext());
        if (activityOwner == null || activityOwner.isFinishing() || StartupTransition.showing(activityOwner) || HomeCache.showing(activityOwner)) {
            return;
        }
        this.layer = new FrameLayout(activityOwner);
        this.layer.setBackgroundColor(this.switching ? -16445146 : -16053489);
        this.layer.setClickable(true);
        this.layer.setFocusable(true);
        this.layer.setContentDescription(this.switching ? "Switching service" : "Loading catalogue");
        this.content = new LinearLayout(activityOwner);
        this.content.setOrientation(1);
        this.content.setGravity(17);
        ProgressBar progressBar = new ProgressBar(activityOwner);
        int iRound = Math.round(activityOwner.getResources().getDisplayMetrics().density * 30.0f);
        this.content.addView(progressBar, new LinearLayout.LayoutParams(iRound, iRound));
        this.label = new TextView(activityOwner);
        this.label.setText("Loading…");
        this.label.setTextColor(-1118482);
        this.label.setTextSize(15.0f);
        this.label.setPadding(20, 24, 20, 16);
        this.content.addView(this.label);
        this.layer.addView(this.content, new FrameLayout.LayoutParams(-1, -1));
        this.content.setVisibility(8);
        if (this.switching) {
            CatalogueCover.show(this.web, this.layer, this.destination);
        } else {
            main.postDelayed(new Runnable() { // from class: mod.netmirror.PageTransition$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m115lambda$attach$0$modnetmirrorPageTransition();
                }
            }, 550L);
        }
        activityOwner.addContentView(this.layer, new ViewGroup.LayoutParams(-1, -1));
        main.postDelayed(new Runnable() { // from class: mod.netmirror.PageTransition$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m118lambda$attach$3$modnetmirrorPageTransition(activityOwner);
            }
        }, 12000L);
    }

    /* JADX INFO: renamed from: lambda$attach$0$mod-netmirror-PageTransition, reason: not valid java name */
    /* synthetic */ void m115lambda$attach$0$modnetmirrorPageTransition() {
        if (this.released || this.revealing || current != this) {
            return;
        }
        this.content.setVisibility(0);
    }

    /* JADX INFO: renamed from: lambda$attach$1$mod-netmirror-PageTransition, reason: not valid java name */
    /* synthetic */ void m116lambda$attach$1$modnetmirrorPageTransition(View view) {
        remove();
    }

    /* JADX INFO: renamed from: lambda$attach$2$mod-netmirror-PageTransition, reason: not valid java name */
    /* synthetic */ void m117lambda$attach$2$modnetmirrorPageTransition(Activity activity, View view) {
        remove();
        activity.startActivity(new Intent(activity, (Class<?>) OfflineActivity.class));
    }

    /* JADX INFO: renamed from: lambda$attach$3$mod-netmirror-PageTransition, reason: not valid java name */
    /* synthetic */ void m118lambda$attach$3$modnetmirrorPageTransition(final Activity activity) {
        if (current != this || this.released || this.layer == null || this.revealing) {
            return;
        }
        this.content.setBackgroundColor(-300936938);
        this.content.setVisibility(0);
        this.content.setGravity(81);
        this.content.setPadding(24, 24, 24, 48);
        this.label.setText("Still loading. Check your connection.");
        Button button = new Button(activity);
        button.setText("Show page");
        button.setAllCaps(false);
        button.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.PageTransition$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m116lambda$attach$1$modnetmirrorPageTransition(view);
            }
        });
        this.content.addView(button);
        Button button2 = new Button(activity);
        button2.setText("Offline downloads");
        button2.setAllCaps(false);
        button2.setOnClickListener(new View.OnClickListener() { // from class: mod.netmirror.PageTransition$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m117lambda$attach$2$modnetmirrorPageTransition(activity, view);
            }
        });
        this.content.addView(button2);
        this.content.bringToFront();
    }

    public static long generation(WebView webView) {
        if (current == null || current.web != webView) {
            return 0L;
        }
        return current.id;
    }

    public static void finished(WebView webView, String str) {
        if (current != null && current.web == webView && str != null && str.equals(webView.getUrl())) {
            current.finished = true;
        }
        PlayerControls.style(webView);
    }

    public static void ready(WebView webView, long j3, boolean z3) {
        PageTransition pageTransition = current;
        if (pageTransition == null || pageTransition.web != webView || pageTransition.id != j3 || !pageTransition.finished || !z3 || pageTransition.revealing || pageTransition.checking || pageTransition.frameReady) {
            return;
        }
        pageTransition.checking = true;
        try {
            webView.postVisualStateCallback(j3, new WebView.VisualStateCallback() { // from class: mod.netmirror.PageTransition.1
                @Override // android.webkit.WebView.VisualStateCallback
                public void onComplete(long j4) {
                    if (PageTransition.current == PageTransition.this && PageTransition.this.id == j4 && !PageTransition.this.released) {
                        PageTransition.this.checking = false;
                        PageTransition.this.frameReady = true;
                        PageTransition.this.reveal();
                    }
                }
            });
        } catch (Exception e4) {
            pageTransition.checking = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void reveal() {
        if (current == this && !this.released && this.finished && this.frameReady && !this.revealing) {
            this.revealing = true;
            final long j3 = this.id;
            main.postDelayed(new Runnable() { // from class: mod.netmirror.PageTransition$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m119lambda$reveal$4$modnetmirrorPageTransition(j3);
                }
            }, 0L);
        }
    }

    /* JADX INFO: renamed from: lambda$reveal$4$mod-netmirror-PageTransition, reason: not valid java name */
    /* synthetic */ void m119lambda$reveal$4$modnetmirrorPageTransition(long j3) {
        if (current == this && !this.released && this.id == j3) {
            if (this.layer == null) {
                remove();
            } else {
                this.layer.animate().alpha(0.0f).setDuration(CinemaMotion.enabled(this.web.getContext()) ? 150L : 0L).withEndAction(new Runnable() { // from class: mod.netmirror.PageTransition$$ExternalSyntheticLambda5
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.remove();
                    }
                }).start();
                Log.i("DRTPage", this.switching ? "Styled service revealed" : "Styled catalogue revealed");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void remove() {
        if (this.released) {
            return;
        }
        this.released = true;
        if (this.layer != null) {
            this.layer.animate().cancel();
            if (this.layer.getParent() instanceof ViewGroup) {
                ((ViewGroup) this.layer.getParent()).removeView(this.layer);
            }
            this.layer = null;
        }
        if (current == this) {
            current = null;
        }
    }

    public static void clear() {
        if (current != null) {
            current.remove();
        }
    }
}
