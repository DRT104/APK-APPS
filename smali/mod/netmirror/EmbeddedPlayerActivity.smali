###### Class mod.netmirror.EmbeddedPlayerActivity (mod.netmirror.EmbeddedPlayerActivity)
.class public final Lmod/netmirror/EmbeddedPlayerActivity;
.super Landroid/app/Activity;
.source "EmbeddedPlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmod/netmirror/EmbeddedPlayerActivity$Glyph;
    }
.end annotation


# instance fields
.field private available:Z

.field private bar:Landroid/widget/LinearLayout;

.field private bottom:Landroid/widget/LinearLayout;

.field private center:Landroid/widget/FrameLayout;

.field private chooser:Landroid/widget/TextView;

.field private chrome:Z

.field private volatile connection:Ljava/net/HttpURLConnection;

.field private duration:D

.field private elapsed:Landroid/widget/TextView;

.field private full:Landroid/view/View;

.field private fullCallback:Landroid/webkit/WebChromeClient$CustomViewCallback;

.field private volatile generation:I

.field private gestureHud:Landroid/widget/TextView;

.field private gestures:Landroid/view/GestureDetector;

.field private final hide:Ljava/lang/Runnable;

.field private final hideHud:Ljava/lang/Runnable;

.field private lastMovingAt:J

.field private lastMovingPosition:D

.field private lastPosition:D

.field private lastProgressSave:J

.field private lastSeekAttempt:J

.field private final main:Landroid/os/Handler;

.field private mediaAudio:Landroid/media/AudioManager;

.field private mediaSession:Landroid/media/session/MediaSession;

.field private message:Landroid/widget/TextView;

.field private movieTitle:Ljava/lang/String;

.field private originalControls:Z

.field private page:Ljava/lang/String;

.field private paused:Z

.field private play:Lmod/netmirror/EmbeddedPlayerActivity$Glyph;

.field private players:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final poll:Ljava/lang/Runnable;

.field private preview:Landroid/widget/TextView;

.field private previewImage:Landroid/widget/ImageView;

.field private final previewRequest:Ljava/lang/Runnable;

.field private previewRequested:D

.field private previousPaused:Z

.field private remaining:Landroid/widget/TextView;

.field private resumeFailed:Z

.field private resumePlaying:Z

.field private root:Landroid/widget/FrameLayout;

.field private screenLocked:Z

.field private scrubbing:Z

.field private seek:Landroid/widget/SeekBar;

.field private selected:I

.field private stage:Landroid/widget/FrameLayout;

.field private startBrightness:F

.field private startVolume:I

.field private stopped:Z

.field private switchDeadline:J

.field private switchDuration:D

.field private switchPosition:D

.field private title:Landroid/widget/TextView;

.field private touchX:F

.field private touchY:F

.field private unlock:Landroid/widget/TextView;

.field private verticalGesture:Z

.field private web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 15
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 16
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    .line 18
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewRequested:D

    const/4 v2, 0x1

    iput-boolean v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previousPaused:Z

    iput-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastMovingPosition:D

    new-instance v0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda10;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    iput-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->hideHud:Ljava/lang/Runnable;

    .line 20
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->players:Ljava/util/List;

    .line 21
    iput-boolean v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->paused:Z

    iput-boolean v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->chrome:Z

    iput-boolean v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->resumePlaying:Z

    .line 22
    new-instance v0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda11;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    iput-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->hide:Ljava/lang/Runnable;

    .line 23
    new-instance v0, Lmod/netmirror/EmbeddedPlayerActivity$1;

    invoke-direct {v0, p0}, Lmod/netmirror/EmbeddedPlayerActivity$1;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    iput-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->poll:Ljava/lang/Runnable;

    .line 142
    new-instance v0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda12;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    iput-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewRequest:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/webkit/WebView;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$100(Lmod/netmirror/EmbeddedPlayerActivity;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->stopped:Z

    return p0
.end method

.method static synthetic access$1000(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/LinearLayout;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->bottom:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1100(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/TextView;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->message:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1200(Lmod/netmirror/EmbeddedPlayerActivity;)Lmod/netmirror/EmbeddedPlayerActivity$Glyph;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->play:Lmod/netmirror/EmbeddedPlayerActivity$Glyph;

    return-object p0
.end method

.method static synthetic access$1302(Lmod/netmirror/EmbeddedPlayerActivity;D)D
    .registers 3

    .line 15
    iput-wide p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastPosition:D

    return-wide p1
.end method

.method static synthetic access$1400(Lmod/netmirror/EmbeddedPlayerActivity;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->scrubbing:Z

    return p0
.end method

.method static synthetic access$1402(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z
    .registers 2

    .line 15
    iput-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->scrubbing:Z

    return p1
.end method

.method static synthetic access$1500(Lmod/netmirror/EmbeddedPlayerActivity;)D
    .registers 3

    .line 15
    iget-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastMovingPosition:D

    return-wide v0
.end method

.method static synthetic access$1502(Lmod/netmirror/EmbeddedPlayerActivity;D)D
    .registers 3

    .line 15
    iput-wide p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastMovingPosition:D

    return-wide p1
.end method

.method static synthetic access$1600(Lmod/netmirror/EmbeddedPlayerActivity;)J
    .registers 3

    .line 15
    iget-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastMovingAt:J

    return-wide v0
.end method

.method static synthetic access$1602(Lmod/netmirror/EmbeddedPlayerActivity;J)J
    .registers 3

    .line 15
    iput-wide p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastMovingAt:J

    return-wide p1
.end method

.method static synthetic access$1700(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V
    .registers 2

    .line 15
    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1800(Lmod/netmirror/EmbeddedPlayerActivity;)D
    .registers 3

    .line 15
    iget-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->switchPosition:D

    return-wide v0
.end method

.method static synthetic access$1802(Lmod/netmirror/EmbeddedPlayerActivity;D)D
    .registers 3

    .line 15
    iput-wide p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->switchPosition:D

    return-wide p1
.end method

.method static synthetic access$1900(Lmod/netmirror/EmbeddedPlayerActivity;)J
    .registers 3

    .line 15
    iget-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->switchDeadline:J

    return-wide v0
.end method

.method static synthetic access$1902(Lmod/netmirror/EmbeddedPlayerActivity;J)J
    .registers 3

    .line 15
    iput-wide p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->switchDeadline:J

    return-wide p1
.end method

.method static synthetic access$200(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 1

    .line 15
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->updateMediaSession()V

    return-void
.end method

.method static synthetic access$2000(Lmod/netmirror/EmbeddedPlayerActivity;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->resumeFailed:Z

    return p0
.end method

.method static synthetic access$2002(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z
    .registers 2

    .line 15
    iput-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->resumeFailed:Z

    return p1
.end method

.method static synthetic access$2100(Lmod/netmirror/EmbeddedPlayerActivity;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->resumePlaying:Z

    return p0
.end method

.method static synthetic access$2200(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;D)V
    .registers 4

    .line 15
    invoke-direct {p0, p1, p2, p3}, Lmod/netmirror/EmbeddedPlayerActivity;->command(Ljava/lang/String;D)V

    return-void
.end method

.method static synthetic access$2300(Lmod/netmirror/EmbeddedPlayerActivity;Z)V
    .registers 2

    .line 15
    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->saveProgress(Z)V

    return-void
.end method

.method static synthetic access$2400(Lmod/netmirror/EmbeddedPlayerActivity;)J
    .registers 3

    .line 15
    iget-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastSeekAttempt:J

    return-wide v0
.end method

.method static synthetic access$2402(Lmod/netmirror/EmbeddedPlayerActivity;J)J
    .registers 3

    .line 15
    iput-wide p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastSeekAttempt:J

    return-wide p1
.end method

.method static synthetic access$2500(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/SeekBar;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->seek:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$2600(D)Ljava/lang/String;
    .registers 2

    .line 15
    invoke-static {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->clock(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2700(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/TextView;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->elapsed:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2800(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/TextView;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->remaining:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2900(Lmod/netmirror/EmbeddedPlayerActivity;Z)V
    .registers 2

    .line 15
    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->setChrome(Z)V

    return-void
.end method

.method static synthetic access$300(Lmod/netmirror/EmbeddedPlayerActivity;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    return p0
.end method

.method static synthetic access$3000(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 1

    .line 15
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->scheduleHide()V

    return-void
.end method

.method static synthetic access$302(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z
    .registers 2

    .line 15
    iput-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    return p1
.end method

.method static synthetic access$3100(Lmod/netmirror/EmbeddedPlayerActivity;)Ljava/lang/Runnable;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->hide:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$3200(Lmod/netmirror/EmbeddedPlayerActivity;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previousPaused:Z

    return p0
.end method

.method static synthetic access$3202(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z
    .registers 2

    .line 15
    iput-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previousPaused:Z

    return p1
.end method

.method static synthetic access$3300(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/TextView;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->preview:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3400(Lmod/netmirror/EmbeddedPlayerActivity;D)V
    .registers 3

    .line 15
    invoke-direct {p0, p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->requestPreview(D)V

    return-void
.end method

.method static synthetic access$3500(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/ImageView;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewImage:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$3600(Lmod/netmirror/EmbeddedPlayerActivity;)F
    .registers 1

    .line 15
    iget p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->touchX:F

    return p0
.end method

.method static synthetic access$3602(Lmod/netmirror/EmbeddedPlayerActivity;F)F
    .registers 2

    .line 15
    iput p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->touchX:F

    return p1
.end method

.method static synthetic access$3700(Lmod/netmirror/EmbeddedPlayerActivity;)F
    .registers 1

    .line 15
    iget p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->touchY:F

    return p0
.end method

.method static synthetic access$3702(Lmod/netmirror/EmbeddedPlayerActivity;F)F
    .registers 2

    .line 15
    iput p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->touchY:F

    return p1
.end method

.method static synthetic access$3800(Lmod/netmirror/EmbeddedPlayerActivity;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->verticalGesture:Z

    return p0
.end method

.method static synthetic access$3802(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z
    .registers 2

    .line 15
    iput-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->verticalGesture:Z

    return p1
.end method

.method static synthetic access$3900(Lmod/netmirror/EmbeddedPlayerActivity;)F
    .registers 1

    .line 15
    iget p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->startBrightness:F

    return p0
.end method

.method static synthetic access$3902(Lmod/netmirror/EmbeddedPlayerActivity;F)F
    .registers 2

    .line 15
    iput p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->startBrightness:F

    return p1
.end method

.method static synthetic access$400(Lmod/netmirror/EmbeddedPlayerActivity;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->paused:Z

    return p0
.end method

.method static synthetic access$4000(Lmod/netmirror/EmbeddedPlayerActivity;)I
    .registers 1

    .line 15
    iget p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->startVolume:I

    return p0
.end method

.method static synthetic access$4002(Lmod/netmirror/EmbeddedPlayerActivity;I)I
    .registers 2

    .line 15
    iput p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->startVolume:I

    return p1
.end method

.method static synthetic access$402(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z
    .registers 2

    .line 15
    iput-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->paused:Z

    return p1
.end method

.method static synthetic access$4100(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/media/AudioManager;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->mediaAudio:Landroid/media/AudioManager;

    return-object p0
.end method

.method static synthetic access$4200(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V
    .registers 2

    .line 15
    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->hud(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4300(Lmod/netmirror/EmbeddedPlayerActivity;I)I
    .registers 2

    .line 15
    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$4400(Lmod/netmirror/EmbeddedPlayerActivity;)Ljava/lang/Runnable;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->poll:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$4500(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/view/View;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->full:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$4502(Lmod/netmirror/EmbeddedPlayerActivity;Landroid/view/View;)Landroid/view/View;
    .registers 2

    .line 15
    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->full:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$4602(Lmod/netmirror/EmbeddedPlayerActivity;Landroid/webkit/WebChromeClient$CustomViewCallback;)Landroid/webkit/WebChromeClient$CustomViewCallback;
    .registers 2

    .line 15
    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->fullCallback:Landroid/webkit/WebChromeClient$CustomViewCallback;

    return-object p1
.end method

.method static synthetic access$4700(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/FrameLayout;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->stage:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$4800(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/LinearLayout;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$4900(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 1

    .line 15
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->hideFull()V

    return-void
.end method

.method static synthetic access$500(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/os/Handler;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$600(Lmod/netmirror/EmbeddedPlayerActivity;)D
    .registers 3

    .line 15
    iget-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->duration:D

    return-wide v0
.end method

.method static synthetic access$602(Lmod/netmirror/EmbeddedPlayerActivity;D)D
    .registers 3

    .line 15
    iput-wide p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->duration:D

    return-wide p1
.end method

.method static synthetic access$700(Lmod/netmirror/EmbeddedPlayerActivity;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->chrome:Z

    return p0
.end method

.method static synthetic access$800(Lmod/netmirror/EmbeddedPlayerActivity;)Z
    .registers 1

    .line 15
    iget-boolean p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->screenLocked:Z

    return p0
.end method

.method static synthetic access$900(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/FrameLayout;
    .registers 1

    .line 15
    iget-object p0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->center:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method private addGlyph(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;I)Lmod/netmirror/EmbeddedPlayerActivity$Glyph;
    .registers 8

    .line 98
    new-instance v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;

    invoke-direct {v0, p0, p2}, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->setFocusable(Z)V

    invoke-virtual {v0, p2}, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->setClickable(Z)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p5}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result p3

    const/16 v1, 0x30

    if-le p5, v1, :cond_1b

    const/16 v1, 0x58

    :cond_1b
    invoke-direct {p0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result p5

    invoke-direct {p2, p3, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda13;

    invoke-direct {p1, p0, p4}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda13;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private bookmarkKey()Ljava/lang/String;
    .registers 3

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->progressKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".bookmarks"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private captureResume()V
    .registers 13

    .line 118
    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->resumeFailed:Z

    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_4c

    const-string v0, "drt-embed-progress"

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v4}, Lmod/netmirror/EmbeddedPlayerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->progressKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".position"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v4

    iput-wide v4, p0, Lmod/netmirror/EmbeddedPlayerActivity;->switchPosition:D

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->progressKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".playing"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->resumePlaying:Z

    :cond_4c
    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    if-eqz v0, :cond_78

    iget-wide v4, p0, Lmod/netmirror/EmbeddedPlayerActivity;->switchPosition:D

    const-wide/16 v6, 0x0

    cmpg-double v0, v4, v6

    if-gtz v0, :cond_78

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->resumeFailed:Z

    if-nez v0, :cond_78

    invoke-direct {p0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->saveProgress(Z)V

    iget-wide v4, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastPosition:D

    iget-wide v8, p0, Lmod/netmirror/EmbeddedPlayerActivity;->duration:D

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    sub-double/2addr v8, v10

    cmpl-double v0, v4, v8

    if-ltz v0, :cond_6b

    goto :goto_6d

    :cond_6b
    iget-wide v6, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastPosition:D

    :goto_6d
    iput-wide v6, p0, Lmod/netmirror/EmbeddedPlayerActivity;->switchPosition:D

    iget-wide v4, p0, Lmod/netmirror/EmbeddedPlayerActivity;->duration:D

    iput-wide v4, p0, Lmod/netmirror/EmbeddedPlayerActivity;->switchDuration:D

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->paused:Z

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->resumePlaying:Z

    :cond_78
    iput-wide v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->switchDeadline:J

    iput-wide v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastSeekAttempt:J

    return-void
.end method

.method private static clock(D)Ljava/lang/String;
    .registers 4

    .line 148
    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    double-to-int p0, p0

    const/16 p1, 0xe10

    if-lt p0, p1, :cond_2c

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    div-int/lit16 v0, p0, 0xe10

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    div-int/lit8 v1, p0, 0x3c

    rem-int/lit8 v1, v1, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    rem-int/lit8 p0, p0, 0x3c

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%d:%02d:%02d"

    invoke-static {p1, v0, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_44

    :cond_2c
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    div-int/lit8 v0, p0, 0x3c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    rem-int/lit8 p0, p0, 0x3c

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%d:%02d"

    invoke-static {p1, v0, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_44
    return-object p0
.end method

.method private command(Ljava/lang/String;D)V
    .registers 7

    .line 149
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_43

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    if-nez v0, :cond_10

    const-string v0, "native"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    :cond_10
    invoke-static {p2, p3}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_43

    :cond_17
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.drtEmbedControls&&window.drtEmbedControls.command(\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\',"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->scheduleHide()V

    :cond_43
    :goto_43
    return-void
.end method

.method private destroyPlayer()V
    .registers 3

    .line 223
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->hideHud:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewRequest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewImage:Landroid/widget/ImageView;

    const/16 v1, 0x8

    if-eqz v0, :cond_27

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewImage:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_27
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->gestureHud:Landroid/widget/TextView;

    if-eqz v0, :cond_30

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->gestureHud:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_30
    const/4 v0, 0x0

    iput-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->duration:D

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->hideFull()V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_5e

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->stage:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    :cond_5e
    return-void
.end method

.method private download()V
    .registers 4

    .line 101
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lmod/netmirror/EmbeddedPlayerUrls;->allowed(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_f

    goto :goto_1a

    .line 102
    :cond_f
    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda14;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;Landroid/webkit/WebView;)V

    const-string v2, "window.drtEmbedControls?window.drtEmbedControls.download():\'\'"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 108
    return-void

    .line 101
    :cond_1a
    :goto_1a
    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 96
    int-to-float p1, p1

    invoke-virtual {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private hideFull()V
    .registers 3

    .line 222
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->full:Landroid/view/View;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->stage:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->full:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->full:Landroid/view/View;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->fullCallback:Landroid/webkit/WebChromeClient$CustomViewCallback;

    iput-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->fullCallback:Landroid/webkit/WebChromeClient$CustomViewCallback;

    if-eqz v1, :cond_17

    invoke-interface {v1}, Landroid/webkit/WebChromeClient$CustomViewCallback;->onCustomViewHidden()V

    :cond_17
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1f

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->setChrome(Z)V

    :cond_1f
    return-void
.end method

.method private hud(Ljava/lang/String;)V
    .registers 5

    .line 99
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->gestureHud:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->gestureHud:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->gestureHud:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->bringToFront()V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->hideHud:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->hideHud:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private initMediaSession()V
    .registers 3

    .line 144
    :try_start_0
    new-instance v0, Landroid/media/session/MediaSession;

    const-string v1, "DRT TamilGun player"

    invoke-direct {v0, p0, v1}, Landroid/media/session/MediaSession;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->mediaSession:Landroid/media/session/MediaSession;

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->mediaSession:Landroid/media/session/MediaSession;

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$4;

    invoke-direct {v1, p0}, Lmod/netmirror/EmbeddedPlayerActivity$4;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setCallback(Landroid/media/session/MediaSession$Callback;)V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->mediaSession:Landroid/media/session/MediaSession;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setFlags(I)V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->mediaSession:Landroid/media/session/MediaSession;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setActive(Z)V

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->updateMediaSession()V
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_22} :catch_23

    goto :goto_27

    :catch_23
    move-exception v0

    const/4 v0, 0x0

    iput-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->mediaSession:Landroid/media/session/MediaSession;

    :goto_27
    return-void
.end method

.method private progressKey()Ljava/lang/String;
    .registers 2

    .line 109
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->page:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private requestPreview(D)V
    .registers 5

    .line 143
    iput-wide p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewRequested:D

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewImage:Landroid/widget/ImageView;

    if-eqz p1, :cond_d

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewImage:Landroid/widget/ImageView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_d
    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewRequest:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewRequest:Ljava/lang/Runnable;

    const-wide/16 v0, 0x15e

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private resolve()V
    .registers 4

    .line 165
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->captureResume()V

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->destroyPlayer()V

    iget v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->generation:I

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->connection:Ljava/net/HttpURLConnection;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 166
    :cond_13
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->players:Ljava/util/List;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->chooser:Landroid/widget/TextView;

    const-string v2, "Finding players\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->chooser:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    const-string v1, "Finding available players\u2026"

    invoke-direct {p0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    .line 167
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda15;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;I)V

    const-string v0, "DRT-embed-page"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 191
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 192
    return-void
.end method

.method private saveBookmark()V
    .registers 13

    .line 137
    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    if-eqz v0, :cond_90

    iget-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->duration:D

    const-wide/16 v2, 0x0

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_e

    goto/16 :goto_90

    :cond_e
    :try_start_e
    const-string v0, "drt-embed-progress"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->bookmarkKey()Ljava/lang/String;

    move-result-object v5

    const-string v6, "[]"

    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    :goto_29
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v1, v6, :cond_55

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/16 v7, 0x9

    if-ge v6, v7, :cond_55

    const-wide/high16 v6, -0x4010000000000000L    # -1.0

    invoke-virtual {v4, v1, v6, v7}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v6

    cmpl-double v8, v6, v2

    if-ltz v8, :cond_52

    iget-wide v8, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastPosition:D

    sub-double v8, v6, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    const-wide/high16 v10, 0x4008000000000000L    # 3.0

    cmpl-double v8, v8, v10

    if-lez v8, :cond_52

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;

    :cond_52
    add-int/lit8 v1, v1, 0x1

    goto :goto_29

    :cond_55
    iget-wide v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastPosition:D

    invoke-virtual {v5, v1, v2}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->bookmarkKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Scene saved at "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastPosition:D

    invoke-static {v1, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->clock(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_89} :catch_8a

    goto :goto_90

    :catch_8a
    move-exception v0

    const-string v0, "Could not save this scene."

    invoke-direct {p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    :cond_90
    :goto_90
    return-void
.end method

.method private saveProgress(Z)V
    .registers 10

    .line 111
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->page:Ljava/lang/String;

    if-eqz v0, :cond_fc

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    if-eqz v0, :cond_fc

    iget-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->switchPosition:D

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_fc

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->resumeFailed:Z

    if-nez v0, :cond_fc

    iget-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastPosition:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_fc

    iget-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->duration:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_fc

    iget-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->duration:D

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_2c

    goto/16 :goto_fc

    .line 112
    :cond_2c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    if-nez p1, :cond_3d

    iget-wide v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastProgressSave:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long p1, v2, v4

    if-gez p1, :cond_3d

    return-void

    :cond_3d
    iput-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastProgressSave:J

    .line 113
    const-string p1, "drt-embed-progress"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->progressKey()Ljava/lang/String;

    move-result-object v0

    .line 114
    iget-wide v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastPosition:D

    iget-wide v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->duration:D

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    sub-double/2addr v3, v5

    cmpl-double v1, v1, v3

    const-string v2, ".duration"

    const-string v3, ".position"

    if-ltz v1, :cond_87

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_c4

    .line 115
    :cond_87
    iget-wide v4, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastPosition:D

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    cmpl-double v1, v4, v6

    if-ltz v1, :cond_c4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-wide v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastPosition:D

    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    invoke-interface {p1, v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-wide v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->duration:D

    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 116
    :cond_c4
    :goto_c4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".player"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->selected:I

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".playing"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->paused:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 117
    return-void

    .line 111
    :cond_fc
    :goto_fc
    return-void
.end method

.method private scheduleHide()V
    .registers 5

    .line 147
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    if-eqz v0, :cond_18

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->paused:Z

    if-nez v0, :cond_18

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->hide:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_18
    return-void
.end method

.method private select(I)V
    .registers 7

    .line 194
    if-ltz p1, :cond_db

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->players:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_c

    goto/16 :goto_db

    .line 195
    :cond_c
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->captureResume()V

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->destroyPlayer()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->switchDeadline:J

    iput-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastSeekAttempt:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->resumeFailed:Z

    iput-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->originalControls:Z

    iput p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->selected:I

    iput-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->stopped:Z

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->chooser:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Player "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, p1, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "  \u25be"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->setChrome(Z)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Loading Player "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u2026"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    .line 196
    iget-object v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->players:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 197
    new-instance v2, Landroid/webkit/WebView;

    invoke-direct {v2, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    iget-object v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 198
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v2

    iget-object v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v2, v3, v1}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    .line 199
    iget-object v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v2, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 200
    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    invoke-virtual {v2, v1}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 201
    invoke-virtual {v2, v1}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    invoke-virtual {v2, v0}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 202
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda1;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 203
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$5;

    invoke-direct {v1, p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity$5;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 211
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$6;

    invoke-direct {v1, p0}, Lmod/netmirror/EmbeddedPlayerActivity$6;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 219
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->stage:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "Referer"

    iget-object v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->page:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1, p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;Ljava/util/Map;)V

    .line 221
    return-void

    .line 194
    :cond_db
    :goto_db
    const-string p1, "This player is not available for this title."

    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    return-void
.end method

.method private setChrome(Z)V
    .registers 6

    .line 146
    iput-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->chrome:Z

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_f

    iget-boolean v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->screenLocked:Z

    if-nez v3, :cond_f

    move v3, v1

    goto :goto_10

    :cond_f
    move v3, v2

    :goto_10
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->center:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_21

    iget-boolean v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    if-eqz v3, :cond_21

    iget-boolean v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->screenLocked:Z

    if-nez v3, :cond_21

    move v3, v1

    goto :goto_22

    :cond_21
    move v3, v2

    :goto_22
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->bottom:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_32

    iget-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    if-eqz p1, :cond_32

    iget-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->screenLocked:Z

    if-nez p1, :cond_32

    goto :goto_33

    :cond_32
    move v1, v2

    :goto_33
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private setLocked(Z)V
    .registers 5

    .line 141
    iput-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->screenLocked:Z

    xor-int/lit8 v0, p1, 0x1

    invoke-direct {p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->setChrome(Z)V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->unlock:Landroid/widget/TextView;

    const/16 v1, 0x8

    if-eqz p1, :cond_f

    const/4 v2, 0x0

    goto :goto_10

    :cond_f
    move v2, v1

    :goto_10
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p1, :cond_1a

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->message:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1a
    return-void
.end method

.method private showBookmarks()V
    .registers 7

    .line 138
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    const-string v1, "drt-embed-progress"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->bookmarkKey()Ljava/lang/String;

    move-result-object v3

    const-string v4, "[]"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_22

    const-string v0, "No scene bookmarks yet."

    invoke-direct {p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    return-void

    :cond_22
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    :goto_2a
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_52

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Resume at "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-wide/16 v4, 0x0

    invoke-virtual {v0, v2, v4, v5}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v4

    invoke-static {v4, v5}, Lmod/netmirror/EmbeddedPlayerActivity;->clock(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2a

    :cond_52
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    const-string v3, "Clear bookmarks"

    aput-object v3, v1, v2

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Scene bookmarks"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda30;

    invoke-direct {v3, p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda30;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;Lorg/json/JSONArray;)V

    invoke-virtual {v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_71} :catch_72

    goto :goto_78

    :catch_72
    move-exception v0

    const-string v0, "Could not open bookmarks."

    invoke-direct {p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    :goto_78
    return-void
.end method

.method private showHealth()V
    .registers 7

    .line 139
    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    if-nez v0, :cond_7

    const-string v0, "Waiting for the video source"

    goto :goto_10

    :cond_7
    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->paused:Z

    if-eqz v0, :cond_e

    const-string v0, "Paused"

    goto :goto_10

    :cond_e
    const-string v0, "Playing"

    :goto_10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Player "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->selected:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->duration:D

    const-wide/16 v4, 0x0

    cmpl-double v2, v2, v4

    if-lez v2, :cond_5f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastPosition:D

    invoke-static {v3, v4}, Lmod/netmirror/EmbeddedPlayerActivity;->clock(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->duration:D

    invoke-static {v3, v4}, Lmod/netmirror/EmbeddedPlayerActivity;->clock(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_61

    :cond_5f
    const-string v2, "Duration unavailable"

    :goto_61
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->resumeFailed:Z

    if-eqz v1, :cond_70

    const-string v1, "Saved position could not be restored."

    goto :goto_72

    :cond_70
    const-string v1, "Saved position is available across players."

    :goto_72
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Player health"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda2;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    const-string v2, "Retry"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showOptions()V
    .registers 4

    .line 124
    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->screenLocked:Z

    if-nez v0, :cond_1d

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_9

    goto :goto_1d

    :cond_9
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 125
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda7;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;Landroid/webkit/WebView;)V

    const-string v2, "window.drtEmbedControls?JSON.stringify(window.drtEmbedControls.features()):\'{}\'"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 134
    return-void

    .line 124
    :cond_1d
    :goto_1d
    return-void
.end method

.method private showPlayers()V
    .registers 8

    .line 119
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->players:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    new-instance v0, Landroid/widget/PopupMenu;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->chooser:Landroid/widget/TextView;

    invoke-direct {v0, p0, v1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const/4 v1, 0x0

    move v2, v1

    :goto_19
    iget-object v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->players:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_4e

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Player "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, v2, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v1, v2, v2, v5}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v3

    invoke-interface {v3, v4}, Landroid/view/MenuItem;->setCheckable(Z)Landroid/view/MenuItem;

    move-result-object v3

    iget v5, p0, Lmod/netmirror/EmbeddedPlayerActivity;->selected:I

    if-ne v2, v5, :cond_48

    goto :goto_49

    :cond_48
    move v4, v1

    :goto_49
    invoke-interface {v3, v4}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    move v2, v6

    goto :goto_19

    :cond_4e
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v2

    invoke-interface {v2, v1, v4, v4}, Landroid/view/Menu;->setGroupCheckable(IZZ)V

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda3;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 122
    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda4;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/PopupMenu;->setOnDismissListener(Landroid/widget/PopupMenu$OnDismissListener;)V

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method

.method private showSpeeds()V
    .registers 6

    .line 135
    const-string v0, "1.5\u00d7"

    const-string v1, "2\u00d7"

    const-string v2, "0.75\u00d7"

    const-string v3, "1\u00d7"

    const-string v4, "1.25\u00d7"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    new-array v1, v1, [D

    fill-array-data v1, :array_2c

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Playback speed"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1, v0}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;[D[Ljava/lang/String;)V

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :array_2c
    .array-data 8
        0x3fe8000000000000L    # 0.75
        0x3ff0000000000000L    # 1.0
        0x3ff4000000000000L    # 1.25
        0x3ff8000000000000L    # 1.5
        0x4000000000000000L    # 2.0
    .end array-data
.end method

.method private showTracks(Lorg/json/JSONObject;)V
    .registers 14

    .line 140
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const-string v0, "subtitles"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    const/4 p1, 0x0

    if-nez v4, :cond_11

    move v3, p1

    goto :goto_16

    :cond_11
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v0

    move v3, v0

    :goto_16
    if-nez v6, :cond_1a

    move v5, p1

    goto :goto_1f

    :cond_1a
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v0

    move v5, v0

    :goto_1f
    add-int v0, v3, v5

    if-nez v0, :cond_29

    const-string p1, "This video source does not expose audio or subtitle choices."

    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    return-void

    :cond_29
    if-lez v5, :cond_2d

    const/4 v1, 0x1

    goto :goto_2e

    :cond_2d
    move v1, p1

    :goto_2e
    add-int/2addr v1, v0

    new-array v7, v1, [Ljava/lang/String;

    move v1, p1

    :goto_32
    const-string v2, "Track "

    const-string v8, "label"

    if-ge v1, v3, :cond_6a

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Audio \u00b7 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v11, v1, 0x1

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v8, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v7, v1

    move v1, v11

    goto :goto_32

    :cond_6a
    :goto_6a
    if-ge p1, v5, :cond_9f

    add-int v1, v3, p1

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Subtitle \u00b7 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v6, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v8, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v7, v1

    goto :goto_6a

    :cond_9f
    if-lez v5, :cond_a5

    const-string p1, "Subtitles off"

    aput-object p1, v7, v0

    :cond_a5
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Audio & subtitles"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda16;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda16;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;ILorg/json/JSONArray;ILorg/json/JSONArray;)V

    invoke-virtual {p1, v7, v0}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private status(Ljava/lang/String;)V
    .registers 3

    .line 150
    invoke-virtual {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->message:Landroid/widget/TextView;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->message:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->message:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->setChrome(Z)V

    :cond_19
    return-void
.end method

.method private text(Ljava/lang/String;I)Landroid/widget/TextView;
    .registers 4

    .line 97
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    return-object v0
.end method

.method private updateMediaSession()V
    .registers 8

    .line 145
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->mediaSession:Landroid/media/session/MediaSession;

    if-nez v0, :cond_5

    return-void

    :cond_5
    :try_start_5
    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    if-eqz v0, :cond_11

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->paused:Z

    if-eqz v0, :cond_f

    const/4 v0, 0x2

    goto :goto_12

    :cond_f
    const/4 v0, 0x3

    goto :goto_12

    :cond_11
    const/4 v0, 0x6

    :goto_12
    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->mediaSession:Landroid/media/session/MediaSession;

    new-instance v2, Landroid/media/session/PlaybackState$Builder;

    invoke-direct {v2}, Landroid/media/session/PlaybackState$Builder;-><init>()V

    const-wide/16 v3, 0x206

    invoke-virtual {v2, v3, v4}, Landroid/media/session/PlaybackState$Builder;->setActions(J)Landroid/media/session/PlaybackState$Builder;

    move-result-object v2

    iget-wide v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->lastPosition:D

    const-wide v5, 0x408f400000000000L    # 1000.0

    mul-double/2addr v3, v5

    double-to-long v3, v3

    iget-boolean v5, p0, Lmod/netmirror/EmbeddedPlayerActivity;->paused:Z

    if-eqz v5, :cond_2e

    const/4 v5, 0x0

    goto :goto_30

    :cond_2e
    const/high16 v5, 0x3f800000    # 1.0f

    :goto_30
    invoke-virtual {v2, v0, v3, v4, v5}, Landroid/media/session/PlaybackState$Builder;->setState(IJF)Landroid/media/session/PlaybackState$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/PlaybackState$Builder;->build()Landroid/media/session/PlaybackState;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/media/session/MediaSession;->setPlaybackState(Landroid/media/session/PlaybackState;)V
    :try_end_3b
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_3b} :catch_3c

    goto :goto_3d

    :catch_3c
    move-exception v0

    :goto_3d
    return-void
.end method


# virtual methods
.method synthetic lambda$addGlyph$14$mod-netmirror-EmbeddedPlayerActivity(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 3

    .line 98
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->scheduleHide()V

    return-void
.end method

.method synthetic lambda$download$15$mod-netmirror-EmbeddedPlayerActivity(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 6

    .line 102
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    if-ne v0, p1, :cond_cb

    invoke-virtual {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_cb

    .line 103
    :cond_c
    :try_start_c
    new-instance v0, Lorg/json/JSONArray;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "]"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 104
    invoke-static {p2}, Lmod/netmirror/DownloadFile;->supported(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_51

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p2, "Download unavailable"

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "This player has not provided a downloadable MP4 or WebM file. Try the other player; streaming and protected videos may not support offline downloads."

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "OK"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 105
    :cond_51
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "url"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "format"

    const-string v1, "file"

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "title"

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->movieTitle:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "provider"

    const-string v1, "tg"

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "page"

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->page:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "episodeKey"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tg:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->page:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "referer"

    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "agent"

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 106
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lmod/netmirror/DownloadOptionsActivity;

    invoke-direct {p2, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "download"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_c3
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c3} :catch_c4

    .line 107
    goto :goto_ca

    :catch_c4
    move-exception p1

    const-string p1, "Cannot prepare this download. Try the other player."

    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    :goto_ca
    return-void

    .line 102
    :cond_cb
    :goto_cb
    return-void
.end method

.method synthetic lambda$new$0$mod-netmirror-EmbeddedPlayerActivity()V
    .registers 3

    .line 18
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->gestureHud:Landroid/widget/TextView;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->gestureHud:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_b
    return-void
.end method

.method synthetic lambda$new$1$mod-netmirror-EmbeddedPlayerActivity()V
    .registers 2

    .line 22
    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->paused:Z

    if-nez v0, :cond_c

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->setChrome(Z)V

    :cond_c
    return-void
.end method

.method synthetic lambda$new$25$mod-netmirror-EmbeddedPlayerActivity(Landroid/webkit/WebView;DLjava/lang/String;)V
    .registers 7

    .line 142
    :try_start_0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    if-ne v0, p1, :cond_6a

    iget-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->scrubbing:Z

    if-eqz p1, :cond_6a

    iget-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewRequested:D

    sub-double/2addr v0, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p1

    const-wide v0, 0x3fe999999999999aL    # 0.8

    cmpl-double p1, p1, v0

    if-lez p1, :cond_19

    goto :goto_6a

    :cond_19
    new-instance p1, Lorg/json/JSONArray;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "["

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "]"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string p3, "data:image/jpeg;base64,"

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_6a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    const p4, 0x1d4c0

    if-le p3, p4, :cond_4e

    goto :goto_6a

    :cond_4e
    const/16 p3, 0x17

    invoke-virtual {p1, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    array-length p3, p1

    invoke-static {p1, p2, p3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_6c

    iget-object p3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewImage:Landroid/widget/ImageView;

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewImage:Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_69} :catch_6b

    goto :goto_6c

    :cond_6a
    :goto_6a
    return-void

    :catch_6b
    move-exception p1

    :cond_6c
    :goto_6c
    return-void
.end method

.method synthetic lambda$new$26$mod-netmirror-EmbeddedPlayerActivity(Landroid/webkit/WebView;D)V
    .registers 8

    .line 142
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    if-ne v0, p1, :cond_3a

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->scrubbing:Z

    if-eqz v0, :cond_3a

    iget-wide v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewRequested:D

    sub-double/2addr v0, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3fe999999999999aL    # 0.8

    cmpl-double v0, v0, v2

    if-lez v0, :cond_19

    goto :goto_3a

    :cond_19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.drtEmbedControls&&window.drtEmbedControls.previewAt("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, p2, p3}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda6;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;Landroid/webkit/WebView;D)V

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_3a
    :goto_3a
    return-void
.end method

.method synthetic lambda$new$27$mod-netmirror-EmbeddedPlayerActivity()V
    .registers 6

    .line 142
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    iget-wide v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->previewRequested:D

    if-eqz v0, :cond_38

    iget-boolean v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->scrubbing:Z

    if-eqz v3, :cond_38

    iget-boolean v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    if-nez v3, :cond_f

    goto :goto_38

    :cond_f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "window.drtEmbedControls&&window.drtEmbedControls.previewAt("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    iget-object v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    new-instance v4, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda17;

    invoke-direct {v4, p0, v0, v1, v2}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda17;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;Landroid/webkit/WebView;D)V

    const-wide/16 v0, 0x352

    invoke-virtual {v3, v4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_38
    :goto_38
    return-void
.end method

.method synthetic lambda$onCreate$10$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;)V
    .registers 2

    .line 76
    invoke-static {p0}, Lmod/netmirror/CastMenu;->open(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$onCreate$11$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;)V
    .registers 2

    .line 76
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->download()V

    return-void
.end method

.method synthetic lambda$onCreate$12$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;)V
    .registers 2

    .line 80
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->setLocked(Z)V

    return-void
.end method

.method synthetic lambda$onCreate$13$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 7

    .line 93
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-lt p1, v0, :cond_21

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p1

    if-eqz p1, :cond_21

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result p1

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    :cond_21
    return-object p2
.end method

.method synthetic lambda$onCreate$2$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;)V
    .registers 2

    .line 64
    invoke-virtual {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->onBackPressed()V

    return-void
.end method

.method synthetic lambda$onCreate$3$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;)V
    .registers 2

    .line 66
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->showPlayers()V

    return-void
.end method

.method synthetic lambda$onCreate$4$mod-netmirror-EmbeddedPlayerActivity()V
    .registers 4

    .line 67
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_24

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->originalControls:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->originalControls:Z

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->originalControls:Z

    if-eqz v0, :cond_11

    const-wide/16 v0, 0x0

    goto :goto_13

    :cond_11
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    :goto_13
    const-string v2, "native"

    invoke-direct {p0, v2, v0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->command(Ljava/lang/String;D)V

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->originalControls:Z

    if-eqz v0, :cond_1f

    const-string v0, "Website controls enabled. Tap the options icon again for DRT controls."

    goto :goto_21

    :cond_1f
    const-string v0, "DRT controls enabled."

    :goto_21
    invoke-direct {p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    :cond_24
    return-void
.end method

.method synthetic lambda$onCreate$5$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;)V
    .registers 2

    .line 68
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->showOptions()V

    return-void
.end method

.method synthetic lambda$onCreate$6$mod-netmirror-EmbeddedPlayerActivity()V
    .registers 1

    .line 69
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->resolve()V

    return-void
.end method

.method synthetic lambda$onCreate$7$mod-netmirror-EmbeddedPlayerActivity()V
    .registers 4

    .line 71
    const-string v0, "skip"

    const-wide/high16 v1, -0x3fdc000000000000L    # -10.0

    invoke-direct {p0, v0, v1, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->command(Ljava/lang/String;D)V

    return-void
.end method

.method synthetic lambda$onCreate$8$mod-netmirror-EmbeddedPlayerActivity()V
    .registers 4

    .line 71
    const-string v0, "toggle"

    const-wide/16 v1, 0x0

    invoke-direct {p0, v0, v1, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->command(Ljava/lang/String;D)V

    return-void
.end method

.method synthetic lambda$onCreate$9$mod-netmirror-EmbeddedPlayerActivity()V
    .registers 4

    .line 71
    const-string v0, "skip"

    const-wide/high16 v1, 0x4024000000000000L    # 10.0

    invoke-direct {p0, v0, v1, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->command(Ljava/lang/String;D)V

    return-void
.end method

.method synthetic lambda$resolve$28$mod-netmirror-EmbeddedPlayerActivity(ILjava/util/List;Ljava/lang/String;)V
    .registers 5

    .line 186
    iget v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->generation:I

    if-ne p1, v0, :cond_42

    invoke-virtual {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_42

    invoke-virtual {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_42

    iget-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->stopped:Z

    if-eqz p1, :cond_15

    goto :goto_42

    .line 187
    :cond_15
    if-nez p2, :cond_1b

    invoke-direct {p0, p3}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    return-void

    :cond_1b
    iput-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->players:Ljava/util/List;

    .line 188
    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->players:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2b

    const-string p1, "No supported embedded player was found for this title."

    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    return-void

    .line 189
    :cond_2b
    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->chooser:Landroid/widget/TextView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEnabled(Z)V

    iget p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->selected:I

    iget-object p3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->players:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    sub-int/2addr p3, p2

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->select(I)V

    .line 190
    return-void

    .line 186
    :cond_42
    :goto_42
    return-void
.end method

.method synthetic lambda$resolve$29$mod-netmirror-EmbeddedPlayerActivity(I)V
    .registers 15

    .line 168
    const-string v0, "Cannot load the movie page. Tap Retry."

    .line 170
    const/4 v1, 0x0

    :try_start_3
    iget v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->generation:I

    if-eq p1, v2, :cond_8

    return-void

    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0x61a8

    add-long/2addr v2, v4

    .line 171
    invoke-virtual {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lmod/netmirror/EmbeddedPlayerActivity;->page:Ljava/lang/String;

    invoke-static {v4, v5}, Lmod/netmirror/SourceCooldown;->check(Landroid/content/Context;Ljava/lang/String;)V

    .line 172
    new-instance v4, Ljava/net/URL;

    iget-object v5, p0, Lmod/netmirror/EmbeddedPlayerActivity;->page:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljava/net/HttpURLConnection;

    iput-object v4, p0, Lmod/netmirror/EmbeddedPlayerActivity;->connection:Ljava/net/HttpURLConnection;

    .line 173
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v6, 0x2ee0

    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v6, 0x3a98

    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v6, "User-Agent"

    const-string v7, "Mozilla/5.0 (Linux; Android 12) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Mobile Safari/537.36"

    invoke-virtual {v4, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3c} :catch_124

    .line 175
    :try_start_3c
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    .line 176
    const/16 v7, 0x1ad

    if-eq v6, v7, :cond_100

    .line 177
    const/16 v7, 0xc8

    if-ne v6, v7, :cond_f8

    .line 178
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_65

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "text/html"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5d

    goto :goto_65

    :cond_5d
    new-instance v2, Ljava/io/IOException;

    const-string v3, "format"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 179
    :cond_65
    :goto_65
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6
    :try_end_69
    .catchall {:try_start_3c .. :try_end_69} :catchall_115

    :try_start_69
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_6e
    .catchall {:try_start_69 .. :try_end_6e} :catchall_e9

    .line 180
    const/16 v8, 0x2000

    :try_start_70
    new-array v8, v8, [B

    :goto_72
    invoke-virtual {v6, v8}, Ljava/io/InputStream;->read([B)I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_b3

    iget v10, p0, Lmod/netmirror/EmbeddedPlayerActivity;->generation:I
    :try_end_7b
    .catchall {:try_start_70 .. :try_end_7b} :catchall_df

    if-eq p1, v10, :cond_8f

    .line 182
    :try_start_7d
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_80
    .catchall {:try_start_7d .. :try_end_80} :catchall_e9

    if-eqz v6, :cond_85

    :try_start_82
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_85
    .catchall {:try_start_82 .. :try_end_85} :catchall_115

    .line 183
    :cond_85
    :try_start_85
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->connection:Ljava/net/HttpURLConnection;

    if-ne v2, v4, :cond_8e

    iput-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->connection:Ljava/net/HttpURLConnection;
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_8e} :catch_124

    .line 180
    :cond_8e
    return-void

    :cond_8f
    :try_start_8f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    cmp-long v10, v10, v2

    if-gtz v10, :cond_ab

    invoke-virtual {v7, v8, v5, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v9

    const/high16 v10, 0x100000

    if-gt v9, v10, :cond_a3

    goto :goto_72

    :cond_a3
    new-instance v2, Ljava/io/IOException;

    const-string v3, "large"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_aa
    throw v2

    :cond_ab
    new-instance v2, Ljava/io/IOException;

    const-string v3, "timeout"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_aa

    .line 181
    :cond_b3
    const-string v2, "UTF-8"

    invoke-virtual {v7, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lmod/netmirror/EmbeddedPlayerUrls;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2
    :try_end_bd
    .catchall {:try_start_8f .. :try_end_bd} :catchall_df

    .line 182
    :try_start_bd
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_c0
    .catchall {:try_start_bd .. :try_end_c0} :catchall_da

    if-eqz v6, :cond_cb

    :try_start_c2
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_c5
    .catchall {:try_start_c2 .. :try_end_c5} :catchall_c6

    goto :goto_cb

    .line 183
    :catchall_c6
    move-exception v3

    move-object v12, v3

    move-object v3, v2

    move-object v2, v12

    goto :goto_117

    :cond_cb
    :goto_cb
    :try_start_cb
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->connection:Ljava/net/HttpURLConnection;

    if-ne v3, v4, :cond_d4

    iput-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->connection:Ljava/net/HttpURLConnection;
    :try_end_d4
    .catch Ljava/lang/Exception; {:try_start_cb .. :try_end_d4} :catch_d5

    .line 184
    :cond_d4
    goto :goto_12c

    :catch_d5
    move-exception v1

    move-object v12, v2

    move-object v2, v1

    move-object v1, v12

    goto :goto_125

    .line 179
    :catchall_da
    move-exception v3

    move-object v12, v3

    move-object v3, v2

    move-object v2, v12

    goto :goto_eb

    :catchall_df
    move-exception v2

    :try_start_e0
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_e3
    .catchall {:try_start_e0 .. :try_end_e3} :catchall_e4

    goto :goto_e8

    :catchall_e4
    move-exception v3

    :try_start_e5
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e8
    throw v2
    :try_end_e9
    .catchall {:try_start_e5 .. :try_end_e9} :catchall_e9

    :catchall_e9
    move-exception v2

    move-object v3, v1

    :goto_eb
    if-eqz v6, :cond_f5

    :try_start_ed
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_f0
    .catchall {:try_start_ed .. :try_end_f0} :catchall_f1

    goto :goto_f5

    :catchall_f1
    move-exception v5

    :try_start_f2
    invoke-virtual {v2, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f5
    :goto_f5
    throw v2
    :try_end_f6
    .catchall {:try_start_f2 .. :try_end_f6} :catchall_f6

    .line 183
    :catchall_f6
    move-exception v2

    goto :goto_117

    .line 177
    :cond_f8
    :try_start_f8
    new-instance v2, Ljava/io/IOException;

    const-string v3, "page"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 176
    :cond_100
    invoke-virtual {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lmod/netmirror/EmbeddedPlayerActivity;->page:Ljava/lang/String;

    const-string v5, "Retry-After"

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v3, v5}, Lmod/netmirror/SourceCooldown;->limit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lmod/netmirror/SourceCooldown$Waiting;

    invoke-direct {v2}, Lmod/netmirror/SourceCooldown$Waiting;-><init>()V

    throw v2
    :try_end_115
    .catchall {:try_start_f8 .. :try_end_115} :catchall_115

    .line 183
    :catchall_115
    move-exception v2

    move-object v3, v1

    :goto_117
    :try_start_117
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v5, p0, Lmod/netmirror/EmbeddedPlayerActivity;->connection:Ljava/net/HttpURLConnection;

    if-ne v5, v4, :cond_120

    iput-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->connection:Ljava/net/HttpURLConnection;

    :cond_120
    throw v2
    :try_end_121
    .catch Ljava/lang/Exception; {:try_start_117 .. :try_end_121} :catch_121

    .line 184
    :catch_121
    move-exception v2

    move-object v1, v3

    goto :goto_125

    :catch_124
    move-exception v2

    :goto_125
    instance-of v2, v2, Lmod/netmirror/SourceCooldown$Waiting;

    if-eqz v2, :cond_12b

    const-string v0, "The source is limiting requests. Please wait before retrying."

    :cond_12b
    move-object v2, v1

    .line 185
    :goto_12c
    nop

    .line 186
    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    new-instance v3, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, p1, v2, v0}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda5;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;ILjava/util/List;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 191
    return-void
.end method

.method synthetic lambda$select$30$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    .line 202
    iget-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    if-nez p1, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {p1, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$showBookmarks$22$mod-netmirror-EmbeddedPlayerActivity(Lorg/json/JSONArray;Landroid/content/DialogInterface;I)V
    .registers 6

    .line 138
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ne p3, p2, :cond_22

    const-string p1, "drt-embed-progress"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->bookmarkKey()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p1, "Scene bookmarks cleared."

    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    goto :goto_2d

    :cond_22
    const-wide/16 v0, 0x0

    invoke-virtual {p1, p3, v0, v1}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide p1

    const-string p3, "seek"

    invoke-direct {p0, p3, p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->command(Ljava/lang/String;D)V

    :goto_2d
    return-void
.end method

.method synthetic lambda$showHealth$23$mod-netmirror-EmbeddedPlayerActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 139
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->resolve()V

    return-void
.end method

.method synthetic lambda$showOptions$18$mod-netmirror-EmbeddedPlayerActivity(Lorg/json/JSONObject;Landroid/content/DialogInterface;I)V
    .registers 8

    .line 129
    const-wide/16 v0, 0x0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/4 p2, 0x1

    packed-switch p3, :pswitch_data_62

    goto :goto_60

    :pswitch_9
    iget-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->originalControls:Z

    xor-int/2addr p1, p2

    iput-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->originalControls:Z

    iget-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->originalControls:Z

    if-eqz p1, :cond_13

    goto :goto_14

    :cond_13
    move-wide v0, v2

    :goto_14
    const-string p1, "native"

    invoke-direct {p0, p1, v0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->command(Ljava/lang/String;D)V

    goto :goto_60

    :pswitch_1a
    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->showTracks(Lorg/json/JSONObject;)V

    goto :goto_60

    :pswitch_1e
    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->players:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, p2, :cond_33

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->captureResume()V

    iget p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->selected:I

    if-nez p1, :cond_2e

    goto :goto_2f

    :cond_2e
    const/4 p2, 0x0

    :goto_2f
    invoke-direct {p0, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->select(I)V

    goto :goto_60

    :cond_33
    const-string p1, "Another player is not available for this title."

    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    goto :goto_60

    :pswitch_39
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->showHealth()V

    goto :goto_60

    :pswitch_3d
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->showBookmarks()V

    goto :goto_60

    :pswitch_41
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->saveBookmark()V

    goto :goto_60

    :pswitch_45
    invoke-direct {p0, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->setLocked(Z)V

    goto :goto_60

    :pswitch_49
    const-string p2, "fit"

    invoke-virtual {p1, p2, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "fill"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_58

    goto :goto_59

    :cond_58
    move-wide v0, v2

    :goto_59
    invoke-direct {p0, p2, v0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->command(Ljava/lang/String;D)V

    goto :goto_60

    :pswitch_5d
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->showSpeeds()V

    .line 131
    :goto_60
    return-void

    nop

    :pswitch_data_62
    .packed-switch 0x0
        :pswitch_5d
        :pswitch_49
        :pswitch_45
        :pswitch_41
        :pswitch_3d
        :pswitch_39
        :pswitch_1e
        :pswitch_1a
        :pswitch_9
    .end packed-switch
.end method

.method synthetic lambda$showOptions$19$mod-netmirror-EmbeddedPlayerActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 131
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->scheduleHide()V

    return-void
.end method

.method synthetic lambda$showOptions$20$mod-netmirror-EmbeddedPlayerActivity(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 13

    .line 125
    const-string v0, "fit"

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->web:Landroid/webkit/WebView;

    if-ne v1, p1, :cond_9c

    invoke-virtual {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_e

    goto/16 :goto_9c

    .line 126
    :cond_e
    :try_start_e
    new-instance p1, Lorg/json/JSONArray;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "]"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 127
    const-string v1, "Playback speed"

    invoke-virtual {p2, v0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "fill"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_47

    const-string p1, "Screen fit"

    goto :goto_49

    :cond_47
    const-string p1, "Fill screen"

    :goto_49
    move-object v2, p1

    const-string v3, "Lock screen"

    const-string v4, "Save scene bookmark"

    const-string v5, "Scene bookmarks"

    const-string v6, "Player health"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Continue in Player "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->selected:I

    if-nez v0, :cond_63

    const/4 v0, 0x2

    goto :goto_64

    :cond_63
    const/4 v0, 0x1

    :goto_64
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "Audio & subtitles"

    const-string v9, "Website controls"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object p1

    .line 128
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Player options"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p2}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda8;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;Lorg/json/JSONObject;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda9;

    invoke-direct {p2, p0}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda9;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    .line 131
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_94} :catch_95

    .line 132
    goto :goto_9b

    :catch_95
    move-exception p1

    const-string p1, "Player options are temporarily unavailable."

    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    .line 133
    :goto_9b
    return-void

    .line 125
    :cond_9c
    :goto_9c
    return-void
.end method

.method synthetic lambda$showPlayers$16$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/MenuItem;)Z
    .registers 4

    .line 119
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    iget v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->selected:I

    if-eq v0, v1, :cond_12

    .line 120
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->captureResume()V

    .line 121
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->select(I)V

    .line 122
    :cond_12
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$showPlayers$17$mod-netmirror-EmbeddedPlayerActivity(Landroid/widget/PopupMenu;)V
    .registers 2

    .line 122
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->scheduleHide()V

    return-void
.end method

.method synthetic lambda$showSpeeds$21$mod-netmirror-EmbeddedPlayerActivity([D[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 7

    .line 135
    const-string p3, "speed"

    aget-wide v0, p1, p4

    invoke-direct {p0, p3, v0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->command(Ljava/lang/String;D)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Speed: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    aget-object p2, p2, p4

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->status(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showTracks$24$mod-netmirror-EmbeddedPlayerActivity(ILorg/json/JSONArray;ILorg/json/JSONArray;Landroid/content/DialogInterface;I)V
    .registers 7

    .line 140
    const-string p5, "index"

    if-ge p6, p1, :cond_13

    invoke-virtual {p2, p6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, p5, p6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    int-to-double p1, p1

    const-string p3, "audio"

    invoke-direct {p0, p3, p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->command(Ljava/lang/String;D)V

    goto :goto_28

    :cond_13
    add-int/2addr p3, p1

    const-string p2, "subtitle"

    if-ge p6, p3, :cond_23

    sub-int/2addr p6, p1

    invoke-virtual {p4, p6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, p5, p6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    int-to-double p3, p1

    goto :goto_25

    :cond_23
    const-wide/high16 p3, -0x4010000000000000L    # -1.0

    :goto_25
    invoke-direct {p0, p2, p3, p4}, Lmod/netmirror/EmbeddedPlayerActivity;->command(Ljava/lang/String;D)V

    :goto_28
    return-void
.end method

.method public onBackPressed()V
    .registers 2

    .line 224
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->full:Landroid/view/View;

    if-eqz v0, :cond_8

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->hideFull()V

    return-void

    :cond_8
    invoke-virtual {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 21

    .line 50
    move-object/from16 v6, p0

    move-object/from16 v0, p1

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/EmbeddedPlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "page"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->page:Ljava/lang/String;

    .line 51
    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->page:Ljava/lang/String;

    if-eqz v1, :cond_58f

    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->page:Ljava/lang/String;

    invoke-static {v1}, Lmod/netmirror/TamilGunSearch;->page(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_21

    goto/16 :goto_58f

    .line 52
    :cond_21
    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/EmbeddedPlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "title"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->movieTitle:Ljava/lang/String;

    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->movieTitle:Ljava/lang/String;

    if-eqz v1, :cond_3d

    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->movieTitle:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_41

    :cond_3d
    const-string v1, "DRT player"

    iput-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->movieTitle:Ljava/lang/String;

    :cond_41
    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->movieTitle:Ljava/lang/String;

    iget-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->movieTitle:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v7, 0xa0

    invoke-static {v7, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v8, 0x0

    invoke-virtual {v1, v8, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->movieTitle:Ljava/lang/String;

    .line 53
    const-string v1, "drt-embed-progress"

    invoke-virtual {v6, v1, v8}, Lmod/netmirror/EmbeddedPlayerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-direct/range {p0 .. p0}, Lmod/netmirror/EmbeddedPlayerActivity;->progressKey()Ljava/lang/String;

    move-result-object v2

    .line 54
    if-nez v0, :cond_7a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ".player"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_80

    :cond_7a
    const-string v3, "selected"

    invoke-virtual {v0, v3, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    :goto_80
    iput v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->selected:I

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ".position"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide/16 v3, 0x0

    invoke-interface {v1, v0, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v9

    iput-wide v9, v6, Lmod/netmirror/EmbeddedPlayerActivity;->switchPosition:D

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ".duration"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v3

    iput-wide v3, v6, Lmod/netmirror/EmbeddedPlayerActivity;->switchDuration:D

    .line 56
    iget-wide v3, v6, Lmod/netmirror/EmbeddedPlayerActivity;->switchPosition:D

    invoke-static {v3, v4}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_ce

    iget-wide v9, v6, Lmod/netmirror/EmbeddedPlayerActivity;->switchPosition:D

    cmpg-double v0, v9, v3

    if-gez v0, :cond_d0

    :cond_ce
    iput-wide v3, v6, Lmod/netmirror/EmbeddedPlayerActivity;->switchPosition:D

    .line 57
    :cond_d0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".playing"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x1

    invoke-interface {v1, v0, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->resumePlaying:Z

    .line 58
    const/4 v0, 0x6

    invoke-virtual {v6, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->setRequestedOrientation(I)V

    .line 59
    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/EmbeddedPlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 60
    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/EmbeddedPlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 61
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->root:Landroid/widget/FrameLayout;

    const/high16 v10, -0x1000000

    invoke-virtual {v0, v10}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->stage:Landroid/widget/FrameLayout;

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->stage:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v2, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    const/16 v12, 0x10

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    invoke-direct {v6, v12}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v1

    invoke-direct {v6, v12}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v8, v2, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v3, -0x1a000000

    filled-new-array {v3, v8}, [I

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 63
    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x48

    invoke-direct {v6, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    const/16 v13, 0x30

    invoke-direct {v2, v11, v3, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    const-string v0, "\u2039"

    const/16 v1, 0x24

    invoke-direct {v6, v0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    const/16 v14, 0x11

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    const-string v1, "Back"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v13}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    invoke-direct {v6, v13}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, v6}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda18;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->movieTitle:Ljava/lang/String;

    invoke-direct {v6, v0, v12}, Lmod/netmirror/EmbeddedPlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->title:Landroid/widget/TextView;

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->title:Landroid/widget/TextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->title:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v8, v15, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    const-string v0, "Finding players\u2026"

    const/16 v4, 0xe

    invoke-direct {v6, v0, v4}, Lmod/netmirror/EmbeddedPlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->chooser:Landroid/widget/TextView;

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->chooser:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->chooser:Landroid/widget/TextView;

    const/16 v3, 0xc

    invoke-direct {v6, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v1

    invoke-direct {v6, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v8, v2, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->chooser:Landroid/widget/TextView;

    const-string v1, "Choose video player"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->chooser:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->chooser:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v13}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v15, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->chooser:Landroid/widget/TextView;

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, v6}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda21;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 67
    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    new-instance v3, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda22;

    invoke-direct {v3, v6}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda22;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    const/16 v16, 0x30

    const-string v2, "settings"

    const-string v17, "Switch between DRT and website controls"

    move-object/from16 v0, p0

    move-object/from16 v18, v3

    const/16 v7, 0xc

    move-object/from16 v3, v17

    move v10, v4

    move-object/from16 v4, v18

    move/from16 v5, v16

    invoke-direct/range {v0 .. v5}, Lmod/netmirror/EmbeddedPlayerActivity;->addGlyph(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;I)Lmod/netmirror/EmbeddedPlayerActivity$Glyph;

    .line 68
    const-string v0, "Options"

    invoke-direct {v6, v0, v10}, Lmod/netmirror/EmbeddedPlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v5, 0x8

    invoke-direct {v6, v5}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v1

    invoke-direct {v6, v5}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v8, v2, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v13}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v15, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda23;

    invoke-direct {v1, v6}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda23;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    new-instance v4, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda24;

    invoke-direct {v4, v6}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda24;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    const-string v2, "retry"

    const-string v3, "Reload player"

    move-object/from16 v0, p0

    move v10, v5

    move/from16 v5, v16

    invoke-direct/range {v0 .. v5}, Lmod/netmirror/EmbeddedPlayerActivity;->addGlyph(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;I)Lmod/netmirror/EmbeddedPlayerActivity$Glyph;

    .line 70
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->center:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->center:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    new-instance v4, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda25;

    invoke-direct {v4, v6}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda25;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    const/16 v16, 0x58

    const-string v2, "rewind"

    const-string v3, "Back 10 seconds"

    move-object/from16 v0, p0

    move-object v1, v5

    move-object/from16 v18, v5

    move/from16 v5, v16

    invoke-direct/range {v0 .. v5}, Lmod/netmirror/EmbeddedPlayerActivity;->addGlyph(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;I)Lmod/netmirror/EmbeddedPlayerActivity$Glyph;

    new-instance v4, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda26;

    invoke-direct {v4, v6}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda26;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    const/16 v5, 0x70

    const-string v2, "play"

    const-string v3, "Play or pause"

    move-object/from16 v1, v18

    invoke-direct/range {v0 .. v5}, Lmod/netmirror/EmbeddedPlayerActivity;->addGlyph(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;I)Lmod/netmirror/EmbeddedPlayerActivity$Glyph;

    move-result-object v0

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->play:Lmod/netmirror/EmbeddedPlayerActivity$Glyph;

    new-instance v4, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda27;

    invoke-direct {v4, v6}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda27;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    const/16 v5, 0x58

    const-string v2, "forward"

    const-string v3, "Forward 10 seconds"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lmod/netmirror/EmbeddedPlayerActivity;->addGlyph(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;I)Lmod/netmirror/EmbeddedPlayerActivity$Glyph;

    .line 72
    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->center:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x64

    invoke-direct {v6, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v11, v3, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->center:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v10}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 73
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bottom:Landroid/widget/LinearLayout;

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bottom:Landroid/widget/LinearLayout;

    const/16 v1, 0x18

    invoke-direct {v6, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x14

    invoke-direct {v6, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    invoke-direct {v6, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v4

    invoke-direct {v6, v7}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bottom:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v4, -0x23000000

    filled-new-array {v4, v8}, [I

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 74
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v2, "0:00"

    invoke-direct {v6, v2, v7}, Lmod/netmirror/EmbeddedPlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v6, Lmod/netmirror/EmbeddedPlayerActivity;->elapsed:Landroid/widget/TextView;

    invoke-direct {v6, v2, v7}, Lmod/netmirror/EmbeddedPlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->remaining:Landroid/widget/TextView;

    iget-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->elapsed:Landroid/widget/TextView;

    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->remaining:Landroid/widget/TextView;

    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->elapsed:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x38

    invoke-direct {v6, v4}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v5

    invoke-direct {v3, v5, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/SeekBar;

    invoke-direct {v2, v6}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->seek:Landroid/widget/SeekBar;

    iget-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->seek:Landroid/widget/SeekBar;

    const/16 v3, 0x3e8

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setMax(I)V

    iget-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->seek:Landroid/widget/SeekBar;

    const v3, -0x1af6ec

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    iget-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->seek:Landroid/widget/SeekBar;

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    iget-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->seek:Landroid/widget/SeekBar;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v13}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v5

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v3, v8, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->remaining:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v4

    invoke-direct {v3, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->seek:Landroid/widget/SeekBar;

    new-instance v2, Lmod/netmirror/EmbeddedPlayerActivity$2;

    invoke-direct {v2, v6}, Lmod/netmirror/EmbeddedPlayerActivity$2;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 76
    const-string v0, "\u2193  Download"

    const/16 v2, 0xe

    invoke-direct {v6, v0, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    const-string v2, "Download this video"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/16 v2, 0x2c

    invoke-direct {v6, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setMinimumHeight(I)V

    invoke-direct {v6, v12}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    invoke-direct {v6, v12}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v8, v4, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const v4, 0x800005

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v5

    invoke-direct {v4, v15, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "Cast"

    const/16 v5, 0xe

    invoke-direct {v6, v4, v5}, Lmod/netmirror/EmbeddedPlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    invoke-direct {v6, v12}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v5

    invoke-direct {v6, v12}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v9

    invoke-virtual {v4, v5, v8, v9, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v2

    invoke-direct {v5, v15, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda28;

    invoke-direct {v2, v6}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda28;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda29;

    invoke-direct {v2, v6}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda29;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bottom:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x50

    invoke-direct {v3, v11, v15, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 78
    const/16 v0, 0xd

    const-string v2, ""

    invoke-direct {v6, v2, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->preview:Landroid/widget/TextView;

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->preview:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->preview:Landroid/widget/TextView;

    invoke-direct {v6, v7}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    invoke-direct {v6, v10}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v4

    invoke-direct {v6, v7}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v5

    invoke-direct {v6, v10}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v9

    invoke-virtual {v0, v3, v4, v5, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->preview:Landroid/widget/TextView;

    const v3, -0x33eeeeef    # -3.8028356E7f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackgroundColor(I)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x51

    invoke-direct {v0, v15, v15, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v3, 0x6e

    invoke-direct {v6, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v3, v6, Lmod/netmirror/EmbeddedPlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v4, v6, Lmod/netmirror/EmbeddedPlayerActivity;->preview:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->preview:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 79
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->previewImage:Landroid/widget/ImageView;

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->previewImage:Landroid/widget/ImageView;

    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->previewImage:Landroid/widget/ImageView;

    const/high16 v3, -0x1000000

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0xa0

    invoke-direct {v6, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x5a

    invoke-direct {v6, v4}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x51

    invoke-direct {v0, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v3, 0x91

    invoke-direct {v6, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v3, v6, Lmod/netmirror/EmbeddedPlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v4, v6, Lmod/netmirror/EmbeddedPlayerActivity;->previewImage:Landroid/widget/ImageView;

    invoke-virtual {v3, v4, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->previewImage:Landroid/widget/ImageView;

    invoke-virtual {v0, v10}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 80
    const-string v0, "Unlock"

    const/16 v3, 0xe

    invoke-direct {v6, v0, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->unlock:Landroid/widget/TextView;

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->unlock:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->unlock:Landroid/widget/TextView;

    invoke-direct {v6, v12}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    invoke-direct {v6, v12}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v8, v4, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->unlock:Landroid/widget/TextView;

    const v3, -0x44ddddde

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackgroundColor(I)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v13}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    const v4, 0x800035

    invoke-direct {v0, v15, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-direct {v6, v7}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-direct {v6, v7}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iget-object v3, v6, Lmod/netmirror/EmbeddedPlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v4, v6, Lmod/netmirror/EmbeddedPlayerActivity;->unlock:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->unlock:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->unlock:Landroid/widget/TextView;

    new-instance v3, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda19;

    invoke-direct {v3, v6}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda19;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 81
    const/16 v0, 0xf

    invoke-direct {v6, v2, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->gestureHud:Landroid/widget/TextView;

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->gestureHud:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->gestureHud:Landroid/widget/TextView;

    invoke-direct {v6, v12}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xa

    invoke-direct {v6, v4}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v5

    invoke-direct {v6, v12}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v8

    invoke-direct {v6, v4}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v9

    invoke-virtual {v0, v3, v5, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v3, -0x33e7e7e8

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {v6, v4}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v3, v6, Lmod/netmirror/EmbeddedPlayerActivity;->gestureHud:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x31

    invoke-direct {v0, v15, v15, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v3, 0x54

    invoke-direct {v6, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object v3, v6, Lmod/netmirror/EmbeddedPlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v4, v6, Lmod/netmirror/EmbeddedPlayerActivity;->gestureHud:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->gestureHud:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 82
    const-string v0, "audio"

    invoke-virtual {v6, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->mediaAudio:Landroid/media/AudioManager;

    .line 83
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v3, Lmod/netmirror/EmbeddedPlayerActivity$3;

    invoke-direct {v3, v6}, Lmod/netmirror/EmbeddedPlayerActivity$3;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    invoke-direct {v0, v6, v3}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->gestures:Landroid/view/GestureDetector;

    .line 92
    const/16 v0, 0xd

    invoke-direct {v6, v2, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->text(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->message:Landroid/widget/TextView;

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->message:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->message:Landroid/widget/TextView;

    invoke-direct {v6, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v2

    invoke-direct {v6, v7}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v3

    invoke-direct {v6, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v1

    invoke-direct {v6, v7}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->message:Landroid/widget/TextView;

    const/high16 v1, -0x50000000

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x50

    invoke-direct {v0, v11, v15, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-direct {v6, v10}, Lmod/netmirror/EmbeddedPlayerActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v1, v6, Lmod/netmirror/EmbeddedPlayerActivity;->root:Landroid/widget/FrameLayout;

    iget-object v2, v6, Lmod/netmirror/EmbeddedPlayerActivity;->message:Landroid/widget/TextView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->root:Landroid/widget/FrameLayout;

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, v6}, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda20;-><init>(Lmod/netmirror/EmbeddedPlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 94
    iget-object v0, v6, Lmod/netmirror/EmbeddedPlayerActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v6, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->setContentView(Landroid/view/View;)V

    invoke-direct/range {p0 .. p0}, Lmod/netmirror/EmbeddedPlayerActivity;->initMediaSession()V

    invoke-direct/range {p0 .. p0}, Lmod/netmirror/EmbeddedPlayerActivity;->resolve()V

    .line 95
    return-void

    .line 51
    :cond_58f
    :goto_58f
    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/EmbeddedPlayerActivity;->finish()V

    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 230
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->saveProgress(Z)V

    iget v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->generation:I

    add-int/2addr v1, v0

    iput v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->generation:I

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->destroyPlayer()V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->mediaSession:Landroid/media/session/MediaSession;

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->mediaSession:Landroid/media/session/MediaSession;

    invoke-virtual {v0}, Landroid/media/session/MediaSession;->release()V

    iput-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->mediaSession:Landroid/media/session/MediaSession;

    :cond_18
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->main:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V
    .registers 5

    .line 227
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V

    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    if-eqz p2, :cond_13

    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity;->bar:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_f

    move v1, v0

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_13
    if-eqz p1, :cond_25

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->center:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->bottom:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->message:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2d

    :cond_25
    iget-boolean p1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    if-eqz p1, :cond_2d

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->setChrome(Z)V

    :cond_2d
    :goto_2d
    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 229
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->stopped:Z

    if-eqz v0, :cond_21

    invoke-virtual {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_21

    const/4 v0, 0x0

    iput-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->stopped:Z

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->players:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->resolve()V

    goto :goto_21

    :cond_1c
    iget v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->selected:I

    invoke-direct {p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->select(I)V

    :cond_21
    :goto_21
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    .line 225
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->saveProgress(Z)V

    const-string v0, "selected"

    iget v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->selected:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onStop()V
    .registers 3

    .line 228
    invoke-static {p0}, Lmod/netmirror/PlayerPip;->active(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void

    :cond_a
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->captureResume()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->stopped:Z

    iget v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->generation:I

    add-int/2addr v1, v0

    iput v1, p0, Lmod/netmirror/EmbeddedPlayerActivity;->generation:I

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->connection:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1c
    invoke-direct {p0}, Lmod/netmirror/EmbeddedPlayerActivity;->destroyPlayer()V

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method protected onUserLeaveHint()V
    .registers 2

    .line 226
    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->available:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lmod/netmirror/EmbeddedPlayerActivity;->paused:Z

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    invoke-static {p0, v0}, Lmod/netmirror/PlayerPip;->leave(Landroid/app/Activity;Z)V

    invoke-super {p0}, Landroid/app/Activity;->onUserLeaveHint()V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity.AnonymousClass1 (mod.netmirror.EmbeddedPlayerActivity$1)
.class Lmod/netmirror/EmbeddedPlayerActivity$1;
.super Ljava/lang/Object;
.source "EmbeddedPlayerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/EmbeddedPlayerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 23
    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$mod-netmirror-EmbeddedPlayerActivity$1(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 22

    .line 27
    move-object/from16 v1, p0

    iget-object v0, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$000(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/webkit/WebView;

    move-result-object v0

    move-object/from16 v2, p1

    if-ne v0, v2, :cond_2f2

    iget-object v0, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$100(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto/16 :goto_2f2

    .line 28
    :cond_16
    :try_start_16
    new-instance v0, Lorg/json/JSONArray;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v3, p2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 29
    iget-object v0, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$300(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v0

    iget-object v4, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string v5, "available"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    invoke-static {v4, v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$302(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z

    iget-object v4, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string v5, "paused"

    const/4 v6, 0x1

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-static {v4, v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$402(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z

    iget-object v4, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string v5, "duration"

    const-wide/16 v7, 0x0

    invoke-virtual {v3, v5, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    invoke-static {v4, v9, v10}, Lmod/netmirror/EmbeddedPlayerActivity;->access$602(Lmod/netmirror/EmbeddedPlayerActivity;D)D

    .line 30
    iget-object v4, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v4}, Lmod/netmirror/EmbeddedPlayerActivity;->access$600(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isFinite(D)Z

    move-result v4

    if-eqz v4, :cond_8f

    iget-object v4, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v4}, Lmod/netmirror/EmbeddedPlayerActivity;->access$600(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v4

    cmpg-double v4, v4, v7

    if-lez v4, :cond_8f

    iget-object v4, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v4}, Lmod/netmirror/EmbeddedPlayerActivity;->access$600(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v4

    const-wide v9, 0x4122750000000000L    # 604800.0

    cmpl-double v4, v4, v9

    if-lez v4, :cond_99

    :cond_8f
    iget-object v4, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v4, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$302(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z

    iget-object v4, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v4, v7, v8}, Lmod/netmirror/EmbeddedPlayerActivity;->access$602(Lmod/netmirror/EmbeddedPlayerActivity;D)D

    .line 31
    :cond_99
    iget-object v4, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v4}, Lmod/netmirror/EmbeddedPlayerActivity;->access$900(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/FrameLayout;

    move-result-object v4

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$300(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v5

    const/16 v9, 0x8

    if-eqz v5, :cond_c3

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$700(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v5

    if-eqz v5, :cond_c3

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$800(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v5

    if-nez v5, :cond_c3

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/PlayerPip;->active(Landroid/app/Activity;)Z

    move-result v5

    if-nez v5, :cond_c3

    move v5, v2

    goto :goto_c4

    :cond_c3
    move v5, v9

    :goto_c4
    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v4, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v4}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1000(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/LinearLayout;

    move-result-object v4

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$300(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v5

    if-eqz v5, :cond_ef

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$700(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v5

    if-eqz v5, :cond_ef

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$800(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v5

    if-nez v5, :cond_ef

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/PlayerPip;->active(Landroid/app/Activity;)Z

    move-result v5

    if-nez v5, :cond_ef

    move v5, v2

    goto :goto_f0

    :cond_ef
    move v5, v9

    :goto_f0
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 32
    iget-object v4, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v4}, Lmod/netmirror/EmbeddedPlayerActivity;->access$300(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v4

    if-eqz v4, :cond_2e7

    iget-object v4, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v4}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1100(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v4, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v4}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1200(Lmod/netmirror/EmbeddedPlayerActivity;)Lmod/netmirror/EmbeddedPlayerActivity$Glyph;

    move-result-object v4

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$400(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v5
    :try_end_110
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_110} :catch_2ef

    const-string v9, "play"

    const-string v10, "pause"

    if-eqz v5, :cond_118

    move-object v5, v9

    goto :goto_119

    :cond_118
    move-object v5, v10

    :goto_119
    :try_start_119
    iput-object v5, v4, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->icon:Ljava/lang/String;

    iget-object v4, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v4}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1200(Lmod/netmirror/EmbeddedPlayerActivity;)Lmod/netmirror/EmbeddedPlayerActivity$Glyph;

    move-result-object v4

    invoke-virtual {v4}, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->invalidate()V

    const-string v4, "position"

    invoke-virtual {v3, v4, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isFinite(D)Z

    move-result v5

    if-nez v5, :cond_131

    move-wide v3, v7

    .line 33
    :cond_131
    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5, v3, v4}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1302(Lmod/netmirror/EmbeddedPlayerActivity;D)D

    .line 34
    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$400(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v5

    const-wide/16 v11, 0x0

    if-nez v5, :cond_19b

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1400(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v5

    if-nez v5, :cond_19b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1500(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v15

    cmpg-double v5, v15, v7

    if-ltz v5, :cond_191

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1500(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v15

    sub-double v15, v3, v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->abs(D)D

    move-result-wide v15

    const-wide v17, 0x3fd999999999999aL    # 0.4

    cmpl-double v5, v15, v17

    if-lez v5, :cond_16c

    goto :goto_191

    :cond_16c
    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1600(Lmod/netmirror/EmbeddedPlayerActivity;)J

    move-result-wide v15

    cmp-long v5, v15, v11

    if-lez v5, :cond_19b

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1600(Lmod/netmirror/EmbeddedPlayerActivity;)J

    move-result-wide v15

    sub-long v15, v13, v15

    const-wide/16 v17, 0x3a98

    cmp-long v5, v15, v17

    if-lez v5, :cond_19b

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5, v13, v14}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1602(Lmod/netmirror/EmbeddedPlayerActivity;J)J

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string v13, "Playback has stalled. Open Options to continue in another player."

    invoke-static {v5, v13}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1700(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V

    goto :goto_19b

    :cond_191
    :goto_191
    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5, v3, v4}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1502(Lmod/netmirror/EmbeddedPlayerActivity;D)D

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5, v13, v14}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1602(Lmod/netmirror/EmbeddedPlayerActivity;J)J

    .line 35
    :cond_19b
    :goto_19b
    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1800(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v13

    cmpl-double v5, v13, v7

    if-lez v5, :cond_23d

    .line 36
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1900(Lmod/netmirror/EmbeddedPlayerActivity;)J

    move-result-wide v15

    cmp-long v5, v15, v11

    if-nez v5, :cond_1bc

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-wide/32 v11, 0xafc8

    add-long/2addr v11, v13

    invoke-static {v5, v11, v12}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1902(Lmod/netmirror/EmbeddedPlayerActivity;J)J

    .line 37
    :cond_1bc
    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1800(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v11

    sub-double v11, v3, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    const-wide/high16 v15, 0x4000000000000000L    # 2.0

    cmpg-double v5, v11, v15

    if-gez v5, :cond_1ed

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5, v7, v8}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1802(Lmod/netmirror/EmbeddedPlayerActivity;D)D

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2002(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z

    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2100(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v5

    if-eqz v5, :cond_1e3

    goto :goto_1e4

    :cond_1e3
    move-object v9, v10

    :goto_1e4
    invoke-static {v2, v9, v7, v8}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2200(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;D)V

    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2, v6}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2300(Lmod/netmirror/EmbeddedPlayerActivity;Z)V

    goto :goto_24a

    .line 38
    :cond_1ed
    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1900(Lmod/netmirror/EmbeddedPlayerActivity;)J

    move-result-wide v9

    cmp-long v2, v13, v9

    if-ltz v2, :cond_209

    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2, v6}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2002(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z

    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2, v7, v8}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1802(Lmod/netmirror/EmbeddedPlayerActivity;D)D

    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string v5, "This player could not resume the saved time. Try the other player, or seek to a new position."

    invoke-static {v2, v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1700(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V

    goto :goto_24a

    .line 39
    :cond_209
    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1800(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v9

    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$600(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v11

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v11, v15

    cmpg-double v2, v9, v11

    if-gez v2, :cond_24a

    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2400(Lmod/netmirror/EmbeddedPlayerActivity;)J

    move-result-wide v9

    sub-long v9, v13, v9

    const-wide/16 v11, 0x5dc

    cmp-long v2, v9, v11

    if-ltz v2, :cond_24a

    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2, v13, v14}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2402(Lmod/netmirror/EmbeddedPlayerActivity;J)J

    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string v5, "seek"

    iget-object v9, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v9}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1800(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v9

    invoke-static {v2, v5, v9, v10}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2200(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;D)V

    goto :goto_24a

    .line 40
    :cond_23d
    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2000(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v5

    if-nez v5, :cond_24a

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2300(Lmod/netmirror/EmbeddedPlayerActivity;Z)V

    :cond_24a
    :goto_24a
    nop

    .line 41
    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1400(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v2

    if-nez v2, :cond_2ab

    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2500(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/SeekBar;

    move-result-object v2

    iget-object v5, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$600(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v9

    div-double v9, v3, v9

    const-wide v11, 0x408f400000000000L    # 1000.0

    mul-double/2addr v9, v11

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v9

    double-to-int v5, v9

    invoke-virtual {v2, v5}, Landroid/widget/SeekBar;->setProgress(I)V

    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2700(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v3, v4}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2600(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2800(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u2212"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v9, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v9}, Lmod/netmirror/EmbeddedPlayerActivity;->access$600(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v9

    sub-double/2addr v9, v3

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    invoke-static {v3, v4}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2600(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 42
    :cond_2ab
    if-nez v0, :cond_2b7

    iget-object v0, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0, v6}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2900(Lmod/netmirror/EmbeddedPlayerActivity;Z)V

    iget-object v0, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3000(Lmod/netmirror/EmbeddedPlayerActivity;)V

    .line 43
    :cond_2b7
    iget-object v0, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$400(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v0

    if-eqz v0, :cond_2db

    iget-object v0, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$500(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3100(Lmod/netmirror/EmbeddedPlayerActivity;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3200(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v0

    if-nez v0, :cond_2db

    iget-object v0, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0, v6}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2900(Lmod/netmirror/EmbeddedPlayerActivity;Z)V

    :cond_2db
    iget-object v0, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v2, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$400(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v2

    invoke-static {v0, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3202(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z

    goto :goto_2ee

    .line 44
    :cond_2e7
    if-eqz v0, :cond_2ee

    iget-object v0, v1, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0, v6}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2900(Lmod/netmirror/EmbeddedPlayerActivity;Z)V
    :try_end_2ee
    .catch Ljava/lang/Exception; {:try_start_119 .. :try_end_2ee} :catch_2ef

    :cond_2ee
    :goto_2ee
    goto :goto_2f0

    .line 45
    :catch_2ef
    move-exception v0

    :goto_2f0
    nop

    .line 46
    return-void

    .line 27
    :cond_2f2
    :goto_2f2
    return-void
.end method

.method public run()V
    .registers 4

    .line 24
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$000(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/webkit/WebView;

    move-result-object v0

    .line 25
    if-eqz v0, :cond_4e

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$100(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_4e

    .line 26
    :cond_11
    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lmod/netmirror/EmbeddedPlayerUrls;->allowed(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_25

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lmod/netmirror/EmbeddedPlayerActivity$1$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/EmbeddedPlayerActivity$1;Landroid/webkit/WebView;)V

    const-string v2, "window.drtEmbedControls?JSON.stringify(window.drtEmbedControls.state()):\'{}\'"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 47
    :cond_25
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$200(Lmod/netmirror/EmbeddedPlayerActivity;)V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$300(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v1

    if-eqz v1, :cond_3e

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$400(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v1

    if-nez v1, :cond_3e

    const/4 v1, 0x1

    goto :goto_3f

    :cond_3e
    const/4 v1, 0x0

    :goto_3f
    invoke-static {v0, v1}, Lmod/netmirror/PlayerPip;->prepare(Landroid/app/Activity;Z)V

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$1;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$500(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x2ee

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 48
    return-void

    .line 25
    :cond_4e
    :goto_4e
    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$1$$ExternalSyntheticLambda0 (mod.netmirror.EmbeddedPlayerActivity$1$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity$1;

.field public final synthetic f$1:Landroid/webkit/WebView;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity$1;Landroid/webkit/WebView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$1$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/EmbeddedPlayerActivity$1;

    iput-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$1$$ExternalSyntheticLambda0;->f$1:Landroid/webkit/WebView;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$1$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/EmbeddedPlayerActivity$1;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$1$$ExternalSyntheticLambda0;->f$1:Landroid/webkit/WebView;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lmod/netmirror/EmbeddedPlayerActivity$1;->lambda$run$0$mod-netmirror-EmbeddedPlayerActivity$1(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity.AnonymousClass2 (mod.netmirror.EmbeddedPlayerActivity$2)
.class Lmod/netmirror/EmbeddedPlayerActivity$2;
.super Ljava/lang/Object;
.source "EmbeddedPlayerActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/EmbeddedPlayerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 75
    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 14

    .line 75
    if-eqz p3, :cond_7e

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2700(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p3, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p3}, Lmod/netmirror/EmbeddedPlayerActivity;->access$600(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v0

    int-to-double p2, p2

    mul-double/2addr v0, p2

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2600(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2800(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/TextView;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2212"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$600(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v4

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    div-double v8, p2, v2

    sub-double/2addr v6, v8

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2600(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3300(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/TextView;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Seek to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$600(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v4

    mul-double/2addr v4, p2

    div-double/2addr v4, v2

    invoke-static {v4, v5}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2600(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$600(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v0

    mul-double/2addr v0, p2

    div-double/2addr v0, v2

    invoke-static {p1, v0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3400(Lmod/netmirror/EmbeddedPlayerActivity;D)V

    :cond_7e
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3

    .line 75
    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1402(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$500(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3100(Lmod/netmirror/EmbeddedPlayerActivity;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3300(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 8

    .line 75
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1802(Lmod/netmirror/EmbeddedPlayerActivity;D)D

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2002(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v2, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$600(Lmod/netmirror/EmbeddedPlayerActivity;)D

    move-result-wide v2

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    int-to-double v4, p1

    mul-double/2addr v2, v4

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    const-string p1, "seek"

    invoke-static {v0, p1, v2, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2200(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;D)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1402(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3300(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3500(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$2;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3000(Lmod/netmirror/EmbeddedPlayerActivity;)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity.AnonymousClass3 (mod.netmirror.EmbeddedPlayerActivity$3)
.class Lmod/netmirror/EmbeddedPlayerActivity$3;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "EmbeddedPlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/EmbeddedPlayerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 83
    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 86
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$800(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$000(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    cmpg-float p1, p1, v0

    if-gez p1, :cond_23

    const-wide/high16 v2, -0x3fdc000000000000L    # -10.0

    goto :goto_25

    :cond_23
    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    :goto_25
    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string v0, "skip"

    invoke-static {p1, v0, v2, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2200(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;D)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-wide/16 v4, 0x0

    cmpg-double v0, v2, v4

    if-gez v0, :cond_37

    const-string v0, "Back 10 seconds"

    goto :goto_39

    :cond_37
    const-string v0, "Forward 10 seconds"

    :goto_39
    invoke-static {p1, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4200(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V

    return v1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 84
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {v0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3602(Lmod/netmirror/EmbeddedPlayerActivity;F)F

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3702(Lmod/netmirror/EmbeddedPlayerActivity;F)F

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3802(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v1}, Lmod/netmirror/EmbeddedPlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-static {p1, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3902(Lmod/netmirror/EmbeddedPlayerActivity;F)F

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3900(Lmod/netmirror/EmbeddedPlayerActivity;)F

    move-result p1

    const/4 v1, 0x0

    cmpg-float p1, p1, v1

    if-gez p1, :cond_52

    :try_start_34
    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v1}, Lmod/netmirror/EmbeddedPlayerActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "screen_brightness"

    invoke-static {v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v1, v2

    invoke-static {p1, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3902(Lmod/netmirror/EmbeddedPlayerActivity;F)F
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_49} :catch_4a

    goto :goto_52

    :catch_4a
    move-exception p1

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {p1, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3902(Lmod/netmirror/EmbeddedPlayerActivity;F)F

    :cond_52
    :goto_52
    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4100(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/media/AudioManager;

    move-result-object v1

    if-nez v1, :cond_5d

    goto :goto_68

    :cond_5d
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4100(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/media/AudioManager;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    :goto_68
    invoke-static {p1, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4002(Lmod/netmirror/EmbeddedPlayerActivity;I)I

    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 9

    .line 87
    iget-object p3, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p3}, Lmod/netmirror/EmbeddedPlayerActivity;->access$800(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result p3

    const/4 p4, 0x0

    if-nez p3, :cond_114

    if-eqz p1, :cond_114

    if-eqz p2, :cond_114

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$000(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/webkit/WebView;

    move-result-object p1

    if-nez p1, :cond_17

    goto/16 :goto_114

    :cond_17
    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3700(Lmod/netmirror/EmbeddedPlayerActivity;)F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p3

    sub-float/2addr p1, p3

    iget-object p3, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p3}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3800(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result p3

    const/4 v0, 0x1

    if-nez p3, :cond_58

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p3

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const/16 v2, 0x14

    invoke-static {v1, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4300(Lmod/netmirror/EmbeddedPlayerActivity;I)I

    move-result v1

    int-to-float v1, v1

    cmpg-float p3, p3, v1

    if-ltz p3, :cond_57

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p3

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3600(Lmod/netmirror/EmbeddedPlayerActivity;)F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    sub-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const v1, 0x3fb33333    # 1.4f

    mul-float/2addr p2, v1

    cmpg-float p2, p3, p2

    if-gez p2, :cond_58

    :cond_57
    return v0

    :cond_58
    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p2, v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3802(Lmod/netmirror/EmbeddedPlayerActivity;Z)Z

    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const/16 p3, 0xa0

    invoke-static {p2, p3}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4300(Lmod/netmirror/EmbeddedPlayerActivity;I)I

    move-result p2

    int-to-float p2, p2

    iget-object p3, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p3}, Lmod/netmirror/EmbeddedPlayerActivity;->access$000(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/webkit/WebView;

    move-result-object p3

    invoke-virtual {p3}, Landroid/webkit/WebView;->getHeight()I

    move-result p3

    int-to-float p3, p3

    const v1, 0x3f333333    # 0.7f

    mul-float/2addr p3, v1

    invoke-static {p2, p3}, Ljava/lang/Math;->max(FF)F

    move-result p2

    div-float/2addr p1, p2

    .line 88
    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3600(Lmod/netmirror/EmbeddedPlayerActivity;)F

    move-result p2

    iget-object p3, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p3}, Lmod/netmirror/EmbeddedPlayerActivity;->access$000(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/webkit/WebView;

    move-result-object p3

    invoke-virtual {p3}, Landroid/webkit/WebView;->getWidth()I

    move-result p3

    int-to-float p3, p3

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p3, v1

    cmpg-float p2, p2, p3

    const/high16 p3, 0x42c80000    # 100.0f

    if-gez p2, :cond_c8

    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3900(Lmod/netmirror/EmbeddedPlayerActivity;)F

    move-result p2

    add-float/2addr p2, p1

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const p2, 0x3cf5c28f    # 0.03f

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {p2}, Lmod/netmirror/EmbeddedPlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    iget-object p4, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {p4}, Lmod/netmirror/EmbeddedPlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object p4

    invoke-virtual {p4, p2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    mul-float/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p2, v0, p1}, Lmod/netmirror/SideLevelBar;->show(Landroid/app/Activity;ZI)V

    goto :goto_113

    .line 89
    :cond_c8
    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4100(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/media/AudioManager;

    move-result-object p2

    if-eqz p2, :cond_113

    :try_start_d0
    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4100(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/media/AudioManager;

    move-result-object p2

    const/4 v1, 0x3

    invoke-virtual {p2, v1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result p2

    iget-object v2, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4000(Lmod/netmirror/EmbeddedPlayerActivity;)I

    move-result v2

    int-to-float v2, v2

    int-to-float v3, p2

    mul-float/2addr p1, v3

    add-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p4, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget-object v2, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4100(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/media/AudioManager;

    move-result-object v2

    invoke-virtual {v2, v1, p1, p4}, Landroid/media/AudioManager;->setStreamVolume(III)V

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    if-nez p2, :cond_100

    move p1, p4

    goto :goto_107

    :cond_100
    int-to-float p1, p1

    mul-float/2addr p1, p3

    div-float/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    :goto_107
    invoke-static {v1, p4, p1}, Lmod/netmirror/SideLevelBar;->show(Landroid/app/Activity;ZI)V
    :try_end_10a
    .catch Ljava/lang/SecurityException; {:try_start_d0 .. :try_end_10a} :catch_10b

    goto :goto_113

    :catch_10b
    move-exception p1

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string p2, "Use the device volume buttons"

    invoke-static {p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4200(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V

    :cond_113
    :goto_113
    return v0

    .line 87
    :cond_114
    :goto_114
    return p4
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 85
    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3800(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_22

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$800(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result p1

    if-nez p1, :cond_22

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$700(Lmod/netmirror/EmbeddedPlayerActivity;)Z

    move-result v1

    xor-int/2addr v1, v0

    invoke-static {p1, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2900(Lmod/netmirror/EmbeddedPlayerActivity;Z)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$3;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$3000(Lmod/netmirror/EmbeddedPlayerActivity;)V

    :cond_22
    return v0
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity.AnonymousClass4 (mod.netmirror.EmbeddedPlayerActivity$4)
.class Lmod/netmirror/EmbeddedPlayerActivity$4;
.super Landroid/media/session/MediaSession$Callback;
.source "EmbeddedPlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/EmbeddedPlayerActivity;->initMediaSession()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 144
    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$4;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-direct {p0}, Landroid/media/session/MediaSession$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onPause$1$mod-netmirror-EmbeddedPlayerActivity$4()V
    .registers 5

    .line 144
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$4;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string v1, "pause"

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2200(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;D)V

    return-void
.end method

.method synthetic lambda$onPlay$0$mod-netmirror-EmbeddedPlayerActivity$4()V
    .registers 5

    .line 144
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$4;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string v1, "play"

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->access$2200(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;D)V

    return-void
.end method

.method public onPause()V
    .registers 3

    .line 144
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$4;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$500(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$4$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lmod/netmirror/EmbeddedPlayerActivity$4$$ExternalSyntheticLambda0;-><init>(Lmod/netmirror/EmbeddedPlayerActivity$4;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onPlay()V
    .registers 3

    .line 144
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$4;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$500(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lmod/netmirror/EmbeddedPlayerActivity$4$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lmod/netmirror/EmbeddedPlayerActivity$4$$ExternalSyntheticLambda1;-><init>(Lmod/netmirror/EmbeddedPlayerActivity$4;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$4$$ExternalSyntheticLambda0 (mod.netmirror.EmbeddedPlayerActivity$4$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$4$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity$4;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity$4;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$4$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/EmbeddedPlayerActivity$4;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$4$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/EmbeddedPlayerActivity$4;

    invoke-virtual {v0}, Lmod/netmirror/EmbeddedPlayerActivity$4;->lambda$onPause$1$mod-netmirror-EmbeddedPlayerActivity$4()V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$4$$ExternalSyntheticLambda1 (mod.netmirror.EmbeddedPlayerActivity$4$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$4$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity$4;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity$4;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$4$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/EmbeddedPlayerActivity$4;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$4$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/EmbeddedPlayerActivity$4;

    invoke-virtual {v0}, Lmod/netmirror/EmbeddedPlayerActivity$4;->lambda$onPlay$0$mod-netmirror-EmbeddedPlayerActivity$4()V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity.AnonymousClass5 (mod.netmirror.EmbeddedPlayerActivity$5)
.class Lmod/netmirror/EmbeddedPlayerActivity$5;
.super Landroid/webkit/WebViewClient;
.source "EmbeddedPlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/EmbeddedPlayerActivity;->select(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/EmbeddedPlayerActivity;

.field final synthetic val$embed:Ljava/lang/String;


# direct methods
.method constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V
    .registers 3

    .line 203
    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iput-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->val$embed:Ljava/lang/String;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 7

    .line 204
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$000(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-ne v0, p1, :cond_6b

    invoke-static {p2}, Lmod/netmirror/EmbeddedPlayerUrls;->allowed(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_f

    goto :goto_6b

    :cond_f
    :try_start_f
    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {p2}, Lmod/netmirror/EmbeddedPlayerActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    const-string v0, "drt-embedded-controls.js"

    invoke-virtual {p2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p2

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    new-array v1, v1, [B

    :goto_24
    invoke-virtual {p2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_30

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_24

    :cond_30
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    const-string p2, "UTF-8"

    invoke-virtual {v0, p2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$500(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4400(Lmod/netmirror/EmbeddedPlayerActivity;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$500(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4400(Lmod/netmirror/EmbeddedPlayerActivity;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string p2, "Tap Play to start. Change player using the menu above."

    invoke-static {p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1700(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_62} :catch_63

    goto :goto_6b

    :catch_63
    move-exception p1

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string p2, "Use the website player controls to start playback."

    invoke-static {p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1700(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V

    :cond_6b
    :goto_6b
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .registers 4

    .line 208
    iget-object p3, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p3}, Lmod/netmirror/EmbeddedPlayerActivity;->access$000(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/webkit/WebView;

    move-result-object p3

    if-ne p3, p1, :cond_25

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-nez p1, :cond_1e

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->val$embed:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_25

    :cond_1e
    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string p2, "Player unavailable. Try the other player or Retry."

    invoke-static {p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1700(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V

    :cond_25
    return-void
.end method

.method public onReceivedHttpError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceResponse;)V
    .registers 4

    .line 209
    iget-object p3, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p3}, Lmod/netmirror/EmbeddedPlayerActivity;->access$000(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/webkit/WebView;

    move-result-object p3

    if-ne p3, p1, :cond_25

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-nez p1, :cond_1e

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->val$embed:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_25

    :cond_1e
    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string p2, "The website player returned an error. Try the other player or Retry."

    invoke-static {p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1700(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V

    :cond_25
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .registers 4

    .line 207
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->cancel()V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$5;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string p2, "The player certificate could not be verified."

    invoke-static {p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1700(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 3

    .line 206
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity.AnonymousClass6 (mod.netmirror.EmbeddedPlayerActivity$6)
.class Lmod/netmirror/EmbeddedPlayerActivity$6;
.super Landroid/webkit/WebChromeClient;
.source "EmbeddedPlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmod/netmirror/EmbeddedPlayerActivity;->select(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 211
    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$6;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public getDefaultVideoPoster()Landroid/graphics/Bitmap;
    .registers 3

    .line 212
    const/4 v0, 0x2

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    return-object v0
.end method

.method public onCreateWindow(Landroid/webkit/WebView;ZZLandroid/os/Message;)Z
    .registers 5

    .line 214
    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$6;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const-string p2, "An external window was blocked. Continue in this player."

    invoke-static {p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1700(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public onHideCustomView()V
    .registers 2

    .line 217
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$6;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4900(Lmod/netmirror/EmbeddedPlayerActivity;)V

    return-void
.end method

.method public onPermissionRequest(Landroid/webkit/PermissionRequest;)V
    .registers 2

    .line 215
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->deny()V

    return-void
.end method

.method public onShowCustomView(Landroid/view/View;Landroid/webkit/WebChromeClient$CustomViewCallback;)V
    .registers 5

    .line 216
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$6;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4500(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-interface {p2}, Landroid/webkit/WebChromeClient$CustomViewCallback;->onCustomViewHidden()V

    return-void

    :cond_c
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$6;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4502(Lmod/netmirror/EmbeddedPlayerActivity;Landroid/view/View;)Landroid/view/View;

    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$6;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {v0, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4602(Lmod/netmirror/EmbeddedPlayerActivity;Landroid/webkit/WebChromeClient$CustomViewCallback;)Landroid/webkit/WebChromeClient$CustomViewCallback;

    iget-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$6;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4700(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/FrameLayout;

    move-result-object p2

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$6;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4800(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$6;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-static {p1}, Lmod/netmirror/EmbeddedPlayerActivity;->access$1100(Lmod/netmirror/EmbeddedPlayerActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity.Glyph (mod.netmirror.EmbeddedPlayerActivity$Glyph)
.class final Lmod/netmirror/EmbeddedPlayerActivity$Glyph;
.super Landroid/view/View;
.source "EmbeddedPlayerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmod/netmirror/EmbeddedPlayerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Glyph"
.end annotation


# instance fields
.field icon:Ljava/lang/String;

.field final paint:Landroid/graphics/Paint;

.field final synthetic this$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/String;)V
    .registers 5

    .line 153
    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 152
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    .line 153
    iput-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->icon:Ljava/lang/String;

    const/16 p2, 0x30

    invoke-static {p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4300(Lmod/netmirror/EmbeddedPlayerActivity;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->setMinimumHeight(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 18

    .line 154
    move-object/from16 v0, p0

    move-object/from16 v10, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual/range {p0 .. p0}, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-virtual {v10, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->this$0:Lmod/netmirror/EmbeddedPlayerActivity;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lmod/netmirror/EmbeddedPlayerActivity;->access$4300(Lmod/netmirror/EmbeddedPlayerActivity;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v10, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x40200000    # 2.5f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 155
    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->icon:Ljava/lang/String;

    const-string v2, "back"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6b

    const/4 v5, 0x0

    iget-object v6, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41300000    # 11.0f

    const/4 v3, 0x0

    const/high16 v4, -0x3ee00000    # -10.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v5, -0x3ee00000    # -10.0f

    iget-object v6, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v2, -0x3ee00000    # -10.0f

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v5, 0x41200000    # 10.0f

    iget-object v6, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_199

    .line 156
    :cond_6b
    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->icon:Ljava/lang/String;

    const-string v2, "play"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v11, 0x0

    if-eqz v1, :cond_9d

    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const/high16 v2, -0x3e780000    # -17.0f

    const/high16 v3, -0x3ef00000    # -9.0f

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v1, v2, v11}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v2, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_199

    .line 157
    :cond_9d
    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->icon:Ljava/lang/String;

    const-string v2, "pause"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c8

    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v5, 0x41880000    # 17.0f

    iget-object v6, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v2, -0x3eb00000    # -13.0f

    const/high16 v3, -0x3e780000    # -17.0f

    const/high16 v4, -0x3f600000    # -5.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v6, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_199

    .line 158
    :cond_c8
    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->icon:Ljava/lang/String;

    const-string v2, "settings"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/high16 v12, 0x40a00000    # 5.0f

    if-eqz v1, :cond_102

    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v11, v11, v12, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v1, 0x41300000    # 11.0f

    iget-object v2, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v11, v11, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v1, 0x0

    move v7, v1

    :goto_e2
    const/16 v1, 0x8

    if-ge v7, v1, :cond_199

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    mul-int/lit8 v1, v7, 0x2d

    int-to-float v1, v1

    invoke-virtual {v10, v1}, Landroid/graphics/Canvas;->rotate(F)V

    const/high16 v5, -0x3e900000    # -15.0f

    iget-object v6, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/high16 v3, -0x3ed00000    # -11.0f

    const/4 v4, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v7, v7, 0x1

    goto :goto_e2

    .line 159
    :cond_102
    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->icon:Ljava/lang/String;

    const-string v2, "retry"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_139

    const/4 v8, 0x0

    iget-object v9, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v2, -0x3ed00000    # -11.0f

    const/high16 v3, -0x3ed00000    # -11.0f

    const/high16 v4, 0x41300000    # 11.0f

    const/high16 v5, 0x41300000    # 11.0f

    const/high16 v6, -0x3da40000    # -55.0f

    const/high16 v7, 0x43910000    # 290.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    const/high16 v5, -0x40000000    # -2.0f

    iget-object v6, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41200000    # 10.0f

    const/high16 v3, -0x3ee00000    # -10.0f

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v5, -0x3f800000    # -4.0f

    iget-object v6, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v3, -0x40000000    # -2.0f

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_199

    .line 160
    :cond_139
    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->icon:Ljava/lang/String;

    const-string v2, "forward"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v15, -0x40800000    # -1.0f

    if-nez v13, :cond_14a

    invoke-virtual {v10, v15, v14}, Landroid/graphics/Canvas;->scale(FF)V

    :cond_14a
    const/4 v8, 0x0

    iget-object v9, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v2, -0x3e780000    # -17.0f

    const/high16 v3, -0x3e780000    # -17.0f

    const/high16 v4, 0x41880000    # 17.0f

    const/high16 v5, 0x41880000    # 17.0f

    const/high16 v6, -0x3d7e0000    # -65.0f

    const/high16 v7, 0x43960000    # 300.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    const/high16 v5, -0x3ea00000    # -14.0f

    iget-object v6, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41100000    # 9.0f

    const/high16 v3, -0x3e680000    # -19.0f

    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v5, -0x3ee00000    # -10.0f

    iget-object v6, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41700000    # 15.0f

    const/high16 v3, -0x3ea00000    # -14.0f

    const/high16 v4, 0x41100000    # 9.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    if-nez v13, :cond_17d

    invoke-virtual {v10, v15, v14}, Landroid/graphics/Canvas;->scale(FF)V

    :cond_17d
    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const-string v1, "10"

    iget-object v2, v0, Lmod/netmirror/EmbeddedPlayerActivity$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v1, v11, v12, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 161
    :cond_199
    :goto_199
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 162
    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda0 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;

.field public final synthetic f$1:[D

.field public final synthetic f$2:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;[D[Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iput-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda0;->f$1:[D

    iput-object p3, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda0;->f$2:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda0;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda0;->f$1:[D

    iget-object v2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda0;->f$2:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$showSpeeds$21$mod-netmirror-EmbeddedPlayerActivity([D[Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda1 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda1)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda1;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0, p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$select$30$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda10 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda10)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda10;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda10;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$new$0$mod-netmirror-EmbeddedPlayerActivity()V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda11 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda11)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda11;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda11;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$new$1$mod-netmirror-EmbeddedPlayerActivity()V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda12 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda12)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda12;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda12;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$new$27$mod-netmirror-EmbeddedPlayerActivity()V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda13 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda13)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;Ljava/lang/Runnable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda13;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iput-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda13;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda13;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda13;->f$1:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$addGlyph$14$mod-netmirror-EmbeddedPlayerActivity(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda14 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda14)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;

.field public final synthetic f$1:Landroid/webkit/WebView;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;Landroid/webkit/WebView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda14;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iput-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda14;->f$1:Landroid/webkit/WebView;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda14;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda14;->f$1:Landroid/webkit/WebView;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$download$15$mod-netmirror-EmbeddedPlayerActivity(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda15 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda15)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda15;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iput p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda15;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda15;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda15;->f$1:I

    invoke-virtual {v0, v1}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$resolve$29$mod-netmirror-EmbeddedPlayerActivity(I)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda16 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda16)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lorg/json/JSONArray;

.field public final synthetic f$3:I

.field public final synthetic f$4:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;ILorg/json/JSONArray;ILorg/json/JSONArray;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda16;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iput p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda16;->f$1:I

    iput-object p3, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda16;->f$2:Lorg/json/JSONArray;

    iput p4, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda16;->f$3:I

    iput-object p5, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda16;->f$4:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 10

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda16;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda16;->f$1:I

    iget-object v2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda16;->f$2:Lorg/json/JSONArray;

    iget v3, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda16;->f$3:I

    iget-object v4, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda16;->f$4:Lorg/json/JSONArray;

    move-object v5, p1

    move v6, p2

    invoke-virtual/range {v0 .. v6}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$showTracks$24$mod-netmirror-EmbeddedPlayerActivity(ILorg/json/JSONArray;ILorg/json/JSONArray;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda17 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda17)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;

.field public final synthetic f$1:Landroid/webkit/WebView;

.field public final synthetic f$2:D


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;Landroid/webkit/WebView;D)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda17;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iput-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda17;->f$1:Landroid/webkit/WebView;

    iput-wide p3, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda17;->f$2:D

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda17;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda17;->f$1:Landroid/webkit/WebView;

    iget-wide v2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda17;->f$2:D

    invoke-virtual {v0, v1, v2, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$new$26$mod-netmirror-EmbeddedPlayerActivity(Landroid/webkit/WebView;D)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda18 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda18)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda18;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda18;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$onCreate$2$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda19 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda19)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda19;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda19;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$onCreate$12$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda2 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda2)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda2;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0, p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$showHealth$23$mod-netmirror-EmbeddedPlayerActivity(Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda20 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda20)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda20;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda20;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0, p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$onCreate$13$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda21 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda21)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda21;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda21;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$onCreate$3$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda22 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda22)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda22;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda22;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$onCreate$4$mod-netmirror-EmbeddedPlayerActivity()V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda23 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda23)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda23;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda23;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$onCreate$5$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda24 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda24)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda24;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda24;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$onCreate$6$mod-netmirror-EmbeddedPlayerActivity()V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda25 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda25)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda25;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda25;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$onCreate$7$mod-netmirror-EmbeddedPlayerActivity()V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda26 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda26)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda26;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda26;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$onCreate$8$mod-netmirror-EmbeddedPlayerActivity()V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda27 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda27)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda27;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda27;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$onCreate$9$mod-netmirror-EmbeddedPlayerActivity()V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda28 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda28)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda28;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda28;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$onCreate$10$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda29 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda29)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda29;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda29;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$onCreate$11$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/View;)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda3 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda3)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda3;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$showPlayers$16$mod-netmirror-EmbeddedPlayerActivity(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda30 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda30)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;

.field public final synthetic f$1:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;Lorg/json/JSONArray;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda30;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iput-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda30;->f$1:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda30;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda30;->f$1:Lorg/json/JSONArray;

    invoke-virtual {v0, v1, p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$showBookmarks$22$mod-netmirror-EmbeddedPlayerActivity(Lorg/json/JSONArray;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda4 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda4)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/PopupMenu$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda4;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/widget/PopupMenu;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda4;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$showPlayers$17$mod-netmirror-EmbeddedPlayerActivity(Landroid/widget/PopupMenu;)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda5 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda5)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;ILjava/util/List;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda5;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iput p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda5;->f$1:I

    iput-object p3, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda5;->f$2:Ljava/util/List;

    iput-object p4, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda5;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda5;->f$1:I

    iget-object v2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda5;->f$2:Ljava/util/List;

    iget-object v3, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$resolve$28$mod-netmirror-EmbeddedPlayerActivity(ILjava/util/List;Ljava/lang/String;)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda6 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda6)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;

.field public final synthetic f$1:Landroid/webkit/WebView;

.field public final synthetic f$2:D


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;Landroid/webkit/WebView;D)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda6;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iput-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda6;->f$1:Landroid/webkit/WebView;

    iput-wide p3, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda6;->f$2:D

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 6

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda6;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda6;->f$1:Landroid/webkit/WebView;

    iget-wide v2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda6;->f$2:D

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$new$25$mod-netmirror-EmbeddedPlayerActivity(Landroid/webkit/WebView;DLjava/lang/String;)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda7 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda7)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;

.field public final synthetic f$1:Landroid/webkit/WebView;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;Landroid/webkit/WebView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda7;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iput-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda7;->f$1:Landroid/webkit/WebView;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda7;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda7;->f$1:Landroid/webkit/WebView;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$showOptions$20$mod-netmirror-EmbeddedPlayerActivity(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda8 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda8)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;

.field public final synthetic f$1:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;Lorg/json/JSONObject;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda8;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iput-object p2, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda8;->f$1:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda8;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    iget-object v1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda8;->f$1:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, p1, p2}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$showOptions$18$mod-netmirror-EmbeddedPlayerActivity(Lorg/json/JSONObject;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda9 (mod.netmirror.EmbeddedPlayerActivity$$ExternalSyntheticLambda9)
.class public final synthetic Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lmod/netmirror/EmbeddedPlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lmod/netmirror/EmbeddedPlayerActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda9;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lmod/netmirror/EmbeddedPlayerActivity$$ExternalSyntheticLambda9;->f$0:Lmod/netmirror/EmbeddedPlayerActivity;

    invoke-virtual {v0, p1}, Lmod/netmirror/EmbeddedPlayerActivity;->lambda$showOptions$19$mod-netmirror-EmbeddedPlayerActivity(Landroid/content/DialogInterface;)V

    return-void
.end method
